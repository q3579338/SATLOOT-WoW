"""Build a clean WoW addon ZIP without copying live prices or local settings."""
import argparse
import hashlib
import re
import tempfile
import zipfile
from pathlib import Path

import quote_slots

ROOT = Path(__file__).resolve().parent
ADDON = "WoWStockVoice"
FILES = ("WoWStockVoice.toc", "WoWStockVoice.lua", "Symbols.lua", "QuoteSlots.lua", "Exchange.tga")
EMPTY_CACHE = b"WoWStockQuoteCache = {}\n"


def build(output, client="Forever"):
    source = ROOT / ADDON
    toc = (source / FILES[0]).read_text("utf-8")
    version = re.search(r"^## Version: (\d+\.\d+\.\d+)$", toc, re.M)[1]
    if f'local version = "{version}"' not in (source / FILES[1]).read_text("utf-8"):
        raise ValueError("TOC and Lua versions do not match")
    output.mkdir(parents=True, exist_ok=True)
    tag = "AddOns" if client == "Forever" else client
    target = output / f"SATLOOT-WoW-{version}-{tag}.zip"
    entries = {f"{ADDON}/{name}": (source / name).read_bytes() for name in FILES}
    header = re.sub(r"^## Interface: \d+$", f"## Interface: {quote_slots.CLIENTS[client]}", toc, flags=re.M)
    entries[f"{ADDON}/{FILES[0]}"] = header.encode("utf-8")
    entries[f"{ADDON}/QuoteCache.lua"] = EMPTY_CACHE
    entries[f"{ADDON}/LICENSE.txt"] = (ROOT / "LICENSE").read_bytes()
    for i in range(1, quote_slots.COUNT+1):
        slot = f"{quote_slots.PREFIX}{i:02d}"
        entries[f"{slot}/{slot}.toc"] = quote_slots.manifest(i, client)
        entries[f"{slot}/Market.lua"] = quote_slots.MARKER
    # Fixed metadata lets a reader reproduce the binary from this checkout.
    with tempfile.TemporaryDirectory(dir=output) as scratch:
        staged = Path(scratch) / "addon.zip"
        with zipfile.ZipFile(staged, "w") as z:
            for name,data in sorted(entries.items()):
                info = zipfile.ZipInfo(name, (2026, 1, 1, 0, 0, 0))
                info.create_system = 3
                info.external_attr = 0o100644 << 16
                z.writestr(info, data, compress_type=zipfile.ZIP_DEFLATED, compresslevel=9)
        with zipfile.ZipFile(staged) as z:
            if set(z.namelist()) != set(entries) or any(z.read(n)!=b for n,b in entries.items()):
                raise ValueError("ZIP content check failed")
        staged.replace(target)
    print(target.name, len(entries), "files", hashlib.sha256(target.read_bytes()).hexdigest())
    return target


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--output", type=Path, default=ROOT / "dist")
    cli.add_argument("--client", choices=[*quote_slots.CLIENTS, "all"], default="Forever")
    args = cli.parse_args()
    for client in (quote_slots.CLIENTS if args.client == "all" else [args.client]):
        build(args.output, client)
