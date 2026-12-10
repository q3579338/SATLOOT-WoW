"""Headless Lua 5.1 checks. The mock reads each module only once, on first load."""
import datetime as dt
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

from lupa.lua51 import LuaRuntime

import quote_slots as slots
from collections import defaultdict
import re

CHINA = dt.timezone(dt.timedelta(hours=8))


def domestic():
    groups = defaultdict(list)
    for line in (ROOT / "Symbols.lua").read_text("utf8").splitlines():
        fields = line.split("\t")
        if re.fullmatch(r"(?:sh|sz|bj)\d{6}", fields[0]):
            groups[fields[0][2:]].append((fields[0], fields[2] if len(fields) > 2 else "stock"))
    return groups


ROOT = Path(__file__).parent / "WoWStockVoice"
START = int(dt.datetime(2026, 12, 8, 9, 30, tzinfo=CHINA).timestamp())


class Quotes(unittest.TestCase):
    def setUp(self):
        temp = tempfile.TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        self.addons = Path(temp.name)
        (self.addons / "WoWStockVoice").mkdir()
        slots.install_slots(self.addons)
        self.lua = LuaRuntime()
        self.g = self.lua.globals()
        self.g.now = START
        if hasattr(self, "client_locale"):
            self.g.GetLocale = lambda: self.client_locale
        self.g.readSlot = lambda name: (self.addons / name / "Market.lua").read_text(encoding="ascii")
        self.lua.execute("""
          ns, loaded, events, sent, notices, SlashCmdList = {}, {}, {}, {}, {}, {}
          WoWStockVoiceSettings = { sender="Player-1" }
          date, GetServerTime = os.date, function() return now end
          InCombatLockdown = function() return combat end
          UnitGUID = function() return 'Player-1' end
          UnitName = function() return 'Test' end
          registered, filters = {}, {}
          CreateFrame = function() return {RegisterEvent=function(_, event) registered[event]=true end,
              UnregisterEvent=function(_, event) registered[event]=nil end,
              SetScript=function(self, k, f) events[k]=f; frame=self end} end
          ChatFrame_AddMessageEventFilter = function(event, fn)
            filters[event] = fn
            if event == 'CHAT_MSG_GUILD' then annotate = fn end
          end
          hooksecurefunc = function(_, fn) clickLink=fn end
          function links(msg)
            local _, text = annotate(nil,'CHAT_MSG_GUILD',msg)
            local out = {}
            for sym in (text or ''):gmatch('|Hwowstockvoice:(%w+)|h') do out[#out+1] = sym end
            return table.concat(out,',')
          end
          DEFAULT_CHAT_FRAME = { AddMessage=function(_, msg) table.insert(notices, msg) end }
          C_ChatInfo = { SendChatMessage=function(msg, ch, lang, target)
             assert(ch=='WHISPER' and not lang and target)
             lastTarget=target; table.insert(sent,msg)
          end }
          C_AddOns = { IsAddOnLoaded=function(name) return loaded[name] end,
            LoadAddOn=function(name)
              loadCalls = (loadCalls or 0) + 1
              if combat and combatBlock == 'throw' then error("restricted") end
              if combat and combatBlock == 'deny' then return false, 'BLOCKED' end
              if fail then return false, 'DISABLED' end
              assert(not loaded[name]); loaded[name] = true
              assert(loadstring(readSlot(name)))(name, {})
              return true
            end }
          function guild(msg) events.OnEvent(frame, 'CHAT_MSG_GUILD', msg, 'Guest') end
        """)
        for name in ("Symbols.lua", "QuoteCache.lua", "QuoteSlots.lua", "WoWStockVoice.lua"):
            self.lua.execute((ROOT / name).read_text(encoding="utf-8"), "WoWStockVoice", self.g.ns)
        if getattr(self, "initial_settings", None):
            self.g.WoWStockVoiceSettings = self.lua.table_from(self.initial_settings, recursive=True)
        self.g.events.OnEvent(self.g.frame, "ADDON_LOADED", "WoWStockVoice")

    def publish(self, price, offset=0, age=0):
        self.g.now = START + offset
        stamp = dt.datetime.fromtimestamp(self.g.now, CHINA).isoformat()
        q = {"symbol": "sz002603", "price": price, "change": -1.25,
             "epoch": self.g.now - age, "server": True}
        with patch.object(slots.time, "time", return_value=self.g.now):
            self.assertEqual(slots.publish_slots(self.addons, {"sz002603": q}, stamp), slots.COUNT)

    def latest(self):
        return self.g.ns.latestQuote("sz002603", self.g.now)

    def enable_timers(self):
        self.lua.execute("""
          timers, guildName = {}, "Guild A"
          GetGuildInfo = function() return guildName end
          IsInGuild = function() return guildName ~= nil end
          C_Timer = {After=function(seconds, cb)
              table.insert(timers, {at=now + seconds, cb=cb})
          end}
          function advance(seconds)
            local untilTime = now + seconds
            while true do
              local n
              for i, task in ipairs(timers) do
                if task.at <= untilTime and (not n or task.at < timers[n].at) then n=i end
              end
              if not n then break end
              local task = table.remove(timers,n)
              now = task.at
              task.cb()
            end
            now = untilTime
          end
          function echo()
            events.OnEvent(frame, 'CHAT_MSG_WHISPER_INFORM', '[41 · 河林]' .. sent[#sent], lastTarget)
          end
          for _, ticker in ipairs({'sh601888','sh601919','sh600127','sz002603','sz300094'}) do
            WoWStockQuoteCache[ticker] = {price=10, change=1, epoch=now, time='09:30:00', server=true}
          end
        """)

    def test_local_startup_notice_only_once(self):
        self.enable_timers()
        g = self.g
        g.events.OnEvent(g.frame, "PLAYER_ENTERING_WORLD", True)
        g.events.OnEvent(g.frame, "PLAYER_ENTERING_WORLD", False)
        g.advance(2)
        self.assertEqual(len(g.notices), 4)
        notice = "\n".join(g.notices.values())
        version = (ROOT / "WoWStockVoice.toc").read_text(encoding="utf-8").split("## Version: ")[1].splitlines()[0]
        self.assertIn("SATLOOT 行情 v" + version, notice)
        self.assertIn("公会自动回复已开启", notice)
        self.assertIn("名录 " + str(sum(map(len, domestic().values()))), notice)
        for label in ["ETF", "LOF", "A股", "REITs", "可转债", "逆回购", "指数", "其他基金", "启动时本地报价 0 条"]:
            self.assertIn(label, notice)
        self.assertIn("ReadyCheck-NotReady", notice)
        g.WoWStockVoiceSettings.sender = "Player-2"
        g.SlashCmdList.WOWSTOCKVOICE("version")
        self.assertIn("公会自动回复未开启", g.notices[5])
        g.SlashCmdList.WOWSTOCKVOICE("status")
        self.assertIn(version, g.notices[9])
        self.assertEqual(len(g.sent), 0)
        self.assertIsNone(g.loadCalls)

    def test_domestic_chat_and_aliases(self):
        cases = {
            "000001": "sz000001", "SH000001": "sh000001", "Sz000001": "sz000001",
            "000001.SH": "sh000001", "000001.SZ": "sz000001", "平安银行": "sz000001",
            "上证指数": "sh000001", "沪指": "sh000001", "上证综指": "sh000001",
            "今天沪深300怎么样": "sh000300", "沪深300ETF": "", "沪深300etf华泰柏瑞": "sh510300",
            "沪深300ETF嘉实": "sz159919", "创业板ETF易方达": "sz159915",
            "帮我查下科创50ETF": "", "上证指数ETF易方达": "sh530060",
            "看看黄金ETF": "", "上证50ETF华夏": "sh510050", "上证50": "sh000016",
            "万科Ａ": "sz000002", "北证50": "bj899050", "BJ920000": "bj920000",
            "科创信息": "sz300730", "中证500": "sh000905", "中证A500": "sh000510",
            "查下161725": "sz161725", "508000": "sh508000", "兴业转债": "sh113052",
            "GC001": "sh204001", "131810": "sz131810", "６００１２７": "sh600127",
            "sh000001 000001 上证指数": "sh000001,sz000001",
            "ON IT TEAM ARM AI DPS": "", "600127.US": "",
            "US:000001": "", "X000001 000001C 1000001 0000013": "", "$000001": "",
            "BJ000001": "", "SZ510300": "", "SH000001.SZ": "", "000001.USA": "",
            "|Hitem:510300:0|h[510300]|h": "", "[SATLOOT行情] 上证指数 SH000001": "",
            "今晚打有色金属吗": "", "机器人": "sz300024",
            "长虹的空间还有": "", "常山 就在震荡 不敢大涨": "",
            "四川长虹的空间还有": "sh600839", "常山北明 就在震荡": "sz000158",
        }
        for text, expected in cases.items():
            with self.subTest(text=text):
                self.assertEqual(self.g.links(text), expected)

    def test_all_symbols_and_bare_codes(self):
        groups = domestic()
        self.assertGreater(sum(map(len, groups.values())), 8000)
        for code, instruments in groups.items():
            shares = [s for s, kind in instruments if kind == "stock"]
            expected = shares[0] if len(shares) == 1 else instruments[0][0] if len(instruments) == 1 else ""
            self.assertEqual(self.g.links(code), expected, code)
            for symbol, _ in instruments:
                self.assertEqual(self.g.links(symbol), symbol)

    def test_market_keys_units_and_cooldowns(self):
        self.enable_timers()
        g = self.g
        for symbol, price, want in [
            ("sz000001", 10.12, "平安银行 000001，行情 10.12 元"),
            ("sh000001", 3701.35, "上证指数 SH000001，行情 3701.35 点"),
            ("sh510300", 4.089, "沪深300ETF华泰柏瑞 510300，行情 4.089 元"),
            ("sz159915", 2.35, "创业板ETF易方达 159915，行情 2.350 元"),
            ("sz161725", 0.661, "白酒基金LOF 161725，行情 0.661 元"),
            ("sh508000", 3.188, "508000，行情 3.188 元"),
            ("sh113052", 113.16, "113052，行情 113.160 元"),
            ("sh204001", 1.11, "204001，行情 年化 1.110%"),
        ]:
            q = dict(symbol=symbol, price=price, change=1, epoch=g.now, time="2026-12-08 09:30:00", server=True)
            g.WoWStockQuoteCache[symbol] = self.lua.table_from(q)
            g.guild("000001" if symbol == "sz000001" else symbol.upper())
            self.assertIn(want, g.sent[len(g.sent)])
            g.echo()
            g.advance(12)
        g.guild("沪深300ETF")
        self.assertEqual(len(g.sent), 8)
        g.SlashCmdList.WOWSTOCKVOICE("沪深300ETF")
        self.assertIn("多个同名", g.notices[len(g.notices)])
        self.lua.execute("""
          ChatFrame_OpenChat=function(text) draft=text end
          GameTooltip={SetOwner=function() end, SetText=function(_,t) title=t end,
            AddLine=function(_,line) if not value then value=line end end, Show=function() end}
        """)
        g.SlashCmdList.WOWSTOCKVOICE("reply 上证指数")
        self.assertTrue(g.draft.startswith("/w Guest "))
        self.assertIn("上证指数 SH000001", g.draft)
        g.clickLink("wowstockvoice:sh000001")
        self.assertIn("SH000001", g.title)
        self.assertIn("3701.35 点", g.value)
        g.clickLink("wowstockvoice:000001")
        self.assertIn("平安银行", g.title)

    def test_guild_queue_and_prefix(self):
        self.enable_timers()
        g = self.g
        g.guild("601919 测试")
        g.echo()
        g.advance(2)
        g.guild("中国中免")
        g.guild("601888")
        g.advance(9)
        self.assertEqual(len(g.sent), 1)
        g.WoWStockQuoteCache.sh601888.price = 51.23
        g.advance(1)
        self.assertEqual(len(g.sent), 2)
        self.assertIn("中国中免 601888", g.sent[2])
        self.assertIn("51.23 元", g.sent[2])
        g.echo()
        g.advance(15)
        g.guild("中国中免")
        g.SlashCmdList.WOWSTOCKVOICE("status")
        self.assertTrue(any("同股冷却" in s for s in g.notices.values()))
        g.advance(45)
        g.guild("[41 · 河林]" + g.sent[2])
        self.assertEqual(len(g.sent), 2)
        g.guild("601888")
        self.assertEqual(len(g.sent), 3)

    def test_queue_bounds_and_cancel(self):
        self.enable_timers()
        g = self.g
        g.guild("601919")
        g.echo()
        for code in ("601888", "600127", "002603", "300094"):
            g.guild(code)
        g.SlashCmdList.WOWSTOCKVOICE("status")
        self.assertTrue(any("队列已满" in s for s in g.notices.values()))
        for code in ("601888", "600127", "002603"):
            g.advance(12)
            self.assertIn(code, g.sent[len(g.sent)])
            g.echo()
        self.assertEqual(len(g.sent), 4)
        g.guild("300094")
        g.SlashCmdList.WOWSTOCKVOICE("auto off")
        g.SlashCmdList.WOWSTOCKVOICE("auto on")
        g.advance(26)
        self.assertEqual(len(g.sent), 4)
        g.guild("300094")
        g.echo()
        g.guild("601919")
        self.assertIn("已排队", g.notices[len(g.notices)])
        g.guildName = "Guild B"
        g.advance(20)
        self.assertEqual(len(g.sent), 5)

    def test_no_echo_cancels_queue(self):
        self.enable_timers()
        g = self.g
        g.guild("601919")
        g.guild("601888")
        g.advance(30)
        self.assertEqual(len(g.sent), 1)
        self.assertTrue(any("没有收到私聊回显" in s for s in g.notices.values()))

    def test_delayed_send_blocked(self):
        self.enable_timers()
        g = self.g
        g.guild("601919")
        g.echo()
        g.guild("601888")
        g.guild("600127")
        self.lua.execute('C_ChatInfo.SendChatMessage=function() return false end')
        g.advance(40)
        self.assertEqual(len(g.sent), 1)
        self.assertTrue(any("未接受私聊" in s for s in g.notices.values()))
        self.lua.execute('ChatFrame_OpenChat=function(text) draft=text end')
        g.SlashCmdList.WOWSTOCKVOICE('reply')
        self.assertIn("601888", g.draft)

    def test_local_query_without_tooltip(self):
        # No GameTooltip in this client. The query must write to the user's
        # selected tab only, even when the same character handles guild chat.
        self.lua.execute("""
          selected = {}
          SELECTED_CHAT_FRAME = {AddMessage=function(_, msg) table.insert(selected, msg) end}
        """)
        stamp = dt.datetime.fromtimestamp(START, CHINA).isoformat()
        quote = dict(symbol="sh600127", price=9.05, change=5.36, epoch=START, server=True)
        with patch.object(slots.time, "time", return_value=START):
            slots.publish_slots(self.addons, {"sh600127": quote}, stamp)
        cmd = self.g.SlashCmdList.WOWSTOCKVOICE
        cmd("  600127  ")
        self.assertIn("金健米业 600127", self.g.selected[1])
        self.assertIn("9.05 元，+5.36%", self.g.selected[1])
        self.assertIn("09:30:00", self.g.selected[1])
        self.assertEqual(self.g.selected[1].count("[SATLOOT行情]"), 1)
        self.assertIn("1/96", self.g.selected[2])
        cmd("600127")
        self.assertIn("1/96", self.g.selected[4])
        cmd("002603")
        self.assertIn("暂无报价", self.g.selected[5])
        cmd("60012")
        self.assertIn("未识别股票代码", self.g.selected[7])
        self.lua.execute('ns.latestQuote=function() error("test") end')
        cmd("600127")
        self.assertIn("出错", self.g.selected[8])
        self.assertEqual(len(self.g.notices), 0)
        self.assertEqual(len(self.g.sent), 0)

    def test_live_replace_and_chat(self):
        self.publish(10)
        self.g.guild("002603")
        self.assertIn("10.00 元", self.g.sent[1])
        self.assertIn("09:30:00", self.g.sent[1])
        self.assertIn("-1.25%", self.g.sent[1])
        self.g.guild(self.g.sent[1])
        self.publish(11, 60)
        self.assertEqual(self.latest().price, 10)
        self.assertEqual(len(self.g.sent), 1)
        self.g.now = START + 185
        self.g.guild("以岭药业")
        self.assertIn("11.00 元", self.g.sent[2])
        self.assertIn("09:31:00", self.g.sent[2])
        self.assertTrue(self.g.WoWStockVoiceSettings.slotCheck.verified)
        self.publish(12, 370)
        self.assertEqual(self.latest().price, 12)
        self.publish(9, 560, 400)
        self.assertEqual(self.latest().price, 12)
        self.assertIn("4/96", self.g.ns.quoteStatus())
        self.assertIsNone(self.g.WoWStockVoiceSlotData)

    def test_off_hours_and_combat(self):
        self.publish(10)
        self.g.combat = True
        self.assertEqual(self.latest().price, 10)
        self.assertIn("战斗中读取成功", self.g.ns.quoteStatus())
        self.g.combat = False
        self.g.events.OnEvent(self.g.frame, 'PLAYER_REGEN_ENABLED')
        self.assertEqual(self.g.loadCalls, 1)
        self.assertEqual(self.latest().price, 10)
        self.publish(11, 9000)
        self.assertEqual(self.latest().price, 11)
        self.publish(12, 9600)
        self.assertEqual(self.latest().price, 12)
        self.publish(13, 12600)
        self.assertEqual(self.latest().price, 13)
        self.assertIn("4/96", self.g.ns.quoteStatus())

    def test_xichang_combat_refresh(self):
        g = self.g
        def quote(at, price, pct, as_of):
            g.now = int(dt.datetime(2026, 12, 8, 13, *at, tzinfo=CHINA).timestamp())
            epoch = int(dt.datetime(2026, 12, 8, 13, *as_of, tzinfo=CHINA).timestamp())
            row = dict(symbol="sh600505", price=price, change=pct, epoch=epoch, server=True)
            with patch.object(slots.time, "time", return_value=g.now):
                slots.publish_slots(self.addons, {"sh600505":row}, dt.datetime.fromtimestamp(g.now,CHINA).isoformat())
        quote((2, 0), 11.06, 10.05, (0, 6))
        g.guild("西昌电力")
        self.assertIn("13:00:06", g.sent[1])
        g.combat = True
        quote((10, 35), 10.64, 5.87, (9, 48))
        g.guild("西昌电力居然开板了")
        self.assertIn("13:09:48", g.sent[2])
        self.assertIn("10.64 元", g.sent[2])
        self.assertNotIn("11.06", g.sent[2])
        self.assertIn("战斗中读取成功", g.ns.quoteStatus())
        self.assertEqual(g.loadCalls, 2)
        g.combat = False
        g.events.OnEvent(g.frame, "PLAYER_REGEN_ENABLED")
        self.assertEqual(g.loadCalls, 2)
        self.assertEqual(len(g.sent), 2)

    def test_crossing_batch_while_playing(self):
        g = self.g
        def at(hms):
            return int(dt.datetime.fromisoformat("2026-12-08T" + hms + "+08:00").timestamp())
        def write(batch, complete, written, quoted, price):
            q = {symbol: dict(symbol=symbol, price=price, epoch=at(quoted), change=0.16, server=True)
                 for symbol in ("sz300456", "sz000536")}
            with patch.object(slots.time, "time", return_value=at(written)):
                slots.publish_slots(self.addons, q, "2026-12-08T" + complete + "+08:00", batch_epoch=at(batch))

        # Reproduce the two reads in the screenshot, either side of a late
        # Windows publication. A manual UI reload is not part of this test.
        write("13:30:00", "13:32:17", "13:33:11", "13:32:09", 25.49)
        g.now = at("13:36:05")
        g.guild("000536")
        self.assertIn("缓存价", g.sent[1])
        write("13:33:00", "13:35:40", "13:36:14", "13:35:30", 25.58)
        g.now = at("13:36:24")
        g.guild("赛微电子")
        self.assertIn("25.58 元", g.sent[2])
        self.assertIn("13:35:30", g.sent[2])
        self.assertNotIn("缓存价", g.sent[2])
        self.assertEqual(g.loadCalls, 2)
        self.assertIn("批次 13:33", g.ns.quoteStatus())
        self.assertIn("本机写入 13:36:14", g.ns.readSchedule(g.now))
        write("13:36:00", "13:36:29", "13:36:36", "13:36:20", 25.61)
        g.now = at("13:36:50")
        self.assertEqual(g.ns.latestQuote("sz300456", g.now).price, 25.61)
        self.assertIn("13:39:45", g.ns.readSchedule(g.now))
        g.now = at("13:39:44")
        self.assertEqual(g.ns.latestQuote("sz300456", g.now).price, 25.61)
        self.assertEqual(g.loadCalls, 3)
        write("13:39:00", "13:39:23", "13:39:30", "13:39:15", 25.74)
        g.now = at("13:39:45")
        self.assertEqual(g.ns.latestQuote("sz300456", g.now).price, 25.74)
        self.assertEqual(g.WoWStockVoiceSettings.slotCheck.batch, at("13:39:00"))
        self.assertEqual(g.loadCalls, 4)
        for offset in range(1, 360):
            g.ns.latestQuote("sz300456", g.now + offset)
        self.assertLessEqual(g.loadCalls, 6)
        with self.assertRaises(ValueError):
            write("13:39:01", "13:39:23", "13:39:30", "13:39:15", 25)

    def test_combat_denied_retry_and_quote_age(self):
        g = self.g
        self.publish(10)
        self.assertEqual(self.latest().price, 10)
        g.combat, g.combatBlock = True, 'deny'
        self.publish(11, 594)
        g.guild("002603")
        self.assertIn("缓存价（9分54秒前）", g.sent[1])
        self.assertIn("脱战后自动补读", g.ns.readSchedule(g.now))
        self.assertIn("1/96", g.ns.quoteStatus())
        self.assertEqual(self.latest().price, 10)
        g.SlashCmdList.WOWSTOCKVOICE("refresh")
        self.assertEqual(g.loadCalls, 2)
        g.combat = False
        g.events.OnEvent(g.frame, "PLAYER_REGEN_ENABLED")
        self.assertEqual(g.loadCalls, 3)
        self.assertEqual(self.latest().price, 11)
        self.assertEqual(len(g.sent), 1)
        self.assertIn("2/96", g.ns.quoteStatus())
        self.assertNotIn("脱战后自动补读", g.ns.readSchedule(g.now))
        g.combat, g.combatBlock = True, 'throw'
        self.publish(12, 800)
        self.assertEqual(self.latest().price, 11)
        g.combat = False
        g.events.OnEvent(g.frame, "PLAYER_REGEN_ENABLED")
        self.assertEqual(self.latest().price, 12)
        self.assertIn("3/96", g.ns.quoteStatus())

    def test_lunch_delayed_snapshot_and_manual_refresh(self):
        # First query 12:27:30 and the watcher writes the new file at 12:31:02.
        self.publish(10, 10650)
        self.assertEqual(self.latest().price, 10)
        self.assertIn("12:30:30", self.g.ns.readSchedule(self.g.now))
        self.publish(11, 10862)
        self.g.guild("002603")
        self.assertIn("11.00 元", self.g.sent[1])
        self.assertIn("2/96", self.g.ns.quoteStatus())
        self.assertIn("12:51:02", self.g.ns.readSchedule(self.g.now))
        self.publish(12, 11060)
        self.assertEqual(self.latest().price, 11)
        self.g.now = START + 10862 + 1200
        self.assertEqual(self.latest().price, 12)
        self.publish(13, 12080)
        for command in ("status", "refresh", "refresh"):
            self.g.SlashCmdList.WOWSTOCKVOICE(command)
        self.assertEqual(self.latest().price, 13)
        self.assertIn("4/96", self.g.ns.quoteStatus())
        self.assertIn("刚刚检查过", self.g.notices[len(self.g.notices) - 1])
        self.assertIn("12:55:00", self.g.notices[len(self.g.notices)])
        self.assertEqual(len(self.g.sent), 1)

    def test_full_day_automatic_budget(self):
        self.publish(10, -(9 * 60 + 30) * 60)
        for minute in range(0, 24 * 60):
            self.g.now = START - (9 * 60 + 30) * 60 + minute * 60
            self.latest()
        self.assertLessEqual(self.g.WoWStockVoiceSettings.slotCheck.used, 96)
        self.assertGreaterEqual(self.g.WoWStockVoiceSettings.slotCheck.loaded, START + 365 * 60)

    def test_failures_and_exhaustion(self):
        self.publish(10)
        self.g.loaded["WoWStockVoice_Data01"] = True
        self.assertEqual(self.latest().price, 10)
        self.g.fail = True
        self.g.now += 181
        self.assertEqual(self.latest().price, 10)
        self.assertIn("DISABLED", self.g.ns.quoteStatus())
        self.g.fail = False
        self.g.readSlot = lambda name: "WoWStockVoiceSlotData={}"
        self.g.now += 181
        self.assertEqual(self.latest().price, 10)
        self.assertIn("校验失败", self.g.ns.quoteStatus())
        for i in range(100):
            self.g.now += 86400
            self.assertEqual(self.latest().price, 10)
        self.assertIn("96/96", self.g.ns.quoteStatus())
        self.assertIn("用完", self.g.ns.quoteStatus())

    def test_owned_paths_and_data(self):
        self.publish(10)
        paths = list(slots.slot_paths(self.addons))
        self.assertEqual(len(paths), 96)
        self.assertEqual(len(set(data.read_bytes() for _, _, data in paths)), 1)
        paths[3][1].write_bytes(b"other addon")
        with self.assertRaises(ValueError):
            self.publish(20, 300)
        self.assertEqual(self.latest().price, 10)
        with self.assertRaises(ValueError):
            self.publish(float("nan"), 320)
        with self.assertRaises(ValueError):
            self.publish(12, 330, -999)


if __name__ == "__main__":
    unittest.main()
