"""Run the actual addon and dispatch local widget events with Lua 5.1."""
from pathlib import Path
import unittest
import test_quote_slots as base


class Panel(unittest.TestCase):
    def setUp(self):
        self.case = base.Quotes()
        self.case.setUp()
        self.addCleanup(self.case.doCleanups)
        self.case.enable_timers()
        self.lua, self.g = self.case.lua, self.case.g
        self.lua.execute(Path(__file__).with_name("test_watch_ui.lua").read_text("utf-8"))
        self.lua.execute("""
          readSlot=function(name)
            local b=math.floor(now/180)*180
            return string.format("WoWStockVoiceSlotData={name=(...),batch=%d,snapshot=%d,written=%d," ..
              "count=3,rows=[[\\n\\nsh603986,%d,1010000,%d\\nsz000001,10230000,-1250000,%d\\n" ..
              "sh000001,3600000000,100000,%d\\n]]}",b,now,now,220000000+loadCalls*1000000,now,now,now)
          end
          enterWorld()
          orb=SATLOOTStockOrb
          cfg=WoWStockVoiceSettings.watch
          cmd=SlashCmdList.WOWSTOCKVOICE
        """)

    def prepare_day(self):
        self.lua.execute("""
          function putDay(price,n)
            local day=now-now%86400
            for i=1,n or 10 do
              WoWStockQuoteCache[string.format("az%03d",i)]={
                price=price,epoch=day,change=1.23,server=true,time=date("!%Y-%m-%d 08:00:00",day)}
            end
          end
          putDay(100)
          cmd("az")
          p=SATLOOTStockPanel
          ex=p.exchange
          a=WoWStockVoiceSettings.paper["Player-1"]
          function deal(which, qty)
            ex.rows[1][which]:Click()
            if ex.ticket then ex.amount:SetText(qty); ex.confirm:Click() end
          end
        """)

    def test_spread_positions_account_history_and_safety(self):
        self.prepare_day()
        self.lua.execute("""
          assert(not loadCalls and ex.rows[1].ticker=="az001" and a.cash==100000e6)
          assert(ex.rows[1].buy.caption.text:find("100.1") and ex.rows[1].sell.caption.text:find("99.9"))
          deal("sell",1); deal("buy",0); deal("buy",0.5); deal("buy",9999999)
          assert(#a.history==0 and a.cash==100000e6)
          deal("buy",2)
          assert(a.cash==99799.8e6 and a.positions.az001.qty==2 and a.positions.az001.cost==200.2e6)
          ex.confirm:Click()
          assert(#a.history==1)
          cmd("sim")
          assert(ex.rows[1].price.text=="2" and ex.rows[1].change.text:find("0.40"))
          deal("sell",3)
          assert(#a.history==1 and a.positions.az001.qty==2)
          deal("sell",1)
          assert(a.positions.az001.qty==1 and a.positions.az001.cost==100.1e6)
          deal("sell",1)
          assert(a.cash==99999.6e6 and a.realized==-400000 and not a.positions.az001 and #a.history==3)
          ex.tabs[3]:Click()
          assert(ex.rows[1].history.shown and not ex.rows[1].buy.shown)
          ex.tabs[1]:Click()
          assert(not ex.next.shown and ex.rows[10].ticker=="az010")
          ex.rows[10].add:Click()
          assert(cfg.list[1]=="az010" and #cfg.list==1)
          ex.rows[1].buy:Click()
          UnitGUID=function() return "Player-2" end
          ex.confirm:Click()
          cmd("sim")
          local b=WoWStockVoiceSettings.paper["Player-2"]
          assert(b.cash==100000e6 and #b.history==0 and a.cash==99999.6e6)
          assert(not ex.rows[1].shown)
          cmd("az")
          deal("buy",1)
          assert(b.positions.az001.qty==1 and not a.positions.az001)
          UnitGUID=function() return "Player-1" end
          cmd("sim")
          assert(not ex.rows[1].shown and a.cash==99999.6e6)
          assertPrivate()
        """)

    def test_daily_boundary_and_partial_book(self):
        self.prepare_day()
        self.lua.execute("""
          deal("buy",1)
          local midnight=now-now%86400+86400
          advance(midnight-now-1)
          assert(not loadCalls)
          ex.rows[1].sell:Click()
          assert(ex.ticket and ex.orderArea.shown)
          advance(1)
          assert(now==midnight and not ex.ticket and not ex.orderArea.shown)
          assert(ex.prompt.text:find("旧报价禁止交易") and not loadCalls)
          ex.confirm:Click(); deal("buy",1); deal("sell",1)
          assert(#a.history==1 and a.positions.az001.qty==1 and a.cash==99899.9e6)
          putDay(105,9)
          cmd("az")
          deal("sell",1)
          assert(#a.history==1 and ex.rows[1].sell.caption.text:find("暂停卖出"))
          putDay(105)
          cmd("az")
          deal("sell",1)
          assert(#a.history==2 and a.cash==100004.795e6)
          assertPrivate()
        """)

    def test_cutoff_confirm_without_timer_and_resync(self):
        self.prepare_day()
        self.lua.execute("""
          ex.rows[1].buy:Click()
          now=now-now%86400+86400
          ex.confirm:Click()
          assert(a.cash==100000e6 and not a.positions.az001 and #a.history==0)
          readSlot=function(name)
            local day=now-now%86400
            local data={}
            for i=1,10 do data[i]=string.format("az%03d,108000000,1000000,%d",i,day) end
            return string.format("WoWStockVoiceSlotData={name=(...),azDay=%d,batch=%d,snapshot=%d,written=%d," ..
              "count=10,rows=[[\\n\\n%s\\n]]}",day,day,now,now,table.concat(data,"\\n"))
          end
          advance(45)
          assert(loadCalls==1 and ex.rows[1].price.text:find("108"))
          ex.rows[1].buy:Click()
          WoWStockQuoteCache.az001.price=120
          ex.confirm:Click()
          assert(a.cash==100000e6 and #a.history==0 and ex.prompt.text:find("变更"))
          deal("buy",1)
          assert(a.cash==99879.88e6)
          advance(3600)
          assert(loadCalls==1)
          cmd("add AZ001"); cmd("pin")
          assert(SATLOOTStockPreview.lines[1].time.text:find("08:00"))
          advance(600)
          assert(loadCalls==1)
          cmd("add 603986")
          assert(loadCalls==1)
          advance(15*60)
          assert(loadCalls==2)
          assertPrivate()
        """)

    def test_taxi_and_opt_in_activities(self):
        self.lua.execute("""
          function fire(event, unit) events.OnEvent(frame,event,unit) end
          function close() click(SATLOOTStockPanel,"关闭") end
          UnitOnTaxi=function() return taxi end
          UnitCastingInfo=function() return "配方",nil,nil,200,4200,trade end
          GetSubZoneText=function() return zone end
          zone="渡船甲板"
          trade=true
          assert(cfg.flight and not cfg.boat and not cfg.craft)
          fire("UNIT_SPELLCAST_START","player"); fire("ZONE_CHANGED"); fire("PLAYER_CONTROL_LOST")
          assert(not SATLOOTStockPanel)
          taxi=true
          advance(2)
          p=SATLOOTStockPanel
          assert(p.shown and p.exchange.shown and p.exchange.tab==1)
          close()
          fire("PLAYER_CONTROL_LOST"); fire("PLAYER_ENTERING_WORLD"); advance(2)
          assert(not p.shown)
          taxi=false; fire("PLAYER_CONTROL_GAINED")
          taxi=true; fire("PLAYER_CONTROL_LOST")
          assert(p.shown)
          cmd("travel")
          ex=p.exchange
          assert(ex.options.shown and not ex.body.shown)
          for _,key in ipairs({"flight","boat","craft"}) do ex.toggles[key]:Click() end
          assert(not cfg.flight and cfg.boat and cfg.craft)
          close()
          taxi=false; fire("PLAYER_CONTROL_GAINED")
          taxi=true; fire("PLAYER_CONTROL_LOST"); advance(2)
          zone="渡船码头"; fire("ZONE_CHANGED")
          assert(not p.shown)
          zone="客船甲板"; fire("ZONE_CHANGED")
          assert(p.shown and ex.tab==1)
          close(); fire("ZONE_CHANGED"); assert(not p.shown)
          trade=false; fire("UNIT_SPELLCAST_START","player")
          trade=true; fire("UNIT_SPELLCAST_START","party1")
          assert(not p.shown)
          fire("UNIT_SPELLCAST_START","player")
          assert(p.shown and ex.tab==1)
          close(); advance(4); fire("UNIT_SPELLCAST_START","player")
          assert(not p.shown)
          cmd("help"); advance(8); fire("UNIT_SPELLCAST_START","player")
          assert(p.help.shown and not ex.shown)
          assertPrivate()
        """)

    def test_guild_identifiers_and_mixed_view(self):
        self.prepare_day()
        self.lua.execute("""
          assert(links("我们去暴风城商会，银色黎明和肯瑞托")=="")
          assert(links("AZ001 az010 AZ011")=="az001,az010")
          assert(links("xxAZ001 AZ0034 AZ001a")=="")
          assert(links("AZ001 603986")=="az001,sh603986")
          shift=true; clickLink("wowstockvoice:az001","","LeftButton"); shift=false
          assert(cfg.list[1]=="az001" and not loadCalls)
          cmd("AZ001")
          assert(notices[#notices-1]:find("每日定价"))
          cmd("watch")
          assert(not p.lines[1].shown and not p.exchange.shown and p.real.shown)
          cmd("pin on")
          local c=SATLOOTStockPreview
          assert(c.azBar.shown and not c.realBar.shown and c.lines[1].time.text:find("08:00"))
          advance(900)
          assert(not loadCalls)
          assertPrivate()
          guild("AZ001")
          assert(#sent==1 and sent[1]:find("艾泽拉斯模拟") and sent[1]:find("每日定价"))
          echo()
          now=now-now%86400+86400
          guild("AZ001")
          assert(#sent==2 and sent[2]:find("旧价已停用") and not sent[2]:find("100.00"))
        """)

    def test_empty_drag_hidden_and_reset(self):
        self.lua.execute("""
          assert(orb.shown and orb.clamped and #cfg.list==0)
          orb:Run("OnEnter")
          card=SATLOOTStockPreview
          assert(card.shown and card.mouse and card.hint.text:find("暂无自选"))
          orb:Run("OnLeave")
          advance(0.3)
          assert(not card.shown)
          orb:Click()
          p=SATLOOTStockPanel
          assert(p.shown and p.empty.text:find("还没有自选") and p.input.autofocus==false)
          assert(cfg.orbLocked and p.lockButton.caption.text=="解锁浮球")
          orb:Run("OnDragStart")
          assert(not orb.moving)
          orb:Run("OnDragStop")
          assert(not cfg.orbPos)
          shift=true
          orb:Run("OnDragStart")
          assert(orb.moving)
          orb:SetPoint("CENTER",UIParent,"CENTER",35,70)
          orb:Run("OnDragStop")
          shift=false
          assert(cfg.orbPos[3]==35 and cfg.orbPos[4]==70)
          p:Run("OnDragStart")
          p:SetPoint("BOTTOM",UIParent,"BOTTOM",25,45)
          p:Run("OnDragStop")
          assert(cfg.panelPos[4]==45)
          p.orbButton:Click(); p.orbButton:Click()
          assert(orb.shown and card.shown and cfg.pinned and not cfg.orbPos and cfg.panelPos[4]==45)
          cmd("hide")
          assert(not orb.shown and not card.shown and cfg.hideConfirmed)
          cmd("reset")
          assert(orb.shown and card.shown and not cfg.orbPos and not cfg.panelPos and not cfg.hideConfirmed)
          advance(600)
          assert(not loadCalls)
          assertPrivate()
        """)

    def test_restore_160_hidden_orb_keep_saved_selections_and_position(self):
        session = base.Quotes()
        session.initial_settings = {"sender": "Player-1",
            "watch": {"list": ["sh603986"], "hidden": True, "pinned": False,
                      "orbPos": ["RIGHT","RIGHT",-121.33,9.33], "flight": True, "boat": False, "craft": False},
            "paper": {"Player-1": {"cash": 777, "positions": {}, "history": {}, "realized": 0}}}
        session.setUp()
        self.addCleanup(session.doCleanups)
        session.enable_timers()
        session.lua.execute(Path(__file__).with_name("test_watch_ui.lua").read_text("utf-8"))
        session.lua.execute("""
          enterWorld()
          local o,c,w=SATLOOTStockOrb,SATLOOTStockPreview,WoWStockVoiceSettings.watch
          assert(o.shown and c.shown and w.pinned and not w.hidden and w.orbLocked)
          assert(o.point[4]==-121.33 and o.point[5]==9.33)
          assert(w.list[1]=="sh603986" and #w.list==1 and WoWStockVoiceSettings.paper["Player-1"].cash==777)
          assert(w.flight and not w.boat and not w.craft)
          local cmd=SlashCmdList.WOWSTOCKVOICE
          cmd("panel")
          local p=SATLOOTStockPanel
          p.chatButton:Click()
          click(p,"关闭")
          o:Run("OnLeave")
          assert(o.shown and c.shown and w.pinned)
          assertPrivate()
        """)

    def test_no_single_toolbar_click_can_hide_the_orb(self):
        self.lua.execute("""
          cmd("add 603986")
          cmd("pin on"); cmd("pin on")
          cmd("panel")
          local p,c=SATLOOTStockPanel,SATLOOTStockPreview
          assert(cfg.pinned and c.shown)
          assert(p.pinButton.caption.text=="改为悬停")
          p.pinButton:Click()
          assert(orb.shown and not c.shown and p.pinButton.caption.text=="固定小窗")
          p.pinButton:Click()
          p.lockButton:Click()
          assert(orb.shown and c.shown and not cfg.orbLocked)
          orb:Run("OnDragStart")
          assert(orb.moving and c.shown)
          orb:SetPoint("RIGHT",UIParent,"RIGHT",-101,111)
          orb:Run("OnDragStop")
          assert(c.shown and cfg.orbPos[3]==-101)
          p.lockButton:Click()
          cmd("hide")
          assert(not orb.shown and not c.shown and cfg.hideConfirmed)
          p.pinButton:Click()
          assert(orb.shown and c.shown and cfg.pinned and not cfg.hideConfirmed)
          p:Run("OnDragStart")
          orb:Run("OnLeave")
          click(p,"关闭")
          assert(orb.shown and c.shown)
          cmd("panel")
          cmd("hide"); click(p,"找回悬浮窗"); click(p,"找回悬浮窗")
          click(p,"关闭")
          assert(cfg.pinned and not cfg.hidden and orb.shown and c.shown and not cfg.orbPos)
          assert(#cfg.list==1 and cfg.list[1]=="sh603986")
          cmd("pin off"); cmd("pin off")
          assert(orb.shown and not c.shown and not cfg.pinned)
          assertPrivate()
        """)

    def test_search_exchange_selection_reorder_and_remove(self):
        self.lua.execute("""
          cmd("")
          p=SATLOOTStockPanel
          find("长虹")
          assert(p.lines[4].shown and not p.lines[5].shown and #cfg.list==0)
          find("常山")
          assert(p.lines[2].shown and not p.lines[3].shown)
          find("000001")
          assert(p.lines[1].ticker=="sz000001" and p.lines[2].ticker=="sh000001")
          assert(p.lines[1].change.text:find("57dc9c") and p.lines[2].price.text:find("点"))
          p.lines[1].add:Click()
          p.lines[1].add:Click()
          p.lines[2].add:Click()
          assert(#cfg.list==2)
          p.home:Click()
          p.lines[2].top:Click()
          assert(cfg.list[1]=="sh000001")
          p.lines[1]:Run("OnEnter")
          assert(GameTooltip.title:find("上证指数"))
          p.lines[1]:Run("OnLeave")
          assert(not GameTooltip.owner)
          p.lines[2].del:Click()
          assert(#cfg.list==1)
          find("沪深300ETF")
          assert(p.next.shown and p.number.text:find("1 / "))
          p.next:Click()
          assert(p.number.text:find("2 / "))
          p:Run("OnMouseWheel",1)
          assert(p.number.text:find("1 / "))
          find("ZZZZZinvalid")
          assert(p.empty.text:find("没有匹配") and not p.lines[1].shown)
          find("SH000001")
          assert(p.lines[1].ticker=="sh000001" and p.lines[1].add.caption.text:find("已加入"))
          cmd("del SH000001")
          assert(#cfg.list==0 and loadCalls==1)
          assertPrivate()
        """)

    def test_shift_click_and_one_timer_across_multiple_views(self):
        self.lua.execute("""
          shift=true
          clickLink("wowstockvoice:sh603986","","LeftButton")
          clickLink("wowstockvoice:sh603986","","LeftButton")
          clickLink("wowstockvoice:000001","","LeftButton")
          shift=false
          assert(#cfg.list==2 and not loadCalls)
          orb:Click("RightButton")
          card=SATLOOTStockPreview
          assert(card.shown and cfg.pinned and card.lines[1].price.text:find("221.00"))
          cmd("panel")
          p=SATLOOTStockPanel
          assert(p.lines[1].change.text:find("ff7771"))
          for i=1,10 do orb:Run("OnEnter"); orb:Run("OnLeave") end
          assert(loadCalls==1)
          advance(181)
          assert(loadCalls==1 and card.lines[1].time.text:find("缓存"))
          advance(43)
          assert(loadCalls==2 and card.lines[1].price.text:find("222.00"))
          assert(p.lines[1].price.text:find("222.00") and not p.lines[1].time.text:find("缓存"))
          cmd("603986")
          assert(loadCalls==2)
          click(p,"关闭")
          assert(card.shown)
          orb:Click("RightButton")
          assert(not card.shown)
          advance(800)
          assert(loadCalls==2)
          assertPrivate()
        """)

    def test_empty_and_paged_preview(self):
        self.lua.execute("""
          for _,v in ipairs({"603986","SZ000001","SH000001","510300","159915","161725","508000","113052"}) do
            cmd("add "..v)
          end
          assert(#cfg.list==8 and not loadCalls)
          orb:Run("OnEnter")
          card=SATLOOTStockPreview
          assert(card.lines[4].price.text:find("暂无报价"))
          orb:Run("OnMouseWheel",-1)
          assert(card.lines[1].code.text:find("SH508000") and not card.lines[3].shown)
          orb:Run("OnLeave")
          for _,v in ipairs({"600127","601919","002603"}) do cmd("add "..v) end
          cmd("")
          p=SATLOOTStockPanel
          p.next:Click()
          assert(p.lines[1].ticker=="sz002603")
          p.lines[1].del:Click()
          assert(p.lines[1].ticker=="sh603986" and not p.next.shown)
          assertPrivate()
        """)

    def test_chat_settings_and_help_do_not_publish(self):
        self.lua.execute("""
          cmd("")
          p=SATLOOTStockPanel
          p.chatButton:Click()
          assert(p.chat.shown and links("603986")=="sh603986")
          p.chat.guild:Click()
          assert(links("603986")=="" and WoWStockVoiceSettings.sender=="Player-1")
          p.chat.guild:Click()
          p.chat.groups:Click()
          p.chat.public:Click()
          assert(WoWStockVoiceSettings.groups and WoWStockVoiceSettings.public)
          p.chat.auto:Click()
          assert(not WoWStockVoiceSettings.sender)
          p.chat.auto:Click()
          assertPrivate()
          click(p.chat,"返回行情")
          p.helpButton:Click()
          assert(p.help.shown)
          click(p.help,"/wstock add 510300")
          assert(draft=="/wstock add 510300" and #cfg.list==0)
          click(p.help,"/wstock auto off")
          assert(draft=="/wstock auto off" and WoWStockVoiceSettings.sender=="Player-1")
          click(p.help,"/wstock reply 603986")
          assert(draft=="/wstock reply 603986" and #sent==0 and not loadCalls)
          cmd("help")
          assert(p.help.shown and SLASH_WOWSTOCKVOICE2=="/wst")
        """)

    def test_combat_denial_and_single_read_after_combat(self):
        self.lua.execute("""
          cmd("add 603986")
          combat=true; combatBlock="deny"
          cmd("pin")
          cmd("watch")
          p=SATLOOTStockPanel
          assert(loadCalls==1 and p.status.text:find("脱战后更新"))
          advance(230)
          assert(loadCalls==1)
          combat=false
          events.OnEvent(frame,"PLAYER_REGEN_ENABLED")
          assert(loadCalls==2 and p.lines[1].price.text:find("222.00"))
          assertPrivate()
        """)

    def test_dual_market_tabs_separate_favourites_and_cancel_order(self):
        self.prepare_day()
        self.lua.execute("""
          cmd("add AZ006"); cmd("add 601919"); cmd("add AZ002"); cmd("add 603986")
          cmd("pin on")
          local c=SATLOOTStockPreview
          assert(c.realBar.shown and c.azBar.shown and c.realBar.title.text:find("真实股票"))
          assert(c.azBar.title.text:find("艾泽拉斯交易所") and c.azBar.clock.text:find("08:00"))
          assert(c.realBar.clock.text:find("批次") and not c.realBar.clock.text:find("定价"))
          assert(c.lines[1].ticker=="sh601919" and c.lines[2].ticker=="sh603986")
          assert(c.lines[3].ticker=="az006" and c.lines[4].ticker=="az002")
          assert(not c.foot.shown and c.realBar.point[5]>c.azBar.point[5])
          assert(p.exchangeButton.active and not p.realButton.active and not p.real.shown)
          assert(p.realButton.w==p.exchangeButton.w and p.realButton.point[5]==p.exchangeButton.point[5])
          assert(p.status.text:find("势力定价") and not p.status.text:find("批次"))
          ex.rows[1].buy:Click()
          assert(ex.ticket)
          p.realButton:Click()
          assert(not ex.ticket and not ex.shown and p.real.shown and p.realButton.active)
          assert(p.h==278 and p.point[5]+p.h/2==273)
          assert(p.status.point[3]=="BOTTOMLEFT" and p.prev.point[3]=="BOTTOMLEFT")
          assert(p.lines[1].ticker=="sh601919" and p.lines[2].ticker=="sh603986" and not p.lines[3].shown)
          p.lines[2].top:Click()
          assert(c.lines[1].ticker=="sh603986" and c.lines[3].ticker=="az006")
          find("006")
          for i=1,10 do assert(not p.lines[i].shown or p.lines[i].ticker:sub(1,2)~="az") end
          p.home:Click()
          p.exchangeButton:Click()
          assert(ex.shown and ex.rows[6].ticker=="az006" and p.h==486 and p.point[5]+p.h/2==273)
          ex.rows[6].add:Click()
          assert(#cfg.list==3 and c.lines[3].ticker=="az002")
          p.realButton:Click(); find("AZ006")
          assert(ex.shown and ex.focus=="az006")
          p.realButton:Click(); p.chatButton:Click(); p.exchangeButton:Click()
          assert(ex.shown and not p.chat.shown and p.exchangeButton.active)
          assert(#a.history==0 and loadCalls==1)
          assertPrivate()
        """)

    def test_both_groups_fit_six_rows_and_reach_every_symbol(self):
        self.prepare_day()
        self.lua.execute("""
          for _,v in ipairs({"603986","SZ000001","SH000001","510300","159915","161725","508000","113052"}) do
            cmd("add "..v)
          end
          for i=1,10 do cmd("add "..string.format("AZ%03d",i)) end
          cmd("pin on")
          local c=SATLOOTStockPreview
          local seen={}
          for page=1,4 do
            assert(c.realBar.shown and c.azBar.shown)
            for _,row in ipairs(c.lines) do if row.shown then seen[row.ticker]=true end end
            orb:Run("OnMouseWheel",-1)
          end
          for _,key in ipairs(cfg.list) do assert(seen[key],key) end
          assert(c.h<=213 and #cfg.list==18)
          assertPrivate()
        """)

    def test_unpin_closes_before_mouse_leaves_orb(self):
        self.lua.execute("""
          cmd("add 603986")
          orb.over=true; orb:Run("OnEnter")
          local c=SATLOOTStockPreview
          local function right()
            orb:Run("OnMouseDown","RightButton"); orb:Click("RightButton")
          end
          right(); assert(cfg.pinned and c.shown)
          right()
          assert(not cfg.pinned and not c.shown and orb.shown)
          local reads=loadCalls
          orb:Run("OnEnter"); orb:Run("OnMouseWheel",1)
          events.OnEvent(frame,"PLAYER_REGEN_ENABLED")
          advance(250)
          assert(not c.shown and loadCalls==reads)
          right(); assert(cfg.pinned and c.shown)
          shift=true; right()
          assert(not cfg.pinned and not c.shown)
          shift=false
          orb.over=false; orb:Run("OnLeave"); advance(0.3)
          assert(not c.shown)
          orb.over=true; orb:Run("OnEnter")
          assert(c.shown and not cfg.pinned and c.passThrough[1]=="RightButton")
          cmd("pin on"); cmd("pin off")
          assert(not c.shown and orb.shown and not cfg.pinned)
          cmd("panel"); local p=SATLOOTStockPanel
          p.pinButton:Click(); assert(c.shown and cfg.pinned)
          p.pinButton:Click(); assert(not c.shown and not cfg.pinned and p.shown)
          click(p,"关闭"); assert(not c.shown and #cfg.list==1)
          assertPrivate()
        """)

    def test_pinned_preview_right_click_only_unpins(self):
        self.lua.execute("""
          cmd("add AZ006"); cmd("pin on")
          local c=SATLOOTStockPreview
          assert(c.clicks[2]=="RightButtonUp" and c.passThrough[1]=="MiddleButton")
          orb:Run("OnEnter"); orb:Run("OnLeave"); advance(0.1)
          c:Run("OnEnter"); c.lines[1].over=true
          c:Run("OnMouseDown","RightButton"); c:Click("RightButton")
          assert(orb.shown and not c.shown and not cfg.pinned and not SATLOOTStockPanel)
          advance(0.5); assert(not c.shown)
          orb:Run("OnEnter")
          assert(c.shown and c.passThrough[1]=="RightButton")
          c:Run("OnMouseDown","RightButton"); c:Click("RightButton")
          assert(c.shown and not cfg.pinned and not SATLOOTStockPanel)
          assert(#cfg.list==1 and cfg.list[1]=="az006"); assertPrivate()
        """)

    def test_click_preview_regions_and_hover_gap(self):
        self.lua.execute("""
          cmd("add 601919"); cmd("add 000066"); cmd("add AZ006")
          orb:Run("OnEnter")
          local c=SATLOOTStockPreview
          assert(c.kind=="Button" and c.mouse and c.clicks[1]=="LeftButtonUp")
          assert(c.passThrough[1]=="RightButton")
          orb:Run("OnLeave"); advance(0.12)
          assert(c.shown and not cfg.pinned)
          c:Run("OnEnter"); advance(0.4)
          assert(c.shown and not SATLOOTStockPanel)
          local function selectRow(f)
            f.over=true
            c:Run("OnMouseDown","LeftButton"); c:Run("OnMouseUp","LeftButton"); c:Click()
            f.over=false
          end
          selectRow(c.lines[3])
          local p=SATLOOTStockPanel
          assert(p.shown and p.exchange.shown and p.exchange.focus=="az006")
          assert(not p.exchange.ticket and not cfg.pinned)
          selectRow(c.realBar)
          assert(p.shown and p.real.shown and not p.exchange.shown and p.lines[1].ticker=="sh601919")
          selectRow(c.azBar)
          assert(p.exchange.shown and not p.exchange.focus and not p.exchange.ticket)
          selectRow(c.lines[2])
          assert(p.real.shown and p.previewFocus=="sz000066" and p.lines[2].name.text:find("71e2ce"))
          assert(#cfg.list==3)
          p.chatButton:Click()
          selectRow(c.lines[1])
          assert(not p.chat.shown and p.previewFocus=="sh601919")
          c:Run("OnLeave"); advance(0.3)
          assert(not c.shown and p.shown and not cfg.pinned)
          click(p,"关闭"); assertPrivate()
        """)

    def test_click_paged_preview_and_empty_surface(self):
        self.lua.execute("""
          cmd("pin on")
          local c=SATLOOTStockPreview
          c:Run("OnMouseDown","LeftButton"); c:Click()
          local p=SATLOOTStockPanel
          assert(p.shown and p.real.shown and p.empty.text:find("还没有自选"))
          click(p,"关闭")
          for _,v in ipairs({"603986","SZ000001","SH000001","510300","159915","161725","508000","113052","600127","601919","NVDA","QQQ"}) do cmd("add "..v) end
          orb:Run("OnMouseWheel",-1)
          assert(c.lines[5].ticker=="usnvda")
          c.lines[5].over=true
          c:Run("OnMouseDown","LeftButton"); c:Click()
          assert(p.shown and p.lines[1].ticker=="usnvda" and p.lines[1].name.text:find("71e2ce"))
          assert(p.number.text:find("2 / 2") and #cfg.list==12 and c.shown)
          click(p,"关闭")
          assert(not p.shown and c.shown and cfg.pinned)
          c:Run("OnMouseDown","LeftButton"); c:Run("OnDragStart"); c:Run("OnMouseUp","LeftButton"); c:Click()
          assert(not p.shown and not orb.moving)
          assertPrivate()
        """)

    def test_shift_drag_card_preserves_capture_and_deliberate_clicks(self):
        self.lua.execute("""
          cmd("pin on")
          local c=SATLOOTStockPreview
          local function modifier(down)
            shift=down
            events.OnEvent(frame,"MODIFIER_STATE_CHANGED","LSHIFT",down and 1 or 0)
          end
          assert(c.mouse)
          c:Run("OnDragStart"); assert(not orb.moving)
          modifier(true); assert(c.mouse)
          c:Run("OnDragStart")
          assert(orb.moving and c.shown and c.point[2]==orb)
          local dock=c.point[1]
          orb.cx=675; orb.cy=550
          orb:SetPoint("CENTER",UIParent,"CENTER",-45,125)
          modifier(false)
          assert(c.mouse and orb.moving)
          c:Run("OnMouseUp","LeftButton"); c:Run("OnDragStop")
          c:Click()
          assert(c.mouse and not orb.moving and c.shown and c.point[1]==dock and not SATLOOTStockPanel)
          assert(cfg.orbPos[3]==-45 and cfg.orbPos[4]==125)
          orb:Run("OnMouseDown","LeftButton"); modifier(true); orb:Run("OnDragStart")
          orb.cx=49; orb:SetPoint("LEFT",UIParent,"LEFT",25,50)
          orb:Run("OnDragStop"); modifier(false)
          orb:Run("OnClick","LeftButton")
          assert(not SATLOOTStockPanel and c.mouse and c.point[1]:find("LEFT"))
          orb:Run("OnMouseDown","LeftButton"); orb:Click()
          assert(SATLOOTStockPanel.shown and cfg.orbPos[3]==25)
          cmd("pin off")
          orb:Run("OnEnter"); modifier(true); orb:Run("OnLeave")
          assert(c.shown and c.mouse)
          modifier(false); assert(not c.shown)
          assertPrivate()
        """)

    def test_scoped_font_sizes_and_fallback(self):
        self.lua.execute("""
          cmd(""); cmd("pin on")
          local c,p=SATLOOTStockPreview,SATLOOTStockPanel
          assert(cfg.fontSize==11 and p.input.fontsize==12 and c.lines[1].price.fontsize==11)
          assert(p.input.face:find("ARHei") and p.realButton.caption.fontsize==13)
          local width=p.realButton.w
          for i=1,4 do p.fontDown:Click() end
          assert(p.input.fontsize==11 and c.lines[1].price.fontsize==10 and p.realButton.w==width)
          p.exchangeButton:Click()
          assert(p.exchange.rows[1].price.fontsize==10)
          for i=1,6 do p.fontUp:Click() end
          assert(cfg.fontSize==13 and c.lines[1].price.fontsize==13 and p.exchange.amount.fontsize==14)
          fontUnavailable=true; p.fontDown:Click()
          assert(p.input.face:find("ARKai") and p.realButton.caption.fontsize==14)
          assertPrivate()
        """)

    def test_post_close_price_and_frozen_intraday_are_distinct(self):
        self.lua.execute("""
          now=now-now%86400+7*3600+36*60
          local batch=now-180
          readSlot=function()
            return string.format("WoWStockVoiceSlotData={name=(...),batch=%d,snapshot=%d,written=%d," ..
              "count=2,rows=[[\\n\\nsh601919,18130000,-110000,%d\\nsh603986,221000000,1200000,%d\\n]]}",
              batch,batch+23,batch+27,batch-9,now-3600)
          end
          cmd("add 601919"); cmd("add 603986"); cmd("pin on"); cmd("watch")
          local p,c=SATLOOTStockPanel,SATLOOTStockPreview
          assert(c.lines[1].time.text:find("收盘 15:32:51") and not p.lines[1].time.text:find("缓存"))
          assert(c.lines[2].time.text:find("缓存") and p.lines[2].time.text:find("缓存"))
          assert(c.realBar.clock.text:find("末批 15:33") and p.status.text:find("已收盘"))
          cmd("601919")
          assert(notices[#notices-1]:find("收盘后报价") and notices[#notices-1]:find("15:32:51"))
          assertPrivate()
        """)

    def test_reopen_settings_and_help_without_loading(self):
        session = base.Quotes()
        session.initial_settings = {"sender": "Player-1", "groups": True,
            "watch": {"list": ["sh603986", "sh603986", "bogus", "sz000001"], "hidden": True, "hideConfirmed": True,
                      "orbPos": ["CENTER", "CENTER", 66, 77], "panelPos": ["CENTER", "CENTER", 8, 9]}}
        session.setUp()
        self.addCleanup(session.doCleanups)
        session.enable_timers()
        session.lua.execute(Path(__file__).with_name("test_watch_ui.lua").read_text("utf-8"))
        session.lua.execute("""
          enterWorld()
          assert(WoWStockVoiceSettings.groups and not SATLOOTStockOrb.shown)
          assert(#WoWStockVoiceSettings.watch.list==2)
          assert(SATLOOTStockOrb.point[4]==66 and SATLOOTStockOrb.point[5]==77)
          SlashCmdList.WOWSTOCKVOICE("help")
          local p=SATLOOTStockPanel
          assert(p.point[4]==8 and p.point[5]==9 and p.help.shown and not loadCalls)
          click(p.help,"返回行情")
          assert(loadCalls==1 and p.lines[2].ticker=="sz000001")
          UIParent:SetSize(610,360)
          SlashCmdList.WOWSTOCKVOICE("panel")
          assert(p.w*p.scale<=610 and p.h*p.scale<=360)
          assertPrivate()
        """)


if __name__ == "__main__":
    unittest.main()
