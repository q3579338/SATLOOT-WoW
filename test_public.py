"""Headless, isolated regression tests. No requests or real game files."""
import datetime as dt
import json
from pathlib import Path
import tempfile
import time
import unittest
from unittest.mock import patch
import zipfile

import package_addon
import public_feeds as feeds
import public_sync as sync
import quote_slots
import satloot_free
import test_quote_slots as game


class Feeds(unittest.TestCase):
    def test_daily_reference_units_and_previous_business_day(self):
        now = dt.datetime.now(dt.timezone.utc).date()
        d1, d0 = now.isoformat(), (now-dt.timedelta(days=3)).isoformat()
        quotes = feeds.daily({d1:{"US10Y":4.53}, d0:{"US10Y":4.50}}, ["usus10y"],5)
        self.assertAlmostEqual(quotes["usus10y"]["change"],3)
        ecb = f'<Root><Cube time="{d1}"><Cube currency="USD" rate="1.1"/><Cube currency="JPY" rate="165"/></Cube><Cube time="{d0}"><Cube currency="USD" rate="1.0"/><Cube currency="JPY" rate="140"/></Cube></Root>'
        with patch.object(feeds,"read",return_value=ecb.encode()):
            self.assertAlmostEqual(feeds.ecb(feeds.FX)["ususdjpy"]["price"],150)
            self.assertAlmostEqual(feeds.ecb(feeds.FX)["useurusd"]["change"],10)
        boc = {"observations":[{"d":d1,"FXUSDCAD":{"v":"1.40"},"FXJPYCAD":{"v":"0.01"}},
                               {"d":d0,"FXUSDCAD":{"v":"1.35"},"FXJPYCAD":{"v":"0.01"}}]}
        with patch.object(feeds,"read",return_value=json.dumps(boc)):
            self.assertAlmostEqual(feeds.canada(feeds.FX)["ususdjpy"]["price"],140)
        with self.assertRaises(ValueError):
            feeds.xml(b"<!DOCTYPE boom><root/>")
        self.assertFalse(feeds.daily({d1:{"US10Y":4}},["usus10y"],5))

    def test_validation(self):
        for bad in [float("nan"),float("inf"),0,-1,True]:
            with self.assertRaises(ValueError):
                feeds.row("sh601919",bad,1,int(time.time()),1)
        for stamp in (time.time(),int(time.time())+100,0):
            with self.assertRaises(ValueError):
                feeds.row("sh601919",1,0,stamp,1)
        with patch.object(feeds,"read") as read:
            self.assertFalse(feeds.tencent(["evil?token=foo","az001","us00"]))
            self.assertFalse(feeds.eastmoney(["evil?token=foo","az001","us00"]))
            read.assert_not_called()

    def test_source_parsers_identity_and_timezones(self):
        now = int(time.time())-15
        item = dict(f2=50,f3=1.2,f12="NVDA",f13=105,f124=now)
        raw = json.dumps({"rc":0,"data":{"diff":[item,dict(item,f12="QQQ"),dict(item,f2="-")]}})
        with patch.object(feeds,"read",return_value=raw):
            out = feeds.eastmoney(["usnvda"])
            self.assertEqual(list(out),["usnvda"])
            self.assertEqual(out["usnvda"]["sourceId"],2)
        fields = [""]*36
        fields[2],fields[3],fields[30],fields[32],fields[35] = "NVDA.OQ","129",dt.datetime.fromtimestamp(now, feeds.NY).strftime("%Y-%m-%d %H:%M:%S"),"1","USD"
        raw = ('v_usNVDA="'+"~".join(fields)+'";\n').encode()
        with patch.object(feeds,"read",return_value=raw):
            self.assertEqual(feeds.tencent(["usnvda"])["usnvda"]["epoch"],now)
        with patch.object(feeds,"read",return_value=raw.replace(b"NVDA.OQ",b"AAPL.OQ")):
            self.assertFalse(feeds.tencent(["usnvda"]))

    def test_ten_languages(self):
        self.assertEqual(len(satloot_free.CODES),10)
        for w in satloot_free.WORDS.values():
            self.assertEqual(len(w.split("|")),10)
            self.assertTrue(all(w.split("|")))


