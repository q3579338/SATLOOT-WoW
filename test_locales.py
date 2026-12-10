"""Offline Lua 5.1 and package checks. No WoW process or real chat is used."""
import re
import tempfile
import unittest
import zipfile
from pathlib import Path

import package_addon
import quote_slots
import test_quote_slots as base

LOCALES = ["zhCN", "zhTW", "enUS", "deDE", "frFR", "esES", "ptBR", "itIT", "ruRU", "koKR"]


class Languages(unittest.TestCase):
    def make(self, client="zhCN", saved=None):
        q = base.Quotes()
        q.initial_settings = saved or {"watch": {"list": []}}
        q.client_locale = client
        q.setUp()
        self.addCleanup(q.doCleanups)
        q.enable_timers()
        q.lua.execute(Path(__file__).with_name("test_watch_ui.lua").read_text("utf8"))
        q.lua.execute("""
          cmd=SlashCmdList.WOWSTOCKVOICE
          enterWorld()
          cmd('panel')
          p=SATLOOTStockPanel
          cfg=WoWStockVoiceSettings
          records={}
          function receive(ch,body,who)
            events.OnEvent(frame,"CHAT_MSG_"..ch,body,who or "Tester-Realm")
          end
          C_ChatInfo.SendChatMessage=function(text,where,lang,to)
            assert(where=="WHISPER" and not lang and to and #text<=255)
            records[#records+1]={text=text,to=to}
          end
          function ack()
            local r=records[#records]
            receive("WHISPER_INFORM",r.text,r.to)
          end
        """)
        return q

    def test_client_regions_aliases_fallback_and_saved_override(self):
        for locale, dest in [(x,x) for x in LOCALES]+[("enGB","enUS"),("esMX","esES"),("ptPT","ptBR"),("unknown","enUS")]:
            with self.subTest(client=locale):
                q=self.make(locale)
                g=q.g
                self.assertTrue(g.ns.L("真实股票") in g.p.realButton.caption.text)
                self.assertIsNone(g.cfg.language)
                self.assertFalse(g.cfg.sender or g.cfg.partySender or g.cfg.raidSender or g.cfg.whisperSender)
                g.cmd("lang "+dest)
                title=g.p.realButton.caption.text
                g.cmd("lang auto")
                self.assertEqual(title,g.p.realButton.caption.text)
                self.assertIsNone(g.cfg.language)
        q=self.make("enUS",{"language":"deDE","watch":{"list":["sh601919"]}})
        self.assertIn("Börsenkurse",q.g.p.realButton.caption.text)
        self.assertEqual(q.g.cfg.watch.list[1],"sh601919")

    def test_picker_all_screens_rebind_and_keep_settings(self):
        q=self.make()
        q.lua.execute("""
          cmd("chat"); cmd("help"); cmd("az"); cmd("travel")
          cmd("add 601919"); cmd("add AZ006"); cmd("private on")
          local list=cfg.watch.list
          local function visibleText(node,items)
            if not node.shown then return end
            if node.text then items[#items+1]=node.text end
            for _,c in ipairs(node.children or {}) do visibleText(c,items) end
          end
          for i,code in ipairs({"zhCN","zhTW","enUS","deDE","frFR","esES","ptBR","itIT","ruRU","koKR"}) do
            p.language:Click()
            assert(p.languages.shown and #p.languages.items==10)
            p.languages.items[i]:Click()
            assert(not p.languages.shown and cfg.language==code)
            assert(p.realButton.caption.text:find(ns.L("真实股票"),1,true))
            assert(p.helpButton.caption.text==ns.L("常用命令"))
            assert(p.chatButton.caption.text==ns.L("私聊设置"))
            for _,key in ipairs({"chat","help","az","sim","travel"}) do
              cmd(key)
              local items={};visibleText(p,items)
              if i>2 then
                for _,text in ipairs(items) do
                  assert(not text:find("[\\228-\\233][\\128-\\191][\\128-\\191]"),key.." "..text)
                end
              end
            end
            assert(cfg.watch.list==list and list[1]=="sh601919" and list[2]=="az006")
            assert(cfg.sender and cfg.partySender and cfg.raidSender and not cfg.whisperSender)
            assert(#records==0 and not draft)
          end
          cmd('lang');p.languages.auto:Click()
          assert(not cfg.language and p.chatButton.caption.text=="私聊设置")
        """)

    def test_all_languages_whisper_footer_optout_and_no_reply_loop(self):
        q=self.make()
        q.lua.execute("""
          cmd("private on")
          for i,code in ipairs({"zhCN","zhTW","enUS","deDE","frFR","esES","ptBR","itIT","ruRU","koKR"}) do
            cmd("lang "..code)
            local who="Tester"..i.."-Realm"
            receive("GUILD","601919",who)
            assert(#records==i and records[i].to==who and records[i].text:find("601919"))
            local r=records[i].text
            if i>2 then assert(r:find("STOP") and r:find("START") and r:find("UTC+8",1,true)) end
            ack()
            advance(12)
            receive("GUILD",r,"Second-Realm")
            receive("WHISPER",i==1 and "关闭" or i==2 and "關閉" or "STOP",who)
            receive("PARTY_LEADER","601888",who)
            assert(#records==i and cfg.replyOptOut)
            receive("GUILD","start",who)
            assert(cfg.replyOptOut)
            receive("WHISPER",i==1 and "开启" or i==2 and "開啟" or "START",who)
            assert(not cfg.replyOptOut)
          end
        """)
    def test_localized_help_is_one_private_message_with_the_optout_footer(self):
        q=self.make()
        q.lua.execute("""
          cmd("whisper on")
          local words={"帮助","幫助","HELP","Hilfe","aide","ayuda","ajuda","aiuto","Помощь","도움말"}
          for i,code in ipairs({"zhCN","zhTW","enUS","deDE","frFR","esES","ptBR","itIT","ruRU","koKR"}) do
            cmd("lang "..code)
            local who="Tester"..i.."-Realm"
            receive("WHISPER",words[i],who)
            assert(#records==i and records[i].to==who,code)
            local s=records[i].text
            assert(s:find("300750") and s:find("NVDA") and #s<=255,code)
            if i>2 then assert(s:find("STOP") and s:find("START")) end
            ack();advance(12)
          end
          assert(not loadCalls)
        """)

    def test_traditional_queries_and_game_api_fallbacks(self):
        q=self.make("zhTW")
        q.lua.execute("""
          assert(links("中遠海控")=="sh601919" and links("英偉達")=="usnvda")
          assert(links("SH601919")=="sh601919")
          cmd("lang en");cmd("us");assert(p.input:GetText()=="US")
          cmd("lang zz");assert(p.languages.shown and cfg.language=="enUS")
          p.languages:Hide()
          local before=loadCalls
          C_AddOns=nil;cmd("status");cmd("refresh");cmd("version")
          cmd("on");cmd("off")
          assert(#records==0 and loadCalls==before)
        """)

    def test_limited_clients_and_cyrillic_quote_length(self):
        q=self.make("ruRU")
        q.lua.execute("""
          cmd("private on")
          issecretvalue=function(v) return v=="restricted" end
          receive("GUILD","restricted","Other")
          receive("GUILD","601919","restricted")
          local guid=UnitGUID;UnitGUID=function() return "restricted" end
          receive("PARTY_LEADER","601919","Tester")
          cmd("private on");UnitGUID=guid
          assert(#records==0)
          ns.latestQuote=function(k,ts)
            return {price=9999999.99,change=10000.5,epoch=ts-3599,time="2026-12-09 09:30:00",server=false}
          end
          for i,s in ipairs({"$KBA","SH588530","SZ159139","$XAUUSD","AZ006"}) do
            receive("GUILD",s);assert(#records==i and records[i].text:find("START"),s)
            ack();advance(12)
          end
        """)


