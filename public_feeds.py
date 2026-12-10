"""Keyless personal quote sources. Only allowlisted identifiers go over HTTPS."""
import json
import math
import re
import ssl
import time
from datetime import datetime, timedelta, timezone
from functools import lru_cache
from urllib.request import HTTPRedirectHandler, Request, HTTPSHandler, build_opener
from xml.etree import ElementTree as ET
from zoneinfo import ZoneInfo

import certifi
from world_market import INSTRUMENTS

CN = timezone(timedelta(hours=8))
NY = ZoneInfo("America/New_York")
NAMES = {1: "Tencent", 2: "Eastmoney", 3: "ECB", 4: "Bank of Canada", 5: "US Treasury"}
EQUITY = {k for k, v in INSTRUMENTS.items() if v[2] in ("equity", "adr", "etfUS", "etn")}
GLOBAL = {k for k, v in INSTRUMENTS.items() if v[-1].startswith(("us", "hk"))}
FX = {k for k, v in INSTRUMENTS.items() if v[2] == "fx" and v[0] != "USDCNH"}
RATES = {k for k, v in INSTRUMENTS.items() if v[2] == "yield"}
DOMESTIC = re.compile(r"(sh|sz|bj)[0-9]{6}")
MARKET_ORDERS = ((1, 2), (2, 1), (1,), (2,))
FX_ORDERS = ((3, 4), (4, 3), (3,), (4,))
# Eastmoney 100.NDX represents the Composite, not the Nasdaq 100.
INDEX = {"usixic": "100.NDX", "usspx": "100.SPX", "usdji": "100.DJIA", "ushsi": "100.HSI"}


class NoRedirect(HTTPRedirectHandler):
    def redirect_request(self, *args, **kwargs):
        return None


@lru_cache(maxsize=1)
def opener():
    return build_opener(NoRedirect(), HTTPSHandler(context=ssl.create_default_context(cafile=certifi.where())))


def read(url):
    req = Request(url, headers={"User-Agent": "SATLOOT/1.10 (personal market display)"})
    with opener().open(req, timeout=8) as r:
        raw = r.read(1_048_577)
    if len(raw) > 1_048_576:
        raise ValueError("Response too large")
    return raw


def row(key, price, change, stamp, feed):
    if type(stamp) is not int or not -60 <= time.time()-stamp < 7*86400:
        raise ValueError("Invalid quote date")
    if isinstance(price, bool) or isinstance(change, bool):
        raise ValueError("Invalid field")
    price, change = float(price), float(change)
    if not (0.0000005 < price < 1e7 and math.isfinite(change) and -100 <= change <= 100000):
        raise ValueError("Invalid value")
    return dict(symbol=key, price=price, change=change, epoch=stamp, server=True, sourceId=feed)


def tencent(keys):
    mapping = {INSTRUMENTS[k][-1] if k in GLOBAL else k: k for k in keys
               if k in GLOBAL or DOMESTIC.fullmatch(k)}
    if not mapping:
        return {}
    raw = read("https://qt.gtimg.cn/q=" + ",".join(mapping)).decode("gb18030", "replace")
    found = {}
    for name, fields in re.findall(r'^v_([a-zA-Z0-9.]+)="([^"\r\n]+)";', raw, re.M):
        if name not in mapping:
            continue
        k, f = mapping[name], fields.split("~")
        try:
            code = name[2:]
            if name.startswith("us"):
                expected = "." + code if INSTRUMENTS[k][2] == "points" else code
                if f[35] != "USD" or f[2] not in (expected,) and f[2].rsplit(".", 1)[0] != expected:
                    continue
                dt = datetime.strptime(f[30], "%Y-%m-%d %H:%M:%S").replace(tzinfo=NY)
            else:
                if f[2] != code:
                    continue
                fmt = "%Y/%m/%d %H:%M:%S" if name.startswith("hk") else "%Y%m%d%H%M%S"
                dt = datetime.strptime(f[30], fmt).replace(tzinfo=CN)
            found[k] = row(k, f[3], f[32], int(dt.timestamp()), 1)
        except (ValueError, IndexError, OverflowError, OSError):
            continue
    return found


