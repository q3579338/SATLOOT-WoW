"""Public symbol validation for the SATLOOT desktop companion."""
import re
from pathlib import Path


def directory():
    rows = {}
    for line in Path(__file__).with_name("world_catalog.tsv").read_text(encoding="utf-8").splitlines():
        code, name, unit, rule, aliases, provider = line.split("\t")
        key = "us" + code.lower().replace(".", "")
        if (key in rows or not re.fullmatch(r"[A-Z][A-Z0-9.]{0,9}", code)
                or not re.fullmatch(r"[a-zA-Z0-9_.]+", provider)
                or rule not in {"word", "solo", "prefix"} or not name or "]=]" in line or "|" in line):
            raise ValueError("Invalid international instrument: " + code)
        rows[key] = (code, name, unit, rule, aliases, provider)
    return rows


INSTRUMENTS = directory()
SOURCES = {row[-1]: key for key, row in INSTRUMENTS.items()}
if len(SOURCES) != len(INSTRUMENTS):
    raise ValueError("Duplicate international feed")


def lua_directory():
    lines = ["WoWStockWorld = [=["]
    for key, row in INSTRUMENTS.items():
        lines.append("\t".join((key,) + row[:-1]))
    return "\n".join(lines + ["]=]", ""])
