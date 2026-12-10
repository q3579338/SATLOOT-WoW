-- A module only runs once per UI session. Hold just the latest text block and
-- decode the requested ticker on demand, without parsing thousands of tables in chat.
local _, ns = ...
local function L(s) return ns.L and ns.L(s) or s end
local total, used = 96, 0
local data, lastAttempt, lastPeriod, lastRead, started, verified
local periodReads = 0
local detail = L("等待首次查询")
local retryAfterCombat = false
local unchanged = 0
local decoded = {}
local lastMode

local function period(now)
  local beijing = now + 28800
  local day = math.floor(beijing / 86400)
  local weekday = (day + 4) % 7
  local minute = math.floor(beijing % 86400 / 60)
  if weekday == 0 or weekday == 6 then return day * 10 end
  if minute < 565 then return day * 10 end
  if minute < 695 then return day * 10 + 1, true end
  if minute < 775 then return day * 10 + 2, false, true end
  if minute < 935 then return day * 10 + 3, true end
  return day * 10 + 4
end

local function clock(stamp)
  return date("!%Y-%m-%d %H:%M:%S", stamp + 28800)
end

-- Allocate extra probes only out of reads saved by quiet chat. Keep enough
-- for the rest of the A-share session, lunch, and the last two closing reads.
local function spareRead(now, midnight)
  local seconds = now - midnight
  local remaining = math.ceil(math.max(0, 905 * 60 - math.max(775 * 60, seconds)) / 180) + 2
  if seconds < 695 * 60 then
    remaining = remaining + math.ceil((695 * 60 - seconds) / 180) + 5
  end
  return total - used > remaining
end

-- The status line and the loader must use the same schedule.
local function nextDomestic(now)
  if not lastAttempt or now < lastAttempt then return now end
  local earliest = lastAttempt + 180
  local key, active, lunch = period(now)
  -- If chat ran continuously all day, reserve the last reads for the
  -- closing prices and the end of the repo session.
  local midnight = now - (now + 28800) % 86400
  if key == lastPeriod and active and now >= midnight + 900 * 60 and used >= total - 2 then
    return math.max(earliest, midnight + (used == total - 2 and 910 or 935) * 60)
  end
  if active and key == lastPeriod and data and lastRead == lastAttempt and unchanged < 2 then
    -- All clients use the server's three-minute boundary. Leave 45 seconds
    -- for collection, download and publication instead of waiting three more
    -- minutes after a late read. Older files still use the generation time.
    local target = data.batch and data.batch + 180 + 45 or data.snapshot + 195
    if data.batch and target > lastAttempt and target >= earliest then return target end
    if spareRead(now, midnight) then
      if target > lastAttempt then return math.min(earliest, math.max(lastAttempt + 10, target)) end
      return lastAttempt + (unchanged == 0 and 15 or 60)
    end
  end
  if key ~= lastPeriod or active then return earliest end
  if lunch then
    -- One retry after 3 minutes, then every 20 minutes until the afternoon.
    if periodReads < 2 then return earliest end
    return math.max(earliest, math.min(lastAttempt + 1200, midnight + 775 * 60))
  end
  local open = midnight + 565 * 60
  local boundary = now < open and period(open) ~= key and open or midnight + 86400
  return math.max(earliest, boundary)
end

-- 00:00 UTC is exactly 08:00 Beijing time. A complete, current startup
-- cache suffices all day, even when the domestic market is open.
local function nextDaily(now)
  local day = now - now % 86400
  if data and data.azDay == day then return day + 86400 end
  for i=1,10 do
    local q = WoWStockQuoteCache[string.format("az%03d",i)]
    if not q or not q.server or q.epoch~=day or not q.price or q.price<=0 then
      if now < day+45 then return day+45 end
      if not lastAttempt or lastAttempt<day or lastAttempt>now then return now end
      return lastAttempt + (now-day < 600 and 180 or 900)
    end
  end
  return day + 86400
end

local function nextWorld(now, live)
  if not lastAttempt or now<lastAttempt then return now end
  local target=lastAttempt-lastAttempt%180+45
  if target<=lastAttempt then target=target+180 end
  if data and data.worldBatch then target=math.max(target,data.worldBatch+225) end
  target=math.max(lastAttempt+15,target)
  if live then return target end
  -- US cash markets only. This UTC window covers both DST and standard
  -- time plus late index prints. Don't burn slots on a closed watchlist.
  for _=1,5 do
    local day=math.floor(target/86400)
    local weekday=(day+4)%7
    if weekday==0 or weekday==6 or target%86400>=22*3600+1800 then
      target=(day+1)*86400+13*3600+1800+45
    else
      return math.max(target,day*86400+13*3600+1800+45)
    end
  end
  return target
