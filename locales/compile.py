"""Regenerate the readable locale table inside the already registered add-on Lua.
Windows NLS supplies the character map. The packaged game code uses no OS APIs.
"""
from pathlib import Path
import ctypes
import json
import re

HERE = Path(__file__).resolve().parent
MAIN = HERE.parent / "WoWStockVoice" / "WoWStockVoice.lua"
START = "-- BEGIN generated SATLOOT locales"
END = "-- END generated SATLOOT locales"


def convert(text, flag=0x4000000):
    buf = ctypes.create_unicode_buffer(len(text) * 3 + 1)
    if not ctypes.windll.kernel32.LCMapStringEx("zh-CN", flag, text, len(text), buf, len(buf), None, None, 0):
        raise OSError("Chinese character conversion failed")
    return buf.value


def trad(text):
    overrides = {"奥格瑞玛重工":"奧格瑪重工", "铁炉堡矿业":"鐵爐堡礦業", "达纳苏斯林业":"達納蘇斯林業",
                 "幽暗城药业":"幽暗城藥業", "热砂财团":"熱砂企業", "雷霆崖牧业":"雷霆崖牧業",
                 "暴风城商会":"暴風城商會", "肯瑞托":"祈倫托", "银色黎明":"銀色黎明"}
    s = overrides.get(text, convert(text))
    for a, b in (("這里","這裡"),("默認","預設"),("服務器","伺服器"),("插件","插件"),
                 ("行情數據","行情資料"),("數據","資料"),("模塊","模組"),("菜單","選單"),
                 ("設置","設定"),("發送","傳送"),("緩存","快取"),("鏈接","連結"),("點擊","點選"),
                 ("屏幕","螢幕"),("信息","資訊"),("鼠標","滑鼠"),("客戶端","用戶端"),
                 ("加載","載入"),("恢復","恢復"),("重置","重設"),("後臺","背景"),("服務端","伺服器"),
                 ("回覆","回覆"),("回復","回覆"),("開啟","開啟"),("關閉","關閉"),("發佈","發布")):
        s = s.replace(a,b)
    return s


def lit(s):
    return json.dumps(s, ensure_ascii=False)


def build():
    rows = (HERE / "translations.txt").read_text("utf8").splitlines()
    lines = [START, "-- zhTW, enUS, deDE, frFR, esES, ptBR, itIT, ruRU, koKR", "I.words = {"]
    seen = set()
    for line in rows:
        key, *cols = line.split("\t")
        assert len(cols)==8 and key not in seen and all(cols), (key, len(cols))
        seen.add(key)
        fields = lambda s: re.findall(r'%[-+0-9.]*[sdf%]', s)
        assert all(fields(c) == fields(key) for c in cols), key
        lines.append("  ["+lit(key)+"]={"+",".join(map(lit,[trad(key), *cols]))+"},")
    lines.append("}")
    raw = MAIN.with_name('Symbols.lua').read_text("utf8")
    chars = ''.join(sorted(set(re.findall('[\u4e00-\u9fff]',raw+''.join(seen)))))
    pairs = [(a,b) for a,b in zip(chars,convert(chars)) if a!=b]
    lines.append('I.mapChars('+lit(''.join(a for a,b in pairs))+','+lit(''.join(b for a,b in pairs))+')')
    lines.append(END)
    s = MAIN.read_text("utf8")
    i = s.index(START)
    j = s.index(END,i) + len(END)
    MAIN.write_text(s[:i]+'\n'.join(lines)+s[j:],encoding='utf8',newline='\n')
    print(f"{len(rows)} phrases, {len(pairs)} CJK conversions")


if __name__ == '__main__':
    build()