def eastmoney(keys):
    mapping = {}
    for key in keys:
        if DOMESTIC.fullmatch(key):
            mapping[("1." if key.startswith("sh") else "0.") + key[2:]] = key
        elif key in INDEX:
            mapping[INDEX[key]] = key
        elif key in EQUITY:
            for market in ("105.", "106.", "107."):
                mapping[market + INSTRUMENTS[key][0]] = key
    found = {}
    codes = list(mapping)
    for offset in range(0, len(codes), 100):
        if offset:
            time.sleep(0.35)
        subset = codes[offset:offset+100]
        raw = read("https://push2.eastmoney.com/api/qt/ulist.np/get?fields=f12,f13,f14,f2,f3,f124&secids="
                   + ",".join(subset) + "&fltt=2&invt=2")
        obj = json.loads(raw)
        if obj.get("rc") != 0:
            continue
        for item in (obj.get("data") or {}).get("diff") or []:
            try:
                full = str(item["f13"]) + "." + item["f12"]
                if full not in subset:
                    continue
                k = mapping[full]
                found[k] = row(k, item["f2"], item["f3"], item["f124"], 2)
            except (KeyError, TypeError, ValueError, OverflowError):
                continue
    return found


def xml(raw):
    if b"<!" in raw.upper():
        # Allow ordinary XML comments but reject DTDs and entity declarations.
        if b"<!" in re.sub(br"<!--.*?-->", b"", raw, flags=re.S).upper():
            raise ValueError("Unexpected XML")
    return ET.fromstring(raw)


def daily(days, keys, feed):
    # Daily series carry a source date only. UTC midnight is a sortable key,
    # never a vendor timestamp. The addon shows the date and the source.
    output = {}
    for key in keys:
        code = INSTRUMENTS[key][0]
        history = []
        for ds, values in sorted(days.items(), reverse=True):
            try:
                stamp = int(datetime.strptime(ds, "%Y-%m-%d").replace(tzinfo=timezone.utc).timestamp())
                if stamp > time.time():
                    continue
                if feed == 5:
                    number = float(values[code])
                else:
                    first, second = float(values[code[:3]]), float(values[code[3:]])
                    number = second/first if feed == 3 else first/second
                if math.isfinite(number) and 0 < number < 1e7:
                    history.append((stamp, number))
                if len(history) == 2:
                    break
            except (ArithmeticError, KeyError, ValueError, TypeError):
                continue
        if len(history) != 2 or history[0][0] - history[1][0] > 7*86400:
            continue
        (stamp, value), (_, prev) = history
        delta = (value-prev)*100 if feed == 5 else (value/prev-1)*100
        try:
            output[key] = row(key, value, delta, stamp, feed)
        except ValueError:
            pass
    return output


def ecb(keys):
    tree = xml(read("https://www.ecb.europa.eu/stats/eurofxref/eurofxref-hist-90d.xml"))
    days = {}
    for node in tree.iter():
        if "time" in node.attrib:
            rates = {r.get("currency"): r.get("rate") for r in node}
            days[node.get("time")] = {**rates, "EUR": 1}
    return daily(days, FX.intersection(keys), 3)


def canada(keys):
    url = ("https://www.bankofcanada.ca/valet/observations/"
           "FXUSDCAD,FXEURCAD,FXCNYCAD,FXHKDCAD,FXJPYCAD,FXGBPCAD,FXAUDCAD,FXCHFCAD/json?recent=2")
    days = {}
    for item in json.loads(read(url))["observations"]:
        values = {n[2:5]: v.get("v") for n, v in item.items()
                  if re.fullmatch("FX[A-Z]{3}CAD", n) and isinstance(v, dict)}
        days[item["d"]] = {**values, "CAD": 1}
    return daily(days, FX.intersection(keys), 4)


def treasury(keys):
    days = {}
    today = datetime.now(NY).date()
    for month in (today, today.replace(day=1)-timedelta(days=1)):
        url = ("https://home.treasury.gov/resource-center/data-chart-center/interest-rates/pages/xml"
               "?data=daily_treasury_yield_curve&field_tdr_date_value_month=" + month.strftime("%Y%m"))
        for entry in xml(read(url)).findall(".//{*}properties"):
            day = entry.findtext("{*}NEW_DATE", "")[:10]
            values = {}
            for field in entry:
                m = re.fullmatch(r"BC_(\d+)(MONTH|YEAR)", field.tag.split("}")[-1])
                if m:
                    values["US" + m[1] + m[2][0]] = field.text
            if day:
                days[day] = values
        if len(days) >= 2:
            break
    return daily(days, RATES.intersection(keys), 5)


PROVIDERS = {1: tencent, 2: eastmoney, 3: ecb, 4: canada, 5: treasury}