end

local function nextAutomatic(now, mode)
  if type(mode)=="table" then
    local due=nextWorld(now,mode.live)
    if mode.cn then due=math.min(due,nextDomestic(now)) end
    if mode.az then due=math.min(due,nextDaily(now)) end
    return due
  end
  if mode == "az" then return nextDaily(now) end
  if mode == "both" then return math.min(nextDaily(now),nextDomestic(now)) end
  return nextDomestic(now)
end

local function refresh(now, manual, continuous)
  lastMode=continuous
  local key = period(now)
  local inCombat = InCombatLockdown and InCombatLockdown()
  if retryAfterCombat then
    if inCombat then return end
    retryAfterCombat = false
  elseif manual then
    if lastAttempt and now >= lastAttempt and now - lastAttempt < 10 then return L("刚刚检查过，请稍后再试。") end
  elseif now < nextAutomatic(now, continuous) then return end
  if used >= total then detail = L("本次登录的按需模块已用完，保留最后报价") return end
  local load = C_AddOns and C_AddOns.LoadAddOn or LoadAddOn
  local loaded = C_AddOns and C_AddOns.IsAddOnLoaded or IsAddOnLoaded
  if not load then detail = L("客户端没有按需加载接口") return end
  local name
  repeat
    used = used + 1
    name = string.format("WoWStockVoice_Data%02d", used)
  until used == total or not loaded or not loaded(name)
  if loaded and loaded(name) then detail = L("本次登录的按需模块已用完") return end
  -- These modules only assign a data table. Let the client decide whether
  -- this load is allowed. Never repeat a failed load during the same fight.
  WoWStockVoiceSlotData = nil
  local ok, success, reason = pcall(load, name)
  local packet = WoWStockVoiceSlotData
  WoWStockVoiceSlotData = nil
  if inCombat and (not ok or not success or not packet) then
    if loaded and not loaded(name) then used = used - 1 end
    retryAfterCombat = true
    detail = L("战斗中未能读取 ") .. name .. L("，暂用缓存")
    return
  end
  periodReads = key == lastPeriod and periodReads + 1 or 1
  lastAttempt, lastPeriod = now, key
  if not ok or not success then
    detail = L("加载失败 ") .. name .. " " .. tostring(ok and reason or "ERROR")
    lastPeriod = nil
    return
  end
  if type(packet) ~= "table" or packet.name ~= name or type(packet.snapshot) ~= "number"
      or type(packet.written) ~= "number" or type(packet.rows) ~= "string"
      or type(packet.count) ~= "number" or packet.count < 1 or packet.count > 10000
      or #packet.rows < 16 or #packet.rows > 800000 or packet.rows:sub(-1) ~= "\n"
      or packet.snapshot <= 0 or packet.written <= 0 or packet.written > now + 60
      or packet.snapshot > now + 60 or packet.snapshot > packet.written + 60 then
    detail = L("数据尚未写入或校验失败，保留缓存")
    lastPeriod = nil
    return
  end
  if packet.batch ~= nil and (type(packet.batch) ~= "number" or packet.batch <= 0
      or packet.batch % 180 ~= 0 or packet.batch > packet.snapshot) then
    detail = L("批次时间异常，保留缓存")
    return
  end
  if packet.azDay ~= nil and (type(packet.azDay) ~= "number" or packet.azDay <= 0
      or packet.azDay % 86400 ~= 0 or packet.azDay > packet.snapshot) then
    detail = L("势力定价时间异常，保留缓存")
    return
  end
  if packet.worldBatch ~= nil and (type(packet.worldBatch)~="number" or packet.worldBatch<=0
      or packet.worldBatch%180~=0 or packet.worldBatch>packet.snapshot) then
    detail=L("海外行情批次异常，保留缓存")
    return
  end
  if data and (packet.snapshot < data.snapshot or (data.batch and packet.batch and packet.batch < data.batch)) then
    detail = L("忽略较早的快照")
    return
  end
  unchanged = data and packet.snapshot == data.snapshot and unchanged + 1 or 0
  data, lastRead = packet, now
  decoded = {}
  local batch = data.batch and (L("批次 ") .. clock(data.batch):sub(12, 16) .. " · ") or ""
  if data.worldBatch then batch=batch..L("海外 ")..clock(data.worldBatch):sub(12,16).." · " end
  detail = batch .. L("快照 ") .. clock(data.snapshot) .. L("（北京）") .. (inCombat and L(" · 战斗中读取成功") or "")
  if started and packet.written > started + 2 then verified = true end
  if WoWStockVoiceSettings then
    WoWStockVoiceSettings.slotCheck = { loaded = now, written = data.written, snapshot = data.snapshot,
      session = started, batch = data.batch, count = data.count, used = used, verified = verified or false }
  end
