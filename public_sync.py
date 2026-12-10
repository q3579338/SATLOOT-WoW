"""SATLOOT Free. No credentials, chat logs, player files or remote Lua."""
from collections import Counter, defaultdict
from contextlib import contextmanager
from datetime import datetime
import os
from pathlib import Path
import re
import tempfile
import threading
import time
from urllib.error import HTTPError

import public_feeds as feeds
import quote_slots as slots

CLEAN = b"WoWStockQuoteCache = {}\n"
MAGIC = b"-- SATLOOT Public v1\n"
CACHE_ROW = re.compile(rb'^  \["([a-z0-9]+)"\] = \{ price = ([0-9.]+), change = (-?[0-9.]+), time = "[0-9: -]+", epoch = (\d+), server = true, sourceId = ([1-5]) \},$', re.M)
APP_NAME = "WoWStockVoice"


class SyncError(Exception):
    pass


def linked(path):
    if path.is_symlink() or getattr(path, "is_junction", lambda: False)():
        return True
    return path.exists() and bool(getattr(path.lstat(), "st_file_attributes", 0) & 0x400)


def validate(folder):
    if not str(folder).strip():
        raise SyncError("folder")
    addons = Path(folder).expanduser().absolute()
    if addons.name.lower() == APP_NAME.lower():
        addons = addons.parent
    elif (addons / "Interface" / "AddOns").is_dir():
        addons = addons / "Interface" / "AddOns"
    main = addons / APP_NAME
    info, cache = main / (APP_NAME + ".toc"), main / "QuoteCache.lua"
    if any(linked(p) for p in (addons, main, info, cache, main / "Symbols.lua")):
        raise SyncError("folder")
    if not info.is_file() or not cache.is_file() or not (main / "Symbols.lua").is_file():
        raise SyncError("folder")
    manifest = info.read_text("utf8").splitlines()
    if not any(re.fullmatch(r"## Version: 1\.10\.\d+", line) for line in manifest) or "## Title: SATLOOT Markets" not in manifest:
        raise SyncError("folder")
    if cache.stat().st_size > 3_000_000:
        raise SyncError("cache")
    with cache.open("rb") as fh:
        if fh.readline(100) not in (CLEAN, MAGIC):
            raise SyncError("cache")
    for i, (directory, toc, data) in enumerate(slots.slot_paths(addons), 1):
        if any(linked(path) for path in (directory, toc, data)) or not slots.owned(directory, toc, data, i):
            raise SyncError("folder")
        if toc.read_text("utf8").splitlines()[0] != manifest[0]:
            raise SyncError("folder")
    return addons


def select(addons, text, all_cn=False, all_us=False, macro=False):
    byterm = defaultdict(set)
    domestic, shares = set(), set()
    for line in (addons / APP_NAME / "Symbols.lua").read_text("utf8").splitlines():
        parts = line.split("\t")
        k = parts[0]
        if not feeds.DOMESTIC.fullmatch(k) or len(parts) < 2:
            continue
        domestic.add(k)
        for term in [k, k[2:], parts[1]] + (parts[3].split(",") if len(parts)>3 else []):
            byterm[term.lower()].add(k)
        if len(parts)<3 or parts[2]=="stock":
            shares.add(k)
    if not domestic or len(domestic)>9500:
        raise SyncError("folder")
    world = feeds.FX | feeds.GLOBAL | feeds.RATES
    for k in world:
        code, name, _, _, aliases, _ = feeds.INSTRUMENTS[k]
        for term in [code, name, k] + aliases.split(","):
            byterm[term.lower()].add(k)
    chosen = set()
    for term in re.split(r"[\s,，;；]+", text.strip().lower()):
        if not term:
            continue
        term = term.removeprefix("us:").removeprefix("$")
        matches = byterm.get(term, set())
        if len(matches)>1 and len(matches & shares)==1 and term.isdigit():
            matches = matches & shares
        if len(matches)!=1:
            raise SyncError("symbols", term[:40])
        chosen.update(matches)
    if all_cn:
        chosen.update(domestic)
    if all_us:
        chosen.update(feeds.GLOBAL)
    if macro:
        chosen.update(feeds.FX | feeds.RATES)
    if not chosen or len(chosen)>10000:
        raise SyncError("empty")
    return chosen


