"""Prepare predeclared, single-use WoW LoadOnDemand quote modules."""
import math
import os
import re
import tempfile
import time
from datetime import datetime
from pathlib import Path
from world_market import INSTRUMENTS

COUNT = 96
# Emit a native TOC for every folder, including the 96 lazy quote modules.
CLIENTS = {"Forever": 16001, "ClassicEra": 11509, "Anniversary": 20506,
           "Titan": 38002, "MoPClassic": 50504, "Retail": 120107}
PREFIX = "WoWStockVoice_Data"
MARKER = b"-- SATLOOT quote data v1\n"
TICKER = re.compile(r"(?:(?:sh|sz|bj)[0-9]{6}|az0(?:0[1-9]|10))")


def slot_paths(addons):
    for index in range(1, COUNT + 1):
        name = f"{PREFIX}{index:02d}"
        directory = addons / name
        yield directory, directory / (name + ".toc"), directory / "Market.lua"


def manifest(index, client="Forever"):
    interface = CLIENTS[client]
    title = "行情数据" if client == "Forever" else "Quotes"
    return (f"## Interface: {interface}\n## Title: SATLOOT {title} {index:02d}\n"
            "## Group: WoWStockVoice\n## RequiredDeps: WoWStockVoice\n"
            "## LoadOnDemand: 1\n## Version: 1.4.0\n\nMarket.lua\n").encode("utf-8")


def owned(directory, toc, data, index):
    if directory.is_symlink() or getattr(directory, "is_junction", lambda: False)():
        return False
    if toc.is_symlink() or data.is_symlink() or not toc.is_file() or not data.is_file():
        return False
    contents = toc.read_bytes()
    if not any(contents == manifest(index, client) for client in CLIENTS):
        return False
    with data.open("rb") as stream:
        return stream.readline(64) == MARKER


def install_slots(addons: Path, client="Forever"):
    """Only create new module folders. Never repurpose an unrelated addon."""
    if not (addons / "WoWStockVoice").is_dir():
        raise ValueError("找不到 SATLOOT 主插件")
    slots = list(slot_paths(addons))
    for index, paths in enumerate(slots, 1):
        if paths[0].exists() and not owned(*paths, index):
            raise ValueError(f"已有同名目录，未覆盖 {paths[0]}")
    for index, (directory, toc, data) in enumerate(slots, 1):
        if not directory.exists():
            directory.mkdir()
            data.write_bytes(MARKER)
            toc.write_bytes(manifest(index, client))


def encode_snapshot(quotes, snapshot_at, batch_epoch=None, exchange_day=None, world_batch=None):
    stamp = datetime.fromisoformat(snapshot_at)
    if stamp.tzinfo is None:
        raise ValueError("快照缺少时区")
    snapshot = int(stamp.timestamp())
    written = int(time.time())
    if not 0 < snapshot <= written + 60:
        raise ValueError("快照时间无效")
    if batch_epoch is not None and (type(batch_epoch) is not int or batch_epoch % 180 or not 0 < batch_epoch <= snapshot):
        raise ValueError("批次时间无效")
    rows = []
    # Only validated ticker IDs and decimal integers reach Lua. No remote
    # names, timestamps, expressions, directives or URLs are interpolated.
    for symbol, quote in sorted(quotes.items()):
        if ((symbol not in INSTRUMENTS and not TICKER.fullmatch(symbol))
                or quote.get("symbol") != symbol or not quote.get("server")):
            continue
        price, change, epoch = quote["price"], quote["change"], quote["epoch"]
        if not (0 < price <= 10000000 and math.isfinite(change) and -100 <= change <= 100000
                and type(epoch) is int and 0 < epoch <= snapshot + 60):
            continue
        # Optional public feed identifier. Legacy private files keep their 4-column format.
        source = quote.get("sourceId")
        if source is not None and (type(source) is not int or not 1 <= source <= 5 or symbol.startswith("az")):
            continue
        suffix = f",{source}" if source else ""
        rows.append(f"{symbol},{round(price*1000000)},{round(change*1000000)},{epoch}{suffix}\n")
    if not rows or len(rows) > 10000:
        raise ValueError("快照没有有效数据或记录超限")
    batch = f"batch = {batch_epoch}, " if batch_epoch is not None else ""
    if world_batch is not None:
        if type(world_batch) is not int or world_batch % 180 or not 0 < world_batch <= snapshot:
            raise ValueError("海外行情批次无效")
        batch += f"worldBatch = {world_batch}, "
    if exchange_day is not None:
        if (type(exchange_day) is not int or exchange_day % 86400 or not 0 < exchange_day <= snapshot
                or any(quotes.get(f"az{i:03d}", {}).get("epoch") != exchange_day for i in range(1,11))
                or sum(row.startswith("az") for row in rows) != 10):
            raise ValueError("每日定价不完整")
        batch += f"azDay = {exchange_day}, "
    header = (f"WoWStockVoiceSlotData = {{ name = (...), {batch}snapshot = {snapshot}, "
              f"written = {written}, count = {len(rows)}, rows = [[\n\n")
    return MARKER + (header + "".join(rows) + "]] }\n").encode("ascii")


def publish_slots(addons: Path, quotes: dict, snapshot_at: str, batch_epoch=None, exchange_day=None, world_batch=None) -> int:
    payload = encode_snapshot(quotes, snapshot_at, batch_epoch, exchange_day, world_batch)
    slots = list(slot_paths(addons))
    for index, paths in enumerate(slots, 1):
        if not owned(*paths, index):
            raise ValueError(f"未安装或无法确认行情模块 {paths[0].name}")
    # Use immutable hard links where supported. Never truncate a file a game
    # client could be reading. Replacing one entry cannot mutate the others.
    with tempfile.NamedTemporaryFile(dir=slots[0][0], delete=False) as stream:
        source = Path(stream.name)
        stream.write(payload)
    try:
        for directory, _, data in slots:
            with tempfile.TemporaryDirectory(dir=directory, prefix=".satloot-") as temp:
                staging = Path(temp) / "Market.tmp"
                try:
                    os.link(source, staging)
                except OSError:
                    staging.write_bytes(payload)
                os.replace(staging, data)
    finally:
        source.unlink(missing_ok=True)
    return len(slots)
