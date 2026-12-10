"""Exercise actual Lua event routes with fake players. Never call a game client."""
import unittest
from pathlib import Path
import test_quote_slots as base


class ChatReplies(unittest.TestCase):
    def setUp(self):
        self.case = base.Quotes()
        self.case.setUp()
        self.addCleanup(self.case.doCleanups)
        self.case.enable_timers()
        self.lua = self.case.lua
        self.lua.execute(Path(__file__).with_name("test_watch_ui.lua").read_text("utf8"))
        self.lua.execute("""
          GetNormalizedRealmName=function() return "河林" end
          inGroup, inRaid=true,true
          IsInGroup=function() return inGroup end
          IsInRaid=function() return inRaid end
          records={}
          C_ChatInfo.SendChatMessage=function(text,channel,language,target)
            assert(channel=="WHISPER" and language==nil and #text<=255)
            assert(target and text:find("回复“关闭”",1,true) and text:find("所有频道",1,true)
              and text:find("“开启”恢复",1,true))
            table.insert(records,{text=text,ch=channel,target=target})
          end
          function msg(ch,body,player,guid)
            events.OnEvent(frame,"CHAT_MSG_"..ch,body,player or "星星-河林",
              "", "", "", "", 0, 0, "", 0, 1234, guid)
          end
          function confirm(target)
            local r=records[#records]
            assert(r and r.ch=="WHISPER" and r.target==(target or "星星-河林"), r and r.target or "No reply")
            msg("WHISPER_INFORM","[41 · 河林]"..r.text,r.target,"Player-1")
          end
          cmd=SlashCmdList.WOWSTOCKVOICE
          cfg=WoWStockVoiceSettings
          enterWorld()
        """)

    def test_self_only_keeps_links_and_does_not_use_slots_or_cooldowns(self):
        self.lua.execute("""
          cmd("all on")
          UnitName=function() return "云朵 远航" end
          local before=#notices
          for _,ch in ipairs({"GUILD","PARTY","PARTY_LEADER","RAID","RAID_LEADER","WHISPER"}) do
            msg(ch,"宁德时代","云朵 远航-河林","Player-1")
            msg(ch,"300750","云朵 远航")
            msg(ch,"601919","Another form","Player-1")
            msg(ch,"关闭","云朵 远航-河林","Player-1")
          end
          assert(#records==0 and not cfg.replyOptOut and not loadCalls and #notices==before)
          assert(links("宁德时代")=="sz300750" and links("300750")=="sz300750")
          msg("GUILD","601919","另一位 玩家-河林","Player-2"); confirm("另一位 玩家-河林")
          assert(#records==1)
          msg("RAID","601888","云朵 远航-河林","Player-1")
          msg("PARTY","601888","云朵 远山-河林")
          advance(12); confirm("云朵 远山-河林")
          msg("WHISPER","601919","云朵 远航-异界")
          advance(12); confirm("云朵 远航-异界")
          advance(61); assert(#records==3)
        """)

    def test_self_fallback_and_local_help_or_price_never_whisper(self):
        self.lua.execute("""
          cmd("all on")
          GetUnitName=function() return "Example Name-河林" end
          UnitFullName=function() return "完整 姓氏","河林" end
          msg("GUILD","601919","example name")
          msg("RAID","601919","完整 姓氏-河林")
          msg("WHISPER","601919","Test-河林")
          assert(not loadCalls and #records==0)
          assert(SLASH_WOWSTOCKVOICE1=="/wstock" and SLASH_WOWSTOCKVOICE2=="/wst"
              and SLASH_WOWSTOCKVOICE3=="/satloot")
          cmd("help"); assert(SATLOOTStockPanel.help.shown)
          cmd("601919"); assert(#records==0)
          msg("GUILD","601919","Example Name-异界")
          confirm("Example Name-异界"); assert(#records==1)
        """)

    def test_queued_self_is_rechecked_before_delivery(self):
        self.lua.execute("""
          cmd("private on")
          msg("GUILD","601919","Guest","Player-2");confirm("Guest")
          msg("PARTY","601888","Name Surname-河林")
          UnitName=function() return "Name Surname" end
          advance(13);assert(#records==1)
        """)

    def test_default_closed_and_no_public_or_outgoing_triggers(self):
        self.lua.execute("""
          for _,ch in ipairs({"GUILD","PARTY","PARTY_LEADER","RAID","RAID_LEADER","WHISPER","WHISPER_INFORM"}) do
            assert(registered["CHAT_MSG_"..ch])
          end
          assert(not registered.CHAT_MSG_CHANNEL and not registered.CHAT_MSG_RAID_WARNING)
          assert(not filters.CHAT_MSG_WHISPER_INFORM and filters.CHAT_MSG_CHANNEL)
          for _,ch in ipairs({"PARTY","PARTY_LEADER","RAID","RAID_LEADER","WHISPER",
                              "WHISPER_INFORM","CHANNEL","INSTANCE_CHAT","RAID_WARNING","BN_WHISPER"}) do
            msg(ch,"601919","Guest","Player-2")
          end
          assert(#records==0 and not loadCalls and cfg.sender=="Player-1")
          cmd("all on")
          msg("WHISPER_INFORM","关闭","Guest","Player-1")
          msg("WHISPER_INFORM","601919","Guest","Player-1")
          msg("CHANNEL","601919","Guest","Player-2")
          msg("WHISPER","新闻","Guest","Player-2")
          assert(#records==0 and not cfg.replyOptOut and not loadCalls)
          msg("GUILD","601919","Guest","Player-2"); confirm("Guest")
          assert(#records==1)
        """)

    def test_all_sources_whisper_to_each_player_even_for_the_same_symbol(self):
        self.lua.execute("""
          cmd("private on")
          assert(cfg.sender and cfg.partySender and cfg.raidSender and not cfg.whisperSender)
          msg("GUILD","601919"); confirm()
          msg("PARTY_LEADER","601919","甲-河林")
          msg("RAID_LEADER","601919","乙-异界")
          msg("GUILD","601919","星星-异界")
          msg("WHISPER","601888","未开启")
          advance(11); assert(#records==1)
          advance(1); confirm("甲-河林")
          advance(12); confirm("乙-异界")
          advance(12); confirm("星星-异界")
          msg("PARTY","601919","甲"); msg("RAID","601919","甲")
          msg("GUILD","601919","乙-异界")
          cmd("whisper on"); msg("WHISPER","601919","星星-异界")
          advance(12); assert(#records==4)
          msg("WHISPER","601919","另一个人"); confirm("另一个人")
          msg("WHISPER",records[5].text,"另一个人")
          advance(61); assert(#records==5)
          msg("PARTY","601919","甲"); confirm("甲"); assert(#records==6)
        """)

    def test_same_guild_same_quote_different_recipients_and_no_public_ack(self):
        self.lua.execute("""
          msg("GUILD","中远海控","甲")
          msg("GUILD","601919","乙")
          msg("GUILD","601919","丙")
          msg("GUILD","601919","甲")
          msg("GUILD",records[1].text,"Test-河林","Player-1")
          msg("WHISPER_INFORM",records[1].text,"乙","Player-1")
          advance(8); cmd("status")
          local timeout=false
          for _,line in ipairs(notices) do
            if line:find("没有收到私聊回显",1,true) and line:find("排队 2 条",1,true) then timeout=true end
          end
          assert(timeout)
          cmd("reply"); assert(draft:find("/w 甲 ",1,true)==1)
          advance(4); confirm("乙")
          advance(12); confirm("丙")
          advance(12); assert(#records==3)
        """)

    def test_no_public_draft_or_retry_even_when_whispers_fail(self):
        self.lua.execute("""
          cmd("reply 601919"); assert(not draft)
          local attempts=0
          C_ChatInfo.SendChatMessage=function(text,ch,lang,who)
            attempts=attempts+1
            assert(ch=="WHISPER" and not lang and who=="甲-外服")
            return false
          end
          cmd("private on")
          msg("RAID","601919","甲-外服")
          advance(35); cmd("reply 002603")
          assert(draft:find("/w 甲-外服 ",1,true)==1 and draft:find("002603"))
          assert(#records==0 and attempts==1)
          msg("WHISPER","关闭","甲-外服")
          draft=nil; cmd("reply"); cmd("reply 601919")
          assert(not draft)
        """)

    def test_private_button_and_command_preserve_direct_whisper_switch(self):
        self.lua.execute("""
          cmd("auto off"); cmd("chat"); SATLOOTStockPanel.chat.private:Click()
          assert(cfg.sender and cfg.partySender and cfg.raidSender and not cfg.whisperSender)
          cmd("whisper on"); msg("PARTY","601888","A"); confirm("A")
          msg("GUILD","601919","B"); msg("RAID","601919","C")
          msg("WHISPER","601919","D"); cmd("private off")
          assert(not cfg.sender and not cfg.partySender and not cfg.raidSender and cfg.whisperSender)
          advance(12); confirm("D")
          cmd("private on"); assert(cfg.whisperSender)
          advance(24); assert(#records==2)
        """)

    def test_screenshot_symbols_and_invalid_group_targets(self):
        self.lua.execute("""
          cmd("private on")
          for _,key in ipairs({"sh601211","sz002246","sh603601"}) do
            WoWStockQuoteCache[key]={price=10, change=1, epoch=now, time='10:30:00', server=true}
          end
          for i,query in ipairs({"国泰海通","002246","再升科技"}) do
            local who="问价 测试"..i.."-河林"
            msg("GUILD",query,who); assert(#records==i); confirm(who); advance(12)
          end
          msg("GUILD","601919","Bad  Name")
          msg("RAID","601919","|Hplayer:abc|h")
          msg("PARTY","601919","")
          advance(24); assert(#records==3)
        """)

    def test_forever_double_names_match_echo_by_full_name_and_realm(self):
        self.lua.execute("""
          cmd("private on"); cmd("chat")
          local line=SATLOOTStockPanel.chat.recent
          WoWStockQuoteCache.sz002246={price=10, change=1, epoch=now, time="10:39:09", server=true}
          assert(links("002246")=="sz002246")
          msg("GUILD","002246","示例 甲姓-河林","Player-2")
          assert(#records==1 and records[1].target=="示例 甲姓-河林")
          assert(records[1].text:find("北化股份 002246",1,true) and line.text:find("等待私聊回显"))
          msg("WHISPER_INFORM",records[1].text,"示例 甲姓-异界","Player-1")
          msg("WHISPER_INFORM",records[1].text,"示例 乙姓","Player-1")
          assert(line.text:find("等待私聊回显"))
          msg("WHISPER_INFORM",records[1].text,"示例 甲姓","Player-1")
          assert(line.text:find("已收到私聊回显") and not line.text:find("甲姓"))
          msg("GUILD","北化股份","示例 甲姓","Player-2")
          msg("PARTY_LEADER","002246","示例 乙姓","Player-3")
          msg("RAID_LEADER","002246","示例 甲姓-异界","Player-4")
          assert(line.text:find("已排队"))
          advance(12); confirm("示例 乙姓")
          advance(12); confirm("示例 甲姓-异界")
          advance(12); assert(#records==3)
        """)

    def test_forever_opt_out_across_channels_keeps_other_surnames(self):
        self.lua.execute("""
          cmd("all on")
          msg("WHISPER","601919","云朵 远航","Player-2"); confirm("云朵 远航")
          msg("RAID","601888","云朵 远航-河林","Player-2")
          msg("PARTY","601888","云朵 远山","Player-3")
          msg("WHISPER","关闭","云朵 远航-河林","Player-2")
          msg("GUILD","601888","云朵 远航")
          advance(12); confirm("云朵 远山")
          advance(12); assert(#records==2)
          msg("WHISPER","开启","云朵 远航")
          msg("GUILD","601888","云朵 远航-河林","Player-2")
          confirm("云朵 远航-河林"); assert(#records==3)
        """)

    def test_forever_draft_verifies_whisper_before_inserting_quote(self):
        self.lua.execute("""
          msg("GUILD","601919","First Last-河林"); confirm("First Last-河林")
          local box={kind="WHISPER",target="First"}
          function box:GetChatType() return self.kind end
          function box:GetTellTarget() return self.target end
          function box:SetTellTarget(name) self.target=name end
          function box:UpdateHeader() self.updated=true end
          function box:SetText(text) self.value=text end
          ChatFrameUtil={
            SendTell=function(name) assert(name=="First Last-河林") end,
            GetActiveWindow=function() return box end
          }
          cmd("reply")
          assert(box.value:find("601919") and box.target=="First Last-河林" and box.updated and not draft)
          box.kind="GUILD"; box.value=nil
          cmd("reply"); assert(not draft and not box.value)
          ChatFrameUtil=nil
          cmd("reply"); assert(not draft and not box.value and #records==1)
        """)

    def test_unusable_names_show_local_reason_without_guessing_a_target(self):
        self.lua.execute("""
          cmd("all on")
          for _,v in ipairs({" 角色 姓氏","角色 姓氏 ","姓  名","甲 乙 丙","First-Last Other",
              "First Last-","-invalid","First|cff Last","甲/乙","甲"..string.char(9).."乙","甲"..string.char(10).."乙"}) do
            msg("GUILD","601919",v)
          end
          cmd("chat")
          assert(SATLOOTStockPanel.chat.recent.text:find("无法确认提问者全名"))
          assert(#records==0 and not loadCalls)
        """)

    def test_individual_opt_out_cancels_every_channel_and_survives_settings(self):
        self.lua.execute("""
          cmd("all on")
          msg("WHISPER","601919","星星-河林","Player-2"); confirm("星星-河林")
          msg("PARTY","601888","星星","Player-2")
          msg("RAID","600127","星星","Player-2")
          msg("WHISPER","300094","星星-河林","Player-2")
          msg("GUILD","  [42 · 河林] |cffffffff关闭|r  ","星星","Player-2")
          assert(cfg.replyOptOut["Player-2"])
          cmd("auto off"); cmd("all on")
          for _,ch in ipairs({"GUILD","PARTY","PARTY_LEADER","RAID","RAID_LEADER","WHISPER"}) do
            msg(ch,"600127","星星-河林","Player-2")
          end
          msg("GUILD","601888","星星")
          msg("PARTY","601919","改过名-河林","Player-2")
          advance(65); assert(#records==1)
          msg("GUILD","开启","星星-别服","Player-8")
          msg("GUILD","601888","星星","Player-2")
          msg("RAID","601888","星星-别服","Player-8")
          confirm("星星-别服"); assert(#records==2)
          msg("WHISPER","不要开启","星星","Player-2")
          msg("WHISPER","002603","星星","Player-2")
          advance(20); assert(#records==2)
          msg("WHISPER","开启","星星-河林","Player-2")
          msg("PARTY","002603","星星","Player-2")
          confirm("星星"); assert(#records==3 and not cfg.replyOptOut)
        """)

    def test_cancel_cannot_reappear_and_other_requesters_survive(self):
        self.lua.execute("""
          cmd("all on")
          msg("GUILD","601919"); confirm()
          msg("PARTY","002603","A","Player-2")
          msg("PARTY","002603","B","Player-3")
          msg("WHISPER","601888","B","Player-3")
          msg("RAID_LEADER","关闭","A","Player-2")
          msg("PARTY","开启","A","Player-2")
          advance(12); assert(#records==2); confirm("B")
          advance(12); assert(#records==3); confirm("B")
          advance(12); assert(#records==3)
        """)

    def test_disabled_whisper_still_accepts_personal_stop(self):
        self.lua.execute("""
          msg("WHISPER","关闭","Guest-河林")
          msg("GUILD","601919","Guest","Player-2")
          assert(#records==0 and not loadCalls and cfg.sender=="Player-1")
          msg("WHISPER","开启","Guest","Player-2")
          msg("GUILD","601919","Guest","Player-2"); confirm("Guest")
          assert(#records==1)
        """)

    def test_opt_out_repeated_without_guid_works_across_realms(self):
        self.lua.execute("""
          cmd("all on")
          msg("PARTY","关闭","星星","Player-2")
          msg("WHISPER","关闭","星星-河林")
          msg("RAID","开启","星星-异界","Player-3")
          msg("WHISPER","601919","星星-河林","Player-2")
          msg("PARTY","601919","星星")
          assert(#records==0 and not loadCalls)
          msg("RAID","开启","星星")
          msg("GUILD","601919","星星-河林","Player-2"); confirm()
          assert(#records==1 and not cfg.replyOptOut)
        """)

    def test_character_switch_and_local_whisper_tags(self):
        self.lua.execute("""
          cfg.partySender="Player-88"
          cmd("chat")
          local c=SATLOOTStockPanel.chat
          assert(c.party.caption.text:find("接管"))
          msg("PARTY","601919")
          local function tag(event)
            local _,text=filters[event](nil,event,"601919","Guest")
            return text and text:find("〔行情〕",1,true)
          end
          assert(not tag("CHAT_MSG_WHISPER") and not tag("CHAT_MSG_RAID_LEADER"))
          c.whisperLinks:Click(); c.groups:Click()
          assert(tag("CHAT_MSG_WHISPER") and tag("CHAT_MSG_RAID_LEADER") and tag("CHAT_MSG_PARTY_LEADER"))
          msg("WHISPER","601919"); assert(#records==0 and not loadCalls)
          c.party:Click(); assert(cfg.partySender=="Player-1")
          msg("PARTY","601919"); confirm()
          c.party:Click(); assert(not cfg.partySender and cfg.sender=="Player-1")
        """)

    def test_restricted_chat_pauses_only_failed_channel(self):
        self.lua.execute("""
          cmd("all on")
          msg("WHISPER","601919","小月-河林","Player-3")
          events.OnEvent(frame,"ADDON_ACTION_BLOCKED","WoWStockVoice","C_ChatInfo.SendChatMessage()")
          cmd("chat")
          local c=SATLOOTStockPanel.chat
          assert(c.whisper.caption.text:find("暂停"))
          msg("WHISPER","601888","小月-河林","Player-3")
          msg("RAID","601888")
          advance(13); assert(#records==2); confirm()
          c.whisper:Click(); assert(not cfg.whisperSender and cfg.raidSender=="Player-1")
        """)

    def test_independent_channel_switches_and_queue_cancel(self):
        self.lua.execute("""
          cmd("auto party on"); cmd("raid on"); cmd("whisper on"); cmd("guild off")
          assert(not cfg.sender and cfg.partySender and cfg.raidSender and cfg.whisperSender)
          msg("GUILD","601919"); assert(#records==0)
          msg("PARTY","601888"); confirm()
          msg("RAID","002603"); msg("WHISPER","601919","A","Player-2")
          cmd("raid off"); cmd("raid on")
          advance(12); assert(#records==2); confirm("A")
          msg("PARTY","600127"); msg("RAID","601888")
          cmd("auto off"); cmd("auto on"); advance(50)
          assert(#records==2 and cfg.sender and not cfg.partySender and not cfg.raidSender and not cfg.whisperSender)
          msg("WHISPER","002603"); msg("PARTY","601919"); assert(#records==2)
        """)

    def test_channel_change_and_group_exit_never_redirect(self):
        self.lua.execute("""
          cmd("all on")
          msg("GUILD","601919"); confirm()
          msg("RAID","002603"); msg("PARTY","601888"); msg("WHISPER","601919","A")
          events.OnEvent(frame,"GROUP_LEFT")
          advance(12); assert(#records==2); confirm("A")
          msg("PARTY","600127"); msg("RAID","601919")
          inGroup=false; inRaid=false; advance(25); assert(#records==2)
          inGroup=true; msg("PARTY","601919","Next"); confirm("Next")
          msg("PARTY","601888"); events.OnEvent(frame,"GROUP_ROSTER_UPDATE")
          advance(15); assert(#records==3)
        """)

    def test_failed_whisper_draft_stays_private_and_optout_drops_it(self):
        self.lua.execute("""
          cmd("whisper on")
          msg("WHISPER","601919","小月-异界","Player-22")
          msg("WHISPER_INFORM",records[1].text,"小月-河林","Player-1")
          msg("GUILD","601888"); advance(8)
          cmd("reply")
          assert(draft:find("/w 小月-异界 ",1,true)==1 and draft:find("回复“关闭”",1,true))
          advance(4); confirm()
          assert(#records==2)
          cmd("whisper on"); advance(12)
          msg("WHISPER","601888","小月-异界","Player-22")
          msg("WHISPER","关闭","小月-异界","Player-22")
          draft=nil; cmd("reply"); advance(10)
          assert(not draft and #records==3)
          msg("WHISPER","601888","新月-异界","Player-23")
          advance(2); confirm("新月-异界")
        """)

    def test_local_marks_separate_buttons_and_master_off(self):
        self.lua.execute("""
          cmd("chat")
          local p=SATLOOTStockPanel
          local c=p.chat
          assert(p.shown and c.shown and not cfg.whisperLinks)
          c.whisperLinks:Click(); c.groups:Click()
          msg("PARTY","601919"); msg("WHISPER","601919")
          assert(not loadCalls and #records==0 and cfg.whisperLinks and cfg.groups)
          c.party:Click(); c.raid:Click(); c.whisper:Click(); c.auto:Click()
          assert(cfg.partySender=="Player-1" and cfg.raidSender=="Player-1" and cfg.whisperSender=="Player-1" and not cfg.sender)
          c.auto:Click(); c.party:Click()
          assert(cfg.sender and not cfg.partySender and cfg.raidSender and cfg.whisperSender)
          c.allOff:Click()
          assert(not cfg.sender and not cfg.raidSender and not cfg.whisperSender and cfg.groups and cfg.whisperLinks)
          cmd("help")
          for _,name in ipairs({"party on","raid on","whisper on","auto off","chat"}) do
            click(p.help,"/wstock "..name)
            assert(draft=="/wstock "..name)
          end
          assert(#records==0 and not loadCalls)
        """)

    def test_unreadable_or_invalid_target_is_never_sent(self):
        self.lua.execute("""
          cmd("all on")
          issecretvalue=function(v) return v=="secret" end
          msg("WHISPER","601919","secret","Player-3")
          msg("WHISPER","601919","Bad Name Extra")
          msg("WHISPER","601919","|Hplayer:abc|h")
          msg("WHISPER","secret","Player")
          msg("WHISPER","  关闭  ","secret")
          msg("WHISPER_INFORM","601919","Guest")
          advance(20); assert(#records==0 and not loadCalls and not cfg.replyOptOut)
          msg("WHISPER","601919","Guest-河林","Player-7")
          msg("WHISPER_INFORM",records[1].text,"Guest","Player-1")
          advance(15); msg("WHISPER","601888","Guest-河林","Player-7")
          confirm("Guest-河林"); assert(#records==2)
        """)

    def test_private_footer_fits_long_symbols_and_cached_quotes(self):
        self.lua.execute("""
          cmd("whisper on")
          ns.latestQuote=function(key,ts)
            return {price=9999999.99, change=10000.5, epoch=ts-3599,
              time="2026-12-09 09:30:00",server=false}
          end
          for i,query in ipairs({"$KBA","SH588530","SZ159139","$XAUUSD","AZ006"}) do
            msg("WHISPER",query,"小月-异界","Player-3")
            assert(#records==i and #records[i].text<=255 and records[i].text:find("恢复$"))
            confirm("小月-异界"); advance(12)
          end
          assert(records[1].text:find("KBA") and records[1].text:find("09:30:00"))
          assert(records[2].text:find("588530") and records[3].text:find("159139"))
          assert(records[5].text:find("旧价已停用"))
        """)

    def test_help_is_whisper_only_and_uses_no_market_data(self):
        self.lua.execute("""
          local name="测试 姓氏-河林"
          msg("WHISPER","帮助",name,"Player-2")
          cmd("all on")
          for _,ch in ipairs({"GUILD","PARTY","PARTY_LEADER","RAID","RAID_LEADER","WHISPER_INFORM"}) do
            msg(ch,"帮助",name,"Player-2")
          end
          msg("WHISPER","谁来帮助一下",name,"Player-2")
          msg("WHISPER","帮助","Test-河林","Player-1")
          assert(#records==0 and not loadCalls)
          msg("WHISPER","[35 · 奥特兰克山脉] |cff11aa22帮助|r ",name,"Player-2")
          confirm(name)
          local r=records[1].text
          assert(r:find("宁德时代") and r:find("300750") and r:find("510300") and r:find("NVDA"))
          msg("WHISPER",r,"另一个人")
          msg("WHISPER","hElP",name,"Player-2")
          advance(12)
          assert(#records==1 and not loadCalls)
          msg("WHISPER","601919",name,"Player-2");confirm(name)
          assert(#records==2 and records[2].text:find("中远海控"))
          advance(48);msg("WHISPER","幫助",name,"Player-2");confirm(name)
          assert(#records==3)
        """)

    def test_stop_cancels_pending_help_and_guid_alias_is_counted_once(self):
        self.lua.execute("""
          cmd("all on")
          msg("WHISPER","帮助","甲","Player-2");confirm("甲")
          msg("WHISPER","帮助","乙-河林","Player-3")
          msg("WHISPER","关闭","乙","Player-3")
          msg("WHISPER","关闭","乙-河林","Player-3")
          msg("WHISPER","帮助","乙-河林")
          msg("GUILD","601919","乙","Player-3")
          advance(15);assert(#records==1 and not loadCalls)
          cmd("status")
          local found=false
          for _,n in ipairs(notices) do if n:find("已对 1 个角色停用自动回复") then found=true end end
          assert(found)
          msg("WHISPER","帮助","丙-河林","Player-4");confirm("丙-河林")
          msg("WHISPER","开启","乙-河林","Player-3")
          advance(12);assert(#records==2 and not cfg.replyOptOut)
          msg("WHISPER","HELP","乙","Player-3");confirm("乙")
          assert(#records==3 and not loadCalls)
        """)

    def test_saved_mute_blocks_every_source_and_help_after_upgrade(self):
        self.lua.execute('cmd("all on"); msg("WHISPER","关闭","测试 姓氏-河林","Player-2")')
        saved = dict(self.case.g.WoWStockVoiceSettings.replyOptOut.items())
        new = base.Quotes()
        new.initial_settings = dict(sender="Player-1", partySender="Player-1", raidSender="Player-1",
                                    whisperSender="Player-1", replyOptOut=saved)
        new.setUp()
        self.addCleanup(new.doCleanups)
        new.enable_timers()
        new.lua.execute("""
          GetNormalizedRealmName=function() return "河林" end
          IsInGroup=function() return true end
          IsInRaid=function() return true end
          local function incoming(ch,body,who,guid)
            events.OnEvent(frame,"CHAT_MSG_"..ch,body,who,"","","","",0,0,"",0,1234,guid)
          end
          for _,ch in ipairs({"WHISPER","GUILD","PARTY","RAID"}) do
            incoming(ch,"601919","测试 姓氏-河林","Player-2")
            incoming(ch,"601919","测试 姓氏")
          end
          incoming("WHISPER","帮助","测试 姓氏")
          incoming("WHISPER","help","改名 角色-河林","Player-2")
          assert(#sent==0 and not loadCalls)
          incoming("WHISPER","开启","测试 姓氏")
          incoming("WHISPER","帮助","测试 姓氏-河林","Player-2")
          assert(#sent==1 and lastTarget=="测试 姓氏-河林" and sent[1]:find("NVDA") and not loadCalls)
        """)

    def test_saved_preference_survives_fresh_lua_session(self):
        self.lua.execute('msg("WHISPER","关闭","星星","Player-2")')
        saved = dict(self.case.g.WoWStockVoiceSettings.replyOptOut.items())
        new = base.Quotes()
        new.initial_settings = {"sender":"Player-1", "replyOptOut":saved}
        new.setUp()
        self.addCleanup(new.doCleanups)
        new.enable_timers()
        new.lua.execute("""
          GetNormalizedRealmName=function() return "河林" end
          events.OnEvent(frame,"CHAT_MSG_GUILD","601919","星星-河林")
          assert(#sent==0 and not loadCalls)
          events.OnEvent(frame,"CHAT_MSG_WHISPER","开启","星星")
          events.OnEvent(frame,"CHAT_MSG_GUILD","601919","星星-河林")
          assert(#sent==1)
        """)


if __name__ == "__main__":
    unittest.main()
