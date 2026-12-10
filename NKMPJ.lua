-- NKMPJ HUB V8.1.29.0 | ROYAL SPECTRUM | PERFORMANCE BENCHMARK PRO | ONE FILE
-- UI-only update: 184 x 120 Balanced Info Quick HUD; 270-degree Arc Gauge; existing controls and status source retained.
-- UI-only revision of V8.1.17.5; original core retained byte-for-byte.
-- Quick Eco: FX OFF/SOFT; Ambient: FX NORMAL/ELITE. Full Console retains existing FX.
-- Quick HUD: ring / clock / status / toggle / main menu / exit.
-- Exact V7.9.4 farm function restored without internal modifications.
-- V8 Premium Compact UI and Live Size operate from independent UI event listeners.
-- If the farm stops again, the Quick HUD displays the game's actual stop reason.
-- Lua syntax/static tested only; LDPlayer gameplay not yet validated.
-- NKMPJ HUB V8.1.6 | CORE HOTFIX
-- FIX: initialized missing Live Size telemetry counters in V8.1.3 hybrid core.
-- Previously first Live Size read caused nil arithmetic, and farm stopped itself.
-- No changes to click pacing, Reset/Map implementation, Mouse Override or original logo.
-- Retains compact 4-tab UI, Quick HUD, true X exit and event-driven Live Size.
-- Static and simulated checks only: Delta/LDPlayer validation pending.
-- NKMPJ HUB V8.1.6: CORE RESTORE / COMPACT UX / ORIGINAL LOGO
-- Farm click/reset/map/mouse core from user-tested V7.9.4. V8.1.x Compact UI retained.
-- Event-driven Live Size + Quick HUD, status/history adapter; automatic map SKIP one-shot until growth.
-- Developer review only; NOT validated in live Delta/LDPlayer. Preserve a working backup.
-- NKMPJ HUB V8.1.6 | RESTORE CORE + FULL COMPACT UI | ONE FILE
-- V8.1.1 display-only pass: original logo unchanged, increased visible size and smooth sampling.
-- V8.1.0 includes 12 UX/stability additions; original V7.9.11 farm engine intact.
-- UI/UX only on tested V7.9.11 core: compact-only window (~339px on common desktop),
-- 4 themed icon tabs, organized Home/Stats/System/Style, cleaner status/control cards,
-- full-precision live size, on-demand detailed analytics, and advanced command deck.
-- Keeps the V7.9.11 click, map/reset, live binding, pointer override and shutdown logic.
-- No graphics override, no FPS unlock, no additional farm or render loops.
-- Built on V7.9.11 CLEAN STABLE. No POTATO or FPS-unlocker code.
-- 12-integrated upgrades: frame-gap telemetry, map transition timing,
-- bounded memory sampling, connection retirement, duplicate-command guards,
-- weak GUI text-cache, visible-only render, bounded event logger,
-- Text-changed Live Size, diff-only UI writes, transition phase protection,
-- and low-frequency health samples on the existing 2-second telemetry tick.
-- Live size is event-driven + the existing 10Hz fallback; UI paint is coalesced
-- to <=60Hz to protect flow click timing. Zero does not wait for a throttle.
-- NO additional farm click loop and NO forced graphics/frame-rate changes.
-- Restores the proven pre-graphics runtime; graphics feature is fully removed.
-- V7.9.7 farm engine unchanged. Quick HUD alone receives snapshots in Quick mode;
-- the hidden Full Console is not repainted until opened. No Quick title animation.
-- Quick HUD X uses the same full destructor as Full Console X (stops automation).
-- The Quick minus still minimizes to mini orb, while square opens Full Console.
-- Conservative performance pass over V7.9.6.1: one instance, bounded GUI cache,
-- telemetry piggybacked on existing callbacks, snapshot-only HUD benchmarking.
-- LIVE SIZE follows event-driven game Text changes; chart and heavy HUD stay mouse-wake only.
-- Click cadence, reset/map execution, and mouse override remain unchanged.
-- Built from V7.9.5; never touch its click timing, auto reset/map, or mouse pause detection.
-- V7.9.11: live CURRENT SIZE is event-driven; chart and heavy stats stay mouse-wake only.
-- Faster recovery is bounded: still require two consecutive zero reads and SKIP GUI event.
-- Core remains active while idle; rate samples collected every 2s without drawing. Backup: V7.9.5.
-- Built on V7.9.3 (120 CPS tested). Five additions: click cadence, guard,
-- seamless recovery, low-overhead progress sampling, opt-in experimental rates high-speed lab.
-- Laboratory rates are NEVER enabled automatically; real growth is authoritative.
-- Stable backup: V7.9.3. Game/Delta/LDPlayer live validation still required.
-- BASE: V7.8.6 CELESTIAL LUXE (same proven Auto Farm / Auto Reset / Auto Map).
-- REMOVED: Map Finder / Map IQ / Map Auditor / automatic map voting / auto rewards.
-- DEFAULT: existing STABLE profile (55 clicks/s, 7s stall probe, 10s grace, 30s map cooldown).
-- The GUI, existing farm/reset/skip implementation, and manual reward collection are preserved.
-- V7.9.2 proven manual mouse override preserved: player movement pauses; idle 3s resumes.
-- V7.9.5 Adaptive Turbo measures REAL size gain (not desired CPS), tests 55..120 CPS,
-- selects a conservative winner only with enough valid evidence; otherwise defaults to 55.
-- No reward claiming, voting, map-name scanner, unbounded click flooding, or extra farm thread.
-- Note: Roblox Android on LDPlayer may not expose all Windows desktop mouse movement to UserInputService.
-- Live Delta/LDPlayer testing is required.
-- Single-instance session guard. The earlier V7.9.x UI destructor already
-- retires legacy sessions; this key makes V7.9.7 repeated injection explicit.
local SESSION_KEY='NKMPJ_TITAN_ACTIVE_SESSION'
local previousSession=rawget(_G,SESSION_KEY)
if type(previousSession)=='table' then
 if type(previousSession.shutdown)=='function' then
  local ok,err=pcall(previousSession.shutdown)
  if not ok then warn('NKMPJ previous session shutdown: '..tostring(err)) end
 end
 previousSession.alive=false
end
local titanSession={alive=true,version='8.1.25.1',startedAt=os.clock()}
_G[SESSION_KEY]=titanSession
-- On re-execute, shut down the PREVIOUS UI/core BEFORE the new farm core binds keys.
do
 local retired={}
 for _,key in ipairs({'NKMPJ_V71_UI','NKMPJ_V7_UI'}) do
  local prior=rawget(_G,key)
  if type(prior)=='table' and type(prior.destroy)=='function' and not retired[prior] then
   retired[prior]=true
   local ok,err=pcall(prior.destroy)
   if not ok then warn('NKMPJ previous UI cleanup: '..tostring(err)) end
  end
 end
 -- The old UI destructor also shuts down its farm core. Remove the stale pointer
 -- so startup will not shut it down a second time or unbind newly registered keys.
  -- If the separate V2 map scanner was used, retire only that diagnostic
  -- overlay.  It is not part of the farm core and must not keep scanning.
  local oldScanner=rawget(_G,'NKMPJ_MAP_SCANNER_PRO')
  if type(oldScanner)=='table' and type(oldScanner.destroy)=='function' then
   local ok,err=pcall(oldScanner.destroy)
   if not ok then warn('NKMPJ scanner cleanup: '..tostring(err)) end
  end
  _G.NKMPJ_MAP_SCANNER_PRO=nil
  pcall(function()
   local player=game:GetService('Players').LocalPlayer
   local root=player and player:FindFirstChildOfClass('PlayerGui')
   local scannerGui=root and root:FindFirstChild('NKMPJ_MapScannerPro')
   if scannerGui then scannerGui:Destroy() end
  end)
 local oldcore=rawget(_G,'ETW_HUB_TH')
 if type(oldcore)=='table' and oldcore.alive==false then _G.ETW_HUB_TH=nil end
end
-- Preserve original proven farm engine; entirely new UI.
-- NKMPJ HUB V6.7 | ORION x CRYPGAME | FULL SINGLE LUA
-- NKMPJ HUB V6.6 | ONE FILE | ROYAL COMMAND CONSOLE
-- GUI redesign + embedded 512px master icon. No sound. Stable farm core unchanged.

local function bootStableFarmEngine()
-- NKMPJ HUB V5.4 | OBSIDIAN DOCK | Reference-led professional HUD
-- Based on working V5.3: replaced UI shell; preserved farm/reset/map behavior.
-- Readable source: use your own trusted GitHub Gist as the one-line loader.
local Players=game:GetService("Players")
local UIS=game:GetService("UserInputService")
local GuiService=game:GetService("GuiService")
local CAS=game:GetService("ContextActionService")
local pg=Players.LocalPlayer:WaitForChild("PlayerGui")
-- Stop the older working build before removing its window.
if _G.ETW_RUN then _G.ETW_RUN.on=false;_G.ETW_RUN.alive=false end
if _G.ETW then _G.ETW.on=false;_G.ETW.alive=false end
-- Prevent old farm loops from surviving a re-execute.
local previous=_G.ETW_HUB_TH
if previous and previous.close then pcall(previous.close) end
for _,n in ipairs({"ETW_AUTO_FIXED","ETW_FARM","ETW_HUB_TH"}) do
 local old=pg:FindFirstChild(n);if old then old:Destroy() end
end
-- AUTO is the default on every launch. A deliberate manual override is session-only.
-- Do not restore a capacity saved before a character upgrade.
local storedCap=nil
_G.ETW_MANUAL_CAP=nil
local function persistCapacity(n)
 -- Compatibility hook for the existing capacity controls; no persistent manual value.
end
local st={alive=true,on=false,eat=true,reset=true,map=true,rate=5,stalls=0,
 manualCap=storedCap,actualRate=0,clickCount=0,resetPending=false,resetTries=0,
 mapBusy=false,manualRefreshAt=nil,noticeUntil=0,generation=0,calibrating=false,
 menuPoint=_G.ETW_MENU_POINT,skipPoint=_G.ETW_SKIP_POINT,skipCalibrating=false}
_G.ETW_HUB_TH=st
-- Session counters never reset when a map changes or the sell bar returns to zero.
st.hubStartedAt=os.clock()
st.activeStart=nil
st.activeTotal=0
st.gainedSize=0
st.gainedCubes=0
st.lastTrackedSize=nil
st.lastTrackedCubes=nil
st.resetCount=0
st.mapCount=0
st.lastMapAttempt=-math.huge
st.stallProbeSeconds=5
st.stallGraceSeconds=7
st.mapAttemptCooldown=20
-- V7.9.2: Manual Override is a SOFT pause. It never toggles st.on,
-- destroys the farm coroutine, or clears session data.
st.manualEnabled=true
st.manualPaused=false
st.manualIdleSeconds=3.0
st.lastManualActivity=-math.huge
st.manualJustResumed=false
st.syntheticPointer=nil
st.lastHumanPointer=nil
-- Adaptive Turbo uses the original single farm coroutine; no extra click tasks.
st.turboEnabled=false -- turned on AFTER the startup STABLE preset is applied
st.turboPhase='OFF'
st.turboMessage='ปิด Adaptive Turbo'
st.turboGainRate=0
st.turboBestRate=120
st.turboBestGain=0
st.turboTrials=0
st.turboWindowSeconds=8
st.turboSettleSeconds=2
st.turboRetrySeconds=15
st.turboRecheckSeconds=360
-- V7.9.4: the working 120 CPS tier remains available and is the lab fallback.
-- All engine input still runs through ONE original tap coroutine.
st.speedLabEnabled=false -- opt-in; 150/180 never used automatically on startup
st.speedLabCooldownUntil=0
st.flowNextClickAt=nil
st.flowDataSamples=0
st.flowLastClickSpacing=0
st.flowReadInterval=.10 -- game GUI sampled at <= 10 Hz, not each click
st.flowLastGrowth=0
st.flowGuardHits=0
st.flowBest120Actual=0
st.flowRecovered=0
local function pauseRunTimer()
 if st.activeStart then
  st.activeTotal=st.activeTotal+math.max(0,os.clock()-st.activeStart)
  st.activeStart=nil
 end
end
local function trackProgress(p,score)
 if not st.on then return end
 if type(p)=="number" then
  if st.lastTrackedSize and p>st.lastTrackedSize then
   st.gainedSize=st.gainedSize+(p-st.lastTrackedSize)
  end
  st.lastTrackedSize=p
 end
 if type(score)=="number" then
  if st.lastTrackedCubes and score>st.lastTrackedCubes then
   st.gainedCubes=st.gainedCubes+(score-st.lastTrackedCubes)
  end
  st.lastTrackedCubes=score
 end
end
local rates={25,40,55,70,85,100,120,150,180}
local vim,vu
pcall(function()vim=game:GetService("VirtualInputManager") end)
pcall(function()vu=game:GetService("VirtualUser") end)

local function ui(class,parent,properties)
 local o=Instance.new(class)
 for k,v in pairs(properties) do o[k]=v end
 o.Parent=parent
 return o
end
-- NKMPJ HUB V5.3: CINEMATIC COMPACT / compact visual shell.
-- Core automation below this block is inherited from V5.1, unchanged.
-- NKMPJ HUB 5.4 / OBSIDIAN DOCK: entirely new compact visual shell.
-- Farm/zero-lock/map/counters below this shell remain unchanged.
local TweenService=game:GetService("TweenService")
local c={
 bg=Color3.fromRGB(7,11,20),surface=Color3.fromRGB(19,29,46),
 surface2=Color3.fromRGB(29,43,62),muted=Color3.fromRGB(146,166,190),
 white=Color3.fromRGB(242,247,255),cyan=Color3.fromRGB(55,217,244),
 mint=Color3.fromRGB(65,220,180),red=Color3.fromRGB(246,107,122),
 gold=Color3.fromRGB(239,191,106),line=Color3.fromRGB(55,83,111),
 blue=Color3.fromRGB(32,118,197),violet=Color3.fromRGB(72,99,179),
 chrome=Color3.fromRGB(198,221,239)
}
local function corner(o,r)
 return ui("UICorner",o,{CornerRadius=UDim.new(0,r or 9)})
end
local function border(o,color,alpha,thick)
 return ui("UIStroke",o,{Color=color or c.line,Transparency=alpha or .48,Thickness=thick or 1})
end
local function label(parent,value,x,y,w,h,fontSize,heavy,color)
 return ui("TextLabel",parent,{Position=UDim2.fromOffset(x,y),Size=UDim2.fromOffset(w,h),
  BackgroundTransparency=1,Text=value,TextColor3=color or c.white,
  TextSize=fontSize or 12,Font=heavy and Enum.Font.GothamBold or Enum.Font.Gotham,
  TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Center,
  TextWrapped=false,TextTruncate=Enum.TextTruncate.AtEnd})
end
local function button(value,x,y,w,h,bg,fontSize,parent)
 local o=ui("TextButton",parent,{Position=UDim2.fromOffset(x,y),Size=UDim2.fromOffset(w,h),
  Text=value,BackgroundColor3=bg or c.surface2,BackgroundTransparency=0,
  TextColor3=c.white,BorderSizePixel=0,TextSize=fontSize or 12,
  Font=Enum.Font.GothamBold,AutoButtonColor=true})
 corner(o,8)
 return o
end
local function glossy(o,left,right,angle)
 return ui("UIGradient",o,{Color=ColorSequence.new({
  ColorSequenceKeypoint.new(0,left),ColorSequenceKeypoint.new(1,right)}),Rotation=angle or 0})
end
local function thinLine(p,x,y,w,color,opacity)
 return ui("Frame",p,{Position=UDim2.fromOffset(x,y),Size=UDim2.fromOffset(w,1),
  BackgroundColor3=color or c.line,BackgroundTransparency=opacity or .35,BorderSizePixel=0})
end
local gui=ui("ScreenGui",pg,{Name="ETW_HUB_TH",ResetOnSpawn=false,
 DisplayOrder=9999,ZIndexBehavior=Enum.ZIndexBehavior.Sibling})
local view=workspace.CurrentCamera.ViewportSize
-- Compact dock: sidebar + hero, almost half the footprint of the old V5.2.
local W,H=366,305
local s=math.clamp(math.min((view.X-12)/W,(view.Y-12)/H),.7,1)
local px=math.max(4,view.X-W*s-16)
local py=math.max(4,math.min(20,view.Y-H*s-12))
local shadow=ui("Frame",gui,{Name="DockShadow",Size=UDim2.fromOffset(W+12,H+12),
 Position=UDim2.fromOffset(px-6,py+6),BackgroundColor3=Color3.fromRGB(0,3,10),
 BackgroundTransparency=.52,BorderSizePixel=0})
corner(shadow,19)
ui("UIScale",shadow,{Scale=s})
local panel=ui("Frame",gui,{Name="NKMPJ_Obsidian_Dock",Size=UDim2.fromOffset(W,H),
 Position=UDim2.fromOffset(px,py),BackgroundColor3=c.bg,BorderSizePixel=0,
 BackgroundTransparency=0,ClipsDescendants=true})
corner(panel,14)
ui("UIScale",panel,{Scale=s})
border(panel,Color3.fromRGB(96,139,169),.43,1)
glossy(panel,Color3.fromRGB(13,22,36),Color3.fromRGB(5,9,18),92)
-- Distinct vertical navigation rail with a monogram reactor.
local rail=ui("Frame",panel,{Name="DockRail",Position=UDim2.fromOffset(0,0),
 Size=UDim2.fromOffset(57,H),BackgroundColor3=Color3.fromRGB(11,20,34),BorderSizePixel=0})
glossy(rail,Color3.fromRGB(19,37,57),Color3.fromRGB(9,16,28),90)
local railDivider=ui("Frame",panel,{Position=UDim2.fromOffset(56,0),Size=UDim2.fromOffset(1,H),
 BackgroundColor3=Color3.fromRGB(48,81,106),BackgroundTransparency=.45,BorderSizePixel=0})
local crest=ui("Frame",rail,{Name="BrandMark",Position=UDim2.fromOffset(9,12),
 Size=UDim2.fromOffset(39,39),BackgroundColor3=Color3.fromRGB(16,58,77),BorderSizePixel=0})
corner(crest,11)
local logoStroke=border(crest,c.cyan,.13,1.35)
glossy(crest,Color3.fromRGB(36,122,153),Color3.fromRGB(12,37,64),60)
local monogram=label(crest,"N",0,0,39,39,23,true,c.white)
monogram.TextXAlignment=Enum.TextXAlignment.Center
local nav=ui("Frame",rail,{Name="SectionNavigation",Position=UDim2.fromOffset(5,77),
 Size=UDim2.fromOffset(47,167),BackgroundTransparency=1})
local tabMain=button("01",3,0,41,43,Color3.fromRGB(25,79,102),13,nav)
local tabDetail=button("02",3,52,41,43,Color3.fromRGB(21,34,51),13,nav)
local tabSettings=button("03",3,104,41,43,Color3.fromRGB(21,34,51),13,nav)
local tabUnderline=ui("Frame",nav,{Position=UDim2.fromOffset(0,7),
 Size=UDim2.fromOffset(2,28),BackgroundColor3=c.cyan,BorderSizePixel=0})
corner(tabUnderline,2)
label(rail,"v5.4",9,274,43,13,9,true,c.muted).TextXAlignment=Enum.TextXAlignment.Center
-- Logo strip with a short LED light trail and large readable branding.
local head=ui("Frame",panel,{Name="DragHandle",Position=UDim2.fromOffset(57,0),
 Size=UDim2.fromOffset(309,56),BackgroundColor3=Color3.fromRGB(14,26,43),
 BorderSizePixel=0,Active=true,ClipsDescendants=true})
glossy(head,Color3.fromRGB(25,45,67),Color3.fromRGB(10,20,35),5)
local brand=label(head,"NKMPJ HUB ⚡",13,5,224,29,19,true,c.white)
local subtitle=label(head,"OBSIDIAN  /  COMMAND DOCK",14,32,220,13,9,true,c.cyan)
local miniButton=button("–",246,13,26,27,Color3.fromRGB(29,49,67),16,head)
local closeButton=button("×",278,13,25,27,Color3.fromRGB(76,34,49),16,head)
local ledBack=ui("Frame",panel,{Name="LiveEdge",Position=UDim2.fromOffset(70,56),
 Size=UDim2.fromOffset(280,2),BackgroundColor3=c.cyan,BorderSizePixel=0})
local ledGradient=ui("UIGradient",ledBack,{Color=ColorSequence.new({
 ColorSequenceKeypoint.new(0,Color3.fromRGB(14,40,54)),
 ColorSequenceKeypoint.new(.44,Color3.fromRGB(38,123,160)),
 ColorSequenceKeypoint.new(.5,c.cyan),
 ColorSequenceKeypoint.new(.56,Color3.fromRGB(38,123,160)),
 ColorSequenceKeypoint.new(1,Color3.fromRGB(14,40,54))}),Offset=Vector2.new(-.25,0)})
-- Content is narrower than the outer shell. No oversized empty cards.
local mainPage=ui("Frame",panel,{Name="Overview",Position=UDim2.fromOffset(68,66),
 Size=UDim2.fromOffset(287,205),BackgroundTransparency=1})
local detailPage=ui("Frame",panel,{Name="Analytics",Position=UDim2.fromOffset(68,66),
 Size=UDim2.fromOffset(287,205),BackgroundTransparency=1,Visible=false})
local settingsPage=ui("ScrollingFrame",panel,{Name="Settings",Position=UDim2.fromOffset(68,66),
 Size=UDim2.fromOffset(287,205),CanvasSize=UDim2.fromOffset(287,482),
 BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=3,
 ScrollBarImageColor3=c.cyan,ScrollingDirection=Enum.ScrollingDirection.Y,Visible=false})
-- A slim live-status bar over the main numeric hero.
local statusBadge=ui("Frame",mainPage,{Name="Status",Position=UDim2.fromOffset(0,0),
 Size=UDim2.fromOffset(287,27),BackgroundColor3=Color3.fromRGB(19,38,55),BorderSizePixel=0})
corner(statusBadge,8)
local accentDot=ui("Frame",statusBadge,{Position=UDim2.fromOffset(11,10),
 Size=UDim2.fromOffset(7,7),BackgroundColor3=c.gold,BorderSizePixel=0})
corner(accentDot,4)
local activity=label(statusBadge,"พร้อมใช้งาน",25,3,168,21,11,true,c.white)
local sessionTiny=label(statusBadge,"00:00:00",195,3,82,21,11,true,c.muted)
sessionTiny.TextXAlignment=Enum.TextXAlignment.Right
local stats=ui("Frame",mainPage,{Name="ReactorCapacity",Position=UDim2.fromOffset(0,34),
 Size=UDim2.fromOffset(287,96),BackgroundColor3=Color3.fromRGB(14,35,56),
 BorderSizePixel=0,ClipsDescendants=true})
corner(stats,10)
border(stats,Color3.fromRGB(74,138,164),.53,1)
glossy(stats,Color3.fromRGB(25,59,80),Color3.fromRGB(12,27,45),3)
local heroEdge=ui("Frame",stats,{Position=UDim2.fromOffset(246,-32),
 Size=UDim2.fromOffset(16,158),Rotation=23,
 BackgroundColor3=Color3.fromRGB(96,197,229),BackgroundTransparency=.92,BorderSizePixel=0})
label(stats,"ขนาดตัวละคร",11,6,182,16,11,true,c.chrome)
local capPercent=label(stats,"0.0%",207,6,69,16,12,true,c.cyan)
capPercent.TextXAlignment=Enum.TextXAlignment.Right
local info=label(stats,"กำลังอ่านข้อมูล...",11,25,265,29,24,true,c.white)
local capHint=label(stats,"ขนาดสูงสุด -",11,55,265,13,10,false,c.muted)
local progressBack=ui("Frame",stats,{Position=UDim2.fromOffset(11,80),
 Size=UDim2.fromOffset(265,7),BackgroundColor3=Color3.fromRGB(32,64,81),
 BorderSizePixel=0,ClipsDescendants=true})
corner(progressBack,4)
local progressFill=ui("Frame",progressBack,{Size=UDim2.fromScale(0,1),
 BackgroundColor3=c.cyan,BorderSizePixel=0})
corner(progressFill,4)
ui("UIGradient",progressFill,{Color=ColorSequence.new({
 ColorSequenceKeypoint.new(0,c.blue),ColorSequenceKeypoint.new(.57,c.cyan),
 ColorSequenceKeypoint.new(1,c.mint)})})
-- One hero action and three very small data cards.
local start=button("เริ่มระบบ",0,138,287,36,Color3.fromRGB(40,182,207),13,mainPage)
start.TextColor3=Color3.fromRGB(6,31,44)
local mainGradient=glossy(start,Color3.fromRGB(100,226,240),Color3.fromRGB(44,156,199),7)
border(start,c.cyan,.62,1)
local function smallTile(x,title)
 local f=ui("Frame",mainPage,{Position=UDim2.fromOffset(x,181),
  Size=UDim2.fromOffset(91,24),BackgroundColor3=Color3.fromRGB(22,36,55),BorderSizePixel=0})
 corner(f,7)
 label(f,title,7,1,82,10,9,false,c.muted)
 return label(f,"-",7,11,82,13,12,true,c.white)
end
local summaryGain=smallTile(0,"ขนาดเพิ่ม")
local summaryFarmTime=smallTile(98,"เวลาฟาร์ม")
local summaryMaps=smallTile(196,"แมพ")
-- Analytics: four compact counters and a real 12-sample chart.
local rateCaption=label(detailPage,"ความเร็วจริง / ตั้งค่า",0,0,277,17,11,true,c.muted)
local function metricCard(x,y,caption,initial)
 local card=ui("Frame",detailPage,{Position=UDim2.fromOffset(x,y),
  Size=UDim2.fromOffset(139,42),BackgroundColor3=c.surface,BorderSizePixel=0})
 corner(card,7)
 label(card,caption,8,2,127,15,10,false,c.muted)
 return label(card,initial,8,18,127,20,15,true,c.white)
end
local sizeGainLabel=metricCard(0,20,"ขนาดเพิ่มทั้งหมด","+0")
local cubeGainLabel=metricCard(148,20,"แต้มที่เพิ่ม","+0")
local farmTimeLabel=metricCard(0,66,"เวลาฟาร์มจริง","00:00:00")
local mapCountLabel=metricCard(148,66,"เปลี่ยนแมพ","0")
local chart=ui("Frame",detailPage,{Position=UDim2.fromOffset(0,113),
 Size=UDim2.fromOffset(287,62),BackgroundColor3=c.surface,BorderSizePixel=0})