class Releases(unittest.TestCase):
    def test_artifacts_and_all_manifests(self):
        with tempfile.TemporaryDirectory() as tmp:
            for flavor,number in quote_slots.CLIENTS.items():
                archive=package_addon.build(Path(tmp),flavor)
                with zipfile.ZipFile(archive) as z:
                    self.assertEqual(z.read("WoWStockVoice/QuoteCache.lua"),package_addon.EMPTY_CACHE)
                    self.assertEqual(len(z.namelist()),199)
                    self.assertIn(b"MIT License", z.read("WoWStockVoice/LICENSE.txt"))
                    self.assertEqual(sum(n.endswith(".toc") for n in z.namelist()),97)
                    for name in z.namelist():
                        if name != "WoWStockVoice/LICENSE.txt":
                            self.assertIn(Path(name).suffix,(".lua",".toc",".tga"))
                        self.assertEqual(len(name.split("/")),2)
                        if name.endswith(".toc"):
                            self.assertTrue(z.read(name).startswith(f"## Interface: {number}\n".encode()))
                        if name.endswith("Market.lua"):
                            self.assertEqual(z.read(name),quote_slots.MARKER)
                    root=Path(tmp)/flavor
                    z.extractall(root)
                    self.assertTrue(all(quote_slots.owned(*paths,i) for i,paths in enumerate(quote_slots.slot_paths(root),1)))
                    toc=next(quote_slots.slot_paths(root))[1]
                    toc.write_bytes(toc.read_bytes()+b"extra.lua\n")
                    with self.assertRaises(ValueError):
                        quote_slots.install_slots(root,flavor)
                    self.assertTrue(toc.read_bytes().endswith(b"extra.lua\n"))