def load(cache, keys):
    result = {}
    for match in CACHE_ROW.finditer(cache.read_bytes()):
        k, p, c, t, src = (v.decode("ascii") for v in match.groups())
        if k not in keys:
            continue
        try:
            result[k] = feeds.row(k, p, c, int(t), int(src))
        except (ValueError, OverflowError):
            continue
    return result


def trading_window(key, now):
    # Poll once on startup, then skip known closed hours. No holiday assumptions.
    hk = key in feeds.GLOBAL and feeds.INSTRUMENTS[key][-1].startswith("hk")
    us = key in feeds.GLOBAL and not hk
    local = datetime.fromtimestamp(now, feeds.NY if us else feeds.CN)
    if local.weekday() >= 5:
        return False
    minute = local.hour*60+local.minute
    if us:
        return 555 <= minute < 1060
    if hk:
        return 555 <= minute < 735 or 775 <= minute < 995
    return 555 <= minute < 700 or 770 <= minute < 940


def save(cache, rows):
    lines = [MAGIC.decode(), "WoWStockQuoteCache = {\n"]
    for k, item in sorted(rows.items()):
        if not (feeds.DOMESTIC.fullmatch(k) or k in feeds.GLOBAL or k in feeds.FX or k in feeds.RATES):
            raise SyncError("symbols", k[:40])
        q = feeds.row(k, item["price"], item["change"], item["epoch"], item["sourceId"])
        if type(q["sourceId"]) is not int or q["sourceId"] not in feeds.NAMES:
            raise SyncError("cache")
        stamp = datetime.fromtimestamp(q['epoch'], feeds.CN).strftime("%Y-%m-%d %H:%M:%S")
        lines.append(f'  ["{k}"] = {{ price = {q["price"]:.6f}, change = {q["change"]:.6f}, '
                     f'time = "{stamp}", epoch = {q["epoch"]}, server = true, sourceId = {q["sourceId"]} }},\n')
    lines.append("}\n")
    with tempfile.NamedTemporaryFile(dir=cache.parent, delete=False) as tmp:
        path = Path(tmp.name)
        tmp.write("".join(lines).encode("ascii"))
    try:
        os.replace(path, cache)
    finally:
        path.unlink(missing_ok=True)


@contextmanager
def exclusive(addons):
    path = addons / APP_NAME / "QuoteCache.lock"
    if linked(path):
        raise SyncError("folder")
    with path.open("a+b") as lock:
        lock.seek(0)
        try:
            if os.name=="nt":
                import msvcrt
                msvcrt.locking(lock.fileno(), msvcrt.LK_NBLCK, 1)
            else:
                import fcntl
                fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
        except OSError as exc:
            raise SyncError("busy") from exc
        yield


