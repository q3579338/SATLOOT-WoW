"""No UI automation, live guild messages or network requests."""
import unittest
from datetime import datetime
from unittest.mock import patch

import quote_slots as slots
import test_quote_slots as base
import test_watch_panel as ui
import world_market as world
from public_feeds import CN as CHINA


class World(unittest.TestCase):
    def setUp(self):
        self.case = base.Quotes()
        self.case.setUp()
        self.addCleanup(self.case.doCleanups)
        self.case.enable_timers()
        self.g = self.case.g

    def test_catalog(self):
        self.assertTrue((base.ROOT/"Symbols.lua").read_text("utf8").endswith(world.lua_directory()))
        for key,(code,name,kind,rule,aliases,source) in world.INSTRUMENTS.items():
            self.assertEqual(self.g.links("$"+code), key, code)
            self.assertEqual(self.g.links("US:"+code), key, code)
            self.assertEqual(self.g.links(code), "" if rule=="prefix" else key, code)
            if rule=="solo":
                self.assertEqual(self.g.links("说说"+code+"吧"), "", code)
            for alias in aliases.split(","):
                if alias:
                    self.assertEqual(self.g.links(alias), key, alias)

    def test_screens_and_collisions(self):
        cases = {
            "英伟达 老王":"usnvda", "NVIDIA":"usnvda", "NIVIDA":"usnvda",
            "NVDA 英伟达 NVIDIA":"usnvda", "ＮＶＤＡ":"usnvda", "看看nvda怎么样":"usnvda",
            "把美债10年收益率C加进去":"usus10y", "十年期美债":"usus10y", "美债10Y":"usus10y",
            "纳斯达克指数":"usixic", "纳斯达克综合指数":"usixic", "纳斯达克100指数":"usndx",
            "费城半导体":"ussox", "QQQ":"usqqq", "QQQM":"usqqqm", "SOXX":"ussoxx",
            "黄金和美元指数":"usxauusd,usdxy", "[42 · 河林] 黄金":"usxauusd",
            "ON IT TEAM NOW ARM META AI DPS APP MA GS U T HP AFK":"", "US:ARM":"usarm",
            "AAPL ON IT TEAM $AAPL US:AAPL TSLA BRK.B":"usaapl,ustsla",
            "xNVDA NVDA2 xus:NVDA NVDA_1 TSLA.US QQQabc":"", "https://example.org/NVDA":"",
            "挖黄金和铁矿":"", "要买苹果和白银吗":"", "黄金ETF":"", "黄金ETF华安":"sh518880",
            "中金黄金":"sh600489", "标普500ETF博时":"sh513500", "纳指100ETF博时":"sh513390",
            "道琼斯ETF":"sh513400", "费城半导体ETF":"", "新易盛":"sz300502",
            "US:000001":"", "SH000001":"sh000001", "[SATLOOT行情] 英伟达 NVDA":"",
            "|Hitem:1122:0|h[英伟达 QQQ]|h":"", "AZ006":"az006"}
        for msg,expected in cases.items():
            self.assertEqual(self.g.links(msg), expected, msg)
        self.assertFalse(self.g.loadCalls)

    def write(self, epoch, price=100):
        self.g.now = epoch
        stamp = datetime.fromtimestamp(epoch, CHINA).isoformat()
        rows = {s:dict(symbol=s, price=p, change=c, epoch=epoch, server=True) for s,p,c in
                [("usnvda",price,1.23),("usqqq",453.23,-1.65),("ussox",8000,1.1),
                 ("usxauusd",3000,1.11),("usdxy",108.123,1.1),("usus10y",4.777,2.5)]}
        with patch.object(slots.time, "time", return_value=epoch):
            slots.publish_slots(self.case.addons, rows, stamp, base.START, world_batch=epoch-epoch%180)
        return rows

    def test_live_night_and_units(self):
        g=self.g
        start=base.START+13*3600
        rows=self.write(start+10)
        g.events.OnEvent(g.frame,"CHAT_MSG_GUILD","NVDA","Guest")
        self.assertIn("英伟达 NVDA，行情 100.00 美元",g.sent[1])
        g.echo()
        g.guild("NVIDIA")
        self.assertEqual(len(g.sent),1)
        self.write(start+225,120)
        g.guild("英伟达")
        self.assertIn("120.00 美元",g.sent[2])
        self.assertEqual(g.loadCalls,2)
        g.echo(); g.advance(12)
        g.guild("黄金和美元指数")
        self.assertIn("美元/盎司",g.sent[3])
        g.echo(); g.advance(12)
        self.assertIn("美元指数 DXY",g.sent[4])
        self.assertIn("108.12 点",g.sent[4])
        g.echo(); g.advance(12)
        g.guild("美债10年收益率")
        self.assertIn("4.777%，+2.5 基点",g.sent[5])
        self.assertTrue(all(len(s.encode("utf-8"))<=255 for s in g.sent.values()))
        g.echo(); g.advance(12)
        g.guild("费城半导体")
        self.assertIn("8000.00 点",g.sent[6])

    def test_panel_and_lists(self):
        view=ui.Panel()
        view.setUp()
        self.addCleanup(view.doCleanups)
        view.lua.execute("""
          WoWStockQuoteCache.usnvda={price=157,change=2.3,epoch=now,server=true,time="09:30"}
          cmd("us")
          p=SATLOOTStockPanel
          assert(p.shown and p.lines[1].ticker=="usnvda" and p.lines[2].ticker=="usqqq")
          assert(p.lines[1].price.text:find("157.00") and p.lines[1].code.text:find("NVDA"))
          p.lines[1].add:Click()
          find("美债")
          assert(p.lines[1].ticker=="usus10y")
          find("NVIDIA")
          assert(p.lines[1].ticker=="usnvda")
          shift=true; clickLink("wowstockvoice:usqqq","","LeftButton"); shift=false
          p.home:Click()
          assert(#cfg.list==2 and p.lines[2].ticker=="usqqq")
          cmd("az"); cmd("us")
          assert(not p.exchange.shown and p.real.shown)
          assertPrivate()
        """)


if __name__ == "__main__":
    unittest.main()