end

function ns.beginQuotes(now)
  started = now
  detail=L("等待首次查询")
end

function ns.localeChanged()
  if not data then detail=L("等待首次查询"); return end
  detail=L("快照 ")..clock(data.snapshot)..L("（北京）")
end

function ns.refreshQuotes(now)
  return refresh(now, true)
end

function ns.onCombatEnd()
  -- Refresh the data only. Do not re-send an earlier guild message.
  if retryAfterCombat then refresh(GetServerTime()) end
end

function ns.readSchedule(now)
  local previous = lastRead and clock(lastRead):sub(12) or L("尚未成功")
  local written = data and (L(" · 本机写入 ") .. clock(data.written):sub(12)) or ""
  local due = nextAutomatic(now,lastMode)
  local nextTime = due > now and clock(due):sub(12) .. L(" 后有查询时读取") or L("下次查询时可读取")
  if used >= total then nextTime = L("模块已用完")
  elseif retryAfterCombat then nextTime = L("脱战后自动补读") end
  return L("上次读取 ") .. previous .. written .. " · " .. nextTime .. L("（北京时间）")
end

function ns.quoteStatus()
  local mode = verified and L("已读到登录后写入的数据") or L("等待登录后新数据")
  local quotes = data and (" · " .. data.count .. L(" 条报价")) or ""
  return string.format(L("按需加载 %d/%d · %s%s · %s"), used, total, detail, quotes, mode)
end

-- A panel draw shares one refresh across every visible row and the chat links.
-- A collapsed orb never calls this function. Do not force a manual reload.
function ns.watchBatch(now, request, continuous)
  if request and used < total then refresh(now, false, continuous) end
  local due, pause
  if used >= total then pause = L("本次读取次数已用完")
  elseif retryAfterCombat then pause = L("脱战后更新")
  elseif not (C_AddOns and C_AddOns.LoadAddOn or LoadAddOn) then pause = L("仅本地缓存")
  else due = nextAutomatic(now, continuous) end
  return data and data.batch, data and data.snapshot, due, used, total, pause, data and data.worldBatch
end

function ns.cachedQuote(ticker, now)
  local old = WoWStockQuoteCache[ticker]
  if not data or decoded[ticker] then return old end
  decoded[ticker] = true
  local _, start = data.rows:find("\n" .. ticker .. ",", 1, true)
  if not start then return old end
  local line = data.rows:sub(start + 1, start + 72)
  local p, c, t, src = line:match("^(%d+),(%-?%d+),(%d+),([1-5])\n")
  if not p then p,c,t=line:match("^(%d+),(%-?%d+),(%d+)\n") end
  local price, change, epoch = tonumber(p), tonumber(c), tonumber(t)
  if not price or price <= 0 or price > 1e13 or not change or change < -1e8 or change > 1e11
      or not epoch or epoch <= 0 or epoch > now + 60 or epoch > data.snapshot + 60 then return old end
  local prev = old and old.epoch or 0
  if ticker:sub(1,2)=="az" then
    if epoch~=data.azDay or epoch%86400~=0 then return old end
    if prev%86400~=0 then prev=0 end
  end
  if prev <= now + 60 and (prev > epoch or (prev == epoch and old and old.server and not src)) then return old end
  local nextQuote = { price = price / 1e6, change = change / 1e6,
    time = clock(epoch), epoch = epoch, server = true, sourceId=tonumber(src) }
  WoWStockQuoteCache[ticker] = nextQuote
  return nextQuote
end

function ns.latestQuote(ticker, now)
  local market=ticker:sub(1,2)
  refresh(now, false, market=="us" and {live=true} or market=="az" and "az" or nil)
  return ns.cachedQuote(ticker, now)
end