class Session:
    def __init__(self, folder, text, all_cn=False, all_us=False, macro=False, market=0, fx=0):
        self.addons = validate(folder)
        self.keys = select(self.addons, text, all_cn, all_us, macro)
        self.market, self.fx = feeds.MARKET_ORDERS[market], feeds.FX_ORDERS[fx]
        self.stop = threading.Event()
        self.next_daily = self.next_market = 0
        self.blocked = {}
        self.cache = self.addons / APP_NAME / "QuoteCache.lua"

    def sync(self, progress=lambda done, total: None):
        now = int(time.time())
        eq = self.keys - feeds.FX - feeds.RATES
        jobs = []
        if now>=self.next_market and eq:
            if self.next_market:
                eq = {k for k in eq if trading_window(k, now)}
            for group in (eq - feeds.GLOBAL, eq & feeds.GLOBAL):
                group = sorted(group)
                width = 130 if self.market[0] == 1 else (32 if group and group[0].startswith("us") else 95)
                jobs.extend((group[i:i+width], self.market) for i in range(0,len(group),width))
        if now>=self.next_daily:
            for group, order in [(feeds.FX, self.fx), (feeds.RATES, (5,))]:
                if self.keys & group:
                    jobs.append((sorted(self.keys & group), order))
        if not jobs:
            return None
        got, failures, misses = {}, Counter(), Counter()
        errors = set()
        for pos, (target, order) in enumerate(jobs):
            if self.stop.is_set() or (pos and self.stop.wait(0.46)):
                return None
            progress(pos+1, len(jobs))
            for provider in order:
                missing = [key for key in target if key not in got]
                if not missing:
                    break
                if self.blocked.get(provider,0) > now or failures[provider]>=2:
                    errors.add(provider)
                    continue
                try:
                    results = feeds.PROVIDERS[provider](missing)
                    if not results:
                        misses[provider] += 1
                    if misses[provider] >= 3:
                        failures[provider] = 2
                    for key in missing:
                        if key in results:
                            q = results[key]
                            got[key] = feeds.row(key, q["price"], q["change"], q["epoch"], provider)
                except Exception as exc:
                    errors.add(provider)
                    failures[provider] += 1
                    if isinstance(exc, HTTPError) and exc.code in (401,403,429):
                        self.blocked[provider] = now+1800
                if self.stop.is_set():
                    return None
        if not got:
            raise SyncError("network", ", ".join(feeds.NAMES[n] for n in sorted(errors)))
        stamp = int(time.time())
        with exclusive(self.addons):
            validate(self.addons)
            rows = load(self.cache, self.keys)
            accepted = Counter()
            for key, quote in got.items():
                if quote["epoch"] >= rows.get(key,{}).get("epoch",0):
                    rows[key] = quote
                    accepted[quote["sourceId"]] += 1
            if not accepted:
                raise SyncError("older")
            if self.stop.is_set():
                return None
            # Keep the original provider timestamp on every row, even across partial failures.
            batch = now-now%180
            slots.publish_slots(self.addons, rows, datetime.fromtimestamp(stamp, feeds.CN).isoformat(),
                                batch, world_batch=batch if any(k.startswith("us") for k in rows) else None)
            save(self.cache, rows)
        daily = (feeds.FX | feeds.RATES) & self.keys
        if daily and daily <= got.keys():
            self.next_daily = stamp + 3600
        if eq & got.keys():
            self.next_market = batch+180+2
        return {"requested": len(self.keys), "received": sum(accepted.values()), "stored": len(rows),
                "sources": {feeds.NAMES[i]: count for i,count in sorted(accepted.items())},
                "errors": [feeds.NAMES[i] for i in sorted(errors)], "written": stamp}

    def loop(self, report, progress, once=False):
        with single_instance(self.addons):
            while not self.stop.is_set():
                try:
                    result = self.sync(progress)
                    if result:
                        report(result)
                except SyncError as exc:
                    if once or exc.args[0] not in ("network","older"):
                        raise
                    report(exc)
                if once:
                    return
                now = int(time.time())
                self.stop.wait(max(15, 182 - now % 180))


@contextmanager
def single_instance(addons):
    # A per-installation advisory lock outside AddOns. Released by the OS at exit.
    import hashlib
    ident = hashlib.sha256(os.path.normcase(str(addons.resolve())).encode("utf8")).hexdigest()[:24]
    lockdir = Path(tempfile.gettempdir()) / ("SATLOOT-" + ident)
    if linked(lockdir):
        raise SyncError("busy")
    lockdir.mkdir(exist_ok=True)
    path = lockdir / "local.lock"
    if linked(path):
        raise SyncError("busy")
    with path.open("a+b") as lock:
        try:
            lock.seek(0)
            if os.name=="nt":
                import msvcrt
                msvcrt.locking(lock.fileno(), msvcrt.LK_NBLCK, 1)
            else:
                import fcntl
                fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
        except OSError as exc:
            raise SyncError("busy") from exc
        yield