corner(chart,7)
label(chart,"ความเร็วคลิกย้อนหลัง",9,3,204,14,10,true,c.muted)
local plotNumber=label(chart,"0 /s",225,3,53,14,10,true,c.cyan)
plotNumber.TextXAlignment=Enum.TextXAlignment.Right
thinLine(chart,9,51,269,c.line,.73)
local rateBars={}
for i=1,12 do
 local bar=ui("Frame",chart,{Position=UDim2.fromOffset(11+(i-1)*21,40),
  Size=UDim2.fromOffset(14,3),BackgroundColor3=(i%3==0) and c.blue or c.cyan,
  BackgroundTransparency=.12,BorderSizePixel=0})
 corner(bar,2)
 rateBars[#rateBars+1]=bar
end
local lastBarAt=0
local rateSamples={}
for i=1,12 do rateSamples[i]=0 end
local detailSummary=label(detailPage,"",0,179,185,12,10,false,c.muted)
local round=label(detailPage,"รีเซ็ต 0 / ค้าง 0/2",0,193,185,12,10,false,c.muted)
local manualMap=button("ทดสอบแมพ",191,181,96,26,Color3.fromRGB(30,80,99),10,detailPage)
-- Same setting controls and identifiers; only the geometry and sections change.
label(settingsPage,"ระบบอัตโนมัติ",0,0,279,18,12,true,c.white)
local e=button("ฟาร์ม : ON",0,22,90,30,c.surface2,10,settingsPage)
local r=button("รีเซ็ต : ON",97,22,91,30,c.surface2,10,settingsPage)
local m=button("แมพ : ON",195,22,91,30,c.surface2,10,settingsPage)
label(settingsPage,"ความเร็วการทำงาน",0,62,280,18,12,true,c.white)
local slower=button("−",0,85,36,31,c.surface2,17,settingsPage)
local rateLabel=label(settingsPage,"85 ครั้ง/วิ",42,83,200,36,14,true,c.cyan)
rateLabel.TextXAlignment=Enum.TextXAlignment.Center
local faster=button("+",250,85,36,31,c.surface2,17,settingsPage)
local probeCaption=label(settingsPage,"ตรวจทุก 5 วิ • ค้าง 2 รอบ • พักหลังเปลี่ยนแมพ",0,123,283,31,10,false,c.muted)
probeCaption.TextWrapped=true
thinLine(settingsPage,0,158,283,c.line,.53)
label(settingsPage,"ขนาดสูงสุด",0,164,281,19,12,true,c.white)
local capBox=ui("TextBox",settingsPage,{Position=UDim2.fromOffset(0,189),
 Size=UDim2.fromOffset(158,32),BackgroundColor3=c.surface2,BorderSizePixel=0,
 Text=st.manualCap and tostring(st.manualCap) or "",PlaceholderText="7,469,100",
 PlaceholderColor3=c.muted,TextColor3=c.white,TextSize=11,Font=Enum.Font.Gotham,
 TextXAlignment=Enum.TextXAlignment.Center,ClearTextOnFocus=false})
corner(capBox,7)
local applyCap=button("บันทึก",164,189,58,32,Color3.fromRGB(28,105,119),10,settingsPage)
local autoCap=button("AUTO",228,189,58,32,c.surface2,10,settingsPage)
local capacityMode=label(settingsPage,"อ่านค่าจากเกมอัตโนมัติ",0,227,282,17,10,false,c.cyan)
thinLine(settingsPage,0,255,283,c.line,.53)
label(settingsPage,"ปุ่มควบคุม",0,262,279,19,12,true,c.white)
label(settingsPage,"HOME เริ่ม/หยุด    END หยุดทันที",0,284,281,19,11,false,c.muted)
label(settingsPage,"ใช้ Keyboard Mapping เมื่อเล่นผ่าน LDPlayer",0,305,280,17,10,false,c.muted)
local calibrate=button("ตรวจเมนู",0,334,139,31,c.surface2,10,settingsPage)
local calibrateSkip=button("ตรวจ SKIP",146,334,140,31,c.surface2,10,settingsPage)
local resetStats=button("ล้างสถิติ",0,373,139,31,c.surface2,10,settingsPage)
local emergency=button("หยุดทันที",146,373,140,31,Color3.fromRGB(82,42,51),10,settingsPage)
local fxBtn=button("แสงและแอนิเมชัน : ON",0,413,286,34,Color3.fromRGB(23,71,91),11,settingsPage)
-- A thin unobtrusive message bar.
local footer=ui("Frame",panel,{Position=UDim2.fromOffset(68,279),
 Size=UDim2.fromOffset(287,18),BackgroundColor3=Color3.fromRGB(12,24,38),BorderSizePixel=0})
corner(footer,5)
local message=label(footer,"พร้อมเริ่มระบบ",7,0,273,18,10,false,c.mint)
-- EXACTLY ONE button remains after collapsing: 44x44 monogram.
local bubble=ui("TextButton",gui,{Name="NKMPJ_LogoOnly",Size=UDim2.fromOffset(44,44),
 Position=panel.Position,Visible=false,Text="N",TextSize=25,Font=Enum.Font.GothamBold,
 TextColor3=c.white,BackgroundColor3=Color3.fromRGB(16,60,83),BorderSizePixel=0})
corner(bubble,13)
border(bubble,c.cyan,.2,1.25)
glossy(bubble,Color3.fromRGB(31,113,145),Color3.fromRGB(9,30,54),68)
-- Kept as an invisible legacy binding target, never placed on the game screen.
local floating=ui("TextButton",gui,{Name="LegacyHiddenControl",Size=UDim2.fromOffset(1,1),
 Position=panel.Position,Visible=false,Text="START",TextSize=9,
 TextColor3=c.white,BackgroundTransparency=1,BorderSizePixel=0})
local pulse=TweenService:Create(accentDot,TweenInfo.new(2.6,Enum.EasingStyle.Sine,
 Enum.EasingDirection.InOut,-1,true),{BackgroundTransparency=.67})
local ledFlow=TweenService:Create(ledGradient,TweenInfo.new(7.5,Enum.EasingStyle.Sine,
 Enum.EasingDirection.InOut,-1,true),{Offset=Vector2.new(.4,0)})
local logoPulse=TweenService:Create(logoStroke,TweenInfo.new(3.8,Enum.EasingStyle.Sine,
 Enum.EasingDirection.InOut,-1,true),{Transparency=.7})
st.fx=(_G.NKMPJ_HUB_FX~=false)
local function applyEffects()
 if st.fx then
  pulse:Play();ledFlow:Play();logoPulse:Play()
  ledBack.BackgroundTransparency=0
  fxBtn.Text="แสงและแอนิเมชัน : ON"
  fxBtn.BackgroundColor3=Color3.fromRGB(23,71,91)
 else
  pulse:Cancel();ledFlow:Cancel();logoPulse:Cancel()
  accentDot.BackgroundTransparency=0
  logoStroke.Transparency=.25
  ledGradient.Offset=Vector2.new(0,0)
  ledBack.BackgroundTransparency=.46
  fxBtn.Text="แสงและแอนิเมชัน : OFF"
  fxBtn.BackgroundColor3=c.surface2
 end
end
fxBtn.Activated:Connect(function()
 st.fx=not st.fx;_G.NKMPJ_HUB_FX=st.fx;applyEffects()
end)
applyEffects()
local function selectPage(which)
 mainPage.Visible=which=="main"
 detailPage.Visible=which=="detail"
 settingsPage.Visible=which=="settings"
 local active=Color3.fromRGB(29,97,121)
 local idle=Color3.fromRGB(21,34,51)
 tabMain.BackgroundColor3=which=="main" and active or idle
 tabDetail.BackgroundColor3=which=="detail" and active or idle
 tabSettings.BackgroundColor3=which=="settings" and active or idle
 local y=which=="main" and 7 or (which=="detail" and 59 or 111)
 TweenService:Create(tabUnderline,TweenInfo.new(.2,Enum.EasingStyle.Quad,
  Enum.EasingDirection.Out),{Position=UDim2.fromOffset(0,y)}):Play()
end
tabMain.Activated:Connect(function()selectPage("main")end)
tabDetail.Activated:Connect(function()selectPage("detail")end)
tabSettings.Activated:Connect(function()selectPage("settings")end)
-- Dragging: the header moves the window; the mini monogram also drags.
local moving,dragOrigin,initialPos,movingHandle,dragTouch,dragged=false,nil,nil,nil,nil,false
local connections={}
local function beginDrag(handle,target)
 table.insert(connections,handle.InputBegan:Connect(function(input)
  if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
   moving=true;movingHandle=target;dragOrigin=input.Position;initialPos=target.Position
   dragTouch=input.UserInputType==Enum.UserInputType.Touch and input or nil;dragged=false
  end
 end))
end
beginDrag(head,panel)
beginDrag(bubble,bubble)
table.insert(connections,UIS.InputChanged:Connect(function(input)
 if not moving then return end
 if (dragTouch and input~=dragTouch) or
   (not dragTouch and input.UserInputType~=Enum.UserInputType.MouseMovement) then return end
 local delta=input.Position-dragOrigin
 if delta.Magnitude>6 then dragged=true end
 local vw,vh=workspace.CurrentCamera.ViewportSize.X,workspace.CurrentCamera.ViewportSize.Y
 local nx=math.clamp(initialPos.X.Offset+delta.X,0,math.max(0,vw-movingHandle.AbsoluteSize.X))
 local ny=math.clamp(initialPos.Y.Offset+delta.Y,0,math.max(0,vh-movingHandle.AbsoluteSize.Y))
 movingHandle.Position=UDim2.fromOffset(nx,ny)
 if movingHandle==panel then
  shadow.Position=UDim2.fromOffset(nx-6,ny+6)
 end
end))
table.insert(connections,UIS.InputEnded:Connect(function(input)
 if moving and ((dragTouch and input==dragTouch) or
   (not dragTouch and input.UserInputType==Enum.UserInputType.MouseButton1)) then
  moving=false;dragTouch=nil
 end
end))
function st.close()
 if st.closed then return end
 st.closed=true
 if st.activeStart then
  st.activeTotal=st.activeTotal+math.max(0,os.clock()-st.activeStart)
  st.activeStart=nil
 end
 st.on=false;st.alive=false
 for _,conn in ipairs(connections) do pcall(function()conn:Disconnect()end) end
 pcall(function()CAS:UnbindAction("ETW_HUB_HOME")end)
 pcall(function()CAS:UnbindAction("ETW_HUB_END")end)
 pcall(function()pulse:Cancel()end)
 pcall(function()ledFlow:Cancel()end)
 pcall(function()logoPulse:Cancel()end)
 gui:Destroy()
 if _G.ETW_HUB_TH==st then _G.ETW_HUB_TH=nil end
end
closeButton.Activated:Connect(st.close)
miniButton.Activated:Connect(function()
 bubble.Position=panel.Position
 shadow.Visible=false
 panel.Visible=false
 bubble.Visible=true
 floating.Visible=false
end)
bubble.Activated:Connect(function()
 if dragged then dragged=false;return end
 local vw,vh=workspace.CurrentCamera.ViewportSize.X,workspace.CurrentCamera.ViewportSize.Y
 local nx=math.clamp(bubble.Position.X.Offset,0,math.max(0,vw-W*s))
 local ny=math.clamp(bubble.Position.Y.Offset,0,math.max(0,vh-H*s))
 panel.Position=UDim2.fromOffset(nx,ny)
 shadow.Position=UDim2.fromOffset(nx-6,ny+6)
 bubble.Visible=false
 floating.Visible=false
 panel.Visible=true
 shadow.Visible=true
end)
local function clockText(sec)
 sec=math.floor(math.max(0,sec or 0))
 return string.format("%02d:%02d:%02d",math.floor(sec/3600),math.floor(sec/60)%60,sec%60)
end
local function numberForDisplay(n)
 if n==nil then return "-" end
 local digits=tostring(math.floor(n)):reverse():gsub("(%d%d%d)","%1,"):reverse()
 return digits:gsub("^,","")
end
-- Keep tiny overview cards readable; full exact totals remain on Stats tab.
local function shortNumber(n)
 n=tonumber(n) or 0
 if n>=1000000000 then return string.format("%.2fB",n/1000000000) end
 if n>=1000000 then return string.format("%.2fM",n/1000000) end
 if n>=10000 then return string.format("%.1fK",n/1000) end
 return numberForDisplay(n)
end
local function updateButtons()
 e.Text="ฟาร์ม : "..(st.eat and "ON" or "OFF")
 r.Text="รีเซ็ต : "..(st.reset and "ON" or "OFF")
 m.Text="แมพ : "..(st.map and "ON" or "OFF")
 local yes=Color3.fromRGB(21,83,92)
 local no=Color3.fromRGB(40,50,65)
 e.BackgroundColor3=st.eat and yes or no
 r.BackgroundColor3=st.reset and yes or no
 m.BackgroundColor3=st.map and yes or no
 accentDot.BackgroundColor3=st.on and c.mint or c.gold
 start.Text=st.on and "หยุดระบบ" or "เริ่มระบบ"
 start.BackgroundColor3=st.on and Color3.fromRGB(38,70,93) or c.mint
 start.TextColor3=st.on and c.white or c.bg
 mainGradient.Enabled=not st.on
 floating.Text=st.on and "STOP" or "START"
 floating.BackgroundColor3=st.on and c.red or c.mint
 floating.TextColor3=st.on and c.white or c.bg
 bubble.Text="N"
 activity.Text=st.manualPaused and "ผู้ใช้ควบคุมเมาส์" or (st.on and "กำลังฟาร์ม" or "พร้อมใช้งาน")
 rateLabel.Text=tostring(rates[st.rate]).." ครั้ง/วิ"
end
for _,entry in ipairs({{e,"eat"},{r,"reset"},{m,"map"}}) do
 entry[1].Activated:Connect(function()
  st[entry[2]]=not st[entry[2]];updateButtons()
 end)
end
slower.Activated:Connect(function()
 st.turboEnabled=false;st.turboPhase='OFF';st.turboMessage='MANUAL • ปรับความเร็วเอง'
 st.rate=math.max(1,st.rate-1);updateButtons()
end)
faster.Activated:Connect(function()
 st.turboEnabled=false;st.turboPhase='OFF';st.turboMessage='MANUAL • ปรับความเร็วเอง'
 st.rate=math.min(7,st.rate+1);updateButtons()
end)
local lastProgressAnimation=0
local lastProgressTween=nil
local function updateMetrics(p,cap,score,elapsedText)
 if p~=nil then st.lastDisplaySize=p end
 if cap~=nil then st.lastDisplayCapacity=cap end
 if score~=nil then st.lastDisplayCubes=score end
 local size=st.lastDisplaySize
 local maxSize=st.lastDisplayCapacity
 local ratio=maxSize and maxSize>0 and math.clamp((size or 0)/maxSize,0,1) or 0
 info.Text=numberForDisplay(size)
 capHint.Text="ขนาดสูงสุด  "..numberForDisplay(maxSize)
 capPercent.Text=string.format("%.1f%%",ratio*100)
 if st.fx and os.clock()-lastProgressAnimation>.65 and
    (not st.lastProgressRatio or math.abs(ratio-st.lastProgressRatio)>.01) then
  if lastProgressTween then lastProgressTween:Cancel()end
  lastProgressTween=TweenService:Create(progressFill,TweenInfo.new(.35,Enum.EasingStyle.Quad,
   Enum.EasingDirection.Out),{Size=UDim2.fromScale(ratio,1)})
  lastProgressTween:Play()
  lastProgressAnimation=os.clock()
 elseif not st.fx then
  progressFill.Size=UDim2.fromScale(ratio,1)
 end
 st.lastProgressRatio=ratio
 sizeGainLabel.Text="+"..numberForDisplay(st.gainedSize or 0)
 cubeGainLabel.Text="+"..numberForDisplay(st.gainedCubes or 0)
 local running=(st.activeTotal or 0)+(st.on and st.activeStart and (os.clock()-st.activeStart) or 0)
 farmTimeLabel.Text=clockText(running)
 mapCountLabel.Text=tostring(st.mapCount or 0).." ครั้ง"
 summaryGain.Text="+"..shortNumber(st.gainedSize or 0)
 summaryFarmTime.Text=clockText(running)
 summaryMaps.Text=tostring(st.mapCount or 0)
 sessionTiny.Text=clockText(os.clock()-(st.hubStartedAt or os.clock()))
 bubble.Text="N"
 round.Text="รีเซ็ต "..tostring(st.resetCount or 0).."  /  ค้าง "..tostring(st.stalls).."/2"
 detailSummary.Text="ความเร็วจริง "..tostring(st.actualRate or 0).."  /  เป้าหมาย "..tostring(rates[st.rate]).." คลิก/วิ"
 rateCaption.Text="ความเร็วคลิกจริง "..tostring(st.actualRate or 0).."  /  "..tostring(rates[st.rate]).." เป้าหมาย"
 plotNumber.Text=tostring(st.actualRate or 0).." /s"
 if os.clock()-lastBarAt>=2 then
  lastBarAt=os.clock()
  table.remove(rateSamples,1)
  rateSamples[#rateSamples+1]=st.on and (st.actualRate or 0) or 0
  for i,bar in ipairs(rateBars) do
   local h=math.max(3,math.floor(math.clamp(rateSamples[i]/math.max(1,rates[st.rate]),0,1)*19))
   bar.Size=UDim2.fromOffset(14,h)
   bar.Position=UDim2.fromOffset(11+(i-1)*21,51-h)
  end
 end
end
updateButtons()
task.spawn(function()
 while st.alive do
  -- Hidden legacy shell: refresh only every 1.8s (visual V7 layer is separate).
  updateMetrics(nil,nil,nil,nil)
  task.wait(1.8)
 end
end)

-- Manual pause guard is assigned after the core message functions are defined.
-- All synthetic pointer calls in the farm engine go through this guard.
local waitForManualIdle, markScriptPointer
-- Preserve input methods from the previously working Auto Farm Fix.
local function tap(x,y,hold)
 x=math.floor(x);y=math.floor(y);hold=hold or .006
 if waitForManualIdle and not waitForManualIdle() then return false end
 if markScriptPointer then markScriptPointer(x,y) end
 if vim then
  local ok=pcall(function()
   vim:SendMouseButtonEvent(x,y,0,true,game,0)
   task.wait(hold)
   vim:SendMouseButtonEvent(x,y,0,false,game,0)
  end)
  if ok then return true end
 end
 if vu then
  local ok=pcall(function()
   local camera=workspace.CurrentCamera
   vu:Button1Down(Vector2.new(x,y),camera.CFrame)
   task.wait(hold)
   vu:Button1Up(Vector2.new(x,y),camera.CFrame)
  end)
  if ok then return true end
 end
 return false
end
local function path(...)
 -- Re-resolve after map changes or UI reloads; never retain an old GUI root.
 local o=pg:FindFirstChild("ScreenGui")
 for _,name in ipairs({...}) do
  if not o then return nil end
  o=o:FindFirstChild(name)
 end
 return o
end
local function numeric(o)
 if not o or not o:IsA("TextLabel") and not o:IsA("TextButton") then return nil end
 return tonumber((o.Text:gsub(",","")))
end
local function progress()
 return numeric(path("Sell","ProgressText"))
end
local function capacity()
 -- AUTO: resolve the current game label each time; never substitute a saved cap.
 if st.manualCap and st.manualCap>0 then return st.manualCap end
 local obj=path("Shop","ShopFrames","Upgrades","UpgradeList","MaxSize","UpgradeFrame","Amount")
 if not obj or not (obj:IsA("TextLabel") or obj:IsA("TextButton")) then return nil end
 local raw=obj.Text
 if type(raw)~="string" or not raw:match("^%s*%d[%d,%s]*%s*$") then return nil end
 local n=tonumber((raw:gsub("[,%s]","")))
 if not n or n<1 or n>1e15 or n~=math.floor(n) then return nil end
 return n
end
local function cubes()
 return numeric(path("Shop","CubeFrame","CounterFrame","Cubes"))
end
-- FLOW CORE / read-only frame snapshot. Avoid resolving nested GUIs on every
-- high-rate click, but never reuse a snapshot across a sell or map transition.
local flowSnapshot={at=-math.huge,p=nil,cap=nil,score=nil}
local function flowInvalidate()
 flowSnapshot.at=-math.huge
 st.flowNextClickAt=nil
end
local function flowRead(now)
 now=now or os.clock()
 if now-flowSnapshot.at>=st.flowReadInterval or now<flowSnapshot.at then
  flowSnapshot.p=progress()
  flowSnapshot.cap=capacity()
  flowSnapshot.score=cubes()
  flowSnapshot.at=now
  st.flowDataSamples=st.flowDataSamples+1
 end
 return flowSnapshot.p,flowSnapshot.cap,flowSnapshot.score
end
-- Populate the dashboard before the user presses START.
updateMetrics(progress(),capacity(),cubes())
resetStats.Activated:Connect(function()
 st.gainedSize=0;st.gainedCubes=0;st.resetCount=0;st.mapCount=0
 st.lastTrackedSize=progress();st.lastTrackedCubes=cubes()
 st.noticeUntil=os.clock()+5
 updateMetrics(progress(),capacity(),cubes())
 message.Text="ล้างสถิติแล้ว • ระบบทำงานต่อ"
 message.TextColor3=c.mint
end)
local function press(o)
 if not o or not o:IsA("GuiObject") then return false end
 local p=o.AbsolutePosition;local s=o.AbsoluteSize
 return tap(p.X+s.X*.5,p.Y+s.Y*.5,.01)
end
local function pause(seconds)
 local generation=st.generation
 local stopAt=os.clock()+seconds
 while st.on and st.alive and st.generation==generation and os.clock()<stopAt do
  if st.manualPaused then
   local began=os.clock()
   if not waitForManualIdle() then return end
   stopAt=stopAt+math.max(0,os.clock()-began)
  end
  task.wait(.08)
 end
end
local function setMessage(s)
 if not st.alive then return end
 -- While user is in control, do not overwrite the visible PAUSED status.
 if st.manualPaused and not s:find("ผู้ใช้ควบคุม",1,true) then return end
 if s=="กำลังกินดิน" and os.clock()<st.noticeUntil then return end
 local rendered=s:gsub("กำลังกินดิน","กำลังฟาร์ม")
  :gsub("กลับไปกิน","กลับไปฟาร์ม")
 local display=rendered
 if s:find("ไม่สำเร็จ",1,true) or s:find("ไม่ได้",1,true)
    or s:find("ข้อผิดพลาด",1,true) or s:find("ฉุกเฉิน",1,true) then
  message.TextColor3=c.red
 elseif s:find("รีเซ็ต",1,true) or s:find("กำลังตรวจ",1,true) then
  message.TextColor3=c.gold
 else
  message.TextColor3=c.mint
 end
 if message.Text~=display then message.Text=display end
 -- Mirror the operational status in the dashboard badge, without altering game logic.
 activity.Text=rendered
 if s:find("รีเซ็ต",1,true) or s:find("ขาย",1,true) then
  accentDot.BackgroundColor3=c.gold
 elseif s:find("แมพ",1,true) or s:find("SKIP",1,true) then
  accentDot.BackgroundColor3=c.cyan
 elseif s:find("ไม่ได้",1,true) or s:find("ผิดพลาด",1,true) then
  accentDot.BackgroundColor3=c.red
 else
  accentDot.BackgroundColor3=st.on and c.mint or c.gold
 end
end

-- ============================================================================
-- V7.9.2 | MANUAL OVERRIDE (passive player input; gameplay automation paused)
-- ============================================================================
-- This can only see pointer/touch events delivered *to Roblox* by LDPlayer.
-- We deliberately do not use global keyboard/mouse hooks or external services.
markScriptPointer=function(x,y)
 st.syntheticPointer={x=tonumber(x) or 0,y=tonumber(y) or 0,untilAt=os.clock()+.24}
end
waitForManualIdle=function()
 local generation=st.generation
 while st.alive and st.on and st.generation==generation and st.manualEnabled and st.manualPaused do
  task.wait(.06)
 end
 return st.alive and st.on and st.generation==generation
end
local function resumeManualPause(reason)
 if not st.manualPaused then return end
 st.manualPaused=false
 st.lastManualActivity=-math.huge
 st.manualJustResumed=true
 flowInvalidate()
 st.actualRate=0
 if st.alive and st.on then
  st.activeStart=os.clock() -- farm time excludes time under the user's control
  setMessage(reason or 'เมาส์นิ่งแล้ว • ฟาร์มต่ออัตโนมัติ')
 end
end
local function enterManualPause()
 if st.manualPaused or not st.on or not st.manualEnabled then return end
 st.manualPaused=true
 pauseRunTimer()
 st.actualRate=0
 st.stalls=0
 flowInvalidate()
 st.noticeUntil=os.clock()+3.1
 setMessage('พักอัตโนมัติ • ผู้ใช้ควบคุมเมาส์')
end
local function syntheticAt(x,y,now)
 local v=st.syntheticPointer
 if not v or now>v.untilAt then return false end
 -- Roblox Android may report a ~58px GUI inset for injected mouse events.
 local dx=math.abs(x-v.x)
 local dy=math.abs(y-v.y)
 return dx<=10 and (dy<=10 or math.abs(dy-58)<=10)
end
local function recordHumanActivity(input,motion)
 if not st.alive then return end
 local p=input.Position
 if not p then return end
 local x,y=tonumber(p.X) or 0,tonumber(p.Y) or 0
 local now=os.clock()
 local previous=st.lastHumanPointer
 if motion then
  local movement=(previous and (Vector2.new(x,y)-previous).Magnitude) or 0
  local delta=(input.Delta and input.Delta.Magnitude) or 0
  if movement<2.5 and delta<2.5 then return end
 end
 -- Always keep track of the last real client pointer location.
 -- Do not learn the synthetic injection position as a human location.
 if syntheticAt(x,y,now) then return end
 st.lastHumanPointer=Vector2.new(x,y)
 if not st.on or not st.manualEnabled then return end
 st.lastManualActivity=now
 enterManualPause()
end
table.insert(connections,UIS.InputChanged:Connect(function(input)
 local kind=input.UserInputType
 if kind==Enum.UserInputType.MouseMovement or kind==Enum.UserInputType.Touch then
  recordHumanActivity(input,true)
 end
end))
-- Mouse clicks and touch-downs cover LDPlayer setups which don't deliver
-- continuous MouseMovement. Synthetic farm clicks are filtered above.
table.insert(connections,UIS.InputBegan:Connect(function(input)
 local kind=input.UserInputType
 if kind==Enum.UserInputType.MouseButton1 or kind==Enum.UserInputType.MouseButton2
    or kind==Enum.UserInputType.Touch then
  recordHumanActivity(input,false)
 end
end))
task.spawn(function()
 while st.alive do
  if st.manualPaused and st.manualEnabled and st.on then
   if os.clock()-st.lastManualActivity>=st.manualIdleSeconds then
    resumeManualPause('เมาส์นิ่งแล้ว • กลับมาฟาร์มอัตโนมัติ')
   end
  end
  task.wait(.1)
 end
end)
 -- ============================================================================
 -- V7.9.4 FLOW ENGINE / adaptive gains; optional 150/180 lab with guard.
 -- Only the existing farm coroutine calls turboTick; no parallel tapping.
 local STANDARD_SEQUENCE={3,4,5,6,7,7,6,5,4,3}
 local LAB_SEQUENCE={3,4,5,6,7,8,9,9,8,7,6,5,4,3}
 local turbo={cursor=1,scores={},samples={},clickScores={},phaseAt=0,
              measureAt=0,startSize=nil,nextAt=0,lockedAt=0,
              lockedScore=0,checkAt=0,checkSize=nil,lowChecks=0,
              seq=STANDARD_SEQUENCE,actualPeak120=0}
 local function turboRate(index)
  index=math.clamp(math.floor(tonumber(index) or 7),1,#rates)
  if index>7 and not st.speedLabEnabled then index=7 end
  if st.rate~=index then st.rate=index;updateButtons() end
 end
 local function turboReset(reason,delay,restoreStable)
  turbo.cursor=1;turbo.scores={};turbo.samples={};turbo.clickScores={}
  turbo.seq=(st.speedLabEnabled and os.clock()>=st.speedLabCooldownUntil)
    and LAB_SEQUENCE or STANDARD_SEQUENCE
  turbo.actualPeak120=0
  turbo.phaseAt=0;turbo.measureAt=0;turbo.startSize=nil
  turbo.nextAt=os.clock()+(tonumber(delay) or 8)
  turbo.lockedAt=0;turbo.lockedScore=0;turbo.checkAt=0
  turbo.checkSize=nil;turbo.lowChecks=0
  st.turboGainRate=0;st.turboBestGain=0;st.turboBestRate=120;st.turboTrials=0
  st.turboPhase=st.turboEnabled and 'WAIT' or 'OFF'
  st.turboMessage=st.turboEnabled and (reason or 'เตรียมทดสอบ') or 'MANUAL • กำหนดความเร็วเอง'
  if restoreStable and st.turboEnabled then turboRate(7) end
  flowInvalidate()
 end
 local function turboSuspend(reason,delay)
  if not st.turboEnabled or st.turboPhase=='OFF' then return end
  if st.turboPhase=='WAIT' or st.turboPhase=='LOCKED_WAIT' then return end
  local wasLocked=st.turboPhase=='LOCKED'
  st.turboPhase=wasLocked and 'LOCKED_WAIT' or 'WAIT'
  turbo.measureAt=0;turbo.startSize=nil
  turbo.nextAt=os.clock()+(tonumber(delay) or 8)
  st.turboMessage=reason or 'พักการวัดชั่วคราว'
  if not wasLocked then turboRate(turbo.seq[turbo.cursor] or 7) end
  flowInvalidate()
 end
 local function turboBegin(now)
  turbo.cursor=1;turbo.scores={};turbo.samples={};turbo.clickScores={}
  st.turboPhase='SETTLE';turbo.phaseAt=now;turbo.startSize=nil
  turboRate(turbo.seq[1])
  st.turboMessage='ทดสอบ 1/'..#turbo.seq..' • '..rates[st.rate]..' คลิก/วิ'
 end
 -- A fail-safe that never has to inject extra input. A failed lab returns to
 -- 120 CPS and disables laboratory exploration for the current session.
 local function labFallback(reason)
  st.speedLabEnabled=false
  st.speedLabCooldownUntil=os.clock()+900
  st.flowGuardHits=0
  turboReset(reason or 'Speed Lab ไม่คุ้ม • กลับ 120',15,false)
  turboRate(7)
  st.turboBestRate=120
  st.turboPhase='LOCKED';turbo.lockedAt=os.clock()
  turbo.lockedScore=0;turbo.checkAt=os.clock();turbo.checkSize=nil
  st.turboMessage=(reason or 'Speed Lab ไม่คุ้ม')..' • กลับ 120'
 end
 local function turboFinalScore(now)
  local baseCount=turbo.samples[3] or 0
  local baseline=baseCount>0 and (turbo.scores[3]/baseCount) or 0
  local bestIndex,bestScore=3,baseline
  -- Require TWO valid windows at each speed, and >=10% improvement over 55.
  if baseCount>=2 and baseline>0 then
   for index=4,7 do
    local count=turbo.samples[index] or 0
    if count>=2 then
     local score=turbo.scores[index]/count
     if score>bestScore*1.10 then bestIndex,bestScore=index,score end
    end
   end
  end
  if baseCount<2 or baseline<=0 then bestIndex=7;bestScore=0 end
  local at120=(turbo.samples[7] or 0)>=2 and
    (turbo.scores[7]/turbo.samples[7]) or 0
  local clicks120=(turbo.samples[7] or 0)>=2 and
    ((turbo.clickScores[7] or 0)/turbo.samples[7]) or 0
  -- 150/180 only win when BOTH growth AND measured input rate improve vs 120.
  if st.speedLabEnabled and at120>0 and clicks120>0 and
     now>=st.speedLabCooldownUntil then
   for index=8,9 do
    local count=turbo.samples[index] or 0
    if count>=2 then
     local gain=turbo.scores[index]/count
     local delivered=(turbo.clickScores[index] or 0)/count
     if gain>=at120*1.15 and delivered>=clicks120*1.06 and
        gain>=bestScore*1.10 then
      bestIndex,bestScore=index,gain
     end
    end
   end
  end
  turboRate(bestIndex)
  st.turboBestRate=rates[bestIndex]
  st.turboBestGain=bestScore
  st.turboPhase='LOCKED'
  st.turboMessage='FLOW • เลือก '..rates[bestIndex]..' คลิก/วิ จากการโตจริง'
  turbo.lockedAt=now;turbo.lockedScore=bestScore
  turbo.checkAt=now;turbo.checkSize=nil;turbo.lowChecks=0
  st.flowGuardHits=0
 end
 local function turboTick(now,p,cap)
  if not st.turboEnabled or not st.on or not st.eat then return end
  if type(p)~='number' or type(cap)~='number' or cap<=0 then return end
  if st.manualPaused or st.resetPending or st.mapBusy or p>=cap*.94 or st.stalls>0 then
   turboSuspend('พักการวัด • รอช่วงฟาร์มต่อเนื่อง',10)
   return
  end
  if st.turboPhase=='OFF' then turboReset('เริ่ม Adaptive Turbo',6,true) end
  if st.turboPhase=='WAIT' then
   if now>=turbo.nextAt then
    if turbo.cursor>1 and turbo.cursor<=#turbo.seq then
     st.turboPhase='SETTLE';turbo.phaseAt=now
     turboRate(turbo.seq[turbo.cursor])
     st.turboMessage='ทดสอบต่อ '..turbo.cursor..'/'..#turbo.seq..' • '..rates[st.rate]
    else turboBegin(now) end
   end
   return
  end
  if st.turboPhase=='LOCKED_WAIT' then
   if now>=turbo.nextAt then
    st.turboPhase='LOCKED';turbo.checkSize=nil;turbo.checkAt=now
    st.turboMessage='ฟาร์มต่อด้วย '..st.turboBestRate..' คลิก/วิ'
   end
   return
  end
  if st.turboPhase=='SETTLE' then
   if now-turbo.phaseAt>=st.turboSettleSeconds then
    turbo.measureAt=now;turbo.startSize=p;st.turboPhase='MEASURE'
   end
   return
  end
  if st.turboPhase=='MEASURE' then
   if p<turbo.startSize then
    turboSuspend('ขนาดเปลี่ยน/รีเซ็ต • วัดช่วงเดิมใหม่',10)
    return
   end
   local elapsed=now-turbo.measureAt
   if elapsed<st.turboWindowSeconds then return end
   local index=turbo.seq[turbo.cursor]
   local gain=math.max(0,(p-turbo.startSize)/math.max(1,elapsed))
   st.turboGainRate=gain;st.turboTrials=st.turboTrials+1
   turbo.scores[index]=(turbo.scores[index] or 0)+gain
   turbo.samples[index]=(turbo.samples[index] or 0)+1
   turbo.clickScores[index]=(turbo.clickScores[index] or 0)+(st.actualRate or 0)
   turbo.cursor=turbo.cursor+1
   if turbo.cursor>#turbo.seq then
    turboFinalScore(now)
   else
    turboRate(turbo.seq[turbo.cursor])
    turbo.phaseAt=now;st.turboPhase='SETTLE'
    st.turboMessage='ทดสอบ '..turbo.cursor..'/'..#turbo.seq..' • '..rates[st.rate]
   end
   return
  end
  if st.turboPhase=='LOCKED' then
   if turbo.checkSize==nil then turbo.checkSize=p;turbo.checkAt=now;return end
   if p<turbo.checkSize then
    turboSuspend('ขนาดลดลง • รอหลังรีเซ็ต',10)
    return
   end
   if now-turbo.checkAt>=20 then
    local gain=math.max(0,(p-turbo.checkSize)/math.max(1,now-turbo.checkAt))
    st.turboGainRate=gain
    turbo.checkAt=now;turbo.checkSize=p
    if turbo.lockedScore>0 and gain<turbo.lockedScore*.55 then
     turbo.lowChecks=turbo.lowChecks+1
    else turbo.lowChecks=0 end
    if turbo.lowChecks>=2 then
     if st.rate>=8 then labFallback('การโตลดลงหลังเร่ง')
     else turboReset('ประสิทธิภาพลดลง • ทดสอบใหม่',15,true) end
     return
    end
   end
   if now-turbo.lockedAt>=st.turboRecheckSeconds then
    turboReset('ครบเวลา • เปรียบเทียบความเร็วใหม่',10,true)
   end
  end
 end
 -- Input throughput guard: never penalize ordinary 120 CPS. Only lab rates.
 local function flowGuardTick()
  if st.rate==7 and (st.actualRate or 0)>0 then
   st.flowBest120Actual=math.max(st.flowBest120Actual,st.actualRate)
   st.flowGuardHits=0
  elseif st.rate>=8 and st.speedLabEnabled and (st.actualRate or 0)>0 and
    st.flowBest120Actual>0 then
   if st.actualRate<st.flowBest120Actual*.80 then
    st.flowGuardHits=st.flowGuardHits+1
   else st.flowGuardHits=0 end
   if st.flowGuardHits>=3 then labFallback('คลิกจริงช้ากว่า 120') end
  else st.flowGuardHits=0 end
 end
 -- Smooth cadence: one click per iteration. No burst catch-up or busy-wait.
 local function flowPace(clickStarted,generation)
  if st.manualPaused or not st.on or st.generation~=generation then
   flowInvalidate();return
  end
  local current=os.clock()
  local interval=1/math.max(1,rates[st.rate])
  local anchor=st.flowNextClickAt or clickStarted
  if anchor<current-interval then anchor=current-interval end
  local target=anchor+interval
  st.flowNextClickAt=target
  local remaining=target-current
  if remaining>0 then task.wait(remaining) end
 end
 -- ============================================================================
local function formatNum(n)
 if not n then return "?" end
 local s=tostring(math.floor(n));local result=s:reverse():gsub("(%d%d%d)","%1,"):reverse()
 return result:gsub("^,","")
end
-- Update max capacity without changing Lua after a character upgrade.
local function refreshCapMode()
 if st.manualCap then
  capacityMode.Text="โหมด: กำหนดเอง • "..formatNum(st.manualCap)
  capacityMode.TextColor3=c.gold
 else
  capacityMode.Text="โหมด: อ่านขนาดเต็มจากเกมอัตโนมัติ"
  capacityMode.TextColor3=c.cyan
 end
end
applyCap.Activated:Connect(function()
 local raw=(capBox.Text or ""):gsub("[%s,]","")
 local n=tonumber(raw)
 if not n or n<1 or n>1e15 or n~=math.floor(n) then
  st.noticeUntil=os.clock()+6
  setMessage("ขนาดเต็มไม่ถูกต้อง • ใช้ตัวเลขจำนวนเต็ม")
  return
 end
 st.manualCap=n
 _G.ETW_MANUAL_CAP=n
 persistCapacity(n)
 flowInvalidate()
 capBox.Text=formatNum(n)
 refreshCapMode()
 st.noticeUntil=os.clock()+6
 setMessage("ใช้ขนาดเต็ม "..formatNum(n).." ในรอบนี้")
end)
autoCap.Activated:Connect(function()
 st.manualCap=nil
 _G.ETW_MANUAL_CAP=nil
 persistCapacity(nil)
 flowInvalidate()
 capBox.Text=""
 refreshCapMode()
 st.noticeUntil=os.clock()+6
 setMessage("ใช้ขนาดเต็มตามที่เกมแสดงแล้ว")
end)
refreshCapMode()

local function elapsed(t)
 local x=math.floor(math.max(0,t));return string.format("%02d:%02d",math.floor(x/60),x%60)
end

-- The sell/reset is confirmed ONLY after ProgressText is observed at zero.
-- Auto Eat is paused throughout this function (the farm loop is single-threaded).
local function waitForZero(seconds)
 local generation=st.generation
 local untilAt=os.clock()+seconds
 local zeros=0
 while st.on and st.alive and st.generation==generation and os.clock()<untilAt do
  if st.manualPaused then
   local started=os.clock()
   if not waitForManualIdle() then return false end
   untilAt=untilAt+math.max(0,os.clock()-started)
   zeros=0 -- a zero may be caused by the user's own game actions
  end
  local now=progress()
  if now==0 then zeros=zeros+1 else zeros=0 end
  if zeros>=2 then return true end
  task.wait(.12)
 end
 return false
end
-- Coordinates of GuiObjects are often inset-relative; pointer injection uses screen pixels.
-- Check the original point and the GuiService inset-corrected point, never a random UI button.
local function inputPoints(o)
 if not o or not o:IsA("GuiObject") then return {} end
 local pos,size=o.AbsolutePosition,o.AbsoluteSize
 if size.X<35 or size.Y<10 then return {} end
 local x,y=pos.X+size.X*.5,pos.Y+size.Y*.5
 local points={}
 local inset=Vector2.new(0,0)
 pcall(function() inset=GuiService:GetGuiInset() end)
 local root=o:FindFirstAncestorOfClass("ScreenGui")
 if root and not root.IgnoreGuiInset and inset.Magnitude>0 then
  points[#points+1]={x+inset.X,y+inset.Y,"ปรับระยะขอบจอ"}
 end
 points[#points+1]={x,y,"ตำแหน่งตรง"}
 return points
end
local function clickSell(x,y,hold)
 -- Do NOT move the injected cursor while the player is handling the game.
 if waitForManualIdle and not waitForManualIdle() then return false end
 if markScriptPointer then markScriptPointer(x,y) end
 -- Moving the virtual mouse first improves hover/click state on some clients.
 if vim then pcall(function()vim:SendMouseMoveEvent(math.floor(x),math.floor(y),game)end) end
 return tap(x,y,hold)
end
local function sellWhenFull()
 local generation=st.generation
 setMessage("ขนาดเต็ม • กำลังคลิกแถบขาย")
 local label=path("Sell","ProgressText")
 local sell=path("Sell")
 if not label or not sell then return false,"sell_missing" end
 local objects={}
 -- Prefer the actual control enclosing ProgressText, not unrelated buttons.
 local ancestor=label
 while ancestor and ancestor~=sell.Parent do
  if ancestor:IsA("GuiButton") then objects[#objects+1]=ancestor end
  ancestor=ancestor.Parent
 end
 if #objects==0 then
  -- If the sell region is an input-aware frame, click its center.
  if sell:IsA("GuiObject") then objects[#objects+1]=sell end
 end
 if label:IsA("GuiObject") then objects[#objects+1]=label end
 local coordinates,seen={},{}
 for _,obj in ipairs(objects) do
  for _,xy in ipairs(inputPoints(obj)) do
   local key=math.floor(xy[1]/5)..":"..math.floor(xy[2]/5)
   if not seen[key] then seen[key]=true;coordinates[#coordinates+1]=xy end
  end
 end
 if #coordinates==0 then return false,"sell_missing" end
 -- Try only locations belonging to the actual Sell widget.
 for attempt=1,3 do
  for _,xy in ipairs(coordinates) do
   if not st.on or not st.alive or st.generation~=generation then return false,"stopped" end
   local x,y=xy[1],xy[2]
   local screen=workspace.CurrentCamera.ViewportSize
   if x>=0 and x<=screen.X and y>=0 and y<=screen.Y then
    setMessage("แตะแถบขาย • "..xy[3].." (รอบ "..attempt..")")
    if not clickSell(x,y,.065) then return false,"input" end
    if waitForZero(1.1) then return true,"ok" end
   end
  end
  setMessage("ยังไม่เป็น 0 • รอแล้วลองขายอีกครั้ง")
  pause(1.2)
 end
 return false,"not_zero"
end
-- The hamburger in the screenshot is the actual bottom-left in-game icon,
-- around 2.5% of viewport width and 95% of viewport height.
-- Do not use AdminButtons.ServerOptions: on this version it opens the gear.
local function actuallyVisible(o)
 local cur=o
 while cur and cur~=pg do
  if cur:IsA("ScreenGui") and not cur.Enabled then return false end
  if cur:IsA("GuiObject") and not cur.Visible then return false end
  cur=cur.Parent
 end
 return true
end
local function bottomLeftMenuPoints()
 local v=workspace.CurrentCamera.ViewportSize
 local inset=Vector2.new(0,0)
 pcall(function() inset=GuiService:GetGuiInset() end)
 local x,y=v.X*.025,v.Y*.953
 local p={}
 local used={}
 local function add(px,py,desc)
  if px<0 or px>v.X*.12 or py<v.Y*.9 or py>v.Y then return end
  local key=tostring(math.floor(px/5))..":"..tostring(math.floor(py/5))
  if not used[key] then
   used[key]=true;p[#p+1]={x=px,y=py,reason=desc}
  end
 end
 -- A point learned from an actual player tap has priority over guessed coordinates.
 if st.menuPoint and type(st.menuPoint.x)=="number" then
  add(st.menuPoint.x,st.menuPoint.y,"ตำแหน่งที่บันทึก")
 end
 -- First trust visible GUI rectangles from any ScreenGui under PlayerGui.
 -- This handles maps whose menu is under a different ScreenGui than Sell.
 local best,bestDist=nil,math.huge
 for _,o in ipairs(pg:GetDescendants()) do
  if o:IsA("GuiObject") and not o:IsDescendantOf(gui) and actuallyVisible(o) then
   local pos,size=o.AbsolutePosition,o.AbsoluteSize
   local cx,cy=pos.X+size.X*.5,pos.Y+size.Y*.5
   if size.X>=26 and size.X<=v.X*.13 and size.Y>=25 and size.Y<=v.Y*.16
     and cx>=0 and cx<=v.X*.12 and cy>=v.Y*.90 and cy<=v.Y*.99 then
    local dist=math.abs(cx-x)+math.abs(cy-y)
    if dist<bestDist then best,bestDist=o,dist end
   end
  end
 end
 if best then
  local pos,size=best.AbsolutePosition,best.AbsoluteSize
  add(pos.X+size.X*.5,pos.Y+size.Y*.5,"ตำแหน่งปุ่มจาก GUI")
 end
 -- Precise fallback for the actual bottom-left 3-bar button in the screenshot.
 add(x,y,"มุมซ้ายล่าง")
 if inset.Y>=5 then
  add(x,y+inset.Y,"ชดเชยขอบจอ +")
  add(x,y-inset.Y,"ชดเชยขอบจอ -")
 end
 return p
end
-- The real game control (observed in the menu screenshot) is named
-- ServerSettings > Frame > Skip > TextButton.  Resolve it within ANY
-- ScreenGui rather than relying on the first child named "ScreenGui".
local function serverMenu()
 local fallback=path("ServerSettings")
 -- Prefer the active menu when the game has kept an old hidden GUI instance.
 local function menuShown(root)
  if not root then return false end
  local frame=root:FindFirstChild("Frame")
  return frame and frame:IsA("GuiObject") and actuallyVisible(frame)
 end
 if menuShown(fallback) then return fallback end
 for _,obj in ipairs(pg:GetDescendants()) do
  if obj.Name=="ServerSettings" and not obj:IsDescendantOf(gui) then
   if menuShown(obj) then return obj end
   if not fallback then fallback=obj end
  end
 end
 return fallback
end
local function serverMenuOpen()
 local root=serverMenu()
 if not root then return false end
 local frame=root:FindFirstChild("Frame")
 if frame and frame:IsA("GuiObject") then return actuallyVisible(frame) end
 return false
end
local function skipButton()
 local root=serverMenu()
 if not root then return nil end
 local holder=root:FindFirstChild("Skip",true)
 if holder then
  local named=holder:FindFirstChild("TextButton",true)
  if named and named:IsA("GuiButton") and actuallyVisible(named) then return named end
  if holder:IsA("GuiButton") and actuallyVisible(holder) then return holder end
  for _,obj in ipairs(holder:GetDescendants()) do
   if obj:IsA("GuiButton") and actuallyVisible(obj) then return obj end
  end
 end
 -- Fallback: a button itself may be unnamed, or have its Thai label in a child.
 for _,obj in ipairs(root:GetDescendants()) do
  if obj:IsA("GuiButton") and actuallyVisible(obj) then
   local textValue=obj:IsA("TextButton") and obj.Text or ""
   local t=textValue:gsub("%s+",""):lower()
   if t=="skip" or t=="ข้าม" or t=="ข้ามแมพ" then return obj end
   for _,child in ipairs(obj:GetDescendants()) do
    if child:IsA("TextLabel") then
     local ct=child.Text:gsub("%s+",""):lower()
     if ct=="skip" or ct=="ข้าม" or ct=="ข้ามแมพ" then return obj end
    end
   end
  end
 end
 return nil
end
local function mapPause(sec)
 local generation=st.generation
 local endAt=os.clock()+sec
 while st.on and st.alive and st.generation==generation and os.clock()<endAt do
  if st.manualPaused then
   local began=os.clock()
   if not waitForManualIdle() then return end
   endAt=endAt+math.max(0,os.clock()-began)
  end
  task.wait(.07)
 end
end
local function awaitSkip(seconds,generation)
 local deadline=os.clock()+seconds
 while st.alive and st.on and st.generation==generation and os.clock()<deadline do
  if st.manualPaused then
   local started=os.clock()
   if not waitForManualIdle() then return nil end
   deadline=deadline+math.max(0,os.clock()-started)
  end
  local skip=skipButton()
  if skip then return skip end
  task.wait(.12)
 end
 return nil
end
-- Capture the top-center map title and remaining map time before pressing Skip.
-- A tap being accepted by VirtualInputManager DOES NOT prove that the game skipped.
local function mapSnapshot()
 local v=workspace.CurrentCamera.ViewportSize
 local result={title=nil,time=nil,top=-math.huge}
 for _,o in ipairs(pg:GetDescendants()) do
  if o:IsA("TextLabel") and not o:IsDescendantOf(gui) and actuallyVisible(o) then
   local pos,size=o.AbsolutePosition,o.AbsoluteSize
   local cx=pos.X+size.X*.5
   if cx>v.X*.27 and cx<v.X*.74 and pos.Y>=0 and pos.Y<v.Y*.18 then
    local value=(o.Text or ""):gsub("^%s+",""):gsub("%s+$","")
    local mm,ss=value:match("^(%d+):(%d%d)$")
    if mm and ss then
     local seconds=tonumber(mm)*60+tonumber(ss)
     if result.time==nil then result.time=seconds end
    elseif #value>=3 and #value<=90 and not value:match("^[%d%p%s]+$") then
     local priority=1000-pos.Y
     if priority>result.top then result.top=priority;result.title=value end
    end
   end
  end
 end
 return result
end
local function mapChanged(before)
 local now=mapSnapshot()
 if before.title and now.title and before.title~=now.title then return true end
 if before.time and now.time and now.time>before.time+20 then return true end
 return false
end
-- V3.8: NO guessed screen coordinates for Skip.  Never press the
-- broad Skip frame or the upper Pause-timer region.  Only touch the
-- real visible GuiButton from ServerSettings.Frame.Skip.TextButton.
local function exactSkipButton()
 local root=serverMenu()
 local frame=root and root:FindFirstChild("Frame")
 local holder=frame and frame:FindFirstChild("Skip")
 local btn=holder and holder:FindFirstChild("TextButton",true)
 if not btn or not btn:IsA("GuiButton") or not actuallyVisible(btn) then return nil end
 if btn.AbsoluteSize.X<35 or btn.AbsoluteSize.Y<16 then return nil end
 return btn
end
local function rectContains(o,x,y,margin)
 if not o or not o:IsA("GuiObject") then return false end
 local p,z=o.AbsolutePosition,o.AbsoluteSize
 local inset=margin or 0
 return x>=p.X+inset and x<=p.X+z.X-inset and y>=p.Y+inset and y<=p.Y+z.Y-inset
end
local function pauseTimerButton()
 local root=serverMenu()
 if not root then return nil,nil end
 -- The game displays the timer button as either red "หยุดชั่วคราว"
 -- (paused) or green "ไม่ได้หยุดชั่วคราว" (running).
 for _,o in ipairs(root:GetDescendants()) do
  if o:IsA("GuiButton") and actuallyVisible(o) then
   local txt=o:IsA("TextButton") and o.Text or ""
   if txt=="" then
    for _,child in ipairs(o:GetDescendants()) do
     if child:IsA("TextLabel") then txt=child.Text;break end
    end
   end
   txt=(txt or ""):gsub("%s+","")
   if txt=="หยุดชั่วคราว" then return o,true end
   if txt=="ไม่ได้หยุดชั่วคราว" then return o,false end
  end
 end
 return nil,nil
end
-- A strict "first GuiButton hit must equal Skip" test blocks real clicks
-- when the Skip button has decoration or sibling controls in the GUI stack.
-- Geometric guards are the safety authority; hit testing is supportive.
-- V4.0: The actual touch screen point is learned from a SUCCESSFUL manual
-- tap on the green Skip button, not inferred from GUI coordinates.  Roblox
-- GUI coordinates and injected pointer coordinates do not always coincide on
-- LDPlayer, and those guesses previously touched the Pause timer control.
-- The captured point is stored normalized to viewport size for UI scaling.
-- V4.1: LDPlayer runs the Android client. A remembered real TOUCH location
-- must be replayed as a touch before considering the mouse fallback.
-- The callback reports only "input sent", never claims a confirmed map skip.
local function touchSkipAt(x,y)
 if not vim then return false,"touch_no_virtual_input" end
 local ok=pcall(function() vim:SendTouchEvent(0,0,x,y) end)
 if not ok then return false,"touch_begin_unsupported" end
 task.wait(.09)
 local released=pcall(function() vim:SendTouchEvent(0,2,x,y) end)
 if not released then return false,"touch_release_unsupported" end
 return true,"touch_sent"
end
local function exactGuiTap(target,mode,inputMethod)
 if not target or not target:IsA("GuiButton") or not actuallyVisible(target) then
  return false,"target_missing"
 end
 if mode~="skip" then return false,"forbidden_control" end
 if exactSkipButton()~=target then return false,"wrong_skip" end
 if not st.skipPoint then return false,"not_calibrated" end
 if not serverMenuOpen() then return false,"menu_not_open" end
 local v=workspace.CurrentCamera.ViewportSize
 local x=math.floor(st.skipPoint.rx*v.X)
 local y=math.floor(st.skipPoint.ry*v.Y)
 local p,z=target.AbsolutePosition,target.AbsoluteSize
 local cx,cy=p.X+z.X*.5,p.Y+z.Y*.5
 -- Guard the exact learned button rectangle. Never invent a second position.
 if math.abs(x-cx)>z.X*.5+28 or math.abs(y-cy)>z.Y*.5+28 then
  return false,"calibration_moved"
 end
 local root=serverMenu()
 local frame=root and root:FindFirstChild("Frame")
 if not frame or not frame:IsA("GuiObject") then return false,"frame_missing" end
 local fp,fz=frame.AbsolutePosition,frame.AbsoluteSize
 if y<fp.Y+fz.Y*.54 or y>fp.Y+fz.Y+20 then
  return false,"outside_skip_zone"
 end
 local pauseButton=select(1,pauseTimerButton())
 if pauseButton and rectContains(pauseButton,x,y,-16) then
  return false,"would_hit_pause"
 end
 if inputMethod=="touch" then
  -- Some clients prohibit this internal method. Report the limitation rather
  -- than guessing additional points or hitting Pause by accident.
  return touchSkipAt(x,y)
 end
 if waitForManualIdle and not waitForManualIdle() then return false,"stopped" end
 if markScriptPointer then markScriptPointer(x,y) end
 if vim then pcall(function()vim:SendMouseMoveEvent(x,y,game)end) end
 if not tap(x,y,.085) then return false,"mouse_unavailable" end
 return true,"mouse_sent"
end
-- V4.2: The Android game did not accept an injected mouse/touch on Skip.
-- Try the actual GUI button's connected click signal, using only executor
-- APIs that are present. Never trigger the pause-timer button.
-- A successful function call does NOT prove the map changed: verify afterward.
local function pressSkipSignal(btn, signalName)
 if not btn or not btn:IsA("GuiButton") or btn~=exactSkipButton() or not serverMenuOpen() then
  return false,"skip_not_ready"
 end
 local signal
 local readable=pcall(function() signal=btn[signalName] end)
 if not readable or not signal then return false,"signal_missing" end
 if type(getconnections)=="function" then
  local ok,found=pcall(getconnections,signal)
  if ok and type(found)=="table" then
   for _,conn in ipairs(found) do
    local enabled=true
    pcall(function() enabled=conn.Enabled~=false end)
    if enabled then
     local sent=pcall(function()
      if type(conn.Fire)=="function" then
       conn:Fire()
      elseif type(conn.Function)=="function" then
       conn.Function()
      else
       error("connection_not_callable")
      end
     end)
     if sent then return true,"connection/"..signalName end
    end
   end
  end
 end
 if type(firesignal)=="function" then
  local ok=pcall(function() firesignal(signal) end)
  if ok then return true,"firesignal/"..signalName end
 end
 return false,"no_callable_signal/"..signalName
end
local function restoreTimerIfPaused(generation)
 local button,isPaused=pauseTimerButton()
 if not button or not isPaused then return true,"running_or_unavailable" end
 if not st.alive or not st.on or st.generation~=generation then return false,"stopped" end
 -- This is intentionally a ONE-TIME corrective tap on the red button,
 -- ONLY when the timer is already paused from an earlier accidental tap.
 setMessage("พบว่าเวลาถูกหยุด • กำลังคืนการนับเวลา")
 local sent,reason=exactGuiTap(button,"resume")
 if not sent then return false,"unpause_"..reason end
 local untilAt=os.clock()+2.0
 while st.alive and st.on and st.generation==generation and os.clock()<untilAt do
  local _,current=pauseTimerButton()
  if current==false then return true,"timer_resumed" end
  task.wait(.15)
 end
 return false,"timer_still_paused"
end
-- Diagnostic V4: the ONLY proven working Skip input on this LDPlayer setup.
-- GUI reports center ~ (480,320), but Roblox pointer injection requires
-- GuiService:GetGuiInset().Y (+58 in the user's verified 960x540 test).
-- Return whether SKIP's actual GUI events fired, not merely whether VIM
-- accepted the API call. Never touch the timer/pause button.
local function pressSkipWithGuiInset(generation)
 if not vim then return false,"vim_unavailable" end
 if waitForManualIdle and not waitForManualIdle() then return false,"stopped" end
 if not st.alive or not st.on or st.generation~=generation then return false,"stopped" end
 local btn=exactSkipButton()
 if not btn or not serverMenuOpen() then return false,"skip_missing" end
 local p,size=btn.AbsolutePosition,btn.AbsoluteSize
 local baseX=p.X+size.X*.5
 local baseY=p.Y+size.Y*.5
 local pauseObj=select(1,pauseTimerButton())
 if pauseObj and rectContains(pauseObj,baseX,baseY,-8) then
  return false,"pause_overlap"
 end
 local inset=Vector2.new(0,0)
 pcall(function() inset=GuiService:GetGuiInset() end)
 local x=math.floor(baseX+inset.X+.5)
 local y=math.floor(baseY+inset.Y+.5)
 local viewport=workspace.CurrentCamera.ViewportSize
 if x<0 or y<0 or x>viewport.X or y>viewport.Y+inset.Y then
  return false,"skip_outside_screen"
 end
 local clicked=false
 local activated=false
 local c1=btn.MouseButton1Click:Connect(function() clicked=true end)
 local c2=btn.Activated:Connect(function() activated=true end)
 setMessage("กด SKIP ด้วย VIM + ขอบจอ "..math.floor(inset.Y+.5).."px")
 if markScriptPointer then markScriptPointer(x,y) end
 local ok,err=pcall(function()
  vim:SendMouseButtonEvent(x,y,0,true,game,0)
  task.wait(.12) -- exactly the hold used in the successful Diagnostic V4
  vim:SendMouseButtonEvent(x,y,0,false,game,0)
 end)
 -- Allow deferred GUI signals to run before checking the result.
 task.wait(.17)
 c1:Disconnect()
 c2:Disconnect()
 if not ok then return false,"vim_error:"..tostring(err):sub(1,70) end
 if not clicked and not activated then return false,"skip_no_event" end
 return true,"skip_event_received"
end

local function waitMapChange(before,seconds,generation)
 local untilAt=os.clock()+seconds
 while st.alive and st.on and st.generation==generation and os.clock()<untilAt do
  if st.manualPaused then
   local started=os.clock()
   if not waitForManualIdle() then return false end
   untilAt=untilAt+math.max(0,os.clock()-started)
  end
  if mapChanged(before) then return true end
  task.wait(.15)
 end
 return false
end
-- Press the SAME bottom-left hamburger again after Skip.  Never use
-- the Pause-timer button to dismiss server settings.  If the toggle fails,
-- the known red Done (X) control is the only fallback.
local function closeServerSettings(openPoint,generation)
 if not serverMenuOpen() then return true,"already_closed" end
 if not st.alive or not st.on or st.generation~=generation then return false,"stopped" end
 local point=openPoint
 if not point then
  local points=bottomLeftMenuPoints()
  point=points[1]
 end
 if point then
  setMessage("ปิดเมนูเซิร์ฟเวอร์ • กด ☰ ซ้ายล่าง")
  tap(point.x,point.y,.085)
  mapPause(.45)
  if not serverMenuOpen() then return true,"hamburger" end
 end
 local root=serverMenu()
 local done=root and root:FindFirstChild("Done",true)
 if done and done:IsA("GuiButton") and actuallyVisible(done) then
  setMessage("ปุ่ม ☰ ไม่ปิด • ปิดหน้าต่างด้วย X")
  press(done)
  mapPause(.45)
  if not serverMenuOpen() then return true,"done" end
 end
 return false,"menu_close_failed"
end
local function changeMap()
 if not st.on then return false,"stopped" end
 if waitForManualIdle and not waitForManualIdle() then return false,"stopped" end
 if st.mapBusy then return false,"busy" end
 if st.resetPending then return false,"reset_lock" end
 st.mapBusy=true
 local generation=st.generation
 local openedAt=nil
 local ok,success,reason=pcall(function()
  local before=mapSnapshot()
  if not serverMenuOpen() then
   local points=bottomLeftMenuPoints()
   if #points==0 then return false,"hamburger_missing" end
   for _,xy in ipairs(points) do
    if not st.alive or not st.on or st.generation~=generation then return false,"stopped" end
    if serverMenuOpen() then break end
    setMessage("เปิดตั้งค่าเซิร์ฟเวอร์ • ☰ ซ้ายล่าง")
    if not tap(xy.x,xy.y,.085) then return false,"input" end
    local skip=awaitSkip(1.8,generation)
    if skip and serverMenuOpen() then openedAt=xy;break end
    if serverMenuOpen() then break end
   end
  end
  if not serverMenuOpen() then return false,"menu_not_open" end
  if not exactSkipButton() then return false,"skip_missing" end
  -- Never press the timer control automatically. If already paused, ask
  -- the player to unpause it manually instead of guessing a button.
  local _,timerPaused=pauseTimerButton()
  if timerPaused then return false,"timer_paused_manual" end
  -- ONE click on the real Skip TextButton using the V4 proven coordinate
  -- conversion; no signals injection, no touch fallback and no guessed points.
  local sent,why=pressSkipWithGuiInset(generation)
  if not sent then return false,why end
  setMessage("SKIP รับคลิกจริงแล้ว • ตรวจว่าแมพเปลี่ยน")
  if waitMapChange(before,5.0,generation) then return true,"confirmed" end
  -- A GUI click event is proven, but map title/timer text may not be
  -- available to verify. Do not claim the map changed in this case, and
  -- avoid repeated clicks that might skip multiple maps accidentally.
  return true,"skip_event_unverified_map"
 end)
 -- Keep the hamburger menu closing routine proven in V3.8/V3.9.
 local closed=true
 local closeReason="already_closed"
 if st.alive and st.on and st.generation==generation and serverMenuOpen() then
  closed,closeReason=closeServerSettings(openedAt,generation)
 end
 st.mapBusy=false
 if ok and success and reason=="confirmed" then
  st.mapCount=st.mapCount+1
  if type(st.onBenchmarkBoundary)=='function' then pcall(st.onBenchmarkBoundary,'MAP',os.clock()) end
 end
 if not ok then return false,"runtime: "..tostring(success):sub(1,70) end
 if not closed then return false,closeReason end
 return success,reason
end
local function mapError(reason)
 if reason=="skip_no_event" then return "VIM ส่งคลิกแล้ว แต่ SKIP ไม่รับเหตุการณ์ • ตรวจ GuiInset" end
 if reason=="vim_unavailable" then return "ไม่พบ VirtualInputManager ใน Delta" end
 if reason=="skip_outside_screen" then return "พิกัด SKIP หลังชดเชยอยู่นอกจอ" end
 if reason=="hamburger_missing" then return "ไม่พบตำแหน่งปุ่ม ☰ ซ้ายล่าง" end
 if reason=="skip_missing" then
  local root=serverMenu()
  if not root then return "ไม่พบ ServerSettings • ยังเปิดเมนูไม่สำเร็จ" end
  local holder=root:FindFirstChild("Skip",true)
  if holder then return "พบ Skip แต่ปุ่มกดยังไม่พร้อม • เช็กหน้าเมนู" end
  return "เปิด ServerSettings แล้ว • แต่ไม่พบโฟลเดอร์ Skip"
 end
 if reason=="map_not_confirmed" then return "ส่งคำสั่งปุ่ม ข้าม แล้ว แต่แมพไม่เปลี่ยน • ยังไม่ยืนยันสำเร็จ" end
 if reason=="skip_signal_unsupported" then return "Delta ไม่มีวิธีกดเหตุการณ์ Skip ที่รองรับ • ใช้ตำแหน่งที่จำไว้แทน" end
 if reason=="skip_not_calibrated" then return "ยังไม่ได้จำปุ่มข้าม • เปิดเมนู > ◎ จำข้าม > แตะปุ่มเขียว 1 ครั้ง" end
 if reason=="skip_calibration_moved" then return "ตำแหน่งปุ่มข้ามเปลี่ยน • กรุณาจับจุดข้ามใหม่" end
 if reason=="timer_paused_manual" then return "เวลาถูกหยุดอยู่ • กรุณาเปิดเวลาเดิน 1 ครั้งก่อนทดสอบแมพ" end
 if reason=="timer_still_paused" then return "ปลดหยุดเวลาไม่สำเร็จ • ยังไม่ข้ามแมพ" end
 if tostring(reason):match("^unpause_") then return "หยุดเวลายังเปิด • ไม่คลิกสุ่ม ("..reason..")" end
 if tostring(reason):match("^skip_") or reason=="pause_overlap" then return "ป้องกันกดผิดปุ่ม • "..tostring(reason) end
 if reason=="menu_not_open" then return "ยังเปิดเมนูตั้งค่าเซิร์ฟเวอร์ไม่ได้" end
 if reason=="menu_close_failed" then return "ลองปิดหน้าเซิร์ฟเวอร์แล้ว • ยังเปิดอยู่ กรุณาตรวจเมนู" end
 if reason=="reset_lock" then return "กำลังรีเซ็ต • ยังเปลี่ยนแมพไม่ได้" end
 if reason=="input" then return "ส่งคำสั่งคลิกไม่ได้" end
 if reason=="stopped" then return "ระบบถูกสั่งหยุด" end
 return "เปลี่ยนแมพไม่ได้ : "..tostring(reason)
end
-- Optional coordinate inspection, with no auto click.
-- Calibrating a manual point is no longer necessary after Diagnostic V4.
calibrateSkip.Activated:Connect(function()
 local btn=exactSkipButton()
 if not btn or not serverMenuOpen() then
  st.noticeUntil=os.clock()+9
  setMessage("เปิดเมนูเซิร์ฟเวอร์ก่อนเพื่อตรวจจุด SKIP")
  return
 end
 local p,z=btn.AbsolutePosition,btn.AbsoluteSize
 local inset=Vector2.new(0,0)
 pcall(function() inset=GuiService:GetGuiInset() end)
 local x=math.floor(p.X+z.X*.5+inset.X+.5)
 local y=math.floor(p.Y+z.Y*.5+inset.Y+.5)
 st.noticeUntil=os.clock()+14
 setMessage("SKIP VIM="..x..","..y.." (ขอบจอ +"..math.floor(inset.Y+.5)..")")
end)

-- One-time location learning. Click "จับจุดเมนู", then manually tap the real bottom-left
-- hamburger once. No map change is triggered during learning.
calibrate.Activated:Connect(function()
 st.calibrating=true
 st.noticeUntil=os.clock()+10
 setMessage("แตะ ☰ ซ้ายล่างด้วยตัวเอง 1 ครั้ง")
 task.delay(10,function()
  if st.alive and st.calibrating then
   st.calibrating=false
   st.noticeUntil=os.clock()+8
   setMessage("หมดเวลาจับจุด • กดปุ่มจับจุดอีกครั้ง")
  end
 end)
end)
table.insert(connections,UIS.InputBegan:Connect(function(input)
 if not st.calibrating then return end
 local kind=input.UserInputType
 if kind~=Enum.UserInputType.MouseButton1 and kind~=Enum.UserInputType.Touch then return end
 local p=input.Position;local v=workspace.CurrentCamera.ViewportSize
 if p.X>v.X*.20 or p.Y<v.Y*.82 then return end
 st.calibrating=false
 st.menuPoint={x=p.X,y=p.Y}
 _G.ETW_MENU_POINT=st.menuPoint
 st.noticeUntil=os.clock()+10
 setMessage("จำพิกัด ☰ แล้ว • กดทดสอบแมพอีกครั้ง")
 task.delay(1.0,function()
  if not st.alive then return end
  if skipButton() then
   st.noticeUntil=os.clock()+12
   setMessage("เปิดหน้า SKIP ได้แล้ว • กดทดสอบแมพ")
  end
 end)
end))
manualMap.Activated:Connect(function()
 if not st.alive or st.mapBusy then return end
 if not st.on then setMessage("กด HOME หรือปุ่มเริ่มฟาร์มก่อนทดสอบแมพ");return end
 task.spawn(function()
  local good,reason=changeMap()
  if good then
   st.manualRefreshAt=os.clock();st.stalls=0
   st.noticeUntil=os.clock()+10
   setMessage(reason=="confirmed" and "ตรวจพบแมพเปลี่ยนแล้ว • กลับไปฟาร์ม"
    or "SKIP รับคลิกแล้ว • ยังตรวจชื่อแมพใหม่ไม่ได้")
  else
   st.noticeUntil=os.clock()+12
   setMessage(mapError(reason))
  end
 end)
end)

-- V4.6: sample progress every 5 seconds. Two consecutive stagnant windows
-- (10 seconds minimum) before map switching. Grace periods prevent false
-- stalls during map loading/reset; 20s cooldown prevents rapid re-skips.
local function farm(generation)
 local ok,err=pcall(function()
  local cycleStart=os.clock()
  local nextUi=0
  local missingSince=nil
  local probeAt=os.clock()+st.stallProbeSeconds
  local probeP=nil
  local probeScore=nil
  local graceUntil=os.clock()+st.stallGraceSeconds
  local rateAt=os.clock()
  local rateClicks=0
  st.flowNextClickAt=nil
  st.stalls=0;st.actualRate=0
  while st.on and st.alive and st.generation==generation do
   if st.manualPaused then
    if not waitForManualIdle() then break end
   end
   if st.manualJustResumed then
    -- Human interaction must not be counted as stalled farming or stale data.
    local resumedAt=os.clock()
    st.manualJustResumed=false
    st.stalls=0
    missingSince=nil
    probeP=progress();probeScore=cubes()
    probeAt=resumedAt+st.stallProbeSeconds
    graceUntil=resumedAt+st.stallGraceSeconds
    rateAt=resumedAt;rateClicks=0
    st.actualRate=0;nextUi=0
    flowInvalidate()
    if st.turboEnabled then turboSuspend('ผู้ใช้ควบคุมเมาส์ • รอฟาร์มต่อ',8) end
   end
   if st.mapBusy or serverMenuOpen() then
    if st.turboEnabled and st.turboPhase~='WAIT' then
     turboSuspend('เมนูแมพเปิด • รอฟาร์มต่อ',10)
    end
    if not st.mapBusy and os.clock()>=st.noticeUntil then
     setMessage("เมนูเซิร์ฟเวอร์เปิด • พักการกิน")
    end
    -- Menu open time must not count as stagnant gameplay.
    probeAt=os.clock()+st.stallProbeSeconds;graceUntil=os.clock()+st.stallGraceSeconds
    task.wait(.10)
   else
    local now=os.clock()
    if st.manualRefreshAt then
     if st.turboEnabled then turboReset('เปลี่ยนแมพ • เริ่มวัดใหม่',10,true) end
     st.manualRefreshAt=nil;st.stalls=0
     flowInvalidate()
     probeP=progress();probeScore=cubes()
     probeAt=now+st.stallProbeSeconds;graceUntil=now+st.stallGraceSeconds
     rateAt=now;rateClicks=0
    end
    local p,cap,score=flowRead(now)
    trackProgress(p,score)
    if p==nil or cap==nil or cap<=0 then
     if st.turboEnabled and st.turboPhase~='WAIT' then
       turboSuspend('รอข้อมูลขนาดจากเกม',10)
      end
     missingSince=missingSince or now
     -- Bounded Seamless Recovery: no clicks while missing; allow brief UI reload.
     -- Still stop after 25s, rather than looping forever on a broken screen.
     if now-missingSince>25 then
      setMessage("อ่านข้อมูลเกมไม่เจอ 25 วิ • หยุดเพื่อความปลอดภัย")
      break
     end
     if now-missingSince>9 then
      setMessage("FLOW RECOVERY • รอข้อมูลเกมกลับมา")
     end
     probeAt=now+st.stallProbeSeconds;graceUntil=now+st.stallGraceSeconds
     setMessage("กำลังรอข้อมูลเกมกลับมา")
     pause(.4)
    else
     if missingSince then
      st.flowRecovered=st.flowRecovered+1
      flowInvalidate()
      probeAt=now+st.stallProbeSeconds;graceUntil=now+st.stallGraceSeconds
      probeP=p;probeScore=score
      rateAt=now;rateClicks=0
     end
     missingSince=nil
     if now-rateAt>=2 then
      st.actualRate=math.floor(rateClicks/math.max(.001,now-rateAt)+.5)
      rateClicks=0;rateAt=now
      flowGuardTick()
      -- V8.1.17.5: passive benchmark observation; failure cannot stop Farm.
      if type(st.onBenchmarkTick)=='function' then pcall(st.onBenchmarkTick,now) end
     end
     if now>=nextUi then
      updateMetrics(p,cap,score,elapsed(now-cycleStart))
      nextUi=now+.3
     end
     if st.resetPending and st.resetCap and cap>st.resetCap and p>0 and p<cap then
      st.resetPending=false;st.resetTries=0;st.resetCap=nil
     end
     if p>=cap and not st.resetPending then
      st.resetPending=true;st.resetCap=cap
     end
     if st.turboEnabled then
      if not st.eat and st.turboPhase~='WAIT' then
       turboSuspend('ปิดการกินอัตโนมัติ • พัก Turbo',10)
      elseif st.eat then
       turboTick(now,p,cap)
      end
     end
     if st.resetPending then
      -- NEVER eat or attempt a map change until confirmed zero twice.
      probeAt=now+st.stallProbeSeconds;probeP=p;probeScore=score;st.stalls=0
      if p==0 then
       if waitForZero(.65) then
        st.resetPending=false;st.resetTries=0;st.resetCap=nil
        st.resetCount=st.resetCount+1
        if type(st.onBenchmarkBoundary)=='function' then pcall(st.onBenchmarkBoundary,'RESET',os.clock()) end
        flowInvalidate()
        graceUntil=os.clock()+st.stallGraceSeconds
        probeAt=os.clock()+st.stallProbeSeconds;probeP=0;probeScore=cubes()
        setMessage("รีเซ็ตสำเร็จ • กลับไปกินต่อ")
       else
        setMessage("กำลังยืนยันศูนย์ • หยุดกินไว้")
        pause(.4)
       end
      elseif not st.reset then
       setMessage("ขนาดเต็ม • กรุณาเปิดรีเซ็ตอัตโนมัติ")
       pause(.8)
      else
       st.resetTries=st.resetTries+1
       local sold,reason=sellWhenFull()
       if sold then
        st.resetPending=false;st.resetTries=0;st.resetCap=nil;st.stalls=0
        st.resetCount=st.resetCount+1
        if type(st.onBenchmarkBoundary)=='function' then pcall(st.onBenchmarkBoundary,'RESET',os.clock()) end
        flowInvalidate()
        graceUntil=os.clock()+st.stallGraceSeconds;probeAt=os.clock()+st.stallProbeSeconds
        probeP=0;probeScore=cubes()
        setMessage("รีเซ็ตเป็น 0 แล้ว • เริ่มกินใหม่")
       elseif reason=="input" then
        setMessage("รีเซ็ตไม่ได้ • อินพุตล้มเหลว");break
       elseif reason=="stopped" then
        break
       else
        setMessage("รีเซ็ตยังไม่เป็น 0 • ลองอีก ("..st.resetTries..")")
        pause(st.resetTries%6==0 and 15 or 5)
       end
      end
     else
      if probeP==nil then
       probeP=p;probeScore=score;probeAt=now+st.stallProbeSeconds
      end
      if now>=probeAt then
       local moved=(probeP~=nil and p>probeP) or
        (probeScore~=nil and score~=nil and score>probeScore)
       if now<graceUntil then
        st.stalls=0
       elseif moved then
        st.stalls=0
       elseif st.eat then
        st.stalls=math.min(2,st.stalls+1)
       else
        st.stalls=0
       end
       probeP=p;probeScore=score;probeAt=now+st.stallProbeSeconds
       if st.eat and st.stalls==1 then
        st.noticeUntil=now+2
        setMessage("ขนาดและแต้มไม่เพิ่ม 5 วิ / กำลังตรวจซ้ำ")
       end
      end
      if st.eat and st.stalls>=2 and st.map and now-st.lastMapAttempt>=st.mapAttemptCooldown then
       st.stalls=0
       st.lastMapAttempt=now
       local changed,reason=changeMap()
       if st.turboEnabled then turboReset('เปลี่ยนแมพ/พยายามข้าม • วัดใหม่',12,true) end
       local resumedAt=os.clock()
       flowInvalidate()
       graceUntil=resumedAt+st.stallGraceSeconds
       probeAt=resumedAt+st.stallProbeSeconds
       probeP=progress();probeScore=cubes()
       if changed then
        cycleStart=resumedAt
        st.noticeUntil=resumedAt+8
        setMessage(reason=="confirmed" and "เปลี่ยนแมพแล้ว • กลับไปกิน"
         or "SKIP รับคลิก • ตรวจแมพใหม่ต่อ")
        pause(reason=="confirmed" and .65 or 1.2)
       else
        st.noticeUntil=resumedAt+8
        setMessage(mapError(reason))
        pause(3)
       end
      elseif st.eat then
       if st.map and st.stalls>=2 and now-st.lastMapAttempt<st.mapAttemptCooldown then
        st.stalls=0
        probeP=p;probeScore=score;probeAt=now+st.stallProbeSeconds
        st.noticeUntil=now+3
        setMessage("รอช่วงตรวจแมพถัดไป / ป้องกันการเปลี่ยนรัว")
       end
       setMessage("กำลังกินดิน")
       local screen=workspace.CurrentCamera.ViewportSize
       local begin=os.clock()
       if not tap(screen.X*.5,screen.Y*.5,.004) then
        setMessage("ส่งคลิกกินดินไม่ได้ • หยุด")
        break
       end
       st.clickCount=st.clickCount+1
       rateClicks=rateClicks+1
       flowPace(begin,generation)
      else
       setMessage("ฟาร์มเปิดอยู่ • ปิดการกินดิน")
       task.wait(.16)
      end
     end
    end
   end
  end
 end)
 if st.generation~=generation then return end
 if not ok and st.alive then setMessage("ข้อผิดพลาด: "..tostring(err):sub(1,65)) end
 pauseRunTimer()
 st.on=false
 if st.alive then updateButtons() end
end
-- HOME toggles the selected features; END always stops every task.
-- LDPlayer/Android may swallow physical keys: the large in-panel toggle stays available.
local lastAnyToggle=-math.huge
local function stopAll(emergencyStop)
 if not st.alive then return end
 st.generation=st.generation+1
 pauseRunTimer()
 st.on=false;st.mapBusy=false
 st.manualPaused=false;st.manualJustResumed=false
 flowInvalidate()
 if st.turboEnabled then turboReset('หยุดแล้ว • รอ START',8,true) end
 updateButtons()
 st.noticeUntil=os.clock()+5
 setMessage(emergencyStop and "หยุดฉุกเฉินแล้ว • ทุกระบบหยุด" or "หยุดทุกระบบแล้ว")
end
local function toggleAll()
 if not st.alive then return end
 local now=os.clock()
 if now-lastAnyToggle<.34 then return end
 lastAnyToggle=now
 if st.on then stopAll(false);return end
 st.generation=st.generation+1
 st.on=true;st.stalls=0;st.actualRate=0
 flowInvalidate()
 st.activeStart=os.clock()
 st.lastTrackedSize=progress();st.lastTrackedCubes=cubes()
 if st.turboEnabled then turboReset('กำลังเริ่มฟาร์ม • เก็บข้อมูลก่อน',8,true) end
 updateButtons()
 setMessage("เริ่มฟาร์ม • เปิดระบบที่เลือกไว้")
 task.spawn(farm,st.generation)
end
start.Activated:Connect(toggleAll)
floating.Activated:Connect(toggleAll)
emergency.Activated:Connect(function()stopAll(true)end)
local lastHome=-math.huge
local lastEnd=-math.huge
local function hardwareHome()
 if not st.alive or UIS:GetFocusedTextBox() then return end
 local now=os.clock()
 if now-lastHome<.45 then return end
 lastHome=now
 toggleAll()
end
local function hardwareEnd()
 if not st.alive or UIS:GetFocusedTextBox() then return end
 local now=os.clock()
 if now-lastEnd<.45 then return end
 lastEnd=now
 stopAll(true)
end
pcall(function()
 CAS:BindActionAtPriority("ETW_HUB_HOME",function(_,phase)
  if phase==Enum.UserInputState.Begin then hardwareHome() end
  return Enum.ContextActionResult.Sink
 end,false,3000,Enum.KeyCode.Home)
 CAS:BindActionAtPriority("ETW_HUB_END",function(_,phase)
  if phase==Enum.UserInputState.Begin then hardwareEnd() end
  return Enum.ContextActionResult.Sink
 end,false,3000,Enum.KeyCode.End)
end)
table.insert(connections,UIS.InputBegan:Connect(function(input,_processed)
 if input.KeyCode==Enum.KeyCode.Home then hardwareHome()
 elseif input.KeyCode==Enum.KeyCode.End then hardwareEnd() end
end))
print("NKMPJ HUB v5.2 CINEMATIC CORE / V5.1 unchanged farm engine / VIM Inset Skip / 5s x 2")
-- END OF SCRIPT | NKMPJ HUB V5.4


-- Stable adapter for the separate V6 visual layer. Farm engine remains unchanged.
st.control={
 toggle=toggleAll,
 stop=stopAll,
 getSize=progress,
 getCapacity=capacity,
 getCubes=cubes,
 getMessage=function() return message.Text end,
 rates=rates,
 setRateIndex=function(index)
  -- Any explicit speed/preset selection wins over the automatic optimizer.
  st.turboEnabled=false;st.speedLabEnabled=false
  st.turboPhase='OFF'
  st.turboMessage='MANUAL • เลือกความเร็วเอง'
  st.rate=math.clamp(math.floor(tonumber(index) or st.rate),1,7)
  flowInvalidate()
  updateButtons()
 end,
 setTurboEnabled=function(enabled)
  st.turboEnabled=not not enabled
  if not st.turboEnabled then st.speedLabEnabled=false end
  if st.turboEnabled then
   turboReset('Adaptive Turbo ON • รอข้อมูลจริง',8,true)
  else
   turboReset('Turbo OFF',0,false)
   turboRate(7) -- Turbo OFF: return to proven live-tested 120 CPS
  end
  return st.turboEnabled
 end,
 setSpeedLabEnabled=function(enabled)
  st.speedLabEnabled=not not enabled
  st.flowGuardHits=0
  st.flowBest120Actual=0
  if st.speedLabEnabled then
   st.speedLabCooldownUntil=0
   st.turboEnabled=true
   turboReset('Speed Lab ON • วัด 55–180 โดยสมัครใจ',8,true)
  elseif st.turboEnabled then
   turboReset('Speed Lab OFF • กลับสู่ Turbo ปกติ',8,true)
  else turboRate(7) end
  return st.speedLabEnabled
 end,
 setCap=function(value)
  local n=tonumber(value)
  if not n or n<1 or n>1e15 or n~=math.floor(n) then return false end
  st.manualCap=n
  _G.ETW_MANUAL_CAP=n
  persistCapacity(n)
  flowInvalidate()
  capBox.Text=formatNum(n)
  refreshCapMode()
  updateMetrics(progress(),capacity(),cubes())
  setMessage("กำหนดขนาดสูงสุดเฉพาะรอบนี้")
  return true
 end,
 autoCap=function()
  st.manualCap=nil
  _G.ETW_MANUAL_CAP=nil
  persistCapacity(nil)
  flowInvalidate()
  capBox.Text=""
  refreshCapMode()
  updateMetrics(progress(),capacity(),cubes())
  setMessage("อ่านขนาดสูงสุดจากเกม")
 end,
 setEffects=function(enabled)
  st.fx=not not enabled
  _G.NKMPJ_HUB_FX=st.fx
  -- The V5.4 UI is hidden; only the visible V6 layer should animate.
 end,
  setManualEnabled=function(enabled)
   st.manualEnabled=not not enabled
   if not st.manualEnabled and st.manualPaused then
    resumeManualPause('ปิดระบบพักเมื่อขยับเมาส์ • ฟาร์มต่อ')
   end
   return st.manualEnabled
  end,
 clearStats=function()
  st.gainedSize=0;st.gainedCubes=0;st.resetCount=0;st.mapCount=0
  st.lastTrackedSize=progress();st.lastTrackedCubes=cubes()
  st.noticeUntil=os.clock()+5
  updateMetrics(progress(),capacity(),cubes())
  setMessage("ล้างสถิติแล้ว")
 end,
 testMap=function()
  if not st.alive or st.mapBusy then return false end
  if not st.on then setMessage("เริ่มระบบก่อนทดสอบแมพ");return false end
  task.spawn(function()
   local good,reason=changeMap()
   if good then
    st.manualRefreshAt=os.clock();st.stalls=0
    st.noticeUntil=os.clock()+10
    setMessage(reason=="confirmed" and "เปลี่ยนแมพสำเร็จ" or "กด SKIP แล้ว • กำลังตรวจแมพ")
   else
    st.noticeUntil=os.clock()+12
    setMessage(mapError(reason))
   end
  end)
  return true
 end
}
-- Keep the old tested control widgets alive but hidden; the V6 dock is the only visible UI.
gui.Enabled=false
pcall(function()pulse:Cancel();ledFlow:Cancel();logoPulse:Cancel()end)
return st

end
local core=bootStableFarmEngine()
-- V8.1.17.5: compatibility metadata belongs to the UI, never the farm loop.
-- V7.9.4 farm decisions/click pacing unchanged; V8.1.17.5 adds protected observation hooks only.
core.lastActiveRate=0
core.microStutters=0;core.stutterQuietUntil=0
core.healthSamples={};core.healthLatestKB=0;core.healthPeakKB=0
core.healthLastAt=0;core.healthLastGoodAt=os.clock();core.healthStaleSeconds=0
core.perfReadAvgMs=0;core.perfUiAvgMs=0;core.perfUiCount=0;core.perfUiPeakMs=0
core.liveEventUpdates=0;core.liveFallbackUpdates=0;core.liveSourceRebinds=0
core.livePaints=0;core.liveCoalesced=0
core.mapLastDurationMs=0;core.resetLastDurationMs=0;core.pathCacheHits=0
core.mapGuardActive=false;core.mapAwaitGrowth=false
core.lastFarmError=nil
titanSession.core=core


-- Embedded single-icon PNG from the user-selected circular NKMPJ HUB logo.
local ICON_BASE64=[=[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]=]
-- Pre-rendered antialiased progress arcs, 0%-100% in one 10x11 PNG atlas.
-- This small, static asset is distinct from the user's original NKMPJ logo.
-- It replaces all 24 screen-space rectangle ticks; no new render loop.
_G.NKMPJ_RING_ATLAS_BASE64=[=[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]=]
local function decode64(data)
 local alphabet='ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/'
 local lookup={}
 for i=1,#alphabet do lookup[alphabet:sub(i,i)]=i-1 end
 local result,acc,bits={},0,0
 for i=1,#data do
  local v=lookup[data:sub(i,i)]
  if v then
   acc=acc*64+v;bits=bits+6
   if bits>=8 then
    bits=bits-8
    result[#result+1]=string.char(math.floor(acc/2^bits)%256)
    acc=acc%2^bits
   end
  end
 end
 return table.concat(result)
end

-- ================================================================
-- NKMPJ HUB V7.4 CELESTIAL LUXE HYBRID MASTER | VISUAL LAYER (NO AUDIO)
-- Independent UI over the unchanged V7 stable engine above.
-- Gold/obsidian compact layout based on the user's own reference.
-- ================================================================
local Players=game:GetService('Players')
local UIS=game:GetService('UserInputService')
local TS=game:GetService('TweenService')
local pg=Players.LocalPlayer:WaitForChild('PlayerGui')

local function imgAsset(id)
 local n=tonumber(tostring(id or ''):match('%d+'))
 if n and n>0 then return 'rbxassetid://'..tostring(math.floor(n)) end
end
local iconUri=imgAsset(_G.NKMPJ_ICON_ASSET_ID)
if not iconUri then
 local loader=(type(getcustomasset)=='function' and getcustomasset) or
              (type(getsynasset)=='function' and getsynasset)
 if type(loader)=='function' and type(writefile)=='function' then
  local assetName='NKMPJ_CELESTIAL_LUXE_ICON.png'
  local success=pcall(function()writefile(assetName,decode64(ICON_BASE64))end)
  if success then
   local ok,uri=pcall(loader,assetName)
   if ok and type(uri)=='string' and #uri>0 then iconUri=uri end
  end
 end
end
ICON_BASE64=nil
_G.NKMPJ_RING_ATLAS_URI=nil -- never reuse a stale V8.1.17.5 cached ring.
-- Match the logo's proven local-asset API; if unavailable use a simple outline.
do
 local loader=(type(getcustomasset)=='function' and getcustomasset) or
              (type(getsynasset)=='function' and getsynasset)
 if type(loader)=='function' and type(writefile)=='function' then
  local file='NKMPJ_ARC_GAUGE_ATLAS_V81270.png'
  local ok=pcall(function()writefile(file,decode64(_G.NKMPJ_RING_ATLAS_BASE64))end)
  if ok then
   local loaded,asset=pcall(loader,file)
   if loaded and type(asset)=='string' and #asset>0 then _G.NKMPJ_RING_ATLAS_URI=asset end
  end
 end
end
_G.NKMPJ_RING_ATLAS_BASE64=nil
local oldui=_G.NKMPJ_V71_UI
if oldui and oldui.destroy then pcall(oldui.destroy) end
oldui=_G.NKMPJ_V7_UI
if oldui and oldui.destroy then pcall(oldui.destroy) end
for _,name in ipairs({'NKMPJ_HUB_V70','NKMPJ_HUB_V71','NKMPJ_HUB_V72','NKMPJ_HUB_V73','NKMPJ_HUB_V74','NKMPJ_HUB_V75','NKMPJ_HUB_V76','NKMPJ_HUB_V761','NKMPJ_HUB_V762','NKMPJ_HUB_V763','NKMPJ_HUB_V764','NKMPJ_HUB_V765','NKMPJ_HUB_V77','NKMPJ_HUB_V78','NKMPJ_HUB_V80'}) do
 local old=pg:FindFirstChild(name)
 if old then old:Destroy() end
end
local state={alive=true,mode='full',page=1,
 theme=math.clamp(tonumber(_G.NKMPJ_V71_THEME) or 1,1,3),
 fx=math.clamp(tonumber(_G.NKMPJ_V71_FX) or 2,0,3),
 surface=math.clamp(tonumber(_G.NKMPJ_V72_SURFACE) or 2,1,3),
 motion=math.clamp(tonumber(_G.NKMPJ_V72_MOTION) or 2,1,3),
 windowSize=1} -- COMPACT LOCK (legacy STANDARD is intentionally ignored)
_G.NKMPJ_V72_SIZE=1 -- always start with Compact, even if a prior build saved Standard
_G.NKMPJ_V71_UI=state
local C={
 black=Color3.fromRGB(15,17,14),panel=Color3.fromRGB(25,25,19),
 raised=Color3.fromRGB(43,40,29),card=Color3.fromRGB(46,41,29),
 pearl=Color3.fromRGB(255,250,235),ink=Color3.fromRGB(22,20,14),
 muted=Color3.fromRGB(192,186,170),edge=Color3.fromRGB(114,98,66),
 gold=Color3.fromRGB(245,207,133),gold2=Color3.fromRGB(171,122,49),
 cyan=Color3.fromRGB(80,208,225),mint=Color3.fromRGB(101,209,184),
 rose=Color3.fromRGB(125,66,75),deep=Color3.fromRGB(8,12,11)
}
local palettes={
 {title='ROYAL CHAMPAGNE',a=Color3.fromRGB(245,207,133),b=Color3.fromRGB(170,119,47),sub=Color3.fromRGB(255,239,204)},
 {title='CYBER AURORA',a=Color3.fromRGB(86,221,243),b=Color3.fromRGB(37,110,168),sub=Color3.fromRGB(221,247,255)},
 {title='NOVA AMETHYST',a=Color3.fromRGB(199,164,255),b=Color3.fromRGB(110,65,168),sub=Color3.fromRGB(244,229,255)}
}
local function make(class,parent,p)
 local o=Instance.new(class)
 for k,v in pairs(p or {}) do o[k]=v end
 o.Parent=parent
 return o
end
local RADII={outer=18,section=14,card=12,control=10}
local function standardRadius(r)
 if not r or r<=0 then return r end
 if r>=19 then return RADII.outer end
 if r>=15 then return RADII.section end
 if r>=11 then return RADII.card end
 if r>=7 then return RADII.control end
 return r
end
local function frame(parent,x,y,w,h,bg,rad,alpha)
 local f=make('Frame',parent,{Position=UDim2.fromOffset(x,y),Size=UDim2.fromOffset(w,h),
  BackgroundColor3=bg or C.panel,BackgroundTransparency=alpha or 0,BorderSizePixel=0})
 if rad and rad>0 then make('UICorner',f,{CornerRadius=UDim.new(0,standardRadius(rad))}) end
 return f
end
local function edge(parent,col,tr,th)
 return make('UIStroke',parent,{Color=col or C.edge,Transparency=tr or 0,Thickness=(th and th>1.2) and 1.25 or 1})
end
local function grad(parent,a,b,rotation)
 return make('UIGradient',parent,{Color=ColorSequence.new(a,b),Rotation=rotation or 90})
end
local function setFont(o,bold)
 pcall(function()
  o.FontFace=Font.new('rbxasset://fonts/families/BuilderSans.json',bold and Enum.FontWeight.Bold or Enum.FontWeight.Regular,Enum.FontStyle.Normal)
 end)
end
local function text(parent,s,x,y,w,h,sz,bold,col,align)
 local o=make('TextLabel',parent,{Position=UDim2.fromOffset(x,y),Size=UDim2.fromOffset(w,h),
  BackgroundTransparency=1,Text=tostring(s),TextSize=sz or 12,
  Font=bold and Enum.Font.GothamBold or Enum.Font.Gotham,
  TextColor3=col or C.pearl,TextXAlignment=align or Enum.TextXAlignment.Left,
  TextYAlignment=Enum.TextYAlignment.Center,
  TextTruncate=Enum.TextTruncate.AtEnd,TextWrapped=false})
 setFont(o,bold)
 return o
end
local function button(parent,s,x,y,w,h,bg,fg,rad)
 local o=make('TextButton',parent,{Position=UDim2.fromOffset(x,y),Size=UDim2.fromOffset(w,h),
  Text=tostring(s),TextSize=13,Font=Enum.Font.GothamBold,TextColor3=fg or C.pearl,
  BackgroundColor3=bg or C.raised,AutoButtonColor=true,BorderSizePixel=0})
 make('UICorner',o,{CornerRadius=UDim.new(0,standardRadius(rad or 10))})
 setFont(o,true)
 return o
end
-- Satin bevels, restrained highlights, and tactile button feedback.
local function jewelButton(o,accent)
 o.AutoButtonColor=false
 local stroke=edge(o,accent or C.edge,.82,1) -- soft one-pixel trim; no upper highlight stripe
 local scaler=make('UIScale',o,{Scale=1})
 o.MouseEnter:Connect(function()
  if state.alive then TS:Create(stroke,TweenInfo.new(.18),{Transparency=.47}):Play() end
 end)
 o.MouseLeave:Connect(function()
  if state.alive then TS:Create(stroke,TweenInfo.new(.22),{Transparency=.82}):Play() end
 end)
 o.Activated:Connect(function()
  if not state.alive then return end
  local t=TS:Create(scaler,TweenInfo.new(.09,Enum.EasingStyle.Quad),{Scale=.972})
  t:Play()
  t.Completed:Once(function()
   if state.alive then TS:Create(scaler,TweenInfo.new(.18,Enum.EasingStyle.Back),{Scale=1}):Play() end
  end)
 end)
 return stroke
end
local function perfectCircle(o)
 local c=o:FindFirstChildOfClass('UICorner')
 if c then c.CornerRadius=UDim.new(1,0)
 else make('UICorner',o,{CornerRadius=UDim.new(1,0)}) end
end
local function fmt(v)
 -- tostring(large_number) may use scientific notation on some Lua runtimes.
 -- Fixed-point decimal formatting is necessary before inserting separators.
 v=tonumber(v)
 if not v or v~=v or v==math.huge or v==-math.huge then return '0' end
 local sign=v<0 and '-' or ''
 local raw=string.format('%.0f',math.floor(math.abs(v)))
 local grouped=raw:reverse():gsub('(%d%d%d)','%1,'):reverse():gsub('^,','')
 return sign..grouped
end
local function short(v)
 v=tonumber(v) or 0
 if v>=1e9 then return string.format('%.2fB',v/1e9) end
 if v>=1e6 then return string.format('%.2fM',v/1e6) end
 if v>=10000 then return string.format('%.1fK',v/1000) end
 return fmt(v)
end
local function clock(n)
 n=math.max(0,math.floor(tonumber(n) or 0))
 return string.format('%02d:%02d:%02d',math.floor(n/3600),math.floor(n/60)%60,n%60)
end
local function animate(o,props,sec)
 local t=TS:Create(o,TweenInfo.new(sec or .22,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),props)
 t:Play();return t
end
local function viewport()
 local cam=workspace.CurrentCamera
 return cam and cam.ViewportSize or Vector2.new(960,540)
end
local W,H=390,394
local v=viewport()
local scale=math.clamp(math.min((v.X-14)/W,(v.Y-16)/H),.7,1)
local x=math.max(8,math.floor(v.X-W*scale-22))
local y=math.max(8,math.floor(math.min(47,(v.Y-H*scale)*.34)))
local gui=make('ScreenGui',pg,{Name='NKMPJ_HUB_V78',ResetOnSpawn=false,
 IgnoreGuiInset=true,DisplayOrder=10001,ZIndexBehavior=Enum.ZIndexBehavior.Sibling})
local shell=frame(gui,x,y,W,H,C.black,21)
local shellScale=make('UIScale',shell,{Scale=scale})
local shellStroke=edge(shell,C.edge,.60,1) -- one restrained outer outline
grad(shell,Color3.fromRGB(45,38,23),Color3.fromRGB(12,15,13),90)
shell.ClipsDescendants=true
local inner=frame(shell,2,2,W-4,H-4,C.panel,18)
grad(inner,Color3.fromRGB(35,32,24),Color3.fromRGB(17,19,16),98)
-- A single outer outline is enough; no secondary inset outline.
-- Floating highlights restrained to the header and main card.
-- HYBRID MASTER: one coherent Luxe Plate instead of four nested frames.
-- 42px circular emblem integrated into the same 54px-high header strip.
local header=frame(shell,6,5,W-12,54,Color3.fromRGB(27,27,24),14)
grad(header,Color3.fromRGB(59,46,38),Color3.fromRGB(19,25,28),12)
header.ClipsDescendants=true
local headerSweep=frame(header,-52,-9,25,75,C.gold,0,.97)
headerSweep.Rotation=17;headerSweep.Active=false
local topGlint=frame(header,9,1,W-29,1,C.gold,0,1)
topGlint.Visible=false -- remove redundant header hairline
-- V8.1.1 | ORIGINAL ART ONLY. Increase pixels on screen; never regenerate or crop icon.
-- The original 384x384 PNG and icon asset URI are unchanged.
local logoSeat=frame(header,8,3,48,48,C.deep,24)
perfectCircle(logoSeat)
local logoStroke=edge(logoSeat,C.gold,.30,1)
local logoImage=make('ImageLabel',logoSeat,{Position=UDim2.fromOffset(0,0),
 Size=UDim2.fromOffset(48,48),Image=iconUri or '',BackgroundTransparency=1,
 ScaleType=Enum.ScaleType.Fit})
if not iconUri then text(logoSeat,'N',0,0,48,48,28,true,C.gold,Enum.TextXAlignment.Center) end
-- Animate one outline only, rather than overpainting multiple nested rings.
local haloGradient=make('UIGradient',logoStroke,{Color=ColorSequence.new({
 ColorSequenceKeypoint.new(0,C.gold),ColorSequenceKeypoint.new(.4,C.cyan),
 ColorSequenceKeypoint.new(.7,C.pearl),ColorSequenceKeypoint.new(1,C.gold)}),Rotation=0})
local title=text(header,'NKMPJ HUB ✨',67,6,203,27,18,true,C.pearl)
title.TextTruncate=Enum.TextTruncate.AtEnd
local subtitle=text(header,'ENGINE ISOLATED  /  V8.1.29.0',68,31,199,14,10,true,C.gold)
local titleRail=frame(header,63,46,88,1,C.gold,0,1)
titleRail.Visible=false -- subtitle spacing replaces the rail
-- Controls share the same baseline, hit-box, radius and visual weight.
local miniButton=button(header,'−',274,13,29,29,Color3.fromRGB(35,38,35),C.pearl,10)
local quickButton=button(header,'▤',307,13,29,29,Color3.fromRGB(42,38,29),C.gold,10)
local closeButton=button(header,'×',340,13,29,29,Color3.fromRGB(77,46,49),C.pearl,10)
miniButton.TextSize=19;quickButton.TextSize=17;closeButton.TextSize=19
-- Exactly one hairline divider below the single continuous header.
local headerLine=frame(shell,17,60,W-34,1,C.gold,0,1)
headerLine.Visible=false -- no decorative full-width line
local gleam=frame(headerLine,-48,0,42,1,C.pearl,0,1)
gleam.Visible=false
-- Status strip: visible regardless of page selection.
local statusArea=frame(shell,14,67,W-28,23,C.black,10)
-- Status chip deliberately has no added perimeter stroke.
local aura=frame(statusArea,5,4,15,15,C.mint,8,1)
local auraStroke=edge(aura,C.gold,.8,1)
local dot=frame(statusArea,9,8,7,7,C.mint,4)
local statusLabel=text(statusArea,'ระบบพร้อมทำงาน',24,2,237,19,11,true,C.pearl)
local timeLabel=text(statusArea,'00:00:00',263,2,91,19,11,true,C.gold,Enum.TextXAlignment.Right)
-- Four short compact navigation tabs; stable text bounds on Android fonts.
local nav=frame(shell,13,100,W-26,37,Color3.fromRGB(17,19,15),12)
-- Flat navigation: no outline, selected tab uses a filled background
local tabs={}
local tabNames={'🏠 หน้าแรก','📊 สถิติ','⚙️ ระบบ','🎨 ธีม'}
for i=1,4 do
 local b=button(nav,tabNames[i],5+(i-1)*89,4,87,29,
  i==1 and Color3.fromRGB(73,60,37) or Color3.fromRGB(18,20,17),
  i==1 and C.pearl or C.muted,9)
 b.TextSize=11;b.TextTruncate=Enum.TextTruncate.AtEnd;tabs[i]=b
end
local tabAccent=frame(nav,12,32,74,2,C.gold,1,1)
tabAccent.Visible=false -- no moving underline/stripes
-- Pages use the same content budget; settings pages scroll, so the window never grows.
local pages={}
for i=1,4 do
 local scrolling=i>=2 -- Stats, System and Appearance have compact scrollable content
 pages[i]=make(scrolling and 'ScrollingFrame' or 'Frame',shell,{
  Position=UDim2.fromOffset(13,145),Size=UDim2.fromOffset(W-26,195),
  BackgroundTransparency=1,BorderSizePixel=0,Visible=i==1
 })
 if scrolling then
  pages[i].CanvasSize=UDim2.fromOffset(W-26,460)
  pages[i].ScrollBarThickness=3
  pages[i].ScrollBarImageColor3=C.gold
  pages[i].ScrollingDirection=Enum.ScrollingDirection.Y
 end
end
-- HOME / decorative royal gemstone is independent from actual logo.
local home=pages[1]
local hero=frame(home,1,0,362,101,Color3.fromRGB(52,43,27),15)
hero.ClipsDescendants=true
edge(hero,C.edge,.78,1)
grad(hero,Color3.fromRGB(61,51,36),Color3.fromRGB(26,30,29),12)
local reflection=frame(hero,260,-30,29,180,C.pearl,0,1);reflection.Rotation=28
reflection.Visible=false -- remove diagonal decorative streak
local eyebrow=text(hero,'⚡ ขนาดตัวละคร  /  LIVE SIZE',12,8,261,17,11,true,C.gold)
local percent=text(hero,'0%',283,7,64,20,13,true,C.gold,Enum.TextXAlignment.Right)
local number=text(hero,'0',12,29,258,31,28,true,C.pearl)
local capHint=text(hero,'เป้าหมาย  —',12,64,257,15,10,false,C.muted)
-- Circular Celestial Reactor: cool-metal socket, real round concentric geometry, gold core.
-- Deliberately NOT another NKMPJ logo. No rotating orange square.
local gemOuter=frame(hero,299,35,45,45,Color3.fromRGB(18,28,29),23)
perfectCircle(gemOuter)
local gemOutline=edge(gemOuter,C.gold,.80,1)
grad(gemOuter,Color3.fromRGB(63,67,55),Color3.fromRGB(17,22,22),105)
local gemOrbit=frame(gemOuter,4,4,37,37,C.deep,19,1)
perfectCircle(gemOrbit)
local orbitStroke=edge(gemOrbit,C.cyan,.92,1)
local orbitGradient=make('UIGradient',orbitStroke,{Color=ColorSequence.new({
 ColorSequenceKeypoint.new(0,C.gold),ColorSequenceKeypoint.new(.32,C.cyan),
 ColorSequenceKeypoint.new(.72,C.gold2),ColorSequenceKeypoint.new(1,C.pearl)}),Rotation=0})
local gemInner=frame(gemOuter,8,8,29,29,Color3.fromRGB(78,56,25),15)
perfectCircle(gemInner)
grad(gemInner,Color3.fromRGB(230,186,103),Color3.fromRGB(74,49,24),116)
edge(gemInner,C.gold,.84,1)
-- Draw a clean vector sparkle; unsupported font glyphs can show as a square.
local sparkV=frame(gemInner,14,7,1,15,C.pearl,1,.22)
local sparkH=frame(gemInner,7,14,15,1,C.pearl,1,.22)
local sparkCenter=frame(gemInner,12,12,5,5,C.pearl,3,.12)
perfectCircle(sparkCenter)
local gemGlint=frame(gemOuter,33,7,3,3,C.pearl,2,.58)
local gemAccent=frame(gemOuter,7,33,2,2,C.cyan,1,.65)
local progressBg=frame(hero,12,91,338,6,Color3.fromRGB(30,33,30),4)
local progressFill=frame(progressBg,0,0,1,6,C.gold,4)
progressFill.ClipsDescendants=true
local progressShine=frame(progressFill,-18,-1,18,10,C.pearl,2,.62)
progressShine.Rotation=8
local progressGradient=grad(progressFill,Color3.fromRGB(255,248,208),C.gold2,0)
-- Three compact capsules; important information fits without an empty gap.
local function statBox(x,heading)
 local f=frame(home,x,108,115,38,Color3.fromRGB(36,39,35),11)
 -- Borderless stat capsule; use background contrast for grouping
 text(f,heading,9,5,101,12,9,false,C.muted)
 return text(f,'0',9,19,101,16,15,true,C.pearl)
end
local gainLabel=statBox(1,'📈 ขนาดที่เพิ่ม')
local resetLabel=statBox(125,'🔄 รีเซ็ต')
local mapLabel=statBox(249,'🗺️ เปลี่ยนแมพ')
-- Compact quick shortcuts. The same core flags are used by the System switches;
-- no duplicate automation tasks, no new polling loop.
state.homeButtons={}
do
 local function homeSwitch(key,x,label)
  local b=button(home,label,x,153,115,34,C.raised,C.pearl,10)
  b.TextSize=11;b.TextTruncate=Enum.TextTruncate.AtEnd
  -- One-color status chips without decorative perimeters
  state.homeButtons[key]=b
 end
 homeSwitch('reset',1,'🔄 รีเซ็ต')
 homeSwitch('map',125,'🗺️ แมพ')
 homeSwitch('manual',249,'🖱 เมาส์')
end
local liveNote=text(home,'ตรวจค้าง 0/2',2,181,359,14,10,false,C.muted)
-- STATS / four summary cards with zero duplicate rows.
local stats=pages[2]
-- Information belongs to STATS, not the primary Home viewport.
liveNote.Parent=stats
liveNote.Position=UDim2.fromOffset(6,205)
liveNote.Size=UDim2.fromOffset(352,18)
local function statCard(x,y,heading)
 local f=frame(stats,x,y,176,58,Color3.fromRGB(36,36,28),12)
 grad(f,Color3.fromRGB(57,46,32),Color3.fromRGB(29,34,34),16)
 -- Subtle background gradient, no marker line or ring
 text(f,heading,10,12,156,16,11,false,C.muted)
 return text(f,'0',10,30,156,23,19,true,C.pearl)
end
local statsSize=statCard(1,0,'📈 ขนาดเพิ่มทั้งหมด')
local statsCubes=statCard(187,0,'🧊 แต้มที่เพิ่ม')
local statsTime=statCard(1,65,'⏱️ เวลาฟาร์มจริง')
local statsCount=statCard(187,65,'🔄 รีเซ็ต / แมพ')
local rateText=text(stats,'⚡ คลิกจริง: 0 ครั้ง/วิ',8,135,348,21,12,true,C.gold)
local chartBg=frame(stats,1,163,362,31,Color3.fromRGB(28,31,25),9)
local rateBars={}
for i=1,16 do
 rateBars[i]=frame(chartBg,12+(i-1)*21,22,12,4,i%4==0 and C.gold2 or C.gold,2,.14)
end
-- CORE / all actual engine controls, including capacity and map test.
local settings=pages[3]
local function settingsSection(y,labelText)
 text(settings,labelText,6,y,330,20,12,true,C.gold)
end
settingsSection(0,'⚙️  การทำงานอัตโนมัติ')
local toggles={}
local function toggleRow(y,heading,key)
 local f=frame(settings,2,y,356,45,Color3.fromRGB(34,34,28),10)
 grad(f,Color3.fromRGB(51,44,33),Color3.fromRGB(27,34,33),12)
 edge(f,C.edge,.88,1)
 local headingLabel=text(f,heading,12,6,225,32,12,true,C.pearl)
 headingLabel.TextTruncate=Enum.TextTruncate.AtEnd
 local b=button(f,'ON',270,8,74,29,C.raised,C.pearl,13)
 toggles[key]=b
 return b
end
toggleRow(26,'🌱 กินอัตโนมัติ','eat')
toggleRow(340,'🔄 รีเซ็ตเมื่อเต็ม','reset')
toggleRow(391,'🗺️ เปลี่ยนแมพเมื่อค้าง','map')
settingsSection(78,'⚡  ความเร็วและ Turbo')
local rateBox=frame(settings,2,104,356,45,C.raised,10)
local slower=button(rateBox,'−',8,7,40,31,C.panel,C.pearl,8)
local rateLabel=text(rateBox,'85 ครั้ง/วินาที',59,9,237,28,15,true,C.gold,Enum.TextXAlignment.Center)
local faster=button(rateBox,'+',308,7,40,31,C.panel,C.pearl,8)
settingsSection(527,'🎯  ขนาดเป้าหมาย')
local entry=make('TextBox',settings,{Position=UDim2.fromOffset(3,553),Size=UDim2.fromOffset(220,35),
 BackgroundColor3=C.raised,Text='',PlaceholderText='เช่น 7,469,100',TextSize=13,
 Font=Enum.Font.Gotham,TextColor3=C.pearl,PlaceholderColor3=C.muted,
 ClearTextOnFocus=false,BorderSizePixel=0})
make('UICorner',entry,{CornerRadius=UDim.new(0,10)});setFont(entry,false)
local save=button(settings,'💾 บันทึก',231,553,128,35,C.gold,C.ink,10)
local autoCap=button(settings,'🔍 อ่านขนาดสูงสุดจากเกม',3,596,356,32,C.raised,C.pearl,10)
local testMap=button(settings,'🗺️ ทดลองเปลี่ยนแมพ',3,641,356,35,C.raised,C.gold,10)
local clearStats=button(stats,'🧹 ล้างสถิติในเซสชัน',3,412,355,34,C.raised,C.pearl,10)
text(settings,'▶ ปุ่มทอง: เริ่ม/หยุดฟาร์ม   |   ⛔ ปุ่มแดง: หยุดเท่านั้น',6,731,353,20,10,false,C.muted)
text(settings,'× ปิด HUB ทั้งหมด   •   Auto Reset/Map รอยืนยันผลก่อนสั่งซ้ำ',6,753,353,20,10,false,C.muted)
-- V7.9.2 Manual Override: one lightweight switch in the existing System tab.
local manualRow=toggleRow(442,'🖱️ พักเมื่อขยับเมาส์','manual')
text(settings,'พัก Farm / Reset / Map • นิ่ง 3 วิ = ทำงานต่อ',7,490,350,22,10,false,C.muted)
-- Adaptive Turbo owns speed selection only; Mouse Override remains independent.
local turboRow=toggleRow(160,'🚀 Turbo • วัดการโตจริง','turbo')
local turboNote=text(settings,'ทดสอบ 55–120 คลิก/วิ • เลือกจากการโตจริง',7,208,350,20,10,false,C.muted)
local turboStatus=text(settings,'TURBO • รอเริ่มระบบ',7,237,350,57,11,true,C.gold)
turboStatus.TextWrapped=true
turboStatus.TextYAlignment=Enum.TextYAlignment.Top
-- V7.9.5: remove high-speed lab completely; keep the working Flow monitor.
settingsSection(315,'🛡️  Auto Reset / Map / Mouse Override')
-- Performance belongs to STATS: no duplicate heavy strings on hidden System UI.
text(stats,'🧠  FLOW ENGINE  /  PERFORMANCE',6,232,344,19,12,true,C.gold)
local flowStatus=text(frame(stats,2,254,358,143,C.raised,12),'FLOW • 120 พร้อมใช้งาน',8,8,342,130,11,true,C.gold)
-- Informational card uses background grouping without an extra frame outline
flowStatus.TextWrapped=true;flowStatus.TextYAlignment=Enum.TextYAlignment.Top
settings.CanvasSize=UDim2.fromOffset(364,794)
stats.CanvasSize=UDim2.fromOffset(364,1260)
-- LOOK / theme and motion controls, plus a live informational status.
local look=pages[4]
text(look,'🎨  เลือกธีมที่ใช่',5,0,340,20,12,true,C.gold)
local themeButtons={}
for i,name in ipairs({'👑 CHAMPAGNE','🌌 CYBER AURORA','💜 AMETHYST'}) do
 local y=26+(i-1)*51
 local f=frame(look,2,y,355,45,Color3.fromRGB(33,33,27),12)
 grad(f,Color3.fromRGB(48,43,34),Color3.fromRGB(26,31,34),17)
 edge(f,C.edge,.88,1)
 local swatch=frame(f,11,10,24,24,palettes[i].a,8)
 grad(swatch,palettes[i].a,palettes[i].b,125)
 text(f,name,46,6,173,32,12,true,C.pearl)
 themeButtons[i]=button(f,'เลือก',259,8,84,28,C.raised,C.gold,9)
end
text(look,'✨  เอฟเฟกต์แสง',5,190,341,22,12,true,C.pearl)
local fxBtns={}
for i,vv in ipairs({'OFF','SOFT','NORMAL','ELITE'}) do
 fxBtns[i]=button(look,vv,3+(i-1)*91,217,86,34,C.raised,C.pearl,9)
 fxBtns[i].TextSize=11
end
local hint=text(look,'วงแหวนโลโก้ · แสงสะท้อน · ปุ่มโลหะ · เปลี่ยนหน้า',5,258,352,25,11,false,C.muted)
local miniHelp=text(look,'ย่อแล้วเหลือโลโก้เดียว  |  ไม่มีเสียงเอฟเฟกต์',5,283,355,26,11,false,C.muted)
text(look,'🌫️  พื้นผิวหน้าต่าง',5,315,330,20,12,true,C.pearl)
local surfaceBtns={}
for i,name in ipairs({'SOLID','SATIN','GLASS'}) do
 surfaceBtns[i]=button(look,name,3+(i-1)*120,341,114,34,C.raised,C.pearl,10)
end
text(look,'🎞️  จังหวะการเคลื่อนไหว',5,389,350,19,12,true,C.pearl)
local motionBtns={}
for i,name in ipairs({'SLOW','NORMAL','SWIFT'}) do
 motionBtns[i]=button(look,name,3+(i-1)*120,415,114,34,C.raised,C.pearl,10)
end
text(look,'🔒  ขนาดหน้าต่าง (ล็อก)',5,462,350,20,12,true,C.pearl)
local sizeBtns={}
for i,name in ipairs({'🔒 COMPACT  •  DEFAULT / LOCKED'}) do
 sizeBtns[i]=button(look,name,3,488,355,34,C.raised,C.pearl,10)
 sizeBtns[i].TextSize=12
 sizeBtns[i].Active=false
 sizeBtns[i].AutoButtonColor=false
end
local styleReset=button(look,'↺  คืนค่าดีไซน์เริ่มต้น',3,541,355,35,C.raised,C.gold,10)
local lookStatus=text(look,'✨ TITAN COMPACT V8.0.2 • ไม่มีเสียง',5,592,352,23,11,true,C.gold)
look.CanvasSize=UDim2.fromOffset(364,645)
-- Bottom action row, fixed: never disappears when switching settings.
local action=frame(shell,13,345,W-26,35,C.panel,10)
local start=button(action,'▶  เริ่มฟาร์ม',0,0,230,35,C.gold,C.ink,10)
start.TextSize=13 -- primary toggle: START if stopped, STOP if running
local emergency=button(action,'⛔ หยุดทั้งหมด',240,0,124,35,Color3.fromRGB(94,55,63),C.pearl,10)
emergency.TextSize=11 -- a one-way stop; X remains the only actual UI exit
local startGrad=grad(start,C.gold,Color3.fromRGB(226,163,75),0)
-- On the signature primary button, a very transparent traveling light bar.
start.ClipsDescendants=true
local actionSheen=frame(start,-43,-20,32,80,C.pearl,0,.91)
actionSheen.Rotation=19
local chromeButtons={start,emergency,miniButton,quickButton,closeButton,save,
 autoCap,testMap,clearStats,slower,faster}
for _,b in ipairs(tabs) do chromeButtons[#chromeButtons+1]=b end
for _,b in ipairs(themeButtons) do chromeButtons[#chromeButtons+1]=b end
for _,b in ipairs(fxBtns) do chromeButtons[#chromeButtons+1]=b end
for _,b in ipairs(surfaceBtns) do chromeButtons[#chromeButtons+1]=b end
for _,b in ipairs(motionBtns) do chromeButtons[#chromeButtons+1]=b end
for _,b in ipairs(sizeBtns) do chromeButtons[#chromeButtons+1]=b end
chromeButtons[#chromeButtons+1]=styleReset
-- Navigation is flat and chip-like; do not add shiny top bars or stroke rings.
for _,b in ipairs(chromeButtons) do
 if b.Parent~=nav then jewelButton(b,b==start and C.gold or C.edge) end
end
local foot=frame(shell,14,385,W-28,1,C.edge,1,1)
foot.Visible=false
-- PRESTIGE SIGNATURE: compact two-row HUD, status below clock.
local qw,qh=184,120
local qScaleFactor=math.clamp(math.min((v.X-12)/qw,(v.Y-12)/qh),.78,1)
local qFootW,qFootH=qw*qScaleFactor,qh*qScaleFactor
local quick=frame(gui,math.max(3,v.X-qFootW-16),math.max(3,math.min(12,v.Y-qFootH-3)),qw,qh,Color3.fromRGB(255,255,255),12)
quick:FindFirstChildOfClass('UICorner').CornerRadius=UDim.new(0,12)
local quickScale=make('UIScale',quick,{Scale=qScaleFactor})
state.quickFx={};state.quickFx.neonStroke=edge(quick,Color3.fromRGB(166,138,88),.12,1)
-- Keep motion on the outer border itself; no floating horizontal rail.
state.quickFx.neonStroke.Color=Color3.fromRGB(255,255,255)
state.quickFx.neonGradient=make('UIGradient',state.quickFx.neonStroke,{
 Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(130,91,35)),
 ColorSequenceKeypoint.new(.40,Color3.fromRGB(207,159,74)),
 ColorSequenceKeypoint.new(.50,Color3.fromRGB(248,210,132)),
 ColorSequenceKeypoint.new(.60,Color3.fromRGB(207,159,74)),
 ColorSequenceKeypoint.new(1,Color3.fromRGB(130,91,35))}),Rotation=0})
state.quickFx.neonTween=TS:Create(state.quickFx.neonGradient,
 TweenInfo.new(7,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,true),{Offset=Vector2.new(.55,0)})
make('UIGradient',quick,{Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(39,36,27)),ColorSequenceKeypoint.new(.23,Color3.fromRGB(18,20,16)),ColorSequenceKeypoint.new(.65,Color3.fromRGB(7,9,8)),ColorSequenceKeypoint.new(1,Color3.fromRGB(5,5,5))}),Rotation=110})
quick.Visible=false;quick.ClipsDescendants=false
-- Dual Chamber: visual layers only; no additional update loop.
do
 local deck=frame(quick,6,86,172,30,Color3.fromRGB(3,4,3),7)
 deck.Visible=false -- compact icon-only design
 deck.ZIndex=2;deck.Active=false
 edge(deck,Color3.fromRGB(48,41,26),.2,1)
 local divider=frame(quick,9,82,166,1,Color3.fromRGB(255,255,255),0)
 divider.ZIndex=3;divider.Active=false
 make('UIGradient',divider,{Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(85,60,28)),ColorSequenceKeypoint.new(.5,Color3.fromRGB(238,197,124)),ColorSequenceKeypoint.new(1,Color3.fromRGB(85,60,28))}),Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,.8),NumberSequenceKeypoint.new(.5,0),NumberSequenceKeypoint.new(1,.8)})})
 local jewel=frame(quick,90,81,4,4,Color3.fromRGB(231,190,116),0)
 jewel.Rotation=45;jewel.ZIndex=4;jewel.Active=false
 local split=frame(quick,79,20,1,40,Color3.fromRGB(159,120,61),0)
 split.ZIndex=2;split.Active=false
 make('UIGradient',split,{Rotation=90,Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(.5,.46),NumberSequenceKeypoint.new(1,1)})})
end
local qHeader=frame(quick,84,8,92,70,C.black,0,1)
qHeader.ZIndex=2;qHeader.Active=true
 do
  local caption=text(qHeader,'เวลาทำงาน',0,4,92,13,8,false,Color3.fromRGB(197,170,119),Enum.TextXAlignment.Center)
  caption.ZIndex=3;caption.Active=false
 end
state.quickFx.hidden=frame(quick,0,0,1,1,C.black,0,1)
state.quickFx.hidden.Visible=false
state.quickFx.statusShort={['⏸ พักเมาส์']='พักเมาส์',['🔄 รีเซ็ต']='กำลังรีเซ็ต',['🗺️ เปลี่ยนแมพ']='เปลี่ยนแมพ',['⚠️ เมนูแมพเปิด']='เมนูแมพเปิด',['⚠️ กินไม่เพิ่ม']='ขนาดไม่เพิ่ม',['⚠️ FARM ERROR']='ผิดพลาด',['หยุด']='หยุดแล้ว'}
local qLogo=make('ImageLabel',state.quickFx.hidden,{Size=UDim2.fromOffset(1,1),BackgroundTransparency=1,Visible=false,Image=iconUri or '',ScaleType=Enum.ScaleType.Fit})
local qTitle=text(state.quickFx.hidden,'',0,0,1,1,10,true,C.muted)
-- Shared static bevel, shadow, and one short feedback tween on activation.
state.quickFx.buttonPalette={
 amber={Color3.fromRGB(129,93,44),Color3.fromRGB(67,47,25),Color3.fromRGB(31,23,14),Color3.fromRGB(204,157,82)},
 green={Color3.fromRGB(39,103,76),Color3.fromRGB(20,59,43),Color3.fromRGB(9,27,21),Color3.fromRGB(86,177,134)},
 blue={Color3.fromRGB(43,83,120),Color3.fromRGB(22,47,72),Color3.fromRGB(11,24,38),Color3.fromRGB(88,145,188)},
 ruby={Color3.fromRGB(110,54,63),Color3.fromRGB(63,29,37),Color3.fromRGB(30,13,19),Color3.fromRGB(178,91,105)}
}
-- Use a real colored background, with a neutral luminance bevel. Even if the
-- gradient is not rendered, each control retains its independent hue.
state.quickFx.buttonColors=function(name)
 return ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(255,255,255)),ColorSequenceKeypoint.new(.48,Color3.fromRGB(180,180,180)),ColorSequenceKeypoint.new(1,Color3.fromRGB(112,112,112))})
end
state.quickFx.buttonVisuals={}
state.quickFx.paintButton=function(b,style)
 local visual=state.quickFx.buttonVisuals[b]
 if not visual then return end
 local p=state.quickFx.buttonPalette[style]
 b.BackgroundColor3=p[1]
 visual.stroke.Color=p[4]
 visual.gradient.Color=state.quickFx.buttonColors(style)
 visual.label.TextColor3=Color3.fromRGB(255,255,255)
end
state.quickFx.decorate=function(b,caption,style)
 b.ZIndex=5;b.TextTransparency=1;b.AutoButtonColor=false
 b:FindFirstChildOfClass('UICorner').CornerRadius=UDim.new(0,6)
 local shadow=frame(quick,b.Position.X.Offset,b.Position.Y.Offset+2,52,24,Color3.fromRGB(5,5,5),6)
 shadow.ZIndex=3
 local stroke=edge(b,state.quickFx.buttonPalette[style][4],.12,1)
 stroke.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
 b.BackgroundColor3=state.quickFx.buttonPalette[style][1]
 local gradient=make('UIGradient',b,{Color=state.quickFx.buttonColors(style),Rotation=110})
 local well=frame(b,15,1,22,16,Color3.fromRGB(0,0,0),4,.73)
 well.ZIndex=6;well.Active=false;well.Visible=false
 local lbl=text(b,caption,2,18,48,14,10,true,Color3.fromRGB(255,255,255),Enum.TextXAlignment.Center)
 lbl.Visible=false;lbl.ZIndex=7;lbl.Active=false;lbl.TextTruncate=Enum.TextTruncate.None;lbl.TextScaled=true
 make('UITextSizeConstraint',lbl,{MinTextSize=8,MaxTextSize=10})
 state.quickFx.buttonVisuals[b]={stroke=stroke,label=lbl,gradient=gradient}
 local scaler=make('UIScale',b,{Scale=1})
 b.Activated:Connect(function()
  scaler.Scale=.95
  TS:Create(scaler,TweenInfo.new(.14,Enum.EasingStyle.Quad),{Scale=1}):Play()
 end)
 return stroke,lbl,gradient
end
local qFull=button(quick,'',66,90,52,24,Color3.fromRGB(255,255,255),C.gold,6)
state.quickFx.decorate(qFull,'เมนูหลัก','blue')
for i=0,3 do
 local cell=frame(qFull,19+(i%2)*8,5+math.floor(i/2)*8,6,6,Color3.fromRGB(171,222,255),1)
 cell.ZIndex=7;cell.Active=false
end
state.quickFx.exit=button(quick,'',123,90,52,24,Color3.fromRGB(255,255,255),C.gold,6)
state.quickFx.decorate(state.quickFx.exit,'ออก','ruby')
do
 -- X built from native geometry: no unsupported font glyph.
 for _,angle in ipairs({45,-45}) do
  local arm=frame(state.quickFx.exit,25,4,2,16,Color3.fromRGB(255,166,183),1)
  arm.Rotation=angle;arm.ZIndex=7;arm.Active=false
 end
end
-- V7.6.2: luminous WHITE titles with one composited, engine-driven sweep.
-- No frame-by-frame Lua loop; only the title visible in the current mode runs.
local function buildWhiteSheen(lbl,duration)
 -- The only intentional glow: the real TITLE label, without duplicated text.
 -- Android/LDPlayer: strong overlays blur glyphs; a single light stroke stays crisp.
 lbl.TextColor3=Color3.fromRGB(255,255,255)
 lbl.TextStrokeColor3=Color3.fromRGB(242,247,255)
 lbl.TextStrokeTransparency=.72
 local g=make('UIGradient',lbl,{
  Color=ColorSequence.new({
   ColorSequenceKeypoint.new(0,Color3.fromRGB(219,226,232)),
   ColorSequenceKeypoint.new(.38,Color3.fromRGB(233,240,248)),
   ColorSequenceKeypoint.new(.49,Color3.fromRGB(255,255,255)),
   ColorSequenceKeypoint.new(.56,Color3.fromRGB(255,255,255)),
   ColorSequenceKeypoint.new(.67,Color3.fromRGB(234,242,249)),
   ColorSequenceKeypoint.new(1,Color3.fromRGB(219,226,232))
  }),Rotation=0,Offset=Vector2.new(-1.15,0)
 })
 local tw=TS:Create(g,TweenInfo.new(duration,Enum.EasingStyle.Linear,
  Enum.EasingDirection.InOut,-1,false),{Offset=Vector2.new(1.15,0)})
 return g,tw
end
local fullTitleSheen,fullTitleTween=buildWhiteSheen(title,3.6)
local quickTitleSheen,quickTitleTween=buildWhiteSheen(qTitle,3.1)
local function updateTitleShimmer(mode)
 fullTitleTween:Cancel();quickTitleTween:Cancel()
 fullTitleSheen.Offset=Vector2.new(-1.15,0)
 quickTitleSheen.Offset=Vector2.new(-1.15,0)
 -- QUICK ECO: the compact title is legible without a perpetual gradient
 -- tween. Full Console retains its premium title animation when opened.
 if mode=='full' and not (state.ux and state.ux.perfPaused) then fullTitleTween:Play() end
end
-- Smooth progress ring: one antialiased sprite atlas instead of 24 blocks.
-- ImageRectOffset changes only when the percentage crosses a 1% boundary.
-- Fallback: subtle full circle + large numeric percentage if no custom asset.
local qRingBg=frame(quick,8,9,66,66,Color3.fromRGB(6,6,6),33)
qRingBg.ZIndex=2
perfectCircle(qRingBg)
state.quickFx.ringStroke=edge(qRingBg,Color3.fromRGB(126,99,54),.30,1)
local qRingArt=make('ImageLabel',qRingBg,{
 Name='RoyalArcGauge270',Position=UDim2.fromOffset(0,0),Size=UDim2.fromOffset(66,66),
 BackgroundTransparency=1,Image=_G.NKMPJ_RING_ATLAS_URI or '',ImageColor3=Color3.fromRGB(255,255,255),ImageRectSize=Vector2.new(80,80),
 ImageRectOffset=Vector2.new(0,0),ImageTransparency=.02,ScaleType=Enum.ScaleType.Stretch,ZIndex=3})
local qRingStep=-1
state.quickFx.completionStroke=edge(qRingBg,Color3.fromRGB(255,222,155),1,1)
state.quickFx.completionTween=TS:Create(state.quickFx.completionStroke,TweenInfo.new(.48,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,0,true),{Transparency=.08})
local qRingIcon=text(state.quickFx.hidden,'',0,0,1,1,10,true,C.gold)
local qPercent=text(qRingBg,'--%',9,23,48,20,10,true,Color3.fromRGB(255,255,255),Enum.TextXAlignment.Center)
qPercent.TextScaled=false;qPercent.TextWrapped=false;qPercent.ZIndex=4
qPercent.TextTruncate=Enum.TextTruncate.None
local qHint=text(qHeader,'',0,43,92,21,10,true,Color3.fromRGB(232,191,121),Enum.TextXAlignment.Center)
qHint.ZIndex=4;qHint.Visible=false;qHint.Active=false
local qState=text(qHeader,'พร้อมเริ่ม',0,43,92,21,14,true,C.mint,Enum.TextXAlignment.Center)
 qState.ZIndex=4;qState.Active=false;qState.TextTruncate=Enum.TextTruncate.AtEnd
 qState.TextScaled=false;qState.TextSize=14;qState.TextWrapped=false
state.qFarmTime=text(qHeader,'00:00:00',0,18,92,23,14,true,Color3.fromRGB(255,255,255),Enum.TextXAlignment.Center)
state.qFarmTime.ZIndex=3
state.qFarmTime.TextScaled=false;state.qFarmTime.TextSize=14;state.qFarmTime.TextWrapped=false;state.qFarmTime.Active=false
local qToggle=button(quick,'▶',9,90,52,24,Color3.fromRGB(255,255,255),Color3.fromRGB(255,241,207),6)
state.quickFx.toggleStroke,state.quickFx.toggleLabel,state.quickFx.toggleGradient=state.quickFx.decorate(qToggle,'เริ่ม','green')
state.quickFx.toggleGlyph=text(qToggle,'▶',0,0,52,24,18,true,Color3.fromRGB(157,246,198),Enum.TextXAlignment.Center)
state.quickFx.toggleGlyph.ZIndex=7;state.quickFx.toggleGlyph.Active=false
-- Quick palette is independent of the full console's selectable theme.
-- Reapply at UI transitions, not on a new polling or render loop.
state.quickFx.paintSpectrum=function()
 state.quickFx.paintButton(qFull,'blue')
 state.quickFx.paintButton(state.quickFx.exit,'ruby')
 state.quickFx.paintButton(qToggle,core.on and 'amber' or 'green')
 qPercent.TextColor3=Color3.fromRGB(255,255,255)
 state.qFarmTime.TextColor3=Color3.fromRGB(255,255,255)
 qRingArt.ImageColor3=Color3.fromRGB(255,255,255)
 state.quickFx.toggleGlyph.TextColor3=core.on and Color3.fromRGB(255,224,163) or Color3.fromRGB(157,246,198)
end
state.quickFx.paintSpectrum()
local qProgressBg=frame(quick,0,0,1,1,C.black,0);qProgressBg.Visible=false
local qProgress=frame(qProgressBg,0,0,1,1,C.gold,0)
local qProgressTween=nil
local qProgressLastWidth=-1
-- Atlas fallback is static segmented geometry, no animation or polling.
state.quickFx.ticks={}
if not _G.NKMPJ_RING_ATLAS_URI then
 for i=1,36 do
  local a=math.rad(135+(i-.5)*270/36)
  local tick=frame(qRingBg,31.7+math.cos(a)*23.1,30.8+math.sin(a)*23.1,2.6,4.4,Color3.fromRGB(40,53,45),1)
  tick.Rotation=math.deg(a)+90;tick.ZIndex=3;tick.Active=false
  state.quickFx.ticks[i]=tick
 end
end
local function setQuickRing(ratio,hasCap)
 local active=hasCap and math.clamp(math.floor(ratio*100+.5),0,100) or 0
 local complete=hasCap and ratio>=1
 if complete and state.quickFx.completed==false and quick.Visible and (state.fx or 0)>=2 then
  state.quickFx.completionTween:Cancel()
  state.quickFx.completionStroke.Transparency=1
  state.quickFx.completionTween:Play()
 end
 state.quickFx.completed=complete
 if active==qRingStep then return end
 qRingStep=active
 if _G.NKMPJ_RING_ATLAS_URI then
  qRingArt.ImageRectOffset=Vector2.new((active%10)*80,math.floor(active/10)*80)
 else
  for i,tick in ipairs(state.quickFx.ticks) do
   tick.BackgroundColor3=i<=math.floor(active*36/100+.5) and Color3.fromRGB(100,226,167) or Color3.fromRGB(40,53,45)
  end
 end
end
state.quickFx.running=false
state.syncQuickMotion=function()
 local shouldRun=state.alive and state.mode=='quick' and core.on and not core.manualPaused and
  not (state.ux and state.ux.perfPaused) and (state.fx or 0)>=2
 if state.quickFx.running==shouldRun then return end
 state.quickFx.running=shouldRun
 state.quickFx.neonTween:Cancel()
 state.quickFx.neonGradient.Offset=Vector2.new(-.55,0)
 if shouldRun then state.quickFx.neonTween:Play() end
end
-- Mini Orb is the actual user-selected PNG and nothing else: no panel, no shadow.
local MINI=48
local mini=make('ImageButton',gui,{Name='MiniOrbOnly_V74',
 Position=UDim2.fromOffset(x+W*scale-MINI-8,y+75),
 Size=UDim2.fromOffset(MINI,MINI),BackgroundTransparency=1,BorderSizePixel=0,
 Image=iconUri or '',ScaleType=Enum.ScaleType.Fit,AutoButtonColor=true,Visible=false})
if not iconUri then
 mini.Image=''
 local miniN=text(mini,'N',0,0,MINI,MINI,28,true,C.gold,Enum.TextXAlignment.Center)
 miniN.Active=false
end
-- Prefer smooth sampling of the SAME original asset; keep old-client fallback.
for _,originalLogo in ipairs({logoImage,qLogo,mini}) do
 pcall(function()
  if Enum.ResamplerMode and Enum.ResamplerMode.Default then
   originalLogo.ResampleMode=Enum.ResamplerMode.Default
  end
 end)
end
local uiConnections={}
local fxTracks={}
-- V8.1.0 | ULTIMATE UX MANAGER (no periodic GUI update loop).
-- One table owns notifications, settings memory, UI error fencing and work budget.
do
 local ux={saveQueued=false,toastRevision=0,lastToast='',lastToastAt=-math.huge,
  errors=0,errorLast='',errorAt=-math.huge,perfPaused=false,perfUntil=0,
  lastHealthyAt=0,uiTasks={status=false,snapshot=false},uiFlushing=false,
  lastCommand={},tests={status='รอตรวจสอบ',problems={}},dockSnap=20}
 state.ux=ux
 function ux.safe(label,fn,...)
  if not state.alive then return false end
  local ok,err=pcall(fn,...)
  if not ok then
   ux.errors=ux.errors+1
   ux.errorLast=tostring(label)..': '..tostring(err):sub(1,100)
   if os.clock()-ux.errorAt>3 then
    ux.errorAt=os.clock()
    warn('NKMPJ UI isolate: '..ux.errorLast)
    if type(state.logSmart)=='function' then pcall(state.logSmart,'UI: '..ux.errorLast) end
   end
  end
  return ok
 end
 local toastBox=frame(shell,51,307,288,27,Color3.fromRGB(54,47,34),9)
 toastBox.ZIndex=35;toastBox.Visible=false
 edge(toastBox,C.edge,.78,1)
 local toastLabel=text(toastBox,'',10,2,268,23,11,true,C.pearl)
 toastLabel.ZIndex=36;toastLabel.TextTruncate=Enum.TextTruncate.AtEnd
 function ux.notify(message,kind)
  if not state.alive then return end
  message=tostring(message or '')
  if message=='' then return end
  local now=os.clock()
  if ux.lastToast==message and now-ux.lastToastAt<1.6 then return end
  ux.lastToast=message;ux.lastToastAt=now
  ux.toastRevision=ux.toastRevision+1
  local rev=ux.toastRevision
  if state.mode=='mini' then return end
  if state.mode=='quick' then
   ux.toastQuickUntil=now+1.55
   qState.Text=message
   qState.TextColor3=kind=='warning' and C.gold or C.mint
  else
   toastLabel.Text=message
   toastLabel.TextColor3=kind=='warning' and C.gold or C.pearl
   toastBox.Visible=true
  end
  task.delay(1.6,function()
   if not state.alive or rev~=ux.toastRevision then return end
   toastBox.Visible=false
   ux.toastQuickUntil=0
   if state.mode=='quick' and type(state.paintOperationalStatus)=='function' then
    ux.safe('toast-status',state.paintOperationalStatus)
   end
  end)
 end
 -- Write UI-only preferences after the USER changes something, never while size ticks.
 -- Previous JSON backups for farm settings remain separate and compatible.
 function ux.capture()
  return {format='NKMPJ_V81_UI',version=1,
   theme=state.theme,fx=state.fx,surface=state.surface,motion=state.motion,
   page=state.page,uiMode=state.mode,windowSize=1,
   positions={full={shell.Position.X.Offset,shell.Position.Y.Offset},
    quick={quick.Position.X.Offset,quick.Position.Y.Offset},
    mini={mini.Position.X.Offset,mini.Position.Y.Offset}}}
 end
 function ux.scheduleSave()
  if not state.alive then return end
  _G.NKMPJ_V81_UI_STATE=ux.capture()
  if ux.saveQueued then return end
  ux.saveQueued=true
  task.delay(1.5,function()
   ux.saveQueued=false
   if not state.alive then return end
   local current=ux.capture()
   _G.NKMPJ_V81_UI_STATE=current
   if type(writefile)~='function' then return end
   ux.safe('prefs-save',function()
    local http=game:GetService('HttpService')
    writefile('NKMPJ_V81_UI_Prefs.json',http:JSONEncode(current))
   end)
  end)
 end
 function ux.command(name,cooldown)
  if not state.alive then return false end
  local now=os.clock()
  local last=ux.lastCommand[name] or -math.huge
  if now-last<(cooldown or 1) then
   ux.notify('⏳ กำลังรอคำสั่งก่อนหน้า','warning')
   return false
  end
  ux.lastCommand[name]=now
  return true
 end
 function ux.restore()
  local data=_G.NKMPJ_V81_UI_STATE
  if type(data)~='table' and type(readfile)=='function' then
   local ok,result=pcall(function()
    local raw=readfile('NKMPJ_V81_UI_Prefs.json')
    return game:GetService('HttpService'):JSONDecode(raw)
   end)
   if ok then data=result end
  end
  if type(data)~='table' or data.format~='NKMPJ_V81_UI' or data.version~=1 then return end
  local function choose(n,low,high,old)
   return type(n)=='number' and n==n and n>=low and n<=high and math.floor(n) or old
  end
  state.theme=choose(data.theme,1,3,state.theme)
  state.fx=choose(data.fx,0,3,state.fx)
  state.surface=choose(data.surface,1,3,state.surface)
  state.motion=choose(data.motion,1,3,state.motion)
  state.windowSize=1 -- Compact LOCK, including legacy file content.
  _G.NKMPJ_V71_THEME=state.theme;_G.NKMPJ_V71_FX=state.fx
  _G.NKMPJ_V72_SURFACE=state.surface;_G.NKMPJ_V72_MOTION=state.motion
  if type(data.positions)=='table' then
   for id,obj in pairs({full=shell,quick=quick,mini=mini}) do
    local coords=data.positions[id]
    if type(coords)=='table' and type(coords[1])=='number' and type(coords[2])=='number'
     and coords[1]==coords[1] and coords[2]==coords[2] then
     local ww=obj==shell and W*shellScale.Scale or (obj==quick and qFootW or MINI)
     local hh=obj==shell and H*shellScale.Scale or (obj==quick and qFootH or MINI)
     local view=viewport()
     local xx=math.clamp(coords[1],3,math.max(3,view.X-ww-3))
     local yy=math.clamp(coords[2],3,math.max(3,view.Y-hh-3))
     obj.Position=UDim2.fromOffset(xx,yy)
    end
   end
  end
  local target=choose(data.page,1,4,1)
  if type(ux.applyRestored)=='function' then ux.applyRestored(target,data.uiMode) end
  if type(state.logSmart)=='function' then state.logSmart('คืนค่า UI/ตำแหน่งที่บันทึกไว้') end
 end
 function ux.selfTest()
  if not state.alive or not core.alive then return end
  local issues={}
  local function check(label,condition)
   if not condition then issues[#issues+1]=label end
  end
  check('PlayerGui',gui.Parent==pg)
  check('Compact UI',state.windowSize==1 and shellScale.Scale<=1)
  check('4 TABS',#tabs==4 and #pages==4)
  check('LIVE',type(core.onLiveSize)=='function' and type(core.control.getSize)=='function')
  check('FARM',type(core.control.toggle)=='function' and type(core.control.stop)=='function')
  check('EXIT',type(state.destroy)=='function' and type(titanSession.shutdown)=='function')
  ux.tests.problems=issues
  ux.tests.status=#issues==0 and '✅ ผ่าน 6/6' or ('⚠️ ตรวจพบ '..#issues..' จุด')
  if type(state.logSmart)=='function' then state.logSmart('SELF-TEST '..ux.tests.status) end
  if #issues>0 then warn('NKMPJ self-test: '..table.concat(issues,', ')) end
 end
end

local function stopFX()
 for _,t in ipairs(fxTracks) do pcall(function() t:Cancel() end) end
 fxTracks={}
 if state.visualUltra and state.visualUltra.stopFX then state.visualUltra.stopFX() end
end
-- V7.6.1 Smooth Fix: a small, deterministic effect budget.
-- User-selected FX still controls richness; at most FOUR long-lived tweens,
-- and effects hidden behind other pages are not animated.
local function startFX()
 stopFX()
 gleam.BackgroundTransparency=1
 headerSweep.BackgroundTransparency=1
 actionSheen.BackgroundTransparency=1
 progressShine.BackgroundTransparency=1
 shellStroke.Transparency=.60
 logoStroke.Transparency=.50
 auraStroke.Transparency=.72
 gemOutline.Transparency=.80
 if state.fx==0 or state.mode~='full' or (state.ux and state.ux.perfPaused) then return end
 local level=state.fx
 local pace=({1.5,1,.78})[state.motion] or 1
 local dur=(level>=3 and 8 or (level==2 and 10 or 13))*pace
 local function repeating(o,ti,props)
  if #fxTracks>=4 then return end
  local tw=TS:Create(o,ti,props)
  fxTracks[#fxTracks+1]=tw
 end
 -- One smooth engine-driven logo pulse across ALL tabs.
 repeating(logoStroke,TweenInfo.new(dur*.65,Enum.EasingStyle.Sine,
  Enum.EasingDirection.InOut,-1,true),{Transparency=.84})
 -- No moving header divider: reserve effects budget for visible logo/progress.
 if state.page==1 and level>=2 then
  -- Keep home-page effects idle when another page is selected.
  progressShine.Position=UDim2.fromOffset(-18,-1)
  progressShine.BackgroundTransparency=.76
  repeating(progressShine,TweenInfo.new(dur*.85,Enum.EasingStyle.Linear,
   Enum.EasingDirection.InOut,-1,false),{Position=UDim2.fromOffset(350,-1)})
 end
 -- Reactor no longer spins: smaller static emblem is lighter and less distracting.
 if state.visualUltra and state.visualUltra.startFX then
  state.visualUltra.startFX(repeating,dur,level)
 end
 for _,t in ipairs(fxTracks) do t:Play() end
end
local function applyPersonalization()
 local palettesForSurface={0,.035,.12}
 inner.BackgroundTransparency=palettesForSurface[state.surface]
 hero.BackgroundTransparency=({0,.04,.11})[state.surface]
 -- Keep the Compact physical footprint; adapt down only on small viewports.
 state.windowSize=1
 shellScale.Scale=math.min(scale,.87)
 local v=viewport()
 local xx=math.clamp(shell.Position.X.Offset,3,math.max(3,v.X-W*shellScale.Scale-3))
 local yy=math.clamp(shell.Position.Y.Offset,3,math.max(3,v.Y-H*shellScale.Scale-3))
 shell.Position=UDim2.fromOffset(xx,yy)
 local function mark(btns,val)
  for i,b in ipairs(btns) do
   b.BackgroundColor3=i==val and Color3.fromRGB(92,75,46) or C.raised
   b.TextColor3=i==val and C.pearl or C.muted
  end
 end
 mark(surfaceBtns,state.surface)
 mark(motionBtns,state.motion)
 mark(sizeBtns,state.windowSize)
end
local function theme()
 local pal=palettes[state.theme]
 local prime=pal.a
 for _,obj in ipairs({headerLine,tabAccent,gleam,progressFill,qProgress,topGlint,
  gemOutline,logoStroke,auraStroke,orbitStroke,titleRail}) do
  if obj:IsA('UIStroke') then obj.Color=prime else obj.BackgroundColor3=prime end
 end
 eyebrow.TextColor3=prime;subtitle.TextColor3=prime
 percent.TextColor3=prime;timeLabel.TextColor3=prime
 qRingStep=-1
 state.quickFx.phase=nil
 qRingArt.ImageRectOffset=Vector2.new(0,0)
 qRingIcon.TextColor3=C.gold
 state.quickFx.neonStroke.Color=Color3.fromRGB(255,255,255)
 lookStatus.TextColor3=prime;hint.TextColor3=C.muted
 progressGradient.Color=ColorSequence.new(pal.a,pal.b)
 startGrad.Color=ColorSequence.new(pal.a,pal.b)
 state.quickFx.paintSpectrum()
 start.BackgroundColor3=prime
 save.BackgroundColor3=prime
 rateLabel.TextColor3=prime
 for i,b in ipairs(themeButtons) do
  b.Text=i==state.theme and 'ใช้อยู่' or 'เลือก'
  b.BackgroundColor3=i==state.theme and Color3.fromRGB(92,76,47) or C.raised
 end
 if state.visualUltra and state.visualUltra.applyTheme then state.visualUltra.applyTheme() end
 state.quickFx.paintSpectrum()
end
local function selectPage(i)
 state.page=i
 for j,p in ipairs(pages) do
  p.Visible=j==i
  if j==i then
   if state.fx>0 and state.mode=='full' then
    p.Position=UDim2.fromOffset(19,145)
    animate(p,{Position=UDim2.fromOffset(13,145)},.24)
   else p.Position=UDim2.fromOffset(13,145) end
  end
 end
 for j,b in ipairs(tabs) do
  b.BackgroundColor3=j==i and Color3.fromRGB(73,60,37) or Color3.fromRGB(18,20,17)
  b.TextColor3=j==i and C.pearl or C.muted
 end
 -- Filled selected-tab state replaces moving underline
 if state.visualUltra and state.visualUltra.selectPage then state.visualUltra.selectPage(i) end
 startFX() -- Selectively run only the visible page's effects.
 if state.ux then state.ux.scheduleSave() end
 if state.requestFullSnapshot then task.defer(state.requestFullSnapshot) end
end
for i,b in ipairs(tabs) do
 local n=i;b.Activated:Connect(function()selectPage(n)end)
end
local function fxSelect()
 if state.syncQuickMotion then state.syncQuickMotion() end
 for i,b in ipairs(fxBtns) do
  b.BackgroundColor3=(i-1)==state.fx and Color3.fromRGB(93,74,42) or C.raised
  b.TextColor3=(i-1)==state.fx and C.pearl or C.muted
 end
 startFX()
end
for i,b in ipairs(themeButtons) do
 local n=i;b.Activated:Connect(function()
  state.theme=n;_G.NKMPJ_V71_THEME=n;theme()
  if state.ux then state.ux.scheduleSave() end
 end)
end
for i,b in ipairs(fxBtns) do
 local n=i-1;b.Activated:Connect(function()
  state.fx=n;_G.NKMPJ_V71_FX=n;fxSelect()
  if state.ux then state.ux.scheduleSave() end
 end)
end
for i,b in ipairs(surfaceBtns) do
 local n=i;b.Activated:Connect(function()
  state.surface=n;_G.NKMPJ_V72_SURFACE=n;applyPersonalization()
  if state.ux then state.ux.scheduleSave() end
 end)
end
for i,b in ipairs(motionBtns) do
 local n=i;b.Activated:Connect(function()
  state.motion=n;_G.NKMPJ_V72_MOTION=n;applyPersonalization();startFX()
  if state.ux then state.ux.scheduleSave() end
 end)
end
-- Compact size is intentionally immutable: do not attach size-changing callbacks.
styleReset.Activated:Connect(function()
 state.theme=1;state.fx=2;state.surface=2;state.motion=2;state.windowSize=1
 _G.NKMPJ_V71_THEME=1;_G.NKMPJ_V71_FX=2
 _G.NKMPJ_V72_SURFACE=2;_G.NKMPJ_V72_MOTION=2;_G.NKMPJ_V72_SIZE=1
 theme();applyPersonalization();fxSelect()
 if state.ux then state.ux.scheduleSave() end
end)
-- Quick HUD idle transparency: preserve original alpha values and palette.
-- One deferred idle check at a time; TweenService runs only on state changes.
do
 local idle={delay=5,last=os.clock(),pending=false,faded=false,dragging=false,focused=true,tracks={},items={}}
 state.quickIdle=idle
 local function remember(o,prop,amount,props)
  local base=o[prop]
  if base<1 then props[prop]={base=base,amount=amount} end
 end
 local function register(o)
  local props={}
  if o:IsA('GuiObject') then remember(o,'BackgroundTransparency',.76,props) end
  if o:IsA('TextLabel') or o:IsA('TextButton') or o:IsA('TextBox') then
   remember(o,'TextTransparency',.34,props)
   remember(o,'TextStrokeTransparency',.34,props)
  end
  if o:IsA('ImageLabel') or o:IsA('ImageButton') then remember(o,'ImageTransparency',.56,props) end
  if o:IsA('UIStroke') and o~=state.quickFx.completionStroke then remember(o,'Transparency',.60,props) end
  if next(props) then idle.items[#idle.items+1]={object=o,props=props} end
 end
 register(quick)
 for _,o in ipairs(quick:GetDescendants()) do register(o) end
 function idle.cancel()
  for _,tw in ipairs(idle.tracks) do pcall(function()tw:Cancel()end) end
  idle.tracks={}
 end
 function idle.paint(faded,instant)
  if idle.faded==faded and not instant then return end
  idle.faded=faded;idle.cancel()
  for _,item in ipairs(idle.items) do
   local o=item.object
   if o.Parent then
    local goal={}
    for prop,p in pairs(item.props) do goal[prop]=faded and (p.base+(1-p.base)*p.amount) or p.base end
    if instant or state.fx==0 then for prop,value in pairs(goal) do o[prop]=value end
    else
     local tw=TS:Create(o,TweenInfo.new(faded and .38 or .16,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),goal)
     idle.tracks[#idle.tracks+1]=tw;tw:Play()
    end
   end
  end
 end
 local function check()
  idle.pending=false
  if not state.alive or state.mode~='quick' then return end
  if idle.dragging then return end
  local remaining=idle.delay-(os.clock()-idle.last)
  if not idle.focused or remaining<=0 then idle.paint(true);return end
  idle.pending=true;task.delay(remaining,check)
 end
 function idle.wake()
  if not state.alive or state.mode~='quick' then return end
  idle.last=os.clock()
  if idle.faded then idle.paint(false) end
  if not idle.pending and not idle.dragging then idle.pending=true;task.delay(idle.delay,check) end
 end
 function idle.mode(mode)
  idle.dragging=false
  idle.paint(false,true)
  if mode=='quick' then idle.wake() end
 end
 table.insert(uiConnections,UIS.InputChanged:Connect(function(input)
  if input.UserInputType==Enum.UserInputType.MouseMovement or input.UserInputType==Enum.UserInputType.Touch then idle.wake() end
 end))
 table.insert(uiConnections,UIS.InputBegan:Connect(function(input)
  if input.UserInputType==Enum.UserInputType.Touch then idle.wake() end
 end))
 for _,button in ipairs({qToggle,qFull,state.quickFx.exit}) do
  table.insert(uiConnections,button.InputBegan:Connect(function(input)
   if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then idle.wake() end
  end))
 end
 table.insert(uiConnections,UIS.WindowFocusReleased:Connect(function()
  idle.focused=false
  if state.alive and state.mode=='quick' and not idle.dragging then idle.paint(true) end
 end))
 table.insert(uiConnections,UIS.WindowFocused:Connect(function()idle.focused=true;idle.wake()end))
end
local function setMode(mode,skipIntro)
 state.mode=mode
 shell.Visible=mode=='full'
 quick.Visible=mode=='quick'
 if state.quickIdle then state.quickIdle.mode(mode) end
 if mode=='quick' then state.quickFx.paintSpectrum();state.quickFx.phase=nil end
 if mode~='quick' then state.quickFx.completionTween:Cancel();state.quickFx.completionStroke.Transparency=1 end
 mini.Visible=mode=='mini'
 if mode=='full' then startFX() else stopFX() end
 updateTitleShimmer(mode)
 state.syncQuickMotion()
 if state.paintLiveFarmTime then state.paintLiveFarmTime(true) end
 if not skipIntro and state.visualUltra and state.visualUltra.setMode then state.visualUltra.setMode(mode) end
 if state.ux then state.ux.scheduleSave() end
 if state.requestFullSnapshot then task.defer(state.requestFullSnapshot) end
 if state.requestLiveSnapshot then task.defer(state.requestLiveSnapshot) end
 end
-- V8.1.29.0 | Royal Morph: UI-only transition between Full and Quick.
-- A single reusable cover avoids cloning the console or changing its layout.
-- No render-step connection, new loop, or modification of operational state.
do
 local morph={busy=false,revision=0,tracks={}}
 state.royalMorph=morph
 local cover=make('Frame',gui,{Name='RoyalMorphCover',Visible=false,Active=true,
  BorderSizePixel=0,BackgroundColor3=Color3.fromRGB(10,10,8),BackgroundTransparency=1,
  ZIndex=100,ClipsDescendants=true,Size=UDim2.fromOffset(1,1)})
 local rounding=make('UICorner',cover,{CornerRadius=UDim.new(0,12)})
 local rim=edge(cover,Color3.fromRGB(240,203,137),1,1)
 local sheen=grad(cover,Color3.fromRGB(55,42,23),Color3.fromRGB(110,110,105),110)
 -- UIGradient multiplies the base color; white carrier preserves actual palette.
 cover.BackgroundColor3=Color3.fromRGB(255,255,255)
 sheen.Color=ColorSequence.new(Color3.fromRGB(34,27,17),Color3.fromRGB(5,6,6))
 local function rect(o)
  local k=o==shell and shellScale.Scale or quickScale.Scale
  return o.Position,UDim2.fromOffset(o.Size.X.Offset*k,o.Size.Y.Offset*k),o==shell and 18*k or 12*k
 end
 local function tween(o,goal,seconds,style)
  local t=TS:Create(o,TweenInfo.new(seconds,style or Enum.EasingStyle.Quad,Enum.EasingDirection.Out),goal)
  morph.tracks[#morph.tracks+1]=t
  t:Play()
  return t
 end
 function morph.cancel()
  morph.revision=morph.revision+1
  morph.busy=false
  for _,t in ipairs(morph.tracks) do pcall(function()t:Cancel()end) end
  morph.tracks={}
  cover.Visible=false
  if state.alive then
   shell.Visible=state.mode=='full';quick.Visible=state.mode=='quick';mini.Visible=state.mode=='mini'
  end
 end
 function morph.go(mode)
  if morph.busy or not state.alive or state.mode==mode then return end
  local from=state.mode
  if not ((from=='full' and mode=='quick') or (from=='quick' and mode=='full'))
   or (state.fx or 0)<2 or (state.ux and state.ux.perfPaused) then
   setMode(mode);return
  end
  local source=from=='full' and shell or quick
  local target=mode=='full' and shell or quick
  local p1,s1,r1=rect(source)
  local p2,s2,r2=rect(target)
  morph.busy=true;morph.revision=morph.revision+1
  local revision=morph.revision
  local function valid() return state.alive and morph.revision==revision end
  -- NORMAL: .42s total; existing Motion setting selects a slower/faster pace.
  local pace=state.motion==1 and 1.25 or (state.motion==3 and .8 or 1)
  task.spawn(function()
   local ok,err=pcall(function()
    if not valid() then return end
    cover.Position=p1;cover.Size=s1;rounding.CornerRadius=UDim.new(0,r1)
    cover.BackgroundTransparency=1;rim.Transparency=1;cover.Visible=true
    tween(rim,{Transparency=.18},.08*pace)
    local fade=tween(cover,{BackgroundTransparency=0},.08*pace)
    fade.Completed:Wait()
    if not valid() then return end
    -- Switch using the original mode function; skip its redundant intro scale.
    setMode(mode,true)
    target.Visible=false
    local travel=tween(cover,{Position=p2,Size=s2},.24*pace,Enum.EasingStyle.Quart)
    tween(rounding,{CornerRadius=UDim.new(0,r2)},.24*pace,Enum.EasingStyle.Quart)
    travel.Completed:Wait()
    if not valid() then return end
    target.Visible=true
    tween(rim,{Transparency=1},.10*pace)
    local reveal=tween(cover,{BackgroundTransparency=1},.10*pace)
    reveal.Completed:Wait()
   end)
   if not valid() then return end
   morph.cancel()
   if not ok then
    warn('NKMPJ UI morph fallback: '..tostring(err))
    if state.mode~=mode then setMode(mode,true) end
   end
  end)
 end
end
-- Restore settings only after all local UI callbacks have been defined.
state.ux.applyRestored=function(target,oldMode)
 theme();applyPersonalization();fxSelect();selectPage(target)
 -- Restore Quick only; never boot into an invisible mini orb by accident.
 if oldMode=='quick' then setMode('quick') end
end
local function clampPos(xx,yy,ww,hh)
 local view=viewport()
 return math.clamp(xx,3,math.max(3,view.X-ww-3)),
        math.clamp(yy,3,math.max(3,view.Y-hh-3))
end
miniButton.Activated:Connect(function()
 if state.royalMorph.busy then return end
 local xx,yy=clampPos(shell.Position.X.Offset+W*shellScale.Scale-MINI-8,shell.Position.Y.Offset+74,MINI,MINI)
 mini.Position=UDim2.fromOffset(xx,yy)
 setMode('mini')
end)
quickButton.Activated:Connect(function()
 if state.royalMorph.busy then return end
 local xx,yy=clampPos(quick.Position.X.Offset,quick.Position.Y.Offset,qFootW,qFootH)
 quick.Position=UDim2.fromOffset(xx,yy)
 state.royalMorph.go('quick')
end)
qFull.Activated:Connect(function()
 if state.royalMorph.busy then return end
 local xx,yy=clampPos(quick.Position.X.Offset,quick.Position.Y.Offset,W*shellScale.Scale,H*shellScale.Scale)
 shell.Position=UDim2.fromOffset(xx,yy);state.royalMorph.go('full')
end)
local moved=false
mini.Activated:Connect(function()
 if moved then moved=false;return end
 local xx,yy=clampPos(mini.Position.X.Offset,mini.Position.Y.Offset,W*shellScale.Scale,H*shellScale.Scale)
 shell.Position=UDim2.fromOffset(xx,yy)
 setMode('full')
end)
local drag={on=false,who=nil,touch=nil,pos=nil,origin=nil}
-- A single transparent hit surface prevents the labels/gauge from swallowing drag input.
state.quickFx.dragHandle=make('Frame',quick,{Name='QuickDragSurface',Position=UDim2.fromOffset(0,0),
 Size=UDim2.fromOffset(qw,86),BackgroundTransparency=1,BorderSizePixel=0,Active=true,ZIndex=20})
local function dragHandle(handle,target)
 table.insert(uiConnections,handle.InputBegan:Connect(function(inp)
  if inp.UserInputType==Enum.UserInputType.MouseButton1 or inp.UserInputType==Enum.UserInputType.Touch then
   if drag.on or not target.Visible or (state.royalMorph and state.royalMorph.busy) then return end
   drag.on=true;drag.who=target;drag.touch=inp.UserInputType==Enum.UserInputType.Touch and inp or nil
   drag.pos=inp.Position;drag.origin=target.Position
   if target==quick and state.quickIdle then state.quickIdle.dragging=true;state.quickIdle.wake() end
  end
 end))
end
dragHandle(header,shell)
dragHandle(state.quickFx.dragHandle,quick)
dragHandle(mini,mini)
table.insert(uiConnections,UIS.InputChanged:Connect(function(inp)
 if not drag.on or not drag.who then return end
 if drag.touch then if inp~=drag.touch then return end
 elseif inp.UserInputType~=Enum.UserInputType.MouseMovement then return end
 local delta=inp.Position-drag.pos
 local target=drag.who
 local ww=target==shell and W*shellScale.Scale or target.AbsoluteSize.X
 local hh=target==shell and H*shellScale.Scale or target.AbsoluteSize.Y
 local xx,yy=clampPos(drag.origin.X.Offset+delta.X,drag.origin.Y.Offset+delta.Y,ww,hh)
 target.Position=UDim2.fromOffset(xx,yy)
 if target==mini and delta.Magnitude>6 then moved=true end
end))
table.insert(uiConnections,UIS.InputEnded:Connect(function(inp)
 if drag.on and ((drag.touch and drag.touch==inp) or
  (not drag.touch and inp.UserInputType==Enum.UserInputType.MouseButton1)) then
  local target=drag.who
  drag.on=false;drag.who=nil;drag.touch=nil
  if target==quick then
   -- No edge snapping: keep the user's exact chosen position within the viewport.
   local xx,yy=clampPos(target.Position.X.Offset,target.Position.Y.Offset,qw*quickScale.Scale,qh*quickScale.Scale)
   target.Position=UDim2.fromOffset(xx,yy)
   if state.quickIdle then state.quickIdle.dragging=false;state.quickIdle.wake() end
  elseif target==mini then
   local ww,hh=MINI,MINI
   local view=viewport()
   local xx,yy=clampPos(target.Position.X.Offset,target.Position.Y.Offset,ww,hh)
   local right=math.max(3,view.X-ww-3)
   local left=3
   if math.abs(xx-left)<=20 then xx=left
   elseif math.abs(xx-right)<=20 then xx=right end
   target.Position=UDim2.fromOffset(xx,yy)
  end
  if state.ux then state.ux.scheduleSave() end
 end
end))
table.insert(uiConnections,UIS.WindowFocusReleased:Connect(function()
 if not drag.on then return end
 local target=drag.who
 drag.on=false;drag.who=nil;drag.touch=nil
 if target==quick and state.quickIdle then
  state.quickIdle.dragging=false;state.quickIdle.paint(true)
 end
 if state.ux then state.ux.scheduleSave() end
end))
local lastProgress=-1
local rateHeights={}
local rateTweens={}
-- V8.1.17.5: Only the visible Quick HUD receives live size/percentage/progress.
-- Full Console takes a one-off snapshot on entry or when explicitly refreshed.
 -- Quick HUD: no added game reads, click controls, or number tween.
local function paintLiveSize(p,cap,allowFullSnapshot)
 if not state.alive or not core.alive or not gui.Parent then return end
 if state.mode~='quick' and not (state.mode=='full' and allowFullSnapshot) then return end
 p=tonumber(p)
 cap=tonumber(cap)
 -- A missing source is UNKNOWN, never present it as a genuine zero.
 if not p or p<0 then
  if state.mode=='quick' then
   if qPercent.Text~='--%' then qPercent.Text='--%' end
   if qHint.Text~='รอค่าจากเกม' then qHint.Text='รอค่าจากเกม' end
   if not qHint.Visible then qHint.Visible=true end
   if qState.Visible then qState.Visible=false end
   setQuickRing(0,false)
  end
  return
 end
 if state.mode=='full' then
  local shown=fmt(p)
  if number.Text~=shown then
   number.Text=shown
   local digits=#shown
   local fontSize=digits>=16 and 19 or (digits>=14 and 21 or (digits>=12 and 23 or (digits>=10 and 25 or 28)))
   if number.TextSize~=fontSize then number.TextSize=fontSize end
  end
 end
 if not cap or cap<=0 then
  if state.mode=='full' then
   capHint.Text='เป้าหมาย  —'
   percent.Text='--%'
   progressFill.Size=UDim2.fromOffset(1,6)
   lastProgress=-1
  elseif state.mode=='quick' then
   if qPercent.Text~='--%' then qPercent.Text='--%' end
   if qHint.Text~='รอค่าความจุ' then qHint.Text='รอค่าความจุ' end
   if not qHint.Visible then qHint.Visible=true end
   if qState.Visible then qState.Visible=false end
   setQuickRing(0,false)
  end
  return
 end
 local ratio=math.clamp(p/cap,0,1)
 local percentText=string.format('%.1f%%',ratio*100)
 if state.mode=='full' then
  local capText='เป้าหมาย  '..fmt(cap)
  if capHint.Text~=capText then capHint.Text=capText end
  if percent.Text~=percentText then percent.Text=percentText end
  local width=math.max(1,math.floor(338*ratio+.5))
  if lastProgress~=width then
   lastProgress=width
   progressFill.Size=UDim2.fromOffset(width,6)
  end
 elseif state.mode=='quick' then
  if qPercent.Text~=percentText then
   qPercent.Text=percentText
   qPercent.TextSize=#percentText>=6 and 8 or 10
  end
  if qHint.Visible then qHint.Visible=false end
  if not qState.Visible then qState.Visible=true end
  setQuickRing(ratio,true)
 end
end
state.requestLiveSnapshot=function()
 if not state.alive or not core.alive or state.mode=='mini' then return end
 local p=core.control.getSize()
 if type(p)~='number' then p=core.lastLiveSize end
 local cap=core.control.getCapacity()
 paintLiveSize(p,cap,true)
end
-- Single status source shared by Full Console and Quick HUD.
-- Event-driven: this is called on status changes and existing user snapshots.
state.paintOperationalStatus=function()
 if not state.alive or not core.alive or state.mode=='mini' then return end
 local label,small,color,background
 if core.manualPaused then
  label='⏸ พักเมาส์ • ผู้ใช้ควบคุม';small='⏸ พักเมาส์'
  color=C.gold;background=Color3.fromRGB(55,43,25)
 elseif core.resetPending then
  label='🔄 กำลังรีเซ็ต';small='🔄 รีเซ็ต'
  color=C.gold;background=Color3.fromRGB(52,40,22)
 elseif core.mapBusy then
  label='🗺️ กำลังเปลี่ยนแมพ';small='🗺️ เปลี่ยนแมพ'
  color=C.cyan;background=Color3.fromRGB(22,42,53)
 elseif core.menuPauseActive then
  label='⚠️ เมนูแมพเปิด • พักกิน';small='⚠️ เมนูแมพเปิด'
  color=C.gold;background=Color3.fromRGB(52,40,22)
 elseif core.mapGuardActive then
  label='⚠️ ไม่โต • Auto Map พัก';small='⚠️ กินไม่เพิ่ม'
  color=C.gold;background=Color3.fromRGB(52,40,22)
 elseif core.on then
  label='กำลังฟาร์ม';small='กำลังฟาร์ม'
  color=C.mint;background=Color3.fromRGB(20,44,39)
 elseif core.lastFarmError then
  label='⚠️ ฟาร์มหยุดเพราะข้อผิดพลาด';small='⚠️ FARM ERROR'
  color=C.gold;background=Color3.fromRGB(54,42,24)
 elseif not core.on then
  local reason=''
  pcall(function()reason=tostring(core.control.getMessage() or '')end)
  if reason:find('ไม่ได้',1,true) or reason:find('ผิดพลาด',1,true)
      or reason:find('อ่านข้อมูล',1,true) then
   label='⚠️ ฟาร์มหยุด: '..reason:sub(1,55)
   small='⚠️ '..reason:sub(1,26)
   color=C.gold;background=Color3.fromRGB(54,42,24)
  else
   label='หยุดฟาร์ม';small='หยุด'
   color=C.muted;background=C.black
  end
 else
  label='หยุดฟาร์ม';small='หยุด'
  color=C.muted;background=C.black
 end
 if state.mode=='full' then
  if statusLabel.Text~=label then statusLabel.Text=label end
  if statusLabel.TextColor3~=color then statusLabel.TextColor3=color end
  if dot.BackgroundColor3~=color then dot.BackgroundColor3=color end
  if auraStroke.Color~=color then auraStroke.Color=color end
  if statusArea.BackgroundColor3~=background then statusArea.BackgroundColor3=background end
  local primary=core.on and '■  หยุดฟาร์ม' or '▶  เริ่มฟาร์ม'
  if start.Text~=primary then start.Text=primary end
  -- Red stop button never starts automation, unlike the gold toggle.
  emergency.BackgroundColor3=core.on and Color3.fromRGB(94,55,63) or Color3.fromRGB(59,51,51)
 elseif state.mode=='quick' then
  local primary=core.on and 'Ⅱ' or '▶'
  if qToggle.Text~=primary then qToggle.Text=primary end
   if state.quickFx.toggleGlyph.Text~=primary then state.quickFx.toggleGlyph.Text=primary end
   local caption=core.on and 'หยุด' or 'เริ่ม'
   if state.quickFx.toggleLabel.Text~=caption then state.quickFx.toggleLabel.Text=caption end
  local running=core.on and not core.manualPaused
  local amber=core.on and (core.manualPaused or core.resetPending or core.mapBusy or core.menuPauseActive)
  local key=amber and 'busy' or (running and 'running' or 'idle')
  if state.quickFx.phase~=key then
   state.quickFx.phase=key
   local tint=amber and Color3.fromRGB(198,145,75) or (running and Color3.fromRGB(100,226,167) or Color3.fromRGB(126,99,54))
   state.quickFx.ringStroke.Color=tint
   state.quickFx.paintSpectrum()
  end
  if not (state.ux and (state.ux.toastQuickUntil or 0)>os.clock()) then
   local displayed='● '..(state.quickFx.statusShort[small] or small)
    if qState.Text~=displayed then qState.Text=displayed end
   local quickColor=(color==C.muted and Color3.fromRGB(236,236,236)) or (color==C.mint and Color3.fromRGB(135,239,183)) or color
   if qState.TextColor3~=quickColor then qState.TextColor3=quickColor end
  end
  state.syncQuickMotion()
 end
end
-- V8.1.17.5: live accumulated farm clock for the visible Full/Quick HUD.
-- No new loop or game reads: called by the ALREADY EXISTING light UI pulse.
-- Core activeStart is nil while Mouse Override pauses, so the counter freezes.
state.farmClockLastWallSecond=-1
state.farmClockLastMode=''
state.paintLiveFarmTime=function(force)
 if not state.alive or not core.alive or state.mode=='mini' then return end
 local now=os.clock()
 local whole=math.floor(now)
 if not force and whole==state.farmClockLastWallSecond and state.mode==state.farmClockLastMode then return end
 state.farmClockLastWallSecond=whole;state.farmClockLastMode=state.mode
 local active=math.max(0,tonumber(core.activeTotal) or 0)
 if core.on and core.activeStart then
  active=active+math.max(0,now-core.activeStart)
 end
 local seconds=math.floor(active)
 if state.mode=='full' then
  local shown=clock(seconds)
  if timeLabel.Text~=shown then timeLabel.Text=shown end
  if state.page==2 and statsTime.Text~=shown then statsTime.Text=shown end
  -- The Benchmark countdown is for STATS only; paint just the timer/progress,
  -- not its graph or metrics, once per second while this tab is visible.
  local b=state.benchmark
  if state.page==2 and b and type(b.paintClock)=='function' then
   b.paintClock(now)
  end
 elseif state.mode=='quick' then
  local shown=clock(seconds)
  if state.qFarmTime.Text~=shown then state.qFarmTime.Text=shown end
 end
end
local function refresh()
 if not state.alive or not core.alive then return end
 -- Quick ECO: Full Console is hidden. Never compute/paint its stats, chart,
 -- toggles or perf labels while the user is viewing only the small Quick HUD.
 -- The live size/progress arrives from the event-driven core.onLiveSize.
 if state.mode=='mini' then return end
 if state.mode=='quick' then
  state.paintOperationalStatus()
  return
 end
 local p=tonumber(core.control.getSize()) or 0
 local cap=core.control.getCapacity()
 paintLiveSize(p,cap,true)
 local active=(core.activeTotal or 0)+(core.on and core.activeStart and os.clock()-core.activeStart or 0)
 state.paintOperationalStatus()
 timeLabel.Text=clock(active)
 -- Current size, capacity and progress bar are painted by paintLiveSize().
 -- The full snapshot only handles the slower dashboard statistics and chart.
 gainLabel.Text='+'..short(core.gainedSize)
 resetLabel.Text=tostring(core.resetCount or 0)
 mapLabel.Text=tostring(core.mapCount or 0)
 liveNote.Text='ตรวจทุก '..tostring(core.stallProbeSeconds or 5)..' วิ  ·  ค้าง '..tostring(core.stalls or 0)..'/2'
 statsSize.Text='+'..fmt(core.gainedSize)
 statsCubes.Text='+'..fmt(core.gainedCubes)
 statsTime.Text=clock(active)
 statsCount.Text=tostring(core.resetCount or 0)..' / '..tostring(core.mapCount or 0)
 local rate=tonumber(core.actualRate) or 0
 local shownRate=(core.manualPaused and tonumber(core.lastActiveRate)) or rate
 local rateQualifier=core.manualPaused and ' (ก่อนพัก)' or ''
 rateText.Text='⚡ คลิก '..tostring(shownRate or 0)..'/วิ'..rateQualifier..' • โต '..short(math.floor(core.turboGainRate or 0))..'/วิ'
 local rateTarget=(core.control.rates or {})[core.rate] or 85
 rateLabel.Text=tostring(rateTarget)..(core.turboEnabled and ' /วิ • AUTO' or ' ครั้ง/วินาที')
 -- V7.6: bars are drawn from rolling REAL samples by Signature Ultra.
 -- Never display repeated copies of the current rate as a fake history.
 if state.visualUltra and state.visualUltra.refresh
     and os.clock()>=(core.stutterQuietUntil or 0) then
  state.visualUltra.refresh(p,cap,rate,active)
 end
 -- HOME quick toggles share the same System flags, not separate state.
 for k,b in pairs(state.homeButtons) do
  local enabled=(k=='reset' and core.reset) or (k=='map' and core.map) or
    (k=='manual' and core.manualEnabled) or false
  local title=(k=='reset' and '🔄 รีเซ็ต') or (k=='map' and '🗺️ แมพ') or '🖱 เมาส์'
  b.Text=title..(enabled and '  ON' or '  OFF')
  b.BackgroundColor3=enabled and Color3.fromRGB(29,72,64) or Color3.fromRGB(46,45,41)
  b.TextColor3=enabled and C.pearl or C.muted
 end
 for _,pair in ipairs({{toggles.eat,core.eat},{toggles.reset,core.reset},{toggles.map,core.map},{toggles.manual,core.manualEnabled},
  {toggles.turbo,core.turboEnabled}}) do
  pair[1].Text=pair[2] and 'ON' or 'OFF'
  pair[1].BackgroundColor3=pair[2] and Color3.fromRGB(30,104,86) or C.raised
 end
 turboStatus.Text='TURBO • '..tostring(core.turboMessage or '-')..'\nโตล่าสุด '..fmt(math.floor(core.turboGainRate or 0))..'/วิ  |  ดีสุด '..tostring(core.turboBestRate or 55)..' คลิก/วิ'
 turboStatus.TextColor3=core.turboEnabled and C.gold or C.muted
 flowStatus.Text='FLOW • คลิกส่งจริง '..tostring((core.manualPaused and core.lastActiveRate) or core.actualRate or 0)..'/วิ'..(core.manualPaused and ' (ก่อนพัก)' or '')..' | เป้าหมาย '..tostring(rateTarget)..'/วิ'..
   '\nกู้คืน UI '..tostring(core.flowRecovered or 0)..' ครั้ง  |  อ่านค่า '..tostring(core.flowDataSamples or 0)..' รอบ'..
   '\nPERF READ '..string.format('%.2f',core.perfReadAvgMs or 0)..'ms  |  HUD '..string.format('%.2f',core.perfUiAvgMs or 0)..'ms'..
   '  |  CACHE '..tostring(core.pathCacheHits or 0)..
   '\nMICRO-LAG '..tostring(core.microStutters or 0)..'  |  MAP '..string.format('%.0f',core.mapLastDurationMs or 0)..'ms'..
   '  |  RESET '..string.format('%.0f',core.resetLastDurationMs or 0)..'ms'..
   '\nLIVE EVENT '..tostring(core.liveEventUpdates or 0)..'  |  GC '..tostring(math.floor(core.healthLatestKB or 0))..'KB'
 flowStatus.TextColor3=C.gold
 if state.page==2 and state.benchmark and state.benchmark.paint then
  pcall(state.benchmark.paint)
 end
 -- The shared operational-status painter handles both modes; no hidden Quick draws.
 -- Quick HUD live size and progress are painted by paintLiveSize() as well.
end
local function action(f)
 return function()
  if not state.alive or not core.alive then return end
  local ok,err=pcall(f)
  if not ok then
   if state.ux then state.ux.safe('button-error',function()error(tostring(err))end) end
  end
  if state.ux then state.ux.safe('action-refresh',refresh) else pcall(refresh) end
 end
end
start.Activated:Connect(action(core.control.toggle))
qToggle.Activated:Connect(action(core.control.toggle))
emergency.Activated:Connect(action(function()core.control.stop(true)end))
toggles.eat.Activated:Connect(action(function()core.eat=not core.eat end))
toggles.reset.Activated:Connect(action(function()core.reset=not core.reset end))
toggles.map.Activated:Connect(action(function()core.map=not core.map end))
toggles.manual.Activated:Connect(action(function()core.control.setManualEnabled(not core.manualEnabled)end))
toggles.turbo.Activated:Connect(action(function()core.control.setTurboEnabled(not core.turboEnabled)end))
-- Shortcut buttons on Home; the source of truth remains core.reset/map/manualEnabled.
state.homeButtons.reset.Activated:Connect(action(function()core.reset=not core.reset end))
state.homeButtons.map.Activated:Connect(action(function()core.map=not core.map end))
state.homeButtons.manual.Activated:Connect(action(function()core.control.setManualEnabled(not core.manualEnabled)end))
slower.Activated:Connect(action(function()core.control.setRateIndex(core.rate-1)end))
faster.Activated:Connect(action(function()core.control.setRateIndex(core.rate+1)end))
save.Activated:Connect(action(function()
 local n=tonumber((tostring(entry.Text):gsub('[,%s]','')))
 if core.control.setCap(n) then entry.Text=fmt(core.manualCap)
 else entry.Text='';entry.PlaceholderText='กรอกจำนวนเต็มที่ถูกต้อง' end
end))
autoCap.Activated:Connect(action(function()core.control.autoCap();entry.Text=''end))
testMap.Activated:Connect(action(function()
 if state.ux and not state.ux.command('manual-map-test',6) then return end
 core.control.testMap()
end))
clearStats.Activated:Connect(action(core.control.clearStats))
-- V8.1.0 | Event-only button feedback. No per-frame animation or extra farm thread.
do
 local ux=state.ux
 local function report(control,msg)
  control.Activated:Connect(function()
   if not state.alive then return end
   ux.notify(msg)
  end)
 end
 report(start,'⚡ รับคำสั่งเริ่ม/หยุดแล้ว')
 -- Quick toggle status remains visible; no temporary toast over it.
 report(emergency,'⛔ สั่งหยุดระบบแล้ว')
 report(testMap,'🗺️ กำลังตรวจคำขอข้ามแมพ')
 report(save,'💾 ตรวจสอบค่าขนาดเป้าหมายแล้ว')
 report(autoCap,'🔍 ขออ่านความจุจากเกม')
 report(clearStats,'🧹 ขอรีเซ็ตสถิติเซสชัน')
 report(state.homeButtons.reset,'🔄 สลับ Auto Reset แล้ว')
 report(state.homeButtons.map,'🗺️ สลับ Auto Map แล้ว')
 report(state.homeButtons.manual,'🖱️ สลับ Mouse Override แล้ว')
 report(toggles.turbo,'🚀 สลับ Turbo แล้ว')
 report(slower,'➖ ลดเป้าหมายคลิกแล้ว')
 report(faster,'➕ เพิ่มเป้าหมายคลิกแล้ว')
end

local function destroy()
 if not state.alive then return end
 if state.ux then state.ux.toastRevision=state.ux.toastRevision+1 end
 if state.ux then _G.NKMPJ_V81_UI_STATE=state.ux.capture() end
 state.alive=false;stopFX()
 if state.quickIdle then state.quickIdle.cancel() end
 if state.royalMorph then state.royalMorph.cancel() end
 if state.liveBridge then pcall(state.liveBridge.close) end
 if state.benchmark and state.benchmark.stopFrameMonitor then
  pcall(state.benchmark.stopFrameMonitor)
 end
 titanSession.alive=false
 if _G[SESSION_KEY]==titanSession then _G[SESSION_KEY]=nil end
 fullTitleTween:Cancel();quickTitleTween:Cancel()
 state.quickFx.neonTween:Cancel()
 if qProgressTween then qProgressTween:Cancel() end
 if state.visualUltra and state.visualUltra.destroy then
  pcall(state.visualUltra.destroy)
 end
 for _,tw in pairs(rateTweens) do pcall(function()tw:Cancel()end) end
 for _,conn in ipairs(uiConnections) do pcall(function()conn:Disconnect()end) end
 core.onHumanPointer=nil
 core.onBenchmarkTick=nil
 core.onBenchmarkBoundary=nil
 core.onRateSnapshot=nil
 core.onLiveSize=nil
 core.onLightTelemetry=nil
 core.onStatusChanged=nil
 pcall(function()core.close()end)
 gui:Destroy()
 if _G.NKMPJ_V71_UI==state then _G.NKMPJ_V71_UI=nil end
end
state.destroy=destroy
titanSession.shutdown=function()
 if state.alive then destroy()
 elseif core and core.alive then pcall(function()core.close()end) end
 titanSession.alive=false
 if _G[SESSION_KEY]==titanSession then _G[SESSION_KEY]=nil end
end
closeButton.Activated:Connect(destroy)
-- True exit uses the existing full destructor.
state.quickFx.exit.Activated:Connect(destroy)
entry.Text=core.manualCap and fmt(core.manualCap) or ''
selectPage(1);theme();applyPersonalization();fxSelect();refresh();setMode('quick',true)
-- V7.9.11 HYBRID: event-driven size, everything else mouse-wake only.
-- No extra GUI polls. A burst of pointer events queues ONE full snapshot
-- after 200ms of quiet: HUD, chart and command deck all refresh together.
local wake={pending=false,lastMove=-math.huge,total=0}
local function paintAll()
 if not state.alive or not core.alive or not gui.Parent then return end
 if state.mode=='mini' then return end -- no visible stats to repaint
 local started=os.clock()
 if state.mode=='full' and state.page==2 and type(core.onRateSnapshot)=='function' then
  pcall(core.onRateSnapshot,core.actualRate or 0,core.control.getSize(),os.clock())
 end
 local ok,err=pcall(refresh)
 if not ok and state.ux then state.ux.safe('snapshot-error',function()error(tostring(err))end) end
 if state.mode=='full' and type(state.onSnapshotSmart)=='function' then
  local good,why=pcall(state.onSnapshotSmart)
  if not good then warn('NKMPJ command snapshot: '..tostring(why)) end
 end
 wake.total=wake.total+1
 local uiMs=math.max(0,(os.clock()-started)*1000)
 core.perfUiCount=(core.perfUiCount or 0)+1
 core.perfUiAvgMs=core.perfUiCount==1 and uiMs or (core.perfUiAvgMs*.8+uiMs*.2)
 core.perfUiPeakMs=math.max(core.perfUiPeakMs or 0,uiMs)
end
-- Unified UI dispatch: one deferred microtask, keyed jobs, fixed priority.
-- Live Size bypasses this queue to avoid delays; Status precedes Heavy Snapshot.
state.ux.flushUI=function()
 if state.ux.uiFlushing then return end
 state.ux.uiFlushing=true
 task.defer(function()
  local ux=state.ux
  local statusJob=ux.uiTasks.status
  local snapshotJob=ux.uiTasks.snapshot
  ux.uiTasks.status=false;ux.uiTasks.snapshot=false
  ux.uiFlushing=false
  if not state.alive or not core.alive or not gui.Parent then return end
  if statusJob and type(state.paintOperationalStatus)=='function' then
   ux.safe('status',state.paintOperationalStatus)
  end
  if snapshotJob then paintAll() end
 end)
end
state.ux.queueUI=function(kind)
 if not state.alive or not core.alive then return end
 state.ux.uiTasks[kind]=true
 state.ux.flushUI()
end
state.requestFullSnapshot=function()state.ux.queueUI('snapshot')end
-- The game core already reads size every ~0.10s. This callback gets a
-- throttled sample from that existing read and updates ONLY the number lanes.
core.onLiveSize=function(currentSize,currentCap)
 core.lastLiveCap=currentCap
 -- Quick HUD is the ONLY continuously painted size display.
 -- Keep values cached for Full Console snapshots, but do not repaint hidden UI.
 if not state.alive or state.mode~='quick' then return end
 if state.ux then state.ux.safe('quick-live-size',paintLiveSize,currentSize,currentCap)
 else pcall(paintLiveSize,currentSize,currentCap) end
end
-- V8.1.17.5: ISOLATED, READ-ONLY, UI EVENT BRIDGE.
-- No callback from the farm coroutine; unexpected UI errors can never stop eating.
state.liveBridge={sizeObject=nil,sizeConn=nil,capObject=nil,capConn=nil,extra={}}
function state.liveBridge.publish()
 if not state.alive or not core.alive then return end
 local b=state.liveBridge
 local obj=b.sizeObject
 if not obj or not obj.Parent then return end
 local ok,sz=pcall(function()return tonumber(((obj.Text or ''):gsub(',','')))end)
 if not ok or type(sz)~='number' or sz<0 then return end
 local cap=core.control.getCapacity()
 if sz==core.lastLiveSize and cap==core.lastLiveCap then return end
 core.lastLiveSize=sz;core.lastLiveCap=cap;core.lastLiveSizeAt=os.clock()
 core.liveEventUpdates=core.liveEventUpdates+1
 if type(core.onLiveSize)=='function' then
  core.livePaints=core.livePaints+1
  pcall(core.onLiveSize,sz,cap)
 end
end
function state.liveBridge.bind()
 if not state.alive or not core.alive then return end
 local b=state.liveBridge
 local root=pg:FindFirstChild('ScreenGui')
 local sell=root and root:FindFirstChild('Sell')
 local sz=sell and sell:FindFirstChild('ProgressText')
 local shop=root and root:FindFirstChild('Shop')
 local frames=shop and shop:FindFirstChild('ShopFrames')
 local up=frames and frames:FindFirstChild('Upgrades')
 local lst=up and up:FindFirstChild('UpgradeList')
 local max=lst and lst:FindFirstChild('MaxSize')
 local uf=max and max:FindFirstChild('UpgradeFrame')
 local cap=uf and uf:FindFirstChild('Amount')
 if sz~=b.sizeObject then
  if b.sizeConn then b.sizeConn:Disconnect();b.sizeConn=nil end
  b.sizeObject=sz
  if sz and sz:IsA('TextLabel') then
   core.liveSourceRebinds=core.liveSourceRebinds+1
   b.sizeConn=sz:GetPropertyChangedSignal('Text'):Connect(function()
    pcall(state.liveBridge.publish)
   end)
  end
 end
 if cap~=b.capObject then
  if b.capConn then b.capConn:Disconnect();b.capConn=nil end
  b.capObject=cap
  if cap and cap:IsA('TextLabel') then
   b.capConn=cap:GetPropertyChangedSignal('Text'):Connect(function()
    pcall(state.liveBridge.publish)
   end)
  end
 end
 pcall(b.publish)
end
function state.liveBridge.close()
 local b=state.liveBridge
 if b.sizeConn then b.sizeConn:Disconnect();b.sizeConn=nil end
 if b.capConn then b.capConn:Disconnect();b.capConn=nil end
 for _,conn in ipairs(b.extra) do pcall(function()conn:Disconnect()end) end
 b.extra={}
end
pcall(state.liveBridge.bind)
table.insert(state.liveBridge.extra,pg.DescendantAdded:Connect(function(obj)
 if obj.Name=='ProgressText' or obj.Name=='Amount' then
  task.defer(function()if state.alive then pcall(state.liveBridge.bind)end end)
 end
end))
-- UI-only pointer wake: the legacy farm Mouse Override is never modified.
table.insert(state.liveBridge.extra,UIS.InputChanged:Connect(function(input)
 if not state.alive or not core.alive then return end
 if input.UserInputType==Enum.UserInputType.MouseMovement and type(core.onHumanPointer)=='function' then
  pcall(core.onHumanPointer,os.clock())
 end
end))
-- UI-only readback: reuse the existing status pulse, never touch farm timing.
-- Event signals are immediate; this small Quick-only backup handles missed signals,
-- reparented game GUIs and capacities that load after the current size.
task.spawn(function()
 local lastSize=nil
 local lastCap=nil
 local lastBind=0
 while state.alive and core.alive and gui.Parent do
  pcall(function()
   if state.mode~='mini' then
    if type(state.paintLiveFarmTime)=='function' then state.paintLiveFarmTime() end
    if type(state.paintOperationalStatus)=='function' then state.paintOperationalStatus() end
    if state.mode=='quick' then
     local now=os.clock()
     local b=state.liveBridge
     if now-lastBind>=2 or not b.sizeObject or not b.sizeObject.Parent then
      lastBind=now
      pcall(b.bind)
     end
     -- Read game-owned size/capacity; do not use the score or a synthetic counter.
     local sz=core.control.getSize()
     if type(sz)~='number' and b.sizeObject and b.sizeObject.Parent then
      sz=tonumber(((b.sizeObject.Text or ''):gsub('[,%s]','')))
     end
     local cap=core.control.getCapacity()
     if type(sz)=='number' and sz>=0 then
      if sz~=lastSize or cap~=lastCap then
       lastSize=sz;lastCap=cap
       core.lastLiveSize=sz;core.lastLiveCap=cap;core.lastLiveSizeAt=now
       core.liveFallbackUpdates=(core.liveFallbackUpdates or 0)+1
       if type(core.onLiveSize)=='function' then
        pcall(core.onLiveSize,sz,cap)
       end
      end
     elseif lastSize~=nil then
      -- Retain last known value during a transient map UI swap; don't invent 0.
      if cap~=lastCap then lastCap=cap;pcall(core.onLiveSize,lastSize,cap) end
     else
      paintLiveSize(nil,nil)
     end
    end
   end
  end)
  task.wait(state.mode=='quick' and .12 or .4)
 end
end)
core.onHumanPointer=function(now)
 if not state.alive or not core.alive or state.mode=='mini' then return end
 wake.lastMove=tonumber(now) or os.clock()
 if wake.pending then return end
 wake.pending=true
 task.spawn(function()
  while state.alive and core.alive and gui.Parent and os.clock()-wake.lastMove<.20 do
   task.wait(.06)
  end
  wake.pending=false
  if state.alive and core.alive then state.ux.queueUI('snapshot') end
 end)
end
print('NKMPJ HUB V7.7 | STABLE SIGNATURE | single title shimmer, fixed numeric lanes, 0.14s dock progress, no audio')
-- END OF SCRIPT | NKMPJ HUB V7.4 CELESTIAL LUXE HYBRID MASTER

local function installSmartCommandV75()

-- ============================================================================
-- NKMPJ HUB V7.5 | SMART COMMAND EDITION
-- Additive command deck. V7.4 farm, reset, map, logo, quick HUD and mini orb
-- are preserved without changing their original engine functions.
-- ============================================================================
subtitle.Text='ENGINE ISOLATED  /  V8.1.29.0'
lookStatus.Text='V8.1.29.0 • BENCHMARK PRO | AUTO MAXSIZE'
gui.Name='NKMPJ_HUB_V80'
local HttpService=game:GetService('HttpService')
-- Existing JSON format stays compatible with V7.5 backups.
local BACKUP_PATH='NKMPJ_V77_Settings.json'
local LEGACY_BACKUP_PATH='NKMPJ_V75_Settings.json'
local smart={preset='BALANCED',events={},lastMode='',lastMessage='',lastResets=core.resetCount or 0,
 lastMaps=core.mapCount or 0,lastStalls=core.stalls or 0,lastUISample=os.clock(),
 lastDataOK=false,lastError='',storageOK=type(writefile)=='function' and type(readfile)=='function'}
state.smart=smart
local function logEvent(labelText)
 if not state.alive then return end
 local message=tostring(labelText or 'เหตุการณ์'):sub(1,145)
 if smart.events[1] and smart.events[1].message==message and
    os.clock()-smart.events[1].at<3 then return end
 table.insert(smart.events,1,{message=message,at=os.clock(),elapsed=os.clock()-(core.hubStartedAt or os.clock())})
 while #smart.events>18 do table.remove(smart.events) end
end
 state.logSmart=logEvent
local function statusHint(s,good)
 smart.lastError=tostring(s)
 if good then logEvent(s) end
end

-- Entry point is INSIDE the existing System tab; no fifth top navigation tab.
local smartEntry=button(settings,'🧰  ขั้นสูง • พรีเซ็ต / สำรอง / วินิจฉัย  ›',3,689,355,35,C.raised,C.gold,9)
smartEntry.TextSize=12
jewelButton(smartEntry,C.gold)

local commandDeck=frame(shell,13,145,W-26,195,C.black,10,1)
commandDeck.Visible=false
local deckTop=frame(commandDeck,0,0,364,28,Color3.fromRGB(34,31,24),9)
local backButton=button(deckTop,'‹',4,3,29,22,C.raised,C.gold,7)
backButton.TextSize=22
local deckTitle=text(deckTop,'🧠 ศูนย์ควบคุมขั้นสูง  /  V8.1.29.0',41,1,290,25,12,true,C.pearl)
local deckDot=frame(deckTop,343,11,7,7,C.mint,4)

local deckNav=frame(commandDeck,0,32,364,29,Color3.fromRGB(21,22,18),9)
local deckTabs={}
for i,name in ipairs({'🩺 สุขภาพ','🕒 ประวัติ','🧰 โปรไฟล์'}) do
 local widths={120,97,135}
 local xs={2,124,224}
 local b=button(deckNav,name,xs[i],2,widths[i],25,C.raised,C.muted,7)
 b.TextSize=(i==3 and 10 or 11)
 deckTabs[i]=b
end
local smartPages={}
for i=1,3 do
 local sc=make('ScrollingFrame',commandDeck,{
  Position=UDim2.fromOffset(0,65),Size=UDim2.fromOffset(364,130),
  BackgroundTransparency=1,BorderSizePixel=0,Visible=i==1,
  ScrollBarThickness=3,ScrollBarImageColor3=C.gold,
  ScrollingDirection=Enum.ScrollingDirection.Y,
  CanvasSize=UDim2.fromOffset(364,500)
 })
 smartPages[i]=sc
end
local function smartHeading(parent,y,s)
 text(parent,s,6,y,346,19,12,true,C.gold)
 frame(parent,6,y+19,344,1,C.edge,0,.68)
end
local function readout(parent,y,s)
 local box=frame(parent,5,y,350,30,Color3.fromRGB(36,34,28),9)
 local key=text(box,s,10,2,170,26,11,false,C.muted)
 local value=text(box,'—',177,2,162,26,11,true,C.pearl,Enum.TextXAlignment.Right)
 return value,box,key
end
-- Monitor: live observed values, with explicit unavailable states.
local monitor=smartPages[1]
smartHeading(monitor,0,'LIVE SYSTEM MONITOR')
local monitorMode=readout(monitor,27,'สถานะระบบ')
local monitorRate=readout(monitor,61,'คลิกจริง / วินาที')
local monitorProbe=readout(monitor,95,'ตรวจค้าง / รอบ')
local monitorSession=readout(monitor,129,'เวลาใช้งาน')
local monitorSize=readout(monitor,163,'ขนาดตัวละคร')
smartHeading(monitor,205,'SYSTEM HEALTH  /  ตรวจสอบได้จริง')
local healthEngine=readout(monitor,232,'Engine + UI')
local healthData=readout(monitor,266,'ข้อมูลจากเกม')
local healthStorage=readout(monitor,300,'บันทึกลงไฟล์')
local healthActivity=readout(monitor,334,'เหตุการณ์ล่าสุด')
local healthTest=readout(monitor,368,'SELF-TEST / 6 จุด')
local healthUI=readout(monitor,402,'UI / Error Count')
local healthNote=text(monitor,'สถานะสีเขียวหมายถึงตรวจสอบส่วนประกอบได้\nไม่ใช่การรับประกันว่าเกมทำงานถูกต้องทุกกรณี',8,441,335,44,10,false,C.muted)
healthNote.TextWrapped=true;healthNote.TextYAlignment=Enum.TextYAlignment.Top
monitor.CanvasSize=UDim2.fromOffset(364,504)

-- Timeline: meaningful changes; no fabricated event entries.
local history=smartPages[2]
smartHeading(history,0,'ACTIVITY TIMELINE  /  ล่าสุด 12 รายการ')
local historyClear=button(history,'ล้างประวัติ',258,0,96,21,C.raised,C.gold,7)
historyClear.TextSize=10
local historyRows={}
for i=1,12 do
 local row=frame(history,5,28+(i-1)*31,349,28,Color3.fromRGB(34,34,28),8)
 local at=text(row,'—',8,2,61,24,10,true,C.gold)
 local msg=text(row,'—',72,2,267,24,10,false,C.pearl)
 historyRows[i]={at,msg,row}
end
history.CanvasSize=UDim2.fromOffset(364,408)
local function drawHistory()
 for i,row in ipairs(historyRows) do
  local e=smart.events[i]
  row[3].Visible=e~=nil
  if e then
   row[1].Text=clock(e.elapsed)
   row[2].Text=e.message
  end
 end
end
historyClear.Activated:Connect(function()
 smart.events={}
 logEvent('เริ่มบันทึกประวัติรอบใหม่')
 drawHistory()
end)

-- Presets, backup, and Advanced Settings coexist in one scrollable tool page.
local config=smartPages[3]
smartHeading(config,0,'SMART PRESETS')
local presetBtns={}
for i,name in ipairs({'STABLE','BALANCED','CUSTOM'}) do
 local b=button(config,name,5+(i-1)*119,27,112,32,C.raised,C.pearl,8)
 b.TextSize=11;presetBtns[i]=b
end
local presetInfo=text(config,'เลือกโปรไฟล์ = ใช้ความเร็วคงที่ และปิด Turbo (เปิดใหม่ในแท็บระบบ)',7,63,350,26,10,false,C.muted)
smartHeading(config,96,'SETTINGS BACKUP  /  JSON')
local saveSettings=button(config,'บันทึกไฟล์',5,122,169,34,C.raised,C.gold,8)
local restoreSettings=button(config,'เรียกคืนค่า',185,122,169,34,C.raised,C.gold,8)
saveSettings.TextSize=12;restoreSettings.TextSize=12
local backupNote=text(config,'ยังไม่ได้บันทึก',7,160,344,38,10,false,C.muted)
backupNote.TextWrapped=true;backupNote.TextYAlignment=Enum.TextYAlignment.Top
smartHeading(config,208,'ADVANCED SETTINGS  /  ค่าตรวจสอบ')
local advancedValue={}
local advancedKeys={
 {'stallProbeSeconds','ช่วงตรวจคะแนน',4,12,1,' วิ'},
 {'stallGraceSeconds','เวลาผ่อนผัน',5,20,1,' วิ'},
 {'mapAttemptCooldown','พักก่อนเปลี่ยนแมพ',20,90,2,' วิ'}
}
for i,p in ipairs(advancedKeys) do
 local y=236+(i-1)*43
 local f=frame(config,5,y,349,38,Color3.fromRGB(37,34,26),9)
 text(f,p[2],9,2,174,34,11,false,C.pearl)
 local minus=button(f,'−',182,5,34,28,C.raised,C.pearl,7)
 local val=text(f,'—',217,5,87,28,11,true,C.gold,Enum.TextXAlignment.Center)
 local plus=button(f,'+',308,5,34,28,C.raised,C.pearl,7)
 local key=p[1]
 advancedValue[key]=val
 local function change(d)
  if not state.alive then return end
  local old=tonumber(core[key]) or p[3]
  core[key]=math.clamp(math.floor(old+d),p[3],p[4])
  smart.preset='CUSTOM'
  logEvent(p[2]..' = '..tostring(core[key])..' วิ')
 end
 minus.Activated:Connect(function()change(-p[5])end)
 plus.Activated:Connect(function()change(p[5])end)
end
local advNote=text(config,'การแก้ช่วงตรวจจะมีผลในรอบตรวจถัดไป\nระบบยืนยันคะแนนค้างสองรอบยังคงเดิม',8,372,344,37,10,false,C.muted)
advNote.TextWrapped=true;advNote.TextYAlignment=Enum.TextYAlignment.Top
local settingsStatus=text(config,'',7,414,345,34,10,true,C.gold)
settingsStatus.TextWrapped=true
config.CanvasSize=UDim2.fromOffset(364,466)
for _,b in ipairs({backButton,historyClear,saveSettings,restoreSettings}) do jewelButton(b,C.edge) end
for _,b in ipairs(deckTabs) do jewelButton(b,C.edge) end
for _,b in ipairs(presetBtns) do jewelButton(b,C.edge) end

 local smartTab=1
 local updateSmart -- assigned below; event callbacks may invoke it after initialization
 local function showSmartTab(i)
 smartTab=i
 for j,pg in ipairs(smartPages) do pg.Visible=j==i end
 for j,b in ipairs(deckTabs) do
  b.BackgroundColor3=j==i and Color3.fromRGB(83,66,39) or C.raised
  b.TextColor3=j==i and C.pearl or C.muted
 end
  if i==2 then drawHistory() end
  if updateSmart then updateSmart(false) end
 end
 for i,b in ipairs(deckTabs) do local at=i;b.Activated:Connect(function()showSmartTab(at)end)end
local function closeSmart()
 commandDeck.Visible=false
 pages[3].Visible=state.page==3
end
smartEntry.Activated:Connect(function()
 pages[3].Visible=false
 commandDeck.Visible=true
 showSmartTab(1)
  logEvent('เปิด Smart Command')
  if updateSmart then updateSmart(false) end
 end)
 backButton.Activated:Connect(closeSmart)
for _,b in ipairs(tabs) do
 b.Activated:Connect(function()
  if commandDeck.Visible then commandDeck.Visible=false end
 end)
end

local function choosePreset(name)
 if name=='STABLE' then
  core.stallProbeSeconds=4
  core.stallGraceSeconds=8
  core.mapAttemptCooldown=22
  core.control.setRateIndex(3) -- 55 requests/second, not automatically started
 elseif name=='BALANCED' then
  core.stallProbeSeconds=5
  core.stallGraceSeconds=7
  core.mapAttemptCooldown=20
  core.control.setRateIndex(5) -- 85; original V7.4 default
 elseif name~='CUSTOM' then return end
 smart.preset=name
 logEvent('เลือกโปรไฟล์ '..name)
end
for i,name in ipairs({'STABLE','BALANCED','CUSTOM'}) do
 presetBtns[i].Activated:Connect(function()choosePreset(name)end)
end
-- Boot STABLE at 55, then arm Adaptive Turbo; still START-gated.
choosePreset('STABLE')
core.control.setTurboEnabled(true)
-- Mark manual changes as custom, without interfering with the existing handlers.
for _,b in ipairs({slower,faster}) do
 b.Activated:Connect(function()smart.preset='CUSTOM' end)
end

local function snapshot()
 return {
  format='NKMPJ_V75_SETTINGS',version=1,
  eat=core.eat,reset=core.reset,map=core.map,manualEnabled=core.manualEnabled,
  turboEnabled=core.turboEnabled,
  rateIndex=core.rate,manualCap=false,
  stallProbeSeconds=core.stallProbeSeconds,
  stallGraceSeconds=core.stallGraceSeconds,
  mapAttemptCooldown=core.mapAttemptCooldown,
  preset=smart.preset,
  theme=state.theme,fx=state.fx,surface=state.surface,motion=state.motion,
  windowSize=state.windowSize,uiMode=state.mode,
  positions={
   full={shell.Position.X.Offset,shell.Position.Y.Offset},
   quick={quick.Position.X.Offset,quick.Position.Y.Offset},
   mini={mini.Position.X.Offset,mini.Position.Y.Offset}
  }
 }
end
local function applySettings(data)
 if type(data)~='table' or data.format~='NKMPJ_V75_SETTINGS' or data.version~=1 then
  return false,'ไฟล์การตั้งค่าไม่อยู่ในรูปแบบที่รองรับ'
 end
 local function numeric(v,low,high,fallback)
  v=tonumber(v)
  if not v or v~=v or v==math.huge or v==-math.huge then return fallback end
  return math.clamp(math.floor(v),low,high)
 end
 for _,key in ipairs({'eat','reset','map'}) do
  if type(data[key])=='boolean' then core[key]=data[key] end
 end
 if type(data.manualEnabled)=='boolean' then core.control.setManualEnabled(data.manualEnabled) end
 -- A settings backup may predate a capacity upgrade. Always restore AUTO.
 core.control.autoCap()
 core.control.setRateIndex(numeric(data.rateIndex,1,7,core.rate))
 -- Legacy backups without turboEnabled restore to fixed/manual speed.
 if type(data.turboEnabled)=='boolean' then core.control.setTurboEnabled(data.turboEnabled) end
 core.stallProbeSeconds=numeric(data.stallProbeSeconds,4,12,core.stallProbeSeconds)
 core.stallGraceSeconds=numeric(data.stallGraceSeconds,5,20,core.stallGraceSeconds)
 core.mapAttemptCooldown=numeric(data.mapAttemptCooldown,20,90,core.mapAttemptCooldown)
 state.theme=numeric(data.theme,1,3,state.theme)
 state.fx=numeric(data.fx,0,3,state.fx)
 state.surface=numeric(data.surface,1,3,state.surface)
 state.motion=numeric(data.motion,1,3,state.motion)
 state.windowSize=1 -- Legacy backup compatibility: visual size is permanently Compact
 smart.preset=({STABLE=true,BALANCED=true,CUSTOM=true})[data.preset] and data.preset or 'CUSTOM'
 _G.NKMPJ_V71_THEME=state.theme;_G.NKMPJ_V71_FX=state.fx
 _G.NKMPJ_V72_SURFACE=state.surface;_G.NKMPJ_V72_MOTION=state.motion
 _G.NKMPJ_V72_SIZE=state.windowSize
 if type(data.positions)=='table' then
  for k,o in pairs({full=shell,quick=quick,mini=mini}) do
   local coords=data.positions[k]
   if type(coords)=='table' and type(coords[1])=='number' and type(coords[2])=='number' then
    local ww=o==shell and W*shellScale.Scale or (o==quick and qFootW or MINI)
    local hh=o==shell and H*shellScale.Scale or (o==quick and qFootH or MINI)
    local xx,yy=clampPos(coords[1],coords[2],ww,hh)
    o.Position=UDim2.fromOffset(xx,yy)
   end
  end
 end
 entry.Text=core.manualCap and fmt(core.manualCap) or ''
 theme();applyPersonalization();fxSelect()
 -- Deliberately NEVER turn farming on as a side effect of loading settings.
 -- Restoring a previous UI mode is also optional; stay in this command deck.
 refresh()
 return true,'คืนค่าการตั้งค่าเรียบร้อย (ไม่ได้เริ่มฟาร์มอัตโนมัติ)'
end
saveSettings.Activated:Connect(function()
 local ok,json=pcall(function()return HttpService:JSONEncode(snapshot())end)
 if not ok then backupNote.Text='สร้างข้อมูลสำรองไม่สำเร็จ';return end
 _G.NKMPJ_V75_SESSION_BACKUP=json
 if type(writefile)=='function' then
  local wrote,why=pcall(writefile,BACKUP_PATH,json)
  if wrote then
   backupNote.Text='บันทึกลง '..BACKUP_PATH..' แล้ว'
   logEvent('บันทึกการตั้งค่าลงไฟล์แล้ว')
  else
   backupNote.Text='บันทึกในเซสชันเท่านั้น (เขียนไฟล์ไม่สำเร็จ)'
   logEvent('บันทึกไฟล์ล้มเหลว: '..tostring(why):sub(1,40))
  end
 else
  backupNote.Text='บันทึกเฉพาะเซสชัน (ไม่มี writefile)'
  logEvent('บันทึกการตั้งค่าเฉพาะเซสชัน')
 end
end)
restoreSettings.Activated:Connect(function()
 local json=nil
 if type(readfile)=='function' then
  local ok,value=pcall(readfile,BACKUP_PATH)
  if ok and type(value)=='string' then json=value end
  -- Automatic read-only migration from older V7.5 backup files.
  if not json then
   local legacyOK,legacy=pcall(readfile,LEGACY_BACKUP_PATH)
   if legacyOK and type(legacy)=='string' then json=legacy end
  end
 end
 if not json then json=_G.NKMPJ_V75_SESSION_BACKUP end
 if type(json)~='string' then
  backupNote.Text='ไม่พบไฟล์สำรองหรือข้อมูลเซสชัน';return
 end
 local ok,data=pcall(function()return HttpService:JSONDecode(json)end)
 if not ok then backupNote.Text='อ่าน JSON ไม่สำเร็จ';return end
 local completed,valid,reason=pcall(applySettings,data)
 if not completed then
  backupNote.Text='คืนค่าไม่ได้: '..tostring(valid):sub(1,64)
 elseif valid then
  backupNote.Text=reason
  logEvent('คืนค่าการตั้งค่าแล้ว')
 else
  backupNote.Text=tostring(reason)
 end
end)

-- Capture manual commands as requested actions, separate from confirmed results.
for _,item in ipairs({
 {toggles.eat,'ฟาร์มอัตโนมัติ', 'eat'},
 {toggles.reset,'รีเซ็ตอัตโนมัติ','reset'},
 {toggles.map,'เปลี่ยนแมพอัตโนมัติ','map'},
 {state.homeButtons.reset,'รีเซ็ตอัตโนมัติ (Home)','reset'},
 {state.homeButtons.map,'เปลี่ยนแมพอัตโนมัติ (Home)','map'}
}) do
 item[1].Activated:Connect(function()
  logEvent(item[2]..' '..(core[item[3]] and 'ON' or 'OFF'))
 end)
end
for _,item in ipairs({
 {start,'กดเริ่ม/หยุดระบบ'},
 {qToggle,'กดเริ่ม/หยุดจาก Quick HUD'},
 {emergency,'สั่งหยุดฉุกเฉิน'},
 {testMap,'กดทดสอบเปลี่ยนแมพ'},
 {clearStats,'สั่งล้างสถิติ'},
 {save,'กดบันทึกขนาดสูงสุด'},
 {autoCap,'เปลี่ยนเป็นอ่านขนาดจากเกม'}
}) do
 item[1].Activated:Connect(function()logEvent(item[2])end)
end
local priorState=nil
local priorMessage=nil
local priorActive=nil
updateSmart=function(logOnly)
 if not state.alive or not core.alive then return end
 local mode=core.manualPaused and 'USER PAUSED' or (core.resetPending and 'RESET' or
  (core.mapBusy and 'MAP CHANGE' or (core.on and 'FARMING' or 'STANDBY')))
 if mode~=priorState then
  logEvent('สถานะเปลี่ยนเป็น '..mode)
  priorState=mode
 end
 if core.resetCount~=smart.lastResets then
  if (core.resetCount or 0)>(smart.lastResets or 0) then
   logEvent('รีเซ็ตสำเร็จทั้งหมด '..tostring(core.resetCount or 0)..' ครั้ง')
   if state.ux then state.ux.notify('✅ รีเซ็ตสำเร็จ') end
  else logEvent('ตัวนับรีเซ็ตถูกล้าง') end
  smart.lastResets=core.resetCount
 end
 if core.mapCount~=smart.lastMaps then
  if (core.mapCount or 0)>(smart.lastMaps or 0) then
   logEvent('ยืนยันเปลี่ยนแมพ '..tostring(core.mapCount or 0)..' ครั้ง')
   if state.ux then state.ux.notify('🗺️ เปลี่ยนแมพสำเร็จ') end
  else logEvent('ตัวนับแมพถูกล้าง') end
  smart.lastMaps=core.mapCount
 end
 if core.stalls~=smart.lastStalls then
  if core.stalls and core.stalls>0 then logEvent('ตรวจคะแนนค้าง '..tostring(core.stalls)..'/2') end
  smart.lastStalls=core.stalls
 end
 local message=''
 local messageOK,readMessage=pcall(core.control.getMessage)
 if messageOK and type(readMessage)=='string' then message=readMessage end
 if message~=priorMessage then
  if message~='' and message~='กำลังกินดิน' and message~='ระบบพร้อมทำงาน' then
   logEvent(message)
  end
  priorMessage=message
 end
 -- Poll only lightweight event changes in the background (no GUI painting).
 -- Game data and command-deck rendering happen exclusively on user snapshots.
 if logOnly or not commandDeck.Visible then return end
 local pOK,p=pcall(core.control.getSize)
 local capOK,cap=pcall(core.control.getCapacity)
 local dataOK=pOK and capOK and type(p)=='number' and type(cap)=='number' and cap>0
 smart.lastDataOK=dataOK
 local elapsed=(core.activeTotal or 0)+(core.on and core.activeStart and os.clock()-core.activeStart or 0)
 monitorMode.Text=mode
 monitorMode.TextColor3=core.on and C.mint or C.gold
 monitorRate.Text=tostring(core.actualRate or 0)..' / '..tostring(core.control.rates[core.rate] or 0)
 monitorProbe.Text=tostring(core.stalls or 0)..'/2  |  '..tostring(core.stallProbeSeconds or 5)..' วิ'
 monitorSession.Text=clock(elapsed)
 monitorSize.Text=dataOK and fmt(p)..' / '..fmt(cap) or 'ไม่พบข้อมูล'
 healthEngine.Text=core.alive and gui.Parent and 'ทำงานอยู่' or 'ไม่พร้อม'
 healthEngine.TextColor3=core.alive and C.mint or C.rose
 healthData.Text=dataOK and 'อ่านค่าได้' or 'ข้อมูลไม่พร้อม'
 healthData.TextColor3=dataOK and C.mint or C.gold
 healthStorage.Text=smart.storageOK and 'รองรับไฟล์' or 'เฉพาะเซสชัน'
 healthStorage.TextColor3=smart.storageOK and C.mint or C.gold
 healthActivity.Text=smart.events[1] and smart.events[1].message or 'ยังไม่มีเหตุการณ์'
 healthActivity.TextSize=10
 healthTest.Text=state.ux.tests.status
 healthTest.TextColor3=#state.ux.tests.problems==0 and C.mint or C.gold
 healthUI.Text=tostring(state.ux.errors or 0)..' error(s)'
 healthUI.TextColor3=(state.ux.errors or 0)==0 and C.mint or C.gold
 deckDot.BackgroundColor3=dataOK and core.alive and C.mint or C.gold
 for i,b in ipairs(presetBtns) do
  local selected=({'STABLE','BALANCED','CUSTOM'})[i]==smart.preset
  b.BackgroundColor3=selected and Color3.fromRGB(90,72,43) or C.raised
  b.TextColor3=selected and C.pearl or C.muted
 end
 for _,p in ipairs(advancedKeys) do
  advancedValue[p[1]].Text=tostring(core[p[1]] or p[3])..p[6]
 end
 settingsStatus.Text='โปรไฟล์: '..smart.preset..'  |  '..mode
 settingsStatus.TextColor3=core.on and C.mint or C.gold
 if smartTab==2 then drawHistory() end
 smart.lastUISample=os.clock()
end
logEvent('Smart Command V8.1.17.5 • SAFE MAP GUARD พร้อมใช้งาน')
 showSmartTab(1)
 updateSmart(false)
 state.onSnapshotSmart=function()updateSmart(false)end
 -- Unified scheduler: observe existing core status changes and its 2-second
 -- sample tick. All work is log-only; heavy UI stays mouse-wake triggered.
core.onLightTelemetry=function()
 updateSmart(true)
 -- Reduce only decorative work if the existing core detects a sustained gap.
 local ux=state.ux
 if ux and state.alive then
  local now=os.clock()
  local overloaded=(core.stutterQuietUntil or 0)>now or (core.perfUiAvgMs or 0)>14
  if overloaded then
   ux.perfUntil=math.max(ux.perfUntil or 0,now+12)
   if not ux.perfPaused then
    ux.perfPaused=true
    stopFX();fullTitleTween:Cancel();quickTitleTween:Cancel()
    if type(state.logSmart)=='function' then state.logSmart('PERF BUDGET: พักแอนิเมชันชั่วคราว') end
   end
  elseif ux.perfPaused and now>=(ux.perfUntil or 0) then
   ux.perfPaused=false
   if state.mode=='full' then startFX();updateTitleShimmer(state.mode) end
  end
  if state.mode=='quick' then state.syncQuickMotion() end
 end
 local now=os.clock()
 if now-(core.healthLastAt or 0)<16 then return end
 core.healthLastAt=now
 local kbs=nil
 if type(gcinfo)=='function' then
  local ok,result=pcall(gcinfo)
  if ok and type(result)=='number' then kbs=result end
 end
 if kbs then
  core.healthLatestKB=kbs
  core.healthPeakKB=math.max(core.healthPeakKB or 0,kbs)
 end
 core.healthStaleSeconds=math.max(0,now-(core.healthLastGoodAt or now))
 local samples=core.healthSamples
 samples[#samples+1]={at=now,memoryKB=kbs,stutters=core.microStutters or 0,
  rate=core.actualRate or 0,stale=core.healthStaleSeconds}
 if #samples>16 then table.remove(samples,1) end
end
core.onStatusChanged=function()
 updateSmart(true)
 -- Paint only visible status. Multi-task dispatcher coalesces repeated changes.
 if state.ux then state.ux.queueUI('status') end
end
print('NKMPJ HUB V8.1.17.5 | ENGINE RESTORE + COMPACT UI')

end
installSmartCommandV75()


-- ============================================================================
-- V7.6 CELESTIAL SIGNATURE ULTRA: VISUAL ONLY, additive to V7.5 Smart Command.
-- No engine loops, reset logic, map logic, input hooks or gameplay parameters
-- are altered by this extension. All new motion is mode- and FX-level-aware.
-- ============================================================================
local function installSignatureUltraV76()
 local ultra={history={},lastSample=0,lastGraph=0,lastRate=nil,lastSize=nil,orbits={},uiTweens={}}
 state.visualUltra=ultra
 local function cseq(a,b)
  return ColorSequence.new(a,b)
 end
 local function tween(o,goal,duration,style)
  local t=TS:Create(o,TweenInfo.new(duration or .24,style or Enum.EasingStyle.Quad,Enum.EasingDirection.Out),goal)
  t:Play()
  return t
 end
 local function palette()
  return palettes[state.theme] or palettes[1]
 end
 local function tintBackground(o,a,b)
  if not o or not o.Parent then return end
  local g=o:FindFirstChildOfClass('UIGradient')
  if g then g.Color=cseq(a,b) end
 end

 -- Use existing rings, not another emblem border or a duplicate logo.
 local emblemDotA=frame(logoSeat,19,0,4,4,C.gold,2,.06)
 local emblemDotB=frame(logoSeat,19,38,3,3,C.cyan,2,.12)
 perfectCircle(emblemDotA);perfectCircle(emblemDotB)
 emblemDotA.Active=false;emblemDotB.Active=false
 local gemDotA=frame(gemOuter,21,0,3,3,C.gold,2,.65)
 local gemDotB=frame(gemOuter,21,42,3,3,C.cyan,2,.75)
 perfectCircle(gemDotA);perfectCircle(gemDotB)
 gemDotA.Active=false;gemDotB.Active=false
 local reactorGradient=gemInner:FindFirstChildOfClass('UIGradient')
 local heroGradient=hero:FindFirstChildOfClass('UIGradient')
 local headerGradient=header:FindFirstChildOfClass('UIGradient')
 local quickGradient=quick:FindFirstChildOfClass('UIGradient')
 local homeReflection=reflection

 -- Add JUST ONE faint horizon line to the graph: no new enclosing frames.
 local graphBaseline=frame(chartBg,10,27,341,1,C.edge,0,.78)
 graphBaseline.Active=false
 local velocityLabel=text(stats,'เก็บข้อมูล...',263,135,96,21,10,true,C.muted,Enum.TextXAlignment.Right)
 rateText.Size=UDim2.fromOffset(260,21)
 local themeNote=text(look,'✦ PREMIUM THEME STUDIO',5,175,335,12,10,true,C.gold)
 hint.Text='Quick: ECO (OFF/SOFT) • Cinematic (NORMAL/ELITE)'
 miniHelp.Text='Full / Quick / Mini Orb  |  ไม่มีเสียง'

 local themeCards={}
 for i,b in ipairs(themeButtons) do
  themeCards[i]=b.Parent
  for _,child in ipairs(b.Parent:GetChildren()) do
   if child:IsA('Frame') and child.Size.X.Offset==24 then
    tintBackground(child,palettes[i].a,palettes[i].b)
    child.BackgroundColor3=palettes[i].a
   end
  end
 end

 local contrast={
  Color3.fromRGB(39,33,24),  -- Royal champagne
  Color3.fromRGB(19,34,41),  -- Cyber aurora
  Color3.fromRGB(32,24,40)   -- Nova amethyst
 }
 function ultra.applyTheme()
  local pal=palette()
  local bg=contrast[state.theme]
  if headerGradient then headerGradient.Color=cseq(bg:Lerp(pal.b,.19),Color3.fromRGB(15,18,17)) end
  if heroGradient then heroGradient.Color=cseq(bg:Lerp(pal.a,.15),Color3.fromRGB(23,23,21)) end
  if quickGradient then quickGradient.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(39,36,27)),ColorSequenceKeypoint.new(.23,Color3.fromRGB(18,20,16)),ColorSequenceKeypoint.new(.65,Color3.fromRGB(7,9,8)),ColorSequenceKeypoint.new(1,Color3.fromRGB(5,5,5))}) end
  if reactorGradient then reactorGradient.Color=cseq(pal.a,pal.b) end
  tintBackground(gemOuter,bg:Lerp(pal.a,.18),C.deep)
  gemInner.BackgroundColor3=pal.b
  gemOrbit.BackgroundColor3=C.deep
  shellStroke.Color=pal.b
  nav.BackgroundColor3=bg:Lerp(C.black,.65)
  hero.BackgroundColor3=bg
  themeNote.TextColor3=pal.a
  qState.TextColor3=core.on and Color3.fromRGB(135,239,183) or Color3.fromRGB(236,236,236)
  velocityLabel.TextColor3=pal.a
  graphBaseline.BackgroundColor3=pal.b
  progressShine.BackgroundColor3=pal.sub
  actionSheen.BackgroundColor3=pal.sub
  homeReflection.BackgroundColor3=pal.sub
  gemDotA.BackgroundColor3=pal.a
  gemDotB.BackgroundColor3=pal.sub
  emblemDotA.BackgroundColor3=pal.a
  emblemDotB.BackgroundColor3=pal.sub
  for i,b in ipairs(tabs) do
   if i==state.page then
    b.BackgroundColor3=bg:Lerp(pal.a,.32)
    b.TextColor3=pal.sub
   else
    b.BackgroundColor3=bg:Lerp(C.black,.66)
    b.TextColor3=C.muted
   end
  end
  for i,f in ipairs(themeCards) do
   if f then
    local st=f:FindFirstChildOfClass('UIStroke')
    if st then st.Color=palettes[i].a;st.Transparency=i==state.theme and .18 or .78 end
   end
  end
 end
 function ultra.selectPage(i)
  if i==2 then rateHeights={} end
  local pal=palette()
  for j,b in ipairs(tabs) do
   b.BackgroundColor3=j==i and contrast[state.theme]:Lerp(pal.a,.32)
                      or contrast[state.theme]:Lerp(C.black,.66)
   b.TextColor3=j==i and pal.sub or C.muted
  end
  -- No animated navigation rail: tab background alone indicates selection.
 end
 function ultra.stopFX()
  homeReflection.BackgroundTransparency=1
  emblemDotA.Visible=false;emblemDotB.Visible=false
  gemDotA.Visible=false;gemDotB.Visible=false
 end
 function ultra.startFX(repeating,dur,level)
  -- The base scheduler already animates logo trim and the home Reactor.
  -- Extra looping gradients and continuously moving dots were the source
  -- of jitter in V7.6; keep small static details instead of duplicating FX.
  homeReflection.BackgroundTransparency=1
  emblemDotA.Visible=level>=2
  emblemDotB.Visible=level>=3
  gemDotA.Visible=state.page==1 and level>=2
  gemDotB.Visible=state.page==1 and level>=3
 end

 -- Chart history is collected by the existing 2-second rate measurement.
 -- Zero GUI draws while farming. Draw all 16 bars once on mouse-wake.
 core.onRateSnapshot=function(rate,size,at)
  if not state.alive then return end
  table.insert(ultra.history,{speed=math.max(0,tonumber(rate) or 0),size=tonumber(size) or 0})
  if #ultra.history>16 then table.remove(ultra.history,1) end
 end
 function ultra.refresh(p,cap,rate,active)
  if not state.alive then return end
  if state.page~=2 or state.mode~='full' then return end
  local samples=ultra.history
  local nominal=math.max(1,tonumber((core.control.rates or {})[core.rate]) or 85)
  local maxRate=nominal
  for _,s in ipairs(samples) do maxRate=math.max(maxRate,s.speed) end
  for i,b in ipairs(rateBars) do
   local s=samples[#samples-16+i]
   if s then
    local h=math.max(3,math.min(25,math.floor(23*s.speed/maxRate+.5)))
    local goal={Position=UDim2.fromOffset(12+(i-1)*21,27-h),Size=UDim2.fromOffset(12,h)}
    b.BackgroundTransparency=state.fx==0 and .09 or .12
    b.BackgroundColor3=s.speed>nominal and palette().sub or palette().a
    if rateHeights[i]~=h then
     rateHeights[i]=h
     -- Direct positioning avoids allocating up to 16 tweens together.
     b.Position=goal.Position;b.Size=goal.Size
    end
   else
    b.Size=UDim2.fromOffset(12,2)
    b.Position=UDim2.fromOffset(12+(i-1)*21,25)
    b.BackgroundTransparency=.85
   end
  end
  if #samples<3 then
   velocityLabel.Text='กำลังเก็บข้อมูล'
   velocityLabel.TextColor3=C.muted
  else
   local before=samples[math.max(1,#samples-5)].speed
   local delta=(samples[#samples].speed-before)
   velocityLabel.Text=string.format('%+.0f /s',delta)
   velocityLabel.TextColor3=delta>=0 and palette().a or C.muted
  end
 end

 function ultra.setMode(mode)
  if state.fx==0 or (state.ux and state.ux.perfPaused) then return end
  local tm=state.motion==1 and .31 or (state.motion==3 and .15 or .23)
  if mode=='quick' then
   if state.fx<2 then quickScale.Scale=qScaleFactor;return end
   quickScale.Scale=qScaleFactor*.95
   tween(quickScale,{Scale=qScaleFactor},.18,Enum.EasingStyle.Quart)
  elseif mode=='full' then
   local n=shellScale.Scale
   shellScale.Scale=n*.974
   tween(shellScale,{Scale=n},tm,Enum.EasingStyle.Quart)
  elseif mode=='mini' then
   mini.Size=UDim2.fromOffset(MINI-3,MINI-3)
   tween(mini,{Size=UDim2.fromOffset(MINI,MINI)},.18,Enum.EasingStyle.Quart)
  end
 end
 function ultra.destroy()
  ultra.orbits={}
  ultra.history={}
 end

 -- No per-frame / 0.11-second Lua UI motion loop. Logo and Reactor keep
 -- GPU-friendly TweenService gradients; glints remain neatly in their sockets.
 -- Hook into V7.4 existing buttons; no new top-level navigation.
 ultra.applyTheme()
 ultra.selectPage(state.page)
 startFX()
 refresh()
 print('NKMPJ HUB V8.1.17.5 ENGINE ISOLATED | Compact UX + live size + true exit')
end
installSignatureUltraV76()
-- ============================================================================
-- V8.1.17.5 | SMART FARM BENCHMARK (OBSERVATION ONLY)
-- Optional capture inside STATS; read-only render timing observer only during capture.
-- Engine provides read-only observations from its existing 2-second CPS tick.
-- Benchmark starts only on a user's click and never changes Farm/Reset/Map.
-- ============================================================================
-- Non-critical extension: install asynchronously after the stable HUB has booted.
-- No new top-level locals, and a failure here cannot abort the stable Farm/UI boot.
task.defer(function()
 local ok,err=pcall(function()

 local panel=frame(stats,3,476,355,729,Color3.fromRGB(32,34,30),14)
 grad(panel,Color3.fromRGB(39,47,48),Color3.fromRGB(27,28,25),95)
 edge(panel,C.cyan,.74,1)
 local title=text(panel,'⏱ PERFORMANCE BENCHMARK PRO',12,12,332,21,14,true,C.gold)
 local tip=text(panel,'วัดจากค่าที่เกมรายงาน • ไม่แก้ความเร็วฟาร์ม',12,37,330,17,10,false,C.muted)
 text(panel,'ระยะเวลา',12,64,95,17,11,true,C.pearl)
 local durationButtons={}
 for i,n in ipairs({15,30,60}) do
  local b=button(panel,tostring(n)..' นาที',13+(i-1)*113,85,104,30,C.raised,C.pearl,9)
  b.TextSize=11
  durationButtons[i]=b
  jewelButton(b,C.cyan)
 end
 local status=text(panel,'พร้อมทดสอบ • เปิดฟาร์มก่อนแล้วกดเริ่มบันทึก',12,124,330,19,10,true,C.mint)
 local remain=text(panel,'30:00',263,145,79,19,12,true,C.gold,Enum.TextXAlignment.Right)
 local track=frame(panel,13,168,329,6,Color3.fromRGB(53,65,68),3)
 local trackFill=frame(track,0,0,1,6,C.cyan,3)
 local barInfo=text(panel,'ยังไม่มีข้อมูล',13,147,243,18,10,false,C.muted)

 local valueLabels={}
 local function smallMetric(x,y,heading)
  local f=frame(panel,x,y,159,52,Color3.fromRGB(34,38,37),10)
  text(f,heading,9,4,142,15,10,false,C.muted)
  return text(f,'—',9,19,143,27,16,true,C.pearl)
 end
 valueLabels.gain=smallMetric(13,188,'📈 ขนาดที่เพิ่มรวม')
 valueLabels.gpm=smallMetric(182,188,'⚡ ขนาดเพิ่ม / นาที')
 valueLabels.cps=smallMetric(13,246,'🎯 CPS เฉลี่ยที่สังเกต')
 valueLabels.rounds=smallMetric(182,246,'🔄 Reset / Map')
 valueLabels.fps=smallMetric(13,304,'FPS เฉลี่ย')
 valueLabels.frame=smallMetric(182,304,'Frame Time เฉลี่ย')
 valueLabels.p95=smallMetric(13,362,'Frame Time P95')
 valueLabels.slow=smallMetric(182,362,'เฟรมช้า > 33.3 ms')

 text(panel,'📊 ความเร็วเฉลี่ย 8 รอบล่าสุด (ขนาด/นาที)',13,422,323,18,10,true,C.gold)
 local chart=frame(panel,13,444,329,42,Color3.fromRGB(22,28,31),8)
 local bars={}
 for i=1,8 do
  local x=16+(i-1)*39
  bars[i]=frame(chart,x,37,24,2,i%2==0 and C.cyan or C.gold,4,.15)
 end
 local beginButton=button(panel,'▶ เริ่มบันทึก',13,500,200,35,C.gold,C.ink,10)
 local stopButton=button(panel,'■ สรุปก่อนเวลา',223,500,119,35,C.raised,C.pearl,10)
 beginButton.TextSize=12;stopButton.TextSize=10
 local copyButton=button(panel,'📋 คัดลอกรายงาน',13,542,158,32,C.raised,C.cyan,10)
 local saveButton=button(panel,'💾 บันทึก TXT',181,542,161,32,C.raised,C.gold,10)
 copyButton.TextSize=11;saveButton.TextSize=11
 for _,b in ipairs({beginButton,stopButton,copyButton,saveButton}) do jewelButton(b,C.edge) end
 text(panel,'รายงานผล (เลือกข้อความเพื่อคัดลอกเองได้)',13,583,326,17,10,false,C.muted)
 local preview=make('TextBox',panel,{
  Position=UDim2.fromOffset(13,605),Size=UDim2.fromOffset(329,94),
  BackgroundColor3=Color3.fromRGB(17,23,26),BorderSizePixel=0,
  Text='กดเริ่มทดสอบเพื่อเก็บข้อมูล แล้วดูรายงานที่นี่',
  TextColor3=C.pearl,PlaceholderColor3=C.muted,Font=Enum.Font.Code,
  TextSize=11,TextWrapped=false,MultiLine=true,ClearTextOnFocus=false,
  TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,
  TextEditable=true,ClipsDescendants=true
 })
 make('UICorner',preview,{CornerRadius=UDim.new(0,9)})
 local helper=text(panel,'ไม่มีการส่งข้อมูลออกอัตโนมัติ • ครบเวลา ฟาร์มยังทำงานต่อ',13,704,329,16,9,false,C.muted)

 local b={active=false,finished=false,selected=30,runId=0,report='',notice='',
  gain=0,cubes=0,clicks=0,resetEvents=0,mapEvents=0,
  rateIntegral=0,rateSeconds=0,tickCount=0,statRebases=0,
  targetSamples={},startTarget=0,startTurbo=false,
  rounds={},closedRounds=0,roundTimeTotal=0,roundGainTotal=0,
  bestRound=nil,current=nil,startedAt=0,expiresAt=0,lastRawGain=0,
  lastRawCubes=0,lastRawClicks=0,baselineActive=0,lastRateAt=0,
  endAt=0,endedReason='',startDate='',lastPaintKey=''}
 state.benchmark=b
 -- Passive timing only: no input, game-state or farm commands.
 local function newFrameStats()
  return {count=0,seconds=0,slow=0,maxMs=0,bins={},available=false}
 end
 local function addFrame(f,dt)
  if type(dt)~='number' or dt<=0 or dt~=dt or dt==math.huge then return end
  local ms=dt*1000
  f.count=f.count+1;f.seconds=f.seconds+dt
  if ms>1000/30 then f.slow=f.slow+1 end
  if ms>f.maxMs then f.maxMs=ms end
  local bin=math.min(251,math.max(1,math.ceil(ms)))
  f.bins[bin]=(f.bins[bin] or 0)+1
 end
 local function frameSummary(f)
  if not f or f.count==0 or f.seconds<=0 then return nil end
  local target=math.ceil(f.count*.95)
  local total=0;local p95=251
  for i=1,251 do
   total=total+(f.bins[i] or 0)
   if total>=target then p95=i;break end
  end
  return {fps=f.count/f.seconds,ms=f.seconds*1000/f.count,
   p95=p95,slow=f.slow*100/f.count,maxMs=f.maxMs,count=f.count}
 end
 b.frameStats=newFrameStats()
 local frameConnection
 local function stopFrameMonitor()
  if frameConnection then pcall(function()frameConnection:Disconnect()end);frameConnection=nil end
 end
 b.stopFrameMonitor=stopFrameMonitor
 local function startFrameMonitor()
  stopFrameMonitor()
  local f=newFrameStats();b.frameStats=f
  local ok,conn=pcall(function()
   return game:GetService('RunService').RenderStepped:Connect(function(dt)
    if not state.alive or not b.active then return end
    addFrame(f,dt)
   end)
  end)
  if ok and conn then frameConnection=conn;f.available=true end
 end
 local function nonnegative(n)
  n=tonumber(n)
  if not n or n~=n or n==math.huge or n==-math.huge then return 0 end
  return math.max(0,n)
 end
 local function farmSeconds(now)
  local active=nonnegative(core.activeTotal)
  if core.on and core.activeStart then
   active=active+math.max(0,now-core.activeStart)
  end
  return math.max(0,active-b.baselineActive)
 end
 local function capture(now,rateSample)
  if not b.active then return end
  -- Core already tracks positive size changes across sells/size resets.
  -- Rebase instead of subtracting if the user clears session statistics.
  local rawGain=nonnegative(core.gainedSize)
  if rawGain>=b.lastRawGain then
   local delta=rawGain-b.lastRawGain
   b.gain=b.gain+delta
   if b.current then b.current.gain=b.current.gain+delta end
  else b.statRebases=b.statRebases+1 end
  b.lastRawGain=rawGain
  local rawCubes=nonnegative(core.gainedCubes)
  if rawCubes>=b.lastRawCubes then b.cubes=b.cubes+(rawCubes-b.lastRawCubes) end
  b.lastRawCubes=rawCubes
  local rawClicks=nonnegative(core.clickCount)
  if rawClicks>=b.lastRawClicks then b.clicks=b.clicks+(rawClicks-b.lastRawClicks) end
  b.lastRawClicks=rawClicks
  if rateSample then
   local span=math.max(0,now-b.lastRateAt)
   b.lastRateAt=now
   b.tickCount=b.tickCount+1
   local requested=(core.control and core.control.rates and core.control.rates[core.rate]) or nil
   if type(requested)=='number' and requested>0 then
    b.targetSamples[requested]=(b.targetSamples[requested] or 0)+1
   end
   if core.on and core.eat and not core.manualPaused then
    -- The tick is nominally ~2 seconds; cap delayed spikes so a long stall
    -- cannot overweight a single instantaneous CPS observation.
    local weight=math.min(span,3.5)
    b.rateIntegral=b.rateIntegral+nonnegative(core.actualRate)*weight
    b.rateSeconds=b.rateSeconds+weight
   end
  end
 end
 local function completeRound(kind,now)
  if not b.current then return end
  local secs=math.max(0,now-b.current.started)
  local gained=nonnegative(b.current.gain)
  local closed={kind=kind,seconds=secs,gain=gained,at=now,
   gpm=secs>0 and gained*60/secs or 0}
  b.closedRounds=b.closedRounds+1
  b.roundTimeTotal=b.roundTimeTotal+secs
  b.roundGainTotal=b.roundGainTotal+gained
  if secs>=1 and (not b.bestRound or closed.gpm>b.bestRound.gpm) then b.bestRound=closed end
  b.rounds[#b.rounds+1]=closed
  if #b.rounds>80 then table.remove(b.rounds,1) end
  b.current={started=now,gain=0}
 end
 local function paint()
  if not state.alive or state.mode~='full' or state.page~=2 then return end
  local now=os.clock()
  local elapsed=b.startedAt>0 and math.max(0,(b.active and now or b.endAt)-b.startedAt) or 0
  local remains=b.active and math.max(0,b.expiresAt-now) or (b.finished and 0 or b.selected*60)
  local displaySeconds=math.ceil(remains)
  local min=math.floor(displaySeconds/60)
  local sec=displaySeconds%60
  local rtxt=string.format('%02d:%02d',min,sec)
  if remain.Text~=rtxt then remain.Text=rtxt end
  local fraction=b.active and math.clamp(elapsed/math.max(1,b.selected*60),0,1)
                      or (b.finished and 1 or 0)
  local width=math.max(1,math.floor(329*fraction+.5))
  if trackFill.Size.X.Offset~=width then trackFill.Size=UDim2.fromOffset(width,6) end
  for i,buttonObj in ipairs(durationButtons) do
   local chosen=({15,30,60})[i]==b.selected
   buttonObj.BackgroundColor3=chosen and Color3.fromRGB(43,86,91) or C.raised
   buttonObj.TextColor3=chosen and C.pearl or C.muted
  end
  beginButton.Text=b.active and '● กำลังเก็บข้อมูล' or '▶ เริ่มบันทึก'
  beginButton.BackgroundColor3=b.active and Color3.fromRGB(38,88,75) or C.gold
  beginButton.TextColor3=b.active and C.pearl or C.ink
  local headerText
  if b.active then headerText='● กำลังทดสอบ • ใช้เวลา '..tostring(b.selected)..' นาที'
  elseif b.finished then headerText='✓ '..b.endedReason..' • รายงานพร้อมส่ง'
  else headerText='พร้อมทดสอบ • เปิดฟาร์มก่อนแล้วกดเริ่มบันทึก' end
  if b.notice~='' then headerText=b.notice end
  if status.Text~=headerText then status.Text=headerText end
  local activeSec=b.active and math.max(0,farmSeconds(now))
                  or (b.finished and b.finalActiveSeconds or 0)
  local perWall=elapsed>0 and b.gain*60/elapsed or 0
  local avgCps=b.rateSeconds>0 and b.rateIntegral/b.rateSeconds or 0
  valueLabels.gain.Text='+'..short(b.gain)
  valueLabels.gpm.Text=short(perWall)..'/นาที'
  valueLabels.cps.Text=b.tickCount>0 and string.format('%.1f',avgCps) or '—'
  valueLabels.rounds.Text=tostring(b.resetEvents)..' / '..tostring(b.mapEvents)
  local timing=frameSummary(b.frameStats)
  valueLabels.fps.Text=timing and string.format('%.1f FPS',timing.fps) or '—'
  valueLabels.frame.Text=timing and string.format('%.1f ms',timing.ms) or '—'
  valueLabels.p95.Text=timing and (timing.p95==251 and '>250 ms' or ('≤'..timing.p95..' ms')) or '—'
  valueLabels.slow.Text=timing and string.format('%.1f%%',timing.slow) or '—'
  barInfo.Text='ฟาร์มเปิด '..clock(activeSec)..' • เก็บ '..tostring(b.tickCount)..' จุด'
  -- Graph paints only while STATS is visible; last 8 completed boundaries.
  local maxGpm=1
  for i=math.max(1,#b.rounds-7),#b.rounds do
   if b.rounds[i] then maxGpm=math.max(maxGpm,b.rounds[i].gpm) end
  end
  for i,obj in ipairs(bars) do
   local index=#b.rounds-8+i
   local v=b.rounds[index]
   local h=v and math.max(2,math.floor(31*v.gpm/maxGpm+.5)) or 2
   obj.Size=UDim2.fromOffset(24,h)
   obj.Position=UDim2.fromOffset(16+(i-1)*39,39-h)
   obj.BackgroundTransparency=v and .08 or .86
  end
 end
 b.paint=paint
 -- V8.1.17.5: light real-time clock for STATS, reusing the UI pulse.
 -- Full Benchmark metrics/chart remain on the original sparse sample cadence.
 b.paintClock=function(now)
  if not state.alive or state.mode~='full' or state.page~=2 then return end
  now=now or os.clock()
  local remains=b.active and math.max(0,b.expiresAt-now)
     or (b.finished and 0 or b.selected*60)
  local displaySeconds=math.ceil(remains)
  local rtxt=string.format('%02d:%02d',math.floor(displaySeconds/60),displaySeconds%60)
  if remain.Text~=rtxt then remain.Text=rtxt end
  local fraction=b.active and math.clamp((now-b.startedAt)/math.max(1,b.selected*60),0,1)
        or (b.finished and 1 or 0)
  local width=math.max(1,math.floor(329*fraction+.5))
  if trackFill.Size.X.Offset~=width then trackFill.Size=UDim2.fromOffset(width,6) end
  if b.active then
   local caption='ฟาร์มเปิด '..clock(farmSeconds(now))..' • เก็บ '..tostring(b.tickCount)..' จุด'
   if barInfo.Text~=caption then barInfo.Text=caption end
  end
 end
 local function reportText(now,reason)
  local elapsed=math.max(0,now-b.startedAt)
  local active=math.min(elapsed,farmSeconds(now))
  local totalMinutes=math.max(.01,elapsed/60)
  local observedAvg=b.rateSeconds>0 and b.rateIntegral/b.rateSeconds or 0
  local paused=math.max(0,elapsed-active)
  local out={
   'NKMPJ HUB V8.1.29.0 | PERFORMANCE BENCHMARK PRO',
   '==========================================',
   'ทดสอบเริ่ม: '..b.startDate,
   'สถานะ: '..reason,
   'ระยะเวลาที่เลือก: '..tostring(b.selected)..' นาที',
   'เวลาผ่านจริง: '..clock(elapsed),
   'เวลาระบบฟาร์มเปิด (รวมรอ Reset/Map): '..clock(active),
   'เวลาปิด/พักฟาร์มโดยประมาณ: '..clock(paused),
   '',
   'ขนาดเพิ่มสะสมที่วัดได้: +'..fmt(b.gain),
   'ขนาดเพิ่มเฉลี่ย/นาที (เวลาทั้งหมด): '..fmt(b.gain/totalMinutes),
   'ขนาดเพิ่มเฉลี่ย/นาที (เวลาฟาร์มเปิด): '..(active>0 and fmt(b.gain*60/active) or 'ไม่พร้อม'),
   'แต้มที่เพิ่มสะสม: +'..fmt(b.cubes),
   'คลิกที่เครื่องยนต์รายงานว่าส่งสำเร็จ: '..fmt(b.clicks),
   'CPS เฉลี่ยจากตัวอย่าง ~2 วิ: '..string.format('%.1f',observedAvg),
   'โหมดเริ่มทดสอบ: '..(b.startTurbo and 'ADAPTIVE TURBO' or 'ความเร็วคงที่ (Manual)'),
   'เป้าหมาย CPS ตอนเริ่ม: '..tostring(b.startTarget),
   'จำนวนตัวอย่าง CPS: '..tostring(b.tickCount),
   'จำนวน Reset: '..tostring(b.resetEvents),
   'จำนวน Map ที่ยืนยันว่าเปลี่ยน: '..tostring(b.mapEvents),
   'รอบที่สิ้นสุดด้วย Reset/Map: '..tostring(b.closedRounds),
   'เวลาเฉลี่ยต่อรอบที่จบ: '..(b.closedRounds>0 and clock(b.roundTimeTotal/b.closedRounds) or 'ยังไม่มี'),
   'ขนาดเพิ่มเฉลี่ยต่อรอบที่จบ: '..(b.closedRounds>0 and fmt(b.roundGainTotal/b.closedRounds) or 'ยังไม่มี'),
   'รอบเร็วที่สุด (ขนาด/นาที): '..(b.bestRound and fmt(b.bestRound.gpm) or 'ยังไม่มี'),
   ''
  }
  local timing=frameSummary(b.frameStats)
  out[#out+1]='RENDER PERFORMANCE (client render callbacks)'
  if timing then
   out[#out+1]=string.format('Average FPS: %.2f',timing.fps)
   out[#out+1]=string.format('Mean frame time: %.2f ms',timing.ms)
   out[#out+1]='P95 frame time (1 ms buckets): '..(timing.p95==251 and '>250 ms' or ('<='..timing.p95..' ms'))
   out[#out+1]=string.format('Frames > 33.33 ms: %.2f%%',timing.slow)
   out[#out+1]=string.format('Longest observed frame: %.2f ms',timing.maxMs)
   out[#out+1]='Frame samples: '..tostring(timing.count)
  else
   out[#out+1]='No valid render timing samples / unavailable'
  end
  out[#out+1]='Client render callbacks are not server throughput or display refresh rate.'
  out[#out+1]='Map loading duration cannot be inferred from boundary counts.'
  out[#out+1]=''
  local buckets={}
  for rate,count in pairs(b.targetSamples) do buckets[#buckets+1]={rate,count} end
  table.sort(buckets,function(a,b)return a[1]<b[1]end)
  local labels={}
  for _,entry in ipairs(buckets) do
   labels[#labels+1]=tostring(entry[1])..' CPS ('..tostring(entry[2])..' ตัวอย่าง)'
  end
  out[#out+1]='เป้าหมาย CPS ที่พบ: '..(#labels>0 and table.concat(labels,', ') or 'ยังไม่มีตัวอย่าง')
  out[#out+1]=''
  out[#out+1]='ROUND DETAILS (ไม่เกิน 20 รอบล่าสุด)'
  out[#out+1]='ชนิด | เวลา | ขนาดเพิ่ม | ขนาด/นาที'
  local first=math.max(1,#b.rounds-19)
  if #b.rounds==0 then out[#out+1]='ยังไม่มีรอบที่จบ' end
  for i=first,#b.rounds do
   local r=b.rounds[i]
   out[#out+1]=string.format('%02d %s | %s | +%s | %s',
    b.closedRounds-#b.rounds+i,r.kind,clock(r.seconds),fmt(r.gain),fmt(r.gpm))
  end
  if b.current and nonnegative(b.current.gain)>0 then
   out[#out+1]='PARTIAL | '..clock(now-b.current.started)..' | +'..fmt(b.current.gain)
  end
  out[#out+1]=''
  out[#out+1]='หมายเหตุ: การเพิ่มขนาดมาจากค่า GUI เกมที่เครื่องยนต์อ่านได้ ไม่ใช่จำนวนวัตถุที่กินจริง'
  out[#out+1]='ผลรายรอบอาจคลาดเคลื่อนเล็กน้อยตามจังหวะอ่านค่า; CPS เป็นตัวอย่างของคลิกที่ส่ง ไม่ใช่ที่เซิร์ฟเวอร์รับรอง'
  if b.statRebases>0 then
   out[#out+1]='สถิติหลักถูกล้างกลางการทดสอบ '..tostring(b.statRebases)..' ครั้ง (ระบบวัดได้ปรับฐานใหม่)'
  end
  out[#out+1]='รายงานนี้บันทึกในเครื่องเท่านั้น จนกว่าจะคัดลอก/ส่งด้วยตนเอง'
  return table.concat(out,'\n')
 end
 local function finish(reason,now)
  if not b.active then return end
  now=now or os.clock()
  capture(now,false)
  b.finalActiveSeconds=farmSeconds(now)
  b.active=false;b.finished=true;b.endAt=now
  stopFrameMonitor()
  b.endedReason=reason or 'สรุปด้วยตนเอง'
  b.report=reportText(now,b.endedReason)
  b.notice=''
  preview.Text=b.report
  paint()
  if state.ux then state.ux.notify('📋 Benchmark เสร็จ • คัดลอกหรือบันทึก TXT ได้') end
 end
 b.finish=finish
 local function startTest()
  if b.active then b.notice='กำลังทดสอบอยู่ • ไป Quick HUD ได้เลย';paint();return end
  if not core.alive or not core.on or not core.eat then
   b.notice='⚠️ เปิด Auto Farm และการกินก่อนเริ่มทดสอบ';paint();return
  end
  local now=os.clock()
  b.runId=b.runId+1
  b.startedAt=now;b.expiresAt=now+b.selected*60;b.endAt=0;b.finalActiveSeconds=0
  local ok,dateString=pcall(os.date,'%Y-%m-%d %H:%M:%S')
  b.startDate=ok and tostring(dateString) or 'ไม่สามารถอ่านวันเวลาท้องถิ่น'
  b.active=true;b.finished=false;b.notice='';b.report=''
  startFrameMonitor()
  b.gain=0;b.cubes=0;b.clicks=0;b.resetEvents=0;b.mapEvents=0
  b.rateIntegral=0;b.rateSeconds=0;b.tickCount=0;b.statRebases=0
  b.targetSamples={};b.startTurbo=not not core.turboEnabled
  b.startTarget=(core.control and core.control.rates and core.control.rates[core.rate]) or 0
  b.rounds={};b.closedRounds=0;b.roundTimeTotal=0;b.roundGainTotal=0;b.bestRound=nil
  b.current={started=now,gain=0}
  b.lastRawGain=nonnegative(core.gainedSize)
  b.lastRawCubes=nonnegative(core.gainedCubes)
  b.lastRawClicks=nonnegative(core.clickCount)
  b.baselineActive=nonnegative(core.activeTotal)+(core.on and core.activeStart and math.max(0,now-core.activeStart) or 0)
  b.lastRateAt=now
  preview.Text='กำลังเก็บข้อมูลจากจังหวะวัดเดิมทุก ~2 วินาที\nเมื่อครบเวลา Farm จะไม่หยุด\nเลือก Quick HUD แล้วปล่อยฟาร์มได้ตามปกติ'
  paint()
  local runId=b.runId
  -- One deadline callback, not an extra repeating task/polling loop.
  task.delay(b.selected*60,function()
   if state.alive and core.alive and b.active and b.runId==runId then
    finish('ครบเวลาทดสอบ',os.clock())
   end
  end)
 end
 for i,n in ipairs({15,30,60}) do
  durationButtons[i].Activated:Connect(function()
   if not state.alive then return end
   if b.active then b.notice='⏳ เปลี่ยนเวลาไม่ได้ระหว่างบันทึก' else b.selected=n;b.notice='' end
   paint()
  end)
 end
 beginButton.Activated:Connect(function()if state.alive then startTest()end end)
 stopButton.Activated:Connect(function()
  if not state.alive then return end
  if b.active then finish('สรุปก่อนกำหนด',os.clock())
  else b.notice='ยังไม่มีการทดสอบที่กำลังทำงาน';paint() end
 end)
 copyButton.Activated:Connect(function()
  if not state.alive then return end
  if b.report=='' then b.notice='ยังไม่มีรายงาน • เริ่มและสรุปผลก่อน';paint();return end
  local fn=type(setclipboard)=='function' and setclipboard or
           (type(toclipboard)=='function' and toclipboard or nil)
  if fn then
   local ok=pcall(fn,b.report)
   b.notice=ok and '✓ คัดลอกรายงานแล้ว • วางลงแชทได้เลย' or '⚠️ คัดลอกอัตโนมัติไม่ได้ • เลือกข้อความในช่อง'
  else b.notice='📋 เลือกข้อความในช่องรายงานแล้วคัดลอกเอง' end
  paint()
 end)
 saveButton.Activated:Connect(function()
  if not state.alive then return end
  if b.report=='' then b.notice='ยังไม่มีรายงาน • เริ่มและสรุปผลก่อน';paint();return end
  if type(writefile)~='function' then
   b.notice='⚠️ ตัวรันไม่รองรับบันทึก TXT • ใช้ปุ่มคัดลอก'
   paint();return
  end
  local okStamp,stamp=pcall(os.date,'%Y%m%d_%H%M%S')
  local suffix=okStamp and tostring(stamp) or tostring(math.floor(os.clock()))
  local name='NKMPJ_FARM_BENCHMARK_'..suffix..'.txt'
  local ok,err=pcall(writefile,name,b.report)
  b.notice=ok and ('✓ บันทึกไฟล์ '..name) or ('⚠️ บันทึกไม่ได้: '..tostring(err):sub(1,40))
  paint()
 end)
 -- Attach two tiny read-only observers; their invocations are protected by
 -- pcall inside the EXISTING 2s CPS tick / confirmed reset and map points.
 core.onBenchmarkTick=function(now)
  if not state.alive or not b.active then return end
  capture(now,true)
  if now>=b.expiresAt then finish('ครบเวลาทดสอบ',now) else paint() end
 end
 core.onBenchmarkBoundary=function(kind,now)
  if not state.alive or not b.active then return end
  capture(now,false)
  if kind=='RESET' then b.resetEvents=b.resetEvents+1
  elseif kind=='MAP' then b.mapEvents=b.mapEvents+1
  else return end
  completeRound(kind,now)
  paint()
 end
 paint()
 end)
 if not ok then
  warn('NKMPJ V8.1.17.5 benchmark panel failed: '..tostring(err))
  if state and state.ux and type(state.ux.notify)=='function' then
   pcall(state.ux.notify,'⚠️ Benchmark ไม่พร้อมใช้งาน • Farm เดิมยังทำงานได้')
  end
 end
end)

-- Run one read-only boot test, then restore UI-only preferences (never auto-start Farm).
task.defer(function()
 if not state.alive or not core.alive then return end
 state.ux.safe('restore-prefs',state.ux.restore)
 -- UI-only startup: always dock Quick HUD to the top-right after restoring preferences.
 local bootView=viewport()
 local bootX,bootY=clampPos(bootView.X-qFootW-16,12,qFootW,qFootH)
 quick.Position=UDim2.fromOffset(bootX,bootY)
 setMode('quick',true)
 state.ux.safe('self-test',state.ux.selfTest)
 state.requestFullSnapshot()
end)


-- V7.9.5: Live-tested V7.9.4 click cadence retained, 120 CPS max.
-- Speed Lab removed. Faster checked sell/map transitions; no extra input loops.
-- No rewards, scanner, voting, or map auditor.
-- In-game rewards remain fully manual through the original game UI.