class Client(unittest.TestCase):
    def setUp(self):
        tmp=tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.addons=Path(tmp.name)/"Interface"/"AddOns"
        with zipfile.ZipFile(package_addon.build(Path(tmp.name))) as z:
            z.extractall(self.addons)
        self.main=self.addons/"WoWStockVoice"
        self.cache=self.main/"QuoteCache.lua"
        self.clock=int(time.time())-30

    def test_fallback_preservation_and_cancellation(self):
        s=sync.Session(self.main,"601919 NVDA US10Y")
        def fake1(keys):
            raise OSError("offline")
        def fake2(keys):
            return {k:feeds.row(k,106.23,2,self.clock,2) for k in keys}
        with patch.dict(feeds.PROVIDERS,{1:fake1,2:fake2,5:fake1}):
            result=s.sync()
            self.assertEqual(result["sources"],{"Eastmoney":2})
            self.assertEqual(result["requested"],3)
            self.assertEqual(sync.load(self.cache,s.keys)["usnvda"]["sourceId"],2)
            before=self.cache.read_bytes()
            slots=[p.read_bytes() for _,_,p in quote_slots.slot_paths(self.addons)]
            self.assertTrue(all(b",2\n" in data and data==slots[0] for data in slots))
            self.clock-=100
            with self.assertRaisesRegex(sync.SyncError,"older"):
                sync.Session(self.addons,"601919").sync()
            with patch.dict(feeds.PROVIDERS,{2:fake1}),self.assertRaisesRegex(sync.SyncError,"network"):
                sync.Session(self.addons,"NVDA").sync()
            self.assertEqual(before,self.cache.read_bytes())
            s.stop.set()
            self.assertIsNone(s.sync())

    def test_fresh_fallback_and_daily_rates_via_lua(self):
        s=sync.Session(self.addons,"US10Y EURUSD")
        def source(keys):
            return {k:feeds.row(k,4.1,0.2,self.clock-self.clock%86400,5) for k in keys}
        with patch.dict(feeds.PROVIDERS,{3:lambda _: {},4:source,5:source}):
            self.assertEqual(s.sync()["sources"],{"Bank of Canada":1,"US Treasury":1})
            self.assertIsNone(s.sync())
        case=game.Quotes()
        case.setUp()
        self.addCleanup(case.doCleanups)
        case.g.now=int(time.time())
        case.g.readSlot=lambda name:(self.addons/name/"Market.lua").read_text("ascii")
        q=case.g.ns.latestQuote("usus10y",case.g.now)
        self.assertEqual(q.sourceId,5)
        self.assertEqual(case.g.ns.cachedQuote("useurusd",case.g.now).sourceId,4)
        case.lua.execute(self.cache.read_text("ascii"))
        self.assertEqual(case.g.WoWStockQuoteCache.usus10y.sourceId,5)
        case.lua.execute('SlashCmdList.WOWSTOCKVOICE("lang en"); SlashCmdList.WOWSTOCKVOICE("US10Y")')
        self.assertTrue(case.lua.eval('function() for _,n in ipairs(notices) do if n:find("US Treasury") and n:find("Daily reference") then return true end end end')())

    def test_protect_foreign_files_cache_and_lock(self):
        with sync.single_instance(self.addons), self.assertRaisesRegex(sync.SyncError,"busy"):
            with sync.single_instance(self.addons):
                self.fail()
        self.cache.write_bytes(b"-- Local quote snapshots written by WoW Stock Voice.\n")
        with self.assertRaisesRegex(sync.SyncError,"cache"):
            sync.Session(self.addons,"NVDA")
        self.cache.write_bytes(sync.CLEAN)
        slot=next(quote_slots.slot_paths(self.addons))[1]
        slot.write_bytes(b"## Unrelated addon")
        with self.assertRaisesRegex(sync.SyncError,"folder"):
            sync.Session(self.addons,"601919")
        self.assertEqual(slot.read_bytes(),b"## Unrelated addon")

    def test_no_azeroth_mapping_and_scope(self):
        for text in ["AZ001","gibberish",""] :
            with self.assertRaises(sync.SyncError):
                sync.Session(self.addons,text)
        s=sync.Session(self.addons.parent.parent,"SH000001 US:NVDA $QQQ 英伟达 510300")
        self.assertEqual(s.keys,{"sh000001","usnvda","usqqq","sh510300"})
        allkeys=sync.Session(self.addons,"",True,True,True).keys
        self.assertTrue(9000<len(allkeys)<10000)
        self.assertFalse(any(k.startswith("az") for k in allkeys))
