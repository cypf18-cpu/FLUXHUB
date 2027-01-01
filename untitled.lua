return(function(IRcH4, ...)
local ttREzm = {"cYmTLT";"IhByBV";"Egofw";"eb4wE0";"Sxlk";"Z0r2y2ajb"}
local FAg5B4WY = function(...)
local FluxUI=(function()
 local url=loadstring(base64decode("aHR0cHM6Ly9wYXN0ZWJpbi5jb20vcmF3L3Y0QzNzU3Nr"))()
 local expected=loadstring(base64decode("MTY1Nzc2YzIwMzZiZDJlMThkZWU5YTUzYWQ1Yzg4YWVlMGY5MGY3YTFiODNkNThiYzViNDBkM2RmY2I3MmI1Mg=="))()
 local offline=loadstring(base64decode("IFJ1biBBdXRvU3VrbGktT2ZmbGluZS5sdWF1IGluc3RlYWQu"))()
 assert(type(loadstring)==loadstring(base64decode("ZnVuY3Rpb24="))() and crypt and type(crypt.hash)==loadstring(base64decode("ZnVuY3Rpb24="))(),loadstring(base64decode("Rmx1eFVJIG5lZWRzIGxvYWRzdHJpbmcgYW5kIGNyeXB0Lmhhc2gu"))()..offline)
 local ok,source=pcall(function() return game:HttpGet(url) end)
 assert(ok and type(source)==loadstring(base64decode("c3RyaW5n"))() and #source<65536,loadstring(base64decode("Rmx1eFVJIGRvd25sb2FkIGZhaWxlZC4="))()..offline)
 source=source:gsub(loadstring(base64decode("XlwyMzlcMTg3XDE5MQ=="))(),loadstring(base64decode(""))()):gsub(loadstring(base64decode("XHJcbg=="))(),loadstring(base64decode("XG4="))()):match(loadstring(base64decode("XiVzKiguLSklcyok"))())
 local hashed,digest=pcall(crypt.hash,source,loadstring(base64decode("c2hhMjU2"))())
 assert(hashed and type(digest)==loadstring(base64decode("c3RyaW5n"))() and digest:lower()==expected,loadstring(base64decode("Rmx1eFVJIGludGVncml0eSBjaGVjayBmYWlsZWQu"))()..offline)
 local chunk,err=loadstring(source,loadstring(base64decode("Rmx1eFVJ"))())
 assert(chunk,loadstring(base64decode("Rmx1eFVJIGNvbXBpbGF0aW9uIGZhaWxlZC4g"))()..tostring(err))
 local success,library=pcall(chunk)
 assert(success and type(library)==loadstring(base64decode("dGFibGU="))() and type(library.new)==loadstring(base64decode("ZnVuY3Rpb24="))(),loadstring(base64decode("Rmx1eFVJIGNvdWxkIG5vdCBpbml0aWFsaXplLg=="))()..offline)
 return library
end)()
local http=game:GetService(loadstring(base64decode("SHR0cFNlcnZpY2U="))())
local player=game.Players.LocalPlayer
local id=tostring(player.UserId)
local prefix=loadstring(base64decode("Zmx1eF9vcmJpdF8="))()..id
local function read(suffix)
 local ok,v=pcall(function() return http:JSONDecode(readfile(prefix..suffix)) end)
 return ok and type(v)==loadstring(base64decode("dGFibGU="))() and v or {}
end
local function write(suffix,data)
 return pcall(function() writefile(prefix..suffix,http:JSONEncode(data)) end)
end
local prefs=read(loadstring(base64decode("X3NldHRpbmdzLmpzb24="))())
local function positive(eUDfxjvD,d)
 local n=prefs[eUDfxjvD]
 return type(n)==loadstring(base64decode("bnVtYmVy"))() and n>0 and n<math.huge and n or d
end
local savedDrive={enabled=prefs.enabled==true,acc=positive(loadstring(base64decode("YWNj"))(),25),brake=positive(loadstring(base64decode("YnJha2U="))(),40),cap=positive(loadstring(base64decode("Y2Fw"))(),100),accInstant=prefs.accInstant==true,brakeInstant=prefs.brakeInstant==true}
local last=loadstring(base64decode(""))()
local function save(a)
 if not a or a.dead or not a.drive then return end
 local d=a.drive
 local v={speed=a.tweenSpeed,height=a.tweenHeight,change=a.on,refill=a.pabarya,enabled=d.enabled,acc=d.acc,brake=d.brake,cap=d.cap,accInstant=d.accInstant==true,brakeInstant=d.brakeInstant==true}
 local stamp=http:JSONEncode(v)
 if stamp~=last then
  if type(writefile)==loadstring(base64decode("ZnVuY3Rpb24="))() and not write(loadstring(base64decode("X3NldHRpbmdzLmpzb24="))(),v) then
   warn(loadstring(base64decode("RkxVWCBIVUIgY291bGQgbm90IHNhdmUgc2V0dGluZ3M="))())
  end
  last=stamp
 end
 prefs=v savedDrive=table.clone(d)
end
local function startHub()
-- FLUX HUB | Orbit • Auto Sukli | Mouse and touch controls. Re-running replaces the previous worker.
local env=type(getgenv)==loadstring(base64decode("ZnVuY3Rpb24="))() and getgenv() or shared
local old=env.AutoSukli
if old and old.dead then old=nil end
local gui=game.Players.LocalPlayer.PlayerGui
local oldScreen=gui:FindFirstChild(loadstring(base64decode("U3VrbGlQYW5lbA=="))())
local oldPanel=oldScreen and oldScreen:FindFirstChild(loadstring(base64decode("RnJhbWU="))())
local position=oldPanel and ((old and old.panelHome) or oldPanel.Position)
local minimized=oldPanel and ((old and old.minimized) or oldPanel.Size.Y.Offset<100)
local settings=old and not old.dead and old.drive
local oldTab=old and not old.dead and old.tab
local wasOn=(not old and prefs.change~=false) or (old and old.on) or false
local a={on=wasOn,status=loadstring(base64decode("V2FpdGluZw=="))(),coins=.16,version=loadstring(base64decode("T3JiaXQgMS43LjI0"))(),autoDrive=false,tweenSpeed=math.clamp(math.round(tonumber(old and old.tweenSpeed) or positive('speed',48)),1,300)}
a.tweenHeight=math.clamp(math.round(tonumber(old and old.tweenHeight) or positive('height',6)),3,40)
a.pabarya=(not old and prefs.refill~=false) or (old~=nil and old.pabarya~=false)
if old and old.dead then oldTab=loadstring(base64decode("ZmFybQ=="))() end
a.canPress=type(firesignal)==loadstring(base64decode("ZnVuY3Rpb24="))()
if not a.canPress then a.on=false end
a.refills=(old and old.refills) or {times={},untilTime=0}
local routes={
 {loadstring(base64decode("d2F3YQ=="))(),loadstring(base64decode("cGFuZ2luYXkgYmFsYWd0YXM="))(),loadstring(base64decode("cGFuZ2luYXkgZ3VpZ3VpbnRv"))(),loadstring(base64decode("bWF0dW5nYW8="))(),loadstring(base64decode("YnVsYWthbg=="))()},
 {loadstring(base64decode("dHVrdHVrYW4="))(),loadstring(base64decode("bWFjYXJ0aHVyIGhpZ2h3YXk="))(),loadstring(base64decode("bWF0dW5nYW8="))(),loadstring(base64decode("YnVsYWthbg=="))()},
 {loadstring(base64decode("c2FuIGp1YW4="))(),loadstring(base64decode("YXRsYWc="))(),loadstring(base64decode("YmFnbmE="))(),loadstring(base64decode("cGFuYXNhaGFu"))(),loadstring(base64decode("bWF0aW1ibw=="))(),loadstring(base64decode("bWFtYm9n"))(),loadstring(base64decode("cGl0cGl0YW4="))(),loadstring(base64decode("c2FuIG5pY29sYXM="))(),loadstring(base64decode("bWF5c2FudG9s"))(),loadstring(base64decode("YnVsYWthbg=="))()}
}
local alias={[loadstring(base64decode("YmFndW1iYXlhbg=="))()]=loadstring(base64decode("YnVsYWthbg=="))(),[loadstring(base64decode("c2FuIGpvc2U="))()]=loadstring(base64decode("YnVsYWthbg=="))(),[loadstring(base64decode("c3RvIHJvc2FyaW8="))()]=loadstring(base64decode("c2FuIGp1YW4="))(),[loadstring(base64decode("c2FudG8gcm9zYXJpbw=="))()]=loadstring(base64decode("c2FuIGp1YW4="))(),[loadstring(base64decode("bWFjYXJ0aHVy"))()]=loadstring(base64decode("bWFjYXJ0aHVyIGhpZ2h3YXk="))(),[loadstring(base64decode("YnN1"))()]=loadstring(base64decode("dHVrdHVrYW4="))(),[loadstring(base64decode("c2FuIGpvc2UgYmFndW1iYXlhbg=="))()]=loadstring(base64decode("YnVsYWthbg=="))(),[loadstring(base64decode("c2FuIGp1YW4gc3RvIHJvc2FyaW8="))()]=loadstring(base64decode("c2FuIGp1YW4="))()}
local function clean(s)
 s=s:lower():gsub(loadstring(base64decode("W15hLXogXQ=="))(),loadstring(base64decode(""))()):gsub(loadstring(base64decode("XiAr"))(),loadstring(base64decode(""))()):gsub(loadstring(base64decode("ICsk"))(),loadstring(base64decode(""))()):gsub(loadstring(base64decode("ICs="))(),loadstring(base64decode("IA=="))())
 return alias[s] or s
end
local numbers={
 isa=1, isang=1, dalawa=2, dalawang=2, tatlo=3, tatlong=3, apat=4, lima=5, limang=5,
 anim=6, pito=7, pitong=7, walo=8, walong=8, siyam=9, sampu=10, sampung=10
}
local kinds={
 [loadstring(base64decode(""))()]=0, regular=0, regulars=0, passenger=0, passengers=0,
 student=2, students=2, senior=2, seniors=2, pwd=2, pwds=2,
 estudyante=2, estudyantes=2, [loadstring(base64decode("c2VuaW9yIGNpdGl6ZW4="))()]=2, [loadstring(base64decode("c2VuaW9yIGNpdGl6ZW5z"))()]=2
}
local function plain(s)
 return (s:gsub(loadstring(base64decode("PC4tPg=="))(),loadstring(base64decode(""))()):gsub(loadstring(base64decode("JXMr"))(),loadstring(base64decode("IA=="))()):match(loadstring(base64decode("XiVzKiguLSklcyok"))()))
end
-- Auto Drive includes change. The Pabarya switch independently controls exchanges.
local Auto={status=loadstring(base64decode("QXV0byBEcml2ZSBpcyBvZmY="))(),detail=loadstring(base64decode("VHVybiBpdCBvbiB0byBzdGFydCB5b3VyIHJvdXRlLg=="))(),tone=loadstring(base64decode("aWRsZQ=="))(),progress=0}
local function faresOn(state) return state.on or state.autoDrive==true end
local lowCoins,window=500,1800
local refill={}
local function balance(text)
 if type(text)~=loadstring(base64decode("c3RyaW5n"))() then return nil end
 local amount,unit=plain(text):upper():gsub(loadstring(base64decode("LA=="))(),loadstring(base64decode(""))()):match(loadstring(base64decode("XuKCsSVzKiglZCslLj8lZCopJXMqKFtLTUJdPykk"))())
 local n=tonumber(amount)
 if not n then return nil end
 return math.round(n*(({K=1e3,M=1e6,B=1e9})[unit] or 1))
end
local function waitText(seconds)
 local n=math.max(0,math.ceil(seconds))
 return string.format(loadstring(base64decode("JWQ6JTAyZA=="))(),math.floor(n/60),n%60)
end
local function retrySeconds(text)
 if type(text)~=loadstring(base64decode("c3RyaW5n"))() then return nil end
 -- A quota interval (loadstring(base64decode("ZXZlcnkgMTAgbWludXRlcw=="))()) isn't a running countdown.
 local s=plain(text):lower():gsub(loadstring(base64decode("ZXZlcnklcyslZCslcyolYSs="))(),loadstring(base64decode(""))())
 local h,m,sec=s:match(loadstring(base64decode("KCVkKyk6KCVkJWQpOiglZCVkKQ=="))())
 if h then return tonumber(h)*3600+tonumber(m)*60+tonumber(sec) end
 m,sec=s:match(loadstring(base64decode("KCVkKyk6KCVkJWQp"))())
 if m then return tonumber(m)*60+tonumber(sec) end
 local minutes=tonumber(s:match(loadstring(base64decode("KCVkKyklcyptaW4="))()) or s:match(loadstring(base64decode("KCVkKyklcyptJWZbJUFd"))()))
 local seconds=tonumber(s:match(loadstring(base64decode("KCVkKyklcypzZWM="))()) or s:match(loadstring(base64decode("KCVkKyklcypzJWZbJUFd"))()))
 if minutes or seconds then return (minutes or 0)*60+(seconds or 0) end
end
local function readQuota(book,text,cap)
 local line=plain(text or loadstring(base64decode(""))()):lower()
 local printed=balance(line:match(loadstring(base64decode("4oKxJXMqWyVkJS4lLF0rW2ttYl0/"))()))
 local seconds=tonumber(line:match(loadstring(base64decode("ZXZlcnklcysoJWQrKSVzKnNlYw=="))()))
 local minutes=tonumber(line:match(loadstring(base64decode("ZXZlcnklcysoJWQrKSVzKm1pbg=="))()))
 local span=minutes and minutes*60 or seconds
 -- The menu can show [amount] until opened. Its interval still applies.
 if span and span>0 then
  if printed then book.knownWindow=span end
  book.window=printed and span or math.max(book.knownWindow or 0,span)
 end
 book.window=book.window or window
 cap=tonumber(cap)
 if printed then cap=cap and math.min(printed,cap) or printed end
 book.cap=cap and math.floor(cap) or nil
 book.amount=book.cap and book.cap>0 and book.cap or nil
 return book.amount~=nil
end
-- One outstanding request across reloads. Only the server can approve the exchange.
function refill.timer(book,t,remaining)
 if remaining and remaining>0 and remaining~=book.lastTimer then
  book.menuUntil=t+remaining
  book.estimatedUntil=nil
 end
 book.lastTimer=remaining
end
local function refillReply(book,t,stamp,ok,reply,extra)
 if book.inFlight~=stamp then return end
 book.inFlight=nil
 local data=type(reply)==loadstring(base64decode("dGFibGU="))() and reply or {}
 local reason=data.Message or data.message or (type(reply)==loadstring(base64decode("c3RyaW5n"))() and reply) or extra
 local duration=tonumber(data.RetryAfter or data.retryAfter or data.Cooldown or data.cooldown)
 if not duration and type(reason)==loadstring(base64decode("bnVtYmVy"))() and reply==false then duration=reason end
 duration=duration or retrySeconds(reason)
 local message=type(reason)==loadstring(base64decode("c3RyaW5n"))() and reason:lower() or loadstring(base64decode(""))()
 local limited=message:find(loadstring(base64decode("Y29vbGRvd24="))(),1,true) or message:find(loadstring(base64decode("bGltaXQ="))(),1,true) or message:find(loadstring(base64decode("dHJ5IGFnYWluIGlu"))(),1,true)
 local failed=reply==false or data.Success==false or data.success==false
 if ok and duration and duration>0 then
  book.untilTime=t+duration
  book.estimatedUntil=nil
  book.failures=0
 elseif ok and failed and not limited then
  book.failures=math.min((book.failures or 0)+1,5)
  book.untilTime=t+15*2^(book.failures-1)
  book.notice=loadstring(base64decode("RXhjaGFuZ2UgZGVjbGluZWQ="))()
 else
  -- A missing reply may still mean the transaction went through.
  book.failures=0
  if (book.menuUntil or 0)<=stamp then
   book.estimatedUntil=(ok and limited and t or stamp)+(book.requestWindow or window)
  end
  if not ok then book.notice=loadstring(base64decode("VW5jb25maXJtZWQ="))() end
 end
end
function refill.description(book,note)
 local amount=book.amount
 if note==loadstring(base64decode("T2Zm"))() then return loadstring(base64decode("T2ZmIOKAoiBFbmFibGUgdG8gZXhjaGFuZ2UgYXQg4oKx"))()..lowCoins..loadstring(base64decode("IG9yIGxlc3Mu"))() end
 if note==loadstring(base64decode("UmVhZHk="))() or not note then
  return (amount and loadstring(base64decode("RXhjaGFuZ2VzIOKCsQ=="))()..amount or loadstring(base64decode("RXhjaGFuZ2VzIHRoZSBjdXJyZW50IG1heGltdW0="))())..loadstring(base64decode("IHdoZW4geW91IGhhdmVcbuKCsQ=="))()..lowCoins..loadstring(base64decode("IG9yIGxlc3MgaW4gY29pbnMu"))()
 end
 return (amount and loadstring(base64decode("RXhjaGFuZ2Ug4oKx"))()..amount or loadstring(base64decode("QXV0byBQYWJhcnlh"))())..loadstring(base64decode("XG4="))()..note
end


local function change(route,msg)
 local x,FGJDu6j1=plain(route):gsub(loadstring(base64decode("4oaS"))(),loadstring(base64decode("LT4="))()):gsub(loadstring(base64decode("4p6c"))(),loadstring(base64decode("LT4="))()):gsub(loadstring(base64decode("JXMrJS0lcys="))(),loadstring(base64decode("IC0+IA=="))()):match(loadstring(base64decode("XiguLSklcyolLT4lcyooLispJA=="))())
 local cash,who=plain(msg):match(loadstring(base64decode("4oKxJXMqKFslZCxdKyklcyolKCguLSklKSVzKiQ="))())
 cash=cash and tonumber((cash:gsub(loadstring(base64decode("LA=="))(),loadstring(base64decode(""))())))
 if not x or not cash then return nil,loadstring(base64decode("Q2hlY2sgcGF5bWVudCBkZXRhaWxz"))() end
 x,FGJDu6j1=clean(x),clean(FGJDu6j1)
 local cost
 for _,line in routes do
  local i,j=table.find(line,x),table.find(line,FGJDu6j1)
  if i and j then cost=14+2*math.max(0,math.abs(i-j)-3) break end
 end
 if not cost then return nil,loadstring(base64decode("Q2hlY2sgcm91dGU="))() end
 local count,kind=plain(who):lower():match(loadstring(base64decode("XigldyspJXMqKC4qKSQ="))())
 local n=numbers[count] or tonumber(count)
 if not n or n<1 then return nil,loadstring(base64decode("Q2hlY2sgcGFzc2VuZ2VyIGNvdW50"))() end
 kind=kind:gsub(loadstring(base64decode("Xm5hIA=="))(),loadstring(base64decode(""))()):gsub(loadstring(base64decode("Xm1nYSA="))(),loadstring(base64decode(""))()):gsub(loadstring(base64decode("IHBhc3NlbmdlcnM/JA=="))(),loadstring(base64decode(""))()):gsub(loadstring(base64decode("4oCZcyQ="))(),loadstring(base64decode("cw=="))()):gsub(loadstring(base64decode("J3Mk"))(),loadstring(base64decode("cw=="))())
 local discount=kinds[kind]
 if not discount then return nil,loadstring(base64decode("Q2hlY2sgcGFzc2VuZ2VyIHR5cGU="))() end
 local due=(cost-discount)*n
 if due>cash then return nil,loadstring(base64decode("UGF5bWVudCBiZWxvdyBmYXJl"))() end
 return cash-due
end
local input=game:GetService(loadstring(base64decode("VXNlcklucHV0U2VydmljZQ=="))())
-- Track each ticket independently. Only its displayed total can acknowledge a coin.
local function ready(b)
 return b and b.Visible and b.Active and b.Interactable
end
local function total(value)
 local amount=plain(value.Text):match(loadstring(base64decode("KFslZCxdKyklcyok"))())
 return amount and tonumber((amount:gsub(loadstring(base64decode("LA=="))(),loadstring(base64decode(""))())))
end
local denominations={50,20,10,5,1}
-- Check before taking a fare and again before touching its change controls.
function Auto.shortChange(r,funds)
 if funds==nil then return true end
 local amount=r:FindFirstChild(loadstring(base64decode("QW1vdW50"))())
 local info=r:FindFirstChild(loadstring(base64decode("VGV4dExhYmVsQ29udGFpbmVy"))())
 local dest=info and info:FindFirstChild(loadstring(base64decode("RGVzdGluYXRpb24="))())
 local goal=amount and dest and change(dest.Text,amount.Text)
 if goal~=nil then return goal>funds end
 -- Some tickets only reveal the amount after Take.
 return funds<=0
end
function Auto.countBayad(list,funds)
 local n,skipped=0,0
 for _,r in list:GetChildren() do
  if r.Name==loadstring(base64decode("QmF5YWRUZW1wbGF0ZQ=="))() and r.Visible then
   if Auto.shortChange(r,funds) then skipped+=1 else n+=1 end
  end
 end
 return n,skipped
end
local function newQueue(state,click)
 local cooldown=setmetatable({},{__mode=loadstring(base64decode("aw=="))()})
 local rows=setmetatable({},{__mode=loadstring(base64decode("aw=="))()})
 local nextTake,globalReady=0,0
 local currentList,lastCoin
 local function read(r,s,t)
  local info=r:FindFirstChild(loadstring(base64decode("VGV4dExhYmVsQ29udGFpbmVy"))())
  local text=info and info:FindFirstChild(loadstring(base64decode("VGV4dExhYmVs"))())
  local dest=info and info:FindFirstChild(loadstring(base64decode("RGVzdGluYXRpb24="))())
  local amount=r:FindFirstChild(loadstring(base64decode("QW1vdW50"))())
  local coins=r:FindFirstChild(loadstring(base64decode("QmFyeWFDb250YWluZXI="))())
  local value=r:FindFirstChild(loadstring(base64decode("VG90YWw="))())
  if not (text and dest and amount and amount.Visible and value and coins) then
   return loadstring(base64decode("T3BlbmluZyBwYXltZW504oCm"))(),t-s.started<2
  end
  local msg,route=amount.Text,dest.Text
  if msg~=s.msg or route~=s.route then
   s.msg,s.route=msg,route
   s.goal,s.reason=change(route,msg)
   s.entered,s.pending,s.giveAt=nil,nil,nil
   s.tries,s.attempts,s.misses,s.skip=0,0,{},{}
   s.started,s.readyAt=t,t
   s.details=plain(route)..loadstring(base64decode("XG4="))()..plain(msg)
   s.owned,s.reset,s.settling=false,false,nil
  end
  local waiting=text.Text:lower():find(loadstring(base64decode("d2FpdGluZyBmb3IgY2hhbmdl"))(),1,true)
  local entered=total(value)
  if not waiting then
   if s.giveAt then
    -- The UI often displays loadstring(base64decode("Li4u"))() for a second while removing a completed row.
    s.settling=t
    return loadstring(base64decode("RmluaXNoaW5nIHBheW1lbnTigKY="))(),false
   end
   return s.details..loadstring(base64decode("XG5XYWl0aW5nIGZvciB0aGUgcGFzc2VuZ2Vy4oCm"))(),t-s.started<5
  end
  local goal=s.goal
  if not goal or not entered then
   return s.details..loadstring(base64decode("XG4="))()..(s.reason or loadstring(base64decode("UmVhZGluZyB0b3RhbOKApg=="))()),t-s.started<.6
  end
  if s.giveAt and entered~=goal then
   -- Never rebuild a submitted fare while the game is clearing it.
   if t-math.max(s.giveAt,s.settling or 0)<2.5 then return loadstring(base64decode("RmluaXNoaW5nIHBheW1lbnTigKY="))(),false end
   return s.details..loadstring(base64decode("XG5DaGVjayBzdWJtaXR0ZWQgcGF5bWVudA=="))(),false
  end
  if entered~=s.entered then
   local p=s.pending
   if p and entered==p.expected then
    s.misses[p.n]=0
    state.coins=math.max(.15,state.coins-.004)
   end
   if s.entered==nil then s.owned=entered==0
   elseif not p then s.owned=false end
   s.entered,s.pending,s.tries,s.progress=entered,nil,0,t
   s.readyAt=math.max(s.readyAt,t+.0225)
  end
  local status=s.details..loadstring(base64decode("XG5DaGFuZ2Ug4oKx"))()..goal..loadstring(base64decode("IOKAoiBFbnRlcmVkIOKCsQ=="))()..entered
  if not value.Visible or not coins.Visible then return status..loadstring(base64decode("XG5XYWl0aW5nIGZvciBjb250cm9sc+KApg=="))(),t-s.progress<3 end
  if t<globalReady then return status,true end
  if entered>goal then
   -- A late double increment can only be reset on an untouched ticket we started at zero.
   local reset=r:FindFirstChild(loadstring(base64decode("UmVzZXQ="))())
   if not s.owned or s.reset or not ready(reset) or s.giveAt then
    return status..loadstring(base64decode("XG5DaGVjayB0b3RhbCBiZWZvcmUgZ2l2aW5n"))(),false
   end
   if t-s.progress<1.1 then return status..loadstring(base64decode("XG5SZWNoZWNraW5nIHRvdGFs4oCm"))(),true end
   s.reset=true s.readyAt=t+.55 globalReady=s.readyAt
   click(reset)
   return status..loadstring(base64decode("XG5SZWNvdW50aW5nIGNoYW5nZeKApg=="))(),true,true
  end
  if t<s.readyAt then return status,t-s.progress<3 end
  if entered==goal then
   local give=r:FindFirstChild(loadstring(base64decode("R2l2ZQ=="))())
   if not ready(give) then return status..loadstring(base64decode("XG5XYWl0aW5nIGZvciBHaXZl4oCm"))(),t-s.progress<3 end
   if t-s.progress<.075 then return status,true end
   if s.giveAt then
    local delay=math.min(8,1.6*2^math.min(3,s.attempts-1))
    if t-s.giveAt<delay or (s.settling and t-s.settling<1) then
     return status..loadstring(base64decode("XG5Db25maXJtaW5nIGNoYW5nZeKApg=="))(),false
    end
   end
   -- Reaching this point requires a visible, unchanged and exact total on this same ticket.
   s.giveAt=t
   s.attempts+=1
   globalReady=t+.07
   nextTake=math.max(nextTake,t+.09)
   click(give)
   return status..loadstring(base64decode("XG5Db25maXJtaW5nIGNoYW5nZeKApg=="))(),true,true
  end
  if s.pending then
   local p=s.pending
   if t<p.timeout then return status..loadstring(base64decode("XG5DaGVja2luZyBjb2lu4oCm"))(),true end
   s.pending=nil
   s.misses[p.n]=(s.misses[p.n] or 0)+1
   if s.misses[p.n]>=2 then
    -- Try smaller denominations instead of repeatedly requesting an unresponsive one.
    s.skip[p.n]=t+math.min(6,2+s.misses[p.n])
    s.misses[p.n]=0
   elseif p.close then
    state.coins=math.min(.22,state.coins+.018)
   end
  end
  for _,n in denominations do
   if n>goal-entered or t<(s.skip[n] or 0) then continue end
   local b=coins:FindFirstChild(tostring(n))
   if not ready(b) then
    if b and t-s.progress<.5 then return status..loadstring(base64decode("XG5XYWl0aW5nIGZvciDigrE="))()..n..loadstring(base64decode("4oCm"))(),true end
    continue
   end
   if t<(cooldown[b] or 0) then return status,true end
   s.tries+=1
   s.pending={n=n,expected=entered+n,timeout=t+math.min(1.35,.58+.18*(s.tries-1)),close=lastCoin and t-lastCoin<.25}
   lastCoin=t
   cooldown[b]=t+state.coins
   s.readyAt=t+.036
   globalReady=t+.0315
   click(b)
   return status,true,true
  end
  return status..loadstring(base64decode("XG5XYWl0aW5nIGZvciBhdmFpbGFibGUgY29pbnPigKY="))(),t-s.progress<3
 end
 return function(list,t,funds)
  if not faresOn(state) or state.dead then return .12 end
  if currentList~=list then
   currentList=list
   rows=setmetatable({},{__mode=loadstring(base64decode("aw=="))()})
  end
  local pick,primary,blocked,haveRows
  for _,r in list:GetChildren() do
   if r.Name~=loadstring(base64decode("QmF5YWRUZW1wbGF0ZQ=="))() then continue end
   if not r.Visible then rows[r]=nil continue end
   haveRows=true
   if Auto.shortChange(r,funds) then
    blocked=blocked or (funds==nil and loadstring(base64decode("UmVhZGluZyBiYXJ5YeKApg=="))() or loadstring(base64decode("SW5zdWZmaWNpZW50IGJhcnlhIOKAoiBTa2lwcGluZyBjaGFuZ2U="))())
    continue
   end
   local take=r:FindFirstChild(loadstring(base64decode("VGFrZQ=="))())
   if not take then continue end
   local s=rows[r]
   if take.Visible then
    if not s or not s.take then s={take=true,tries=0,after=0} rows[r]=s end
    if ready(take) and t>=s.after and (not pick or rows[pick].after>s.after) then pick=r end
   else
    if not s or s.take then s={started=t} rows[r]=s end
    local ok,message,busy,pressed=pcall(read,r,s,t)
    if not ok then
     state.lastError=tostring(message)
     blocked=blocked or loadstring(base64decode("UGF5bWVudCBjaGFuZ2VkIOKAoiBjaGVja2luZyBhZ2FpbuKApg=="))()
    elseif pressed then
     state.status=message
     return s.pending and .016 or .02
    elseif busy then
     primary=primary or message
    else
     blocked=blocked or message
    end
   end
  end
  if not primary and pick and t>=nextTake and t>=globalReady then
   local s=rows[pick]
   s.tries+=1
   nextTake=t+.18
   s.after=t+math.min(4,.75*s.tries)
   globalReady=t+.05
   state.status=loadstring(base64decode("VGFraW5nIHBheW1lbnTigKY="))()
   click(pick.Take)
   return .036
  end
  state.status=primary or blocked or (haveRows and loadstring(base64decode("V2FpdGluZyBmb3IgVGFrZeKApg=="))() or loadstring(base64decode("V2FpdGluZw=="))())
  if t<globalReady then return math.min(.10,globalReady-t) end
  if pick and not primary and t<nextTake then return math.min(.035,nextTake-t) end
  return primary and .015 or haveRows and .035 or .06
 end
end
local run=game:GetService(loadstring(base64decode("UnVuU2VydmljZQ=="))())
local tween=game:GetService(loadstring(base64decode("VHdlZW5TZXJ2aWNl"))())
local screen=Instance.new(loadstring(base64decode("U2NyZWVuR3Vp"))())
screen.Name=loadstring(base64decode("U3VrbGlQYW5lbA=="))()
screen.ResetOnSpawn=false
screen.DisplayOrder=990
screen.ScreenInsets=input.TouchEnabled and Enum.ScreenInsets.DeviceSafeInsets or Enum.ScreenInsets.None
screen.ClipToDeviceSafeArea=input.TouchEnabled
screen.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
local cfg=settings and table.clone(settings) or table.clone(savedDrive)
a.drive=cfg
local links={}
local function listen(signal,fn) table.insert(links,signal:Connect(fn)) end

local ui=FluxUI.new(screen)
local color,C,shade,bold,medium,heavy,box,stroke,label,mid,right,fit,Motion,phase,out,ease,spring,pulse,offset,animate,gleam,halo,button,line=
 ui.draw.color,ui.draw.C,ui.draw.shade,ui.draw.bold,ui.draw.medium,ui.draw.heavy,ui.draw.box,ui.draw.stroke,ui.draw.label,ui.draw.mid,ui.draw.right,ui.draw.fit,ui.draw.Motion,ui.draw.phase,ui.draw.out,ui.draw.ease,ui.draw.spring,ui.draw.pulse,ui.draw.offset,ui.draw.animate,ui.draw.gleam,ui.draw.halo,ui.draw.button,ui.draw.line
local W,H=388,428
local panel=box(screen,loadstring(base64decode("RnJhbWU="))(),36,100,W,H,nil,25,loadstring(base64decode("Q2FudmFzR3JvdXA="))())
panel.Active=true
local backing=box(panel,loadstring(base64decode("U3VyZmFjZQ=="))(),0,0,W,H,C.panel,25)
backing.Size=UDim2.fromScale(1,1)
shade(backing,loadstring(base64decode("MzAyMjUz"))(),loadstring(base64decode("MTUxMDI3"))(),72)
local border=stroke(panel,C.edge,.28)
local scale=Instance.new(loadstring(base64decode("VUlTY2FsZQ=="))(),panel)
local function spark(p,x,FGJDu6j1,r,ink)
 local star=box(p,loadstring(base64decode("U3Bhcms="))(),x-r,FGJDu6j1-r,2*r,2*r)
 for dy=0,r-1 do
  local w=math.max(1,math.round(r*(1-math.sqrt(dy/r))^2))
  box(star,loadstring(base64decode("UmF5"))(),r-w,r+dy,2*w,1,ink)
  box(star,loadstring(base64decode("UmF5"))(),r-w,r-dy-1,2*w,1,ink)
 end
 star.AnchorPoint=Vector2.new(.5,.5)
 star.Position=offset(x,FGJDu6j1)
 Instance.new(loadstring(base64decode("VUlTY2FsZQ=="))(),star)
 return star
end
local head=box(panel,loadstring(base64decode("RHJhZ0hhbmRsZQ=="))(),0,0,280,58)
head.Active=true
local logo=spark(head,32,29,12,C.accent)
label(head,loadstring(base64decode("VGl0bGU="))(),loadstring(base64decode("RkxVWCBIVUI="))(),53,0,134,58,22,C.text,heavy)
local grip=box(head,loadstring(base64decode("R3JpcA=="))(),191,25,29,10)
for j=0,1 do for i=0,4 do box(grip,loadstring(base64decode("RG90"))(),i*6,j*6,3,3,C.edge,2) end end
local mini=button(panel,loadstring(base64decode("TWluaW1pemU="))(),284,7,44,44,20)
line(mini,15,21,14,2,C.sub)
local close=button(panel,loadstring(base64decode("RXhpdA=="))(),336,7,44,44,20)
line(close,14,21,16,2,C.sub,45)
line(close,14,21,16,2,C.sub,-45)
local body=box(panel,loadstring(base64decode("Q29udGVudA=="))(),0,58,W,H-58)

local viewport=ui:mount(body)
local expanded,hasReceipt=true,false
-- Register pages here. Each call creates a tab button and its content frame.
local fare=ui:tab(loadstring(base64decode("ZmFyZQ=="))(),loadstring(base64decode("QXV0byBTdWtsaQ=="))(),{name=loadstring(base64decode("UGF5bWVudHM="))(),icon=loadstring(base64decode("Y2FzaA=="))()})
local drive=ui:tab(loadstring(base64decode("ZHJpdmU="))(),loadstring(base64decode("RHJpdmluZw=="))(),{name=loadstring(base64decode("RHJpdmluZw=="))(),icon=loadstring(base64decode("Z2F1Z2U="))(),left=40})
local farm=ui:tab(loadstring(base64decode("ZmFybQ=="))(),loadstring(base64decode("QVVUTyBGQVJN"))(),{name=loadstring(base64decode("QVVUTyBGQVJN"))(),icon=loadstring(base64decode("cm91dGU="))(),left=29,size=13})
-- Session earnings use exact replicated values. Bind again after a stats refresh.
do
 local page=ui:tab(loadstring(base64decode("ZWFybmluZ3M="))(),loadstring(base64decode("RWFybmluZ3M="))(),{name=loadstring(base64decode("RWFybmluZ3M="))()})
 local rows={
  {loadstring(base64decode("QmFyeWEgLyBDb2lucw=="))(),loadstring(base64decode("c3RhdHM="))(),loadstring(base64decode("QmFyeWE="))(),loadstring(base64decode("4oKx"))()},
  {loadstring(base64decode("Q2FzaA=="))(),loadstring(base64decode("bGVhZGVyc3RhdHM="))(),loadstring(base64decode("Q2FzaA=="))(),loadstring(base64decode("4oKx"))()},
  {loadstring(base64decode("RVhQ"))(),loadstring(base64decode("bGVhZGVyc3RhdHM="))(),loadstring(base64decode("RXhw"))(),loadstring(base64decode(""))()},
  {loadstring(base64decode("UmVwdXRhdGlvbg=="))(),loadstring(base64decode("bGVhZGVyc3RhdHM="))(),loadstring(base64decode("UmVwdXRhdGlvbiBQb2ludHM="))(),loadstring(base64decode(""))()}
 }
 local function number(n,prefix,delta)
  local text=tostring(math.abs(n)):reverse():gsub(loadstring(base64decode("KCVkJWQlZCk="))(),loadstring(base64decode("JTEs"))()):reverse():gsub(loadstring(base64decode("Xiw="))(),loadstring(base64decode(""))())
  return (n<0 and loadstring(base64decode("4oiS"))() or delta and n>0 and loadstring(base64decode("Kw=="))() or loadstring(base64decode(""))())..prefix..text
 end
 local function record(row,n)
  if type(n)~=loadstring(base64decode("bnVtYmVy"))() then return end
  if row.last then row.gain+=math.max(0,n-row.last) end
  row.last=n
  row.balance.Text=number(n,row[4],false)
  row.earned.Text=number(row.gain,row[4],true)
 end
 label(page,loadstring(base64decode("VGl0bGU="))(),loadstring(base64decode("U2Vzc2lvbiBlYXJuaW5ncw=="))(),20,6,348,32,20,C.text,bold)
 label(page,loadstring(base64decode("VG90YWxz"))(),loadstring(base64decode("Q1VSUkVOVA=="))(),135,43,104,20,12,C.sub,bold,right)
 label(page,loadstring(base64decode("R2FpbnM="))(),loadstring(base64decode("R0FJTkVE"))(),246,43,109,20,12,C.accent,bold,right)
 for i,row in rows do
  local card=box(page,row[3],20,68+(i-1)*52,348,45,C.card,12)
  row.gain=0
  fit(label(card,loadstring(base64decode("U3RhdA=="))(),row[1],12,0,102,45,15,C.text,bold),12)
  row.balance=fit(label(card,loadstring(base64decode("QmFsYW5jZQ=="))(),loadstring(base64decode("4oCU"))(),116,0,103,45,15,C.text,medium,right),10)
  row.earned=fit(label(card,loadstring(base64decode("R2FpbmVk"))(),loadstring(base64decode("4oCU"))(),224,0,111,45,16,C.accent,bold,right),10)
 end
 local note=label(page,loadstring(base64decode("Tm90ZQ=="))(),loadstring(base64decode("R2FpbnMgaW5jbHVkZSBleGNoYW5nZXMgYW5kIHJld2FyZHMuIFNwZW5kaW5nIGRvZXMgbm90IHJlZHVjZSBnYWlucy4="))(),20,277,348,40,14,C.sub)
 note.TextWrapped=true
 local function bind()
  for _,row in rows do
   local folder=player:FindFirstChild(row[2])
   local value=folder and folder:FindFirstChild(row[3])
   if value==row.source then continue end
   if row.link then row.link:Disconnect() row.link=nil end
   row.source=value
   if value and (value:IsA(loadstring(base64decode("SW50VmFsdWU="))()) or value:IsA(loadstring(base64decode("TnVtYmVyVmFsdWU="))())) then
    record(row,value.Value)
    row.link=value.Changed:Connect(function(n)
     if not a.dead and row.source==value then record(row,n) end
    end)
   else row.balance.Text=loadstring(base64decode("4oCU"))() end
  end
 end
 function ui.unbindStats()
  for _,row in rows do if row.link then row.link:Disconnect() end end
 end
 bind()
 local nextBind=0
 listen(run.Heartbeat,function()
  if not a.dead and os.clock()>=nextBind then nextBind=os.clock()+1 bind() end
 end)
end
farm.Size=offset(W,320)
a.ui=ui
a.tab=ui.selected
local function pageHeight()
 local full=(a.tab~=loadstring(base64decode("ZmFyZQ=="))() or hasReceipt) and H or 346
 return math.min(ui.maxHeight,full)
end
function ui.pageBounds()
 local content=(a.tab~=loadstring(base64decode("ZmFyZQ=="))() or hasReceipt) and 320 or 236
 local height=math.min(content,math.max(64,pageHeight()-108))
 viewport.Size=offset(W,height)
 viewport.CanvasSize=offset(0,content)
 viewport.ScrollingEnabled=height<content
 if not viewport.ScrollingEnabled then viewport.CanvasPosition=Vector2.zero end
end
local function fitPage()
 if not screen.Parent or not expanded or a.dead or Motion.jobs.window then return end
 ui.pageBounds()
 local start=panel.Size.Y.Offset
 local goal=pageHeight()
 Motion.play(loadstring(base64decode("Y29udGVudEhlaWdodA=="))(),start==goal and 0 or .23,function(t)
  panel.Size=offset(W,start+(goal-start)*out(t))
 end)
end

ui.onSelect=function(id)
 if ui.endSpeed then ui.endSpeed() end
 a.tab=id
 fitPage()
 if screen.Parent then Motion.reveal(id==loadstring(base64decode("ZmFyZQ=="))()) end
end
ui:select(oldTab or loadstring(base64decode("ZmFyZQ=="))())
-- The switch is first, above the route, passenger count and current action.
do
 ui:toggle(farm,loadstring(base64decode("QXV0byBEcml2ZQ=="))(),function() return a.autoDrive end,function()
  if a.canPress and Auto.enable then Auto.enable(not a.autoDrive) end
 end,5)
 farm[loadstring(base64decode("QXV0byBEcml2ZQ=="))()].Interactable=a.canPress
 if ui.touch then farm[loadstring(base64decode("QXV0byBEcml2ZQ=="))()].Size=offset(360,46) end
 -- Two independent numeric controls share one captured pointer.
 local dragInput,dragSet,dragScale
 function ui.endSpeed(i)
  if not dragInput or (i and i~=dragInput and not (i.UserInputType==Enum.UserInputType.MouseButton1 and dragInput.UserInputType==Enum.UserInputType.MouseButton1)) then return end
  local grow=dragScale
  dragInput=nil dragSet=nil dragScale=nil
  ui.pageBounds()
  Motion.play(loadstring(base64decode("c3BlZWRUaHVtYg=="))(),.17,function(t) grow.Scale=1+.18*(1-out(t)) end)
 end
 local function control(key,caption,x,lo,hi)
  local field=box(farm,caption..loadstring(base64decode("IHZhbHVl"))(),x+109,53,59,33,C.input,9,loadstring(base64decode("VGV4dEJveA=="))())
  field.Font=bold field.TextSize=16 field.TextColor3=C.accent field.ClearTextOnFocus=false
  local border=stroke(field,C.edge)
  label(farm,caption..loadstring(base64decode("IGxhYmVs"))(),caption,x,59,108,20,14,C.text,bold)
  label(farm,caption..loadstring(base64decode("IG1pbmltdW0="))(),tostring(lo),x,99,12,22,13,C.sub,medium)
  label(farm,caption..loadstring(base64decode("IG1heGltdW0="))(),tostring(hi),x+138,99,30,22,13,C.sub,medium,right)
  local track=box(farm,caption,x+30,107,90,6,C.track,3)
  local active=box(track,loadstring(base64decode("U2VsZWN0ZWQ="))(),0,0,0,6,C.accent,3)
  shade(active,loadstring(base64decode("QUY4OUZG"))(),loadstring(base64decode("RUJDN0ZG"))())
  local thumb=box(track,loadstring(base64decode("VGh1bWI="))(),0,3,20,20,C.text,10)
  thumb.AnchorPoint=Vector2.new(.5,.5)
  stroke(thumb,color(loadstring(base64decode("Q0FCMEZG"))())).Thickness=2
  box(thumb,loadstring(base64decode("Q2VudGVy"))(),6,6,8,8,C.active,4)
  local grow=Instance.new(loadstring(base64decode("VUlTY2FsZQ=="))(),thumb)
  local target=box(farm,loadstring(base64decode("QWRqdXN0IA=="))()..caption,x-3,89,173,42,nil,10,loadstring(base64decode("VGV4dEJ1dHRvbg=="))())
  target.Text=loadstring(base64decode(""))() target.AutoButtonColor=false target.Active=true
  local function set(n)
   if not n or n~=n or math.abs(n)==math.huge then n=a[key] end
   n=math.clamp(math.round(n),lo,hi)
   a[key]=n field.Text=tostring(n)
   local pct=(n-lo)/(hi-lo)
   active.Size=UDim2.new(pct,0,0,6) thumb.Position=UDim2.new(pct,0,.5,0)
   if Auto.session then Auto.session.next=0 end
  end
  local function move(px)
   if track.AbsoluteSize.X>0 then set(lo+(hi-lo)*math.clamp((px-track.AbsolutePosition.X)/track.AbsoluteSize.X,0,1)) end
  end
  field.Focused:Connect(function() border.Color=C.accent end)
  field.FocusLost:Connect(function() border.Color=C.edge set(tonumber(field.Text)) end)
  target.InputBegan:Connect(function(i)
   if dragInput or a.dead or a.tab~=loadstring(base64decode("ZmFybQ=="))() or not expanded then return end
   if i.UserInputType~=Enum.UserInputType.Touch and i.UserInputType~=Enum.UserInputType.MouseButton1 then return end
   if field:IsFocused() then field:ReleaseFocus() end
   dragInput=i dragSet=move dragScale=grow viewport.ScrollingEnabled=false
   move(i.Position.X)
   Motion.play(loadstring(base64decode("c3BlZWRUaHVtYg=="))(),.16,function(t) grow.Scale=1+.18*out(t) end)
  end)
  set(a[key])
 end
 control(loadstring(base64decode("dHdlZW5TcGVlZA=="))(),loadstring(base64decode("VHdlZW4gc3BlZWQ="))(),20,1,300)
 control(loadstring(base64decode("dHdlZW5IZWlnaHQ="))(),loadstring(base64decode("VHdlZW4gaGVpZ2h0"))(),200,3,40)
 listen(input.InputChanged,function(i)
  if not dragInput then return end
  if a.tab~=loadstring(base64decode("ZmFybQ=="))() or not expanded then ui.endSpeed() return end
  if i==dragInput or (dragInput.UserInputType==Enum.UserInputType.MouseButton1 and i.UserInputType==Enum.UserInputType.MouseMovement) then dragSet(i.Position.X) end
 end)
 listen(input.InputEnded,ui.endSpeed)
 listen(input.WindowFocusReleased,function() ui.endSpeed() end)
 local plate=box(farm,loadstring(base64decode("Um91dGU="))(),20,136,348,93,C.card,17)
 shade(plate,loadstring(base64decode("NDUyOTcx"))(),loadstring(base64decode("Njc0NDhC"))(),38)
 stroke(plate,color(loadstring(base64decode("QUI4M0Q5"))()),.50)
 local title=label(plate,loadstring(base64decode("Q2FwdGlvbg=="))(),loadstring(base64decode("QnVsYWthbiAtIEd1aWd1aW50bw=="))(),14,8,167,23,14,color(loadstring(base64decode("RThENUZG"))()),bold)
 local onboard=label(plate,loadstring(base64decode("UGFzc2VuZ2Vycw=="))(),loadstring(base64decode("4oCUIGFib2FyZA=="))(),177,7,121,24,13,C.text,bold,right)
 local from=fit(label(plate,loadstring(base64decode("T3JpZ2lu"))(),loadstring(base64decode("T3JpZ2lu"))(),16,31,146,29,19,C.text,bold),12)
 local to=fit(label(plate,loadstring(base64decode("RGVzdGluYXRpb24="))(),loadstring(base64decode("RGVzdGluYXRpb24="))(),183,31,149,29,19,C.text,bold,right),12)
 line(plate,163,45,21,2,C.accent)
 line(plate,177,42,8,2,C.accent,43)
 line(plate,177,48,8,2,C.accent,-43)
 local rail=box(plate,loadstring(base64decode("VHJhY2s="))(),21,68,306,4,color(loadstring(base64decode("OTc3OUI4"))()),3)
 local fill=box(rail,loadstring(base64decode("UHJvZ3Jlc3M="))(),0,0,0,4,C.accent,3)
 shade(fill,loadstring(base64decode("RDhCQ0ZG"))(),loadstring(base64decode("RkZDREY2"))(),0)
 local origin=box(plate,loadstring(base64decode("Rmlyc3Qgc3RvcA=="))(),15,64,12,12,C.accent,6)
 local target=box(plate,loadstring(base64decode("TGFzdCBzdG9w"))(),321,64,12,12,C.card,6)
 stroke(target,C.accent).Thickness=2
 local star=spark(plate,21,70,11,C.text)
 local glow=gleam(plate,17)
 local dot=box(farm,loadstring(base64decode("SW5kaWNhdG9y"))(),21,250,10,10,C.muted,6)
 local status=fit(label(farm,loadstring(base64decode("U3RhdHVz"))(),loadstring(base64decode(""))(),41,238,326,33,20,C.text,bold),13)
 local detail=label(farm,loadstring(base64decode("RGV0YWls"))(),loadstring(base64decode(""))(),20,271,348,46,15,C.sub)
 detail.TextWrapped=true
 detail.TextYAlignment=Enum.TextYAlignment.Top
 -- The existing route card opens the list in place on narrow screens.
 do
  local arrow=box(plate,loadstring(base64decode("RXhwYW5k"))(),307,6,27,27,color(loadstring(base64decode("NTEzNTc2"))()),10)
  line(arrow,6,13,9,2,C.text,40)
  line(arrow,12,13,9,2,C.text,-40)
  local toggle=box(plate,loadstring(base64decode("Q2hvb3NlIHJvdXRl"))(),0,0,348,93,nil,17,loadstring(base64decode("VGV4dEJ1dHRvbg=="))())
  toggle.Text=loadstring(base64decode(""))() toggle.AutoButtonColor=false
  local menu=box(farm,loadstring(base64decode("Um91dGUgZHJvcGRvd24="))(),20,136,348,182,C.card,16,loadstring(base64decode("Q2FudmFzR3JvdXA="))())
  menu.Visible=false menu.GroupTransparency=1
  stroke(menu,color(loadstring(base64decode("OTU3MUJC"))()),.34)
  local selected=box(menu,loadstring(base64decode("QnVsYWthbiAtIEd1aWd1aW50bw=="))(),4,3,340,44,C.active,12,loadstring(base64decode("VGV4dEJ1dHRvbg=="))())
  selected.Text=loadstring(base64decode(""))() selected.AutoButtonColor=false
  shade(selected,loadstring(base64decode("NjU0MzhC"))(),loadstring(base64decode("NDgzMTZB"))())
  line(selected,15,23,7,2,C.accent,45)
  line(selected,19,20,13,2,C.accent,-46)
  label(selected,loadstring(base64decode("Um91dGU="))(),loadstring(base64decode("QnVsYWthbiAtIEd1aWd1aW50bw=="))(),42,0,218,44,16,C.text,bold)
  label(selected,loadstring(base64decode("U3RhdGU="))(),loadstring(base64decode("U2VsZWN0ZWQ="))(),254,0,72,44,13,color(loadstring(base64decode("RUFEOUZG"))()),medium,right)
  for i=1,3 do
   local row=box(menu,loadstring(base64decode("TG9ja2VkIA=="))()..i,4,47+(i-1)*44,340,44,nil,nil,loadstring(base64decode("VGV4dEJ1dHRvbg=="))())
   row.Text=loadstring(base64decode(""))() row.Interactable=false row.Selectable=false row.AutoButtonColor=false
   if i>1 then line(row,12,0,314,1,C.edge) end
   local arch=box(row,loadstring(base64decode("U2hhY2tsZQ=="))(),17,13,10,12,nil,5)
   stroke(arch,C.accent).Thickness=2
   box(row,loadstring(base64decode("TG9jaw=="))(),14,19,16,12,C.accent,3)
   box(row,loadstring(base64decode("S2V5aG9sZQ=="))(),21,22,2,5,C.card,1)
   -- Soft-edged placeholder silhouettes keep unreleased names unreadable.
   for j,w in {61+i*6,77-i*8} do
    local x=j==1 and 43 or 115+i*6
    for layer=0,3 do
     local bar=box(row,loadstring(base64decode("Qmx1cg=="))(),x-layer,18-layer,w+layer*2,9+layer*2,C.accent,7)
     bar.BackgroundTransparency=.86+layer*.035
    end
   end
   label(row,loadstring(base64decode("UmVsZWFzZQ=="))(),loadstring(base64decode("Q29taW5nIHNvb24="))(),210,0,116,44,14,color(loadstring(base64decode("REZDRkVF"))()),medium,right)
  end
  local function open(on)
   menu.Visible=on
   plate.Visible=not on dot.Visible=not on status.Visible=not on detail.Visible=not on
   if on then
    Motion.play(loadstring(base64decode("cm91dGVPcHRpb25z"))(),.16,function(t) menu.GroupTransparency=1-out(t) end)
    if viewport.ScrollingEnabled then viewport.CanvasPosition=Vector2.new(0,math.min(136,320-viewport.Size.Y.Offset)) end
   end
  end
  toggle.Activated:Connect(function() open(true) end)
  selected.Activated:Connect(function() open(false) end)
  farm:GetPropertyChangedSignal(loadstring(base64decode("VmlzaWJsZQ=="))()):Connect(function() if not farm.Visible then open(false) end end)
 end

 local previous,previousDot,progress
 function ui.refreshFarm()

  local new=a.autoDrive and Auto.status or loadstring(base64decode("QXV0byBEcml2ZSBpcyBvZmY="))()
  local message=a.autoDrive and Auto.detail or loadstring(base64decode("VHVybiBpdCBvbiB0byBmaW5kIHlvdXIgamVlcCBhbmQgam9pbiB0aGUgdGVybWluYWwgcXVldWUu"))()
  local ink=not a.autoDrive and C.muted or (Auto.tone==loadstring(base64decode("d2FpdA=="))() and C.warn or Auto.tone==loadstring(base64decode("ZXJyb3I="))() and C.red or color(loadstring(base64decode("OTFFREQw"))()))
  if status.Text~=new then
   status.Text=new
   if farm.Visible and screen.Parent and previous then
    Motion.play(loadstring(base64decode("YXV0b1N0YXR1cw=="))(),.19,function(t)
     status.TextTransparency=.45*(1-out(t))
    end)
   end
   previous=new
  end
  if previousDot~=ink then dot.BackgroundColor3=ink previousDot=ink end
  if message~=detail.Text then detail.Text=message end
  from.Text=Auto.from or loadstring(base64decode("T3JpZ2lu"))()
  to.Text=Auto.to or loadstring(base64decode("RGVzdGluYXRpb24="))()
  onboard.Text=Auto.capacity and (Auto.count..loadstring(base64decode("IC8g"))()..Auto.capacity..loadstring(base64decode("IGFib2FyZA=="))()) or loadstring(base64decode("4oCUIGFib2FyZA=="))()
  local goal=math.floor(306*math.clamp(Auto.progress or 0,0,1)+.5)
  if goal~=progress then
   local start=fill.Size.X.Offset
   progress=goal
   Motion.play(loadstring(base64decode("YXV0b1Byb2dyZXNz"))(),farm.Visible and .18 or 0,function(t)
    local x=start+(goal-start)*out(t)
    fill.Size=offset(x,4)
    star.Position=offset(21+x,70)
   end)
  end
 end
 function ui.revealFarm()
  ui.refreshFarm()
  glow()
  Motion.play(loadstring(base64decode("cm91dGVTdGFy"))(),.38,function(t)
   star.Rotation=(1-out(t))*-90
   star.UIScale.Scale=1+.22*pulse(t)
  end)
 end
 ui.refreshFarm()
end
ui:toggle(fare,loadstring(base64decode("QXV0b21hdGljIGNoYW5nZQ=="))(),function() return a.on end,function() a.on=not a.on end,2)
ui:toggle(fare,loadstring(base64decode("QVVUTyBQQUJBUllB"))(),function() return a.pabarya end,function()
 a.pabarya=not a.pabarya
end,45,true)
local refillInfo=label(fare,loadstring(base64decode("UGFiYXJ5YSBkZXNjcmlwdGlvbg=="))(),refill.description(a.refills,loadstring(base64decode("UmVhZHk="))()),20,66,246,40,14,C.sub)
ui:toggle(drive,loadstring(base64decode("RHJpdmluZyBhc3Npc3Q="))(),function() return cfg.enabled end,function() cfg.enabled=not cfg.enabled end)
if not a.canPress then
 fare[loadstring(base64decode("QXV0b21hdGljIGNoYW5nZQ=="))()].Interactable=false
end
local card=box(fare,loadstring(base64decode("T3JiaXQ="))(),20,112,348,112,C.card,17)
shade(card,loadstring(base64decode("MzkyMzU5"))(),loadstring(base64decode("OTA1M0I1"))(),26)
stroke(card,color(loadstring(base64decode("ODU1QkE3"))()),.24)
do
 local art=box(card,loadstring(base64decode("UGVzbyBzdGFjaw=="))(),211,3,152,132)
 Instance.new(loadstring(base64decode("VUlTY2FsZQ=="))(),art).Scale=.8
 local function coin(cx,cy,angle,top)
  local token=box(art,loadstring(base64decode("Q29pbg=="))(),cx-39,cy-16,78,32)
  token.Rotation=angle
  token:SetAttribute(loadstring(base64decode("UmVzdFBvaW50"))(),token.Position) token:SetAttribute(loadstring(base64decode("UmVzdEFuZ2xl"))(),angle)
  local rim=box(token,loadstring(base64decode("Umlt"))(),1,6,76,32,C.accent,18)
  local reflection=shade(rim,loadstring(base64decode("QTI2M0Y3"))(),loadstring(base64decode("QkI4QkZG"))(),0)
  reflection.Color=ColorSequence.new({
   ColorSequenceKeypoint.new(0,color(loadstring(base64decode("QUY3NEZG"))())),
   ColorSequenceKeypoint.new(.27,color(loadstring(base64decode("RjhDOEZD"))())),
   ColorSequenceKeypoint.new(.65,color(loadstring(base64decode("NzU0M0Q1"))())),
   ColorSequenceKeypoint.new(1,color(loadstring(base64decode("QzY5NEZG"))()))
  })
  local face=box(token,loadstring(base64decode("RmFjZQ=="))(),1,0,76,31,color(loadstring(base64decode("NzAzQ0My"))()),18)
  stroke(face,color(loadstring(base64decode("RDRBNEZG"))()))
  if top then
   token.Name=loadstring(base64decode("Q3Jvd24="))()
   rim.Size=UDim2.fromOffset(70,57) rim.Position=UDim2.fromOffset(4,-7)
   rim.UICorner.CornerRadius=UDim.new(.5,0)
   face.Size=UDim2.fromOffset(70,57) face.Position=UDim2.fromOffset(4,-12)
   face.UICorner.CornerRadius=UDim.new(.5,0)
   shade(face,loadstring(base64decode("RkZFMkZB"))(),loadstring(base64decode("OTk2NUZG"))(),58)
   stroke(box(face,loadstring(base64decode("TWludA=="))(),7,6,56,45,nil,27),color(loadstring(base64decode("ODE1MkJF"))()))
   label(face,loadstring(base64decode("UGVzbw=="))(),loadstring(base64decode("4oKx"))(),0,-1,70,57,35,color(loadstring(base64decode("NjMzOEFF"))()),heavy,mid)
  end
 end
 coin(70,98,-7)
 coin(74,82,-10)
 coin(78,66,-13)
 coin(84,40,-23,true)
 spark(art,19,32,10,color(loadstring(base64decode("RkZFMkZG"))()))
 spark(art,130,85,13,color(loadstring(base64decode("RkZFMkZG"))()))
 spark(art,112,13,4,C.accent)
end
local title=label(card,loadstring(base64decode("Q2FwdGlvbg=="))(),loadstring(base64decode("Q2hhbmdlIGR1ZQ=="))(),16,8,187,23,14,color(loadstring(base64decode("RjRFREZG"))()))
local dueText=fit(label(card,loadstring(base64decode("Q2hhbmdl"))(),loadstring(base64decode(""))(),16,27,190,50,40,C.text,bold),22)
local equation=fit(label(card,loadstring(base64decode("QnJlYWtkb3du"))(),loadstring(base64decode(""))(),16,77,201,25,14,color(loadstring(base64decode("RjVFRkZG"))())),ui.touch and 11 or 13)
local destination=fit(label(fare,loadstring(base64decode("Um91dGU="))(),loadstring(base64decode(""))(),20,230,348,24,17,C.text,bold),13)
local passenger=fit(label(fare,loadstring(base64decode("UGFzc2VuZ2Vy"))(),loadstring(base64decode(""))(),20,253,348,21,14,C.sub),13)
local message=fit(label(fare,loadstring(base64decode("U3RhdHVz"))(),loadstring(base64decode(""))(),20,275,222,23,14,C.sub),13)
local counted=fit(label(fare,loadstring(base64decode("Q291bnRlZA=="))(),loadstring(base64decode(""))(),244,275,124,23,14,C.text,bold,right),12)
local rail=box(fare,loadstring(base64decode("UHJvZ3Jlc3M="))(),20,304,348,6,C.track,3)
local fill=box(rail,loadstring(base64decode("RW50ZXJlZA=="))(),0,0,0,6,C.accent,3)
shade(fill,loadstring(base64decode("QjU5OEZG"))(),loadstring(base64decode("RkZDNUY4"))())
local countLast
local riderTypes={
 [loadstring(base64decode(""))()]={loadstring(base64decode("cmVndWxhciBwYXNzZW5nZXI="))(),loadstring(base64decode("cmVndWxhciBwYXNzZW5nZXJz"))()},
 regular={loadstring(base64decode("cmVndWxhciBwYXNzZW5nZXI="))(),loadstring(base64decode("cmVndWxhciBwYXNzZW5nZXJz"))()},
 student={loadstring(base64decode("c3R1ZGVudA=="))(),loadstring(base64decode("c3R1ZGVudHM="))()},estudyante={loadstring(base64decode("c3R1ZGVudA=="))(),loadstring(base64decode("c3R1ZGVudHM="))()},
 senior={loadstring(base64decode("c2VuaW9y"))(),loadstring(base64decode("c2VuaW9ycw=="))()},[loadstring(base64decode("c2VuaW9yIGNpdGl6ZW4="))()]={loadstring(base64decode("c2VuaW9y"))(),loadstring(base64decode("c2VuaW9ycw=="))()},
 pwd={loadstring(base64decode("cGFzc2VuZ2VyIHdpdGggYSBQV0QgZGlzY291bnQ="))(),loadstring(base64decode("cGFzc2VuZ2VycyB3aXRoIGEgUFdEIGRpc2NvdW50"))()},
 passenger={loadstring(base64decode("cGFzc2VuZ2Vy"))(),loadstring(base64decode("cGFzc2VuZ2Vycw=="))()}
}
local function riderText(msg)
 local who=msg:match(loadstring(base64decode("JSgoLi0pJSk="))()) or msg
 local n,kind=plain(who):lower():match(loadstring(base64decode("XigldyspJXMqKC4qKSQ="))())
 local count=numbers[n] or tonumber(n)
 if not count then return who end
 kind=kind:gsub(loadstring(base64decode("Xm5hIA=="))(),loadstring(base64decode(""))()):gsub(loadstring(base64decode("Xm1nYSA="))(),loadstring(base64decode(""))()):gsub(loadstring(base64decode("IHBhc3NlbmdlcnM/JA=="))(),loadstring(base64decode(""))()):gsub(loadstring(base64decode("4oCZcyQ="))(),loadstring(base64decode("cw=="))()):gsub(loadstring(base64decode("J3Mk"))(),loadstring(base64decode("cw=="))()):gsub(loadstring(base64decode("cyQ="))(),loadstring(base64decode(""))())
 local names=riderTypes[kind]
 if not names then return who end
 return tostring(count)..loadstring(base64decode("IA=="))()..names[count==1 and 1 or 2]
end
local function showFare()
 local status=a.status or loadstring(base64decode("V2FpdGluZw=="))()
 local route,msg,detail=status:match(loadstring(base64decode("XihbXlxuXSspXG4oW15cbl0rKVxuKC4rKSQ="))())
 local active=faresOn(a) and route~=nil
 if hasReceipt~=active then
  hasReceipt=active
  if a.tab==loadstring(base64decode("ZmFyZQ=="))() then fitPage() end
 end
 title.Visible=active
 destination.Visible=active passenger.Visible=active
 message.Visible=active counted.Visible=active
 if not active then
  local waiting=status==loadstring(base64decode("V2FpdGluZw=="))()
  dueText.Position=offset(16,18)
  dueText.Text=not faresOn(a) and loadstring(base64decode("UGF1c2Vk"))() or waiting and loadstring(base64decode("UmVhZHk="))() or loadstring(base64decode("UHJvY2Vzc2luZw=="))()
  equation.Position=offset(16,66)
  equation.Text=not faresOn(a) and loadstring(base64decode("VHVybiBvbiBBdXRvIFN1a2xpIHRvIHJlc3VtZQ=="))() or waiting and loadstring(base64decode("V2FpdGluZyBmb3IgYSBwYXNzZW5nZXI="))() or status
  destination.Text=loadstring(base64decode(""))() passenger.Text=loadstring(base64decode(""))() message.Text=loadstring(base64decode(""))() counted.Text=loadstring(base64decode(""))()
  countLast=nil
  rail.Visible=false fill.Visible=false
  animate(fill,{Size=UDim2.fromScale(0,1)},.1)
  if not a.canPress then
   dueText.Text=loadstring(base64decode("VW5hdmFpbGFibGU="))() equation.Text=loadstring(base64decode("Tm8gYnV0dG9uIGlucHV0"))()
  end
  return
 end
 dueText.Position=offset(16,27)
 equation.Position=offset(16,77)
 local path=route:gsub(loadstring(base64decode("8J+TjQ=="))(),loadstring(base64decode(""))()):gsub(loadstring(base64decode("JXMqJS0+JXMq"))(),loadstring(base64decode("IOKGkiA="))())
 destination.Text=path:find(loadstring(base64decode("Pz8/"))(),1,true) and loadstring(base64decode("Q2hlY2tpbmcgcm91dGXigKY="))() or path
 passenger.Text=riderText(msg)
 local amount=tonumber(((msg:match(loadstring(base64decode("4oKxJXMqKFslZCxdKyk="))()) or loadstring(base64decode(""))()):gsub(loadstring(base64decode("LA=="))(),loadstring(base64decode(""))())))
 local target,entered=detail:match(loadstring(base64decode("XkNoYW5nZSDigrEoJWQrKS4tRW50ZXJlZCDigrEoJWQrKQ=="))())
 local due=tonumber(target) or change(route,msg)
 title.Text=loadstring(base64decode("Q2hhbmdlIGR1ZQ=="))()
 dueText.Text=due and loadstring(base64decode("4oKx"))()..due or loadstring(base64decode("4oCU"))()
 equation.Text=amount and (loadstring(base64decode("4oKx"))()..amount..loadstring(base64decode("IHBhaWQ="))()..(due and loadstring(base64decode("IOKIkiDigrE="))()..(amount-due)..loadstring(base64decode("IGZhcmU="))() or loadstring(base64decode(""))())) or loadstring(base64decode("UmVhZGluZyBwYXltZW50"))()
 local note=detail:match(loadstring(base64decode("XG4oLispJA=="))()) or (not target and detail)
 rail.Visible=target~=nil and due~=0
 if note==loadstring(base64decode("Q2hlY2tpbmcgY29pbuKApg=="))() then note=nil end
 local warn=note and (note:find(loadstring(base64decode("Q2hlY2sg"))()) or note:find(loadstring(base64decode("YmVsb3c="))()) or note:find(loadstring(base64decode("ZGVsYXllZA=="))()))
 message.Text=note or (due==0 and loadstring(base64decode("RXhhY3QgZmFyZQ=="))() or target==entered and loadstring(base64decode("Q2hhbmdlIHJlYWR5"))() or loadstring(base64decode("Q291bnRpbmcgY2hhbmdl"))())
 message.TextColor3=warn and C.warn or C.sub
 counted.Text=entered and due~=0 and loadstring(base64decode("4oKx"))()..entered..loadstring(base64decode("IC8g4oKx"))()..target or loadstring(base64decode(""))()
 local ratio=entered and (due==0 and 1 or math.clamp(tonumber(entered)/due,0,1)) or 0
 fill.Visible=ratio>0
 if countLast~=entered then
  local visible=screen.Parent and body.Visible and a.tab==loadstring(base64decode("ZmFyZQ=="))()
  if visible and entered and tonumber(entered)>0 then
   local coin=card[loadstring(base64decode("UGVzbyBzdGFjaw=="))()]:FindFirstChild(loadstring(base64decode("Q3Jvd24="))())
   if coin then
    local base=coin:GetAttribute(loadstring(base64decode("UmVzdFBvaW50"))())
    local angle=coin:GetAttribute(loadstring(base64decode("UmVzdEFuZ2xl"))())
    local start=coin.Position
    local amount=ratio==1 and 12 or 6
    Motion.play(coin,ratio==1 and .34 or .20,function(t)
     coin.Position=start:Lerp(base,out(t))+offset(0,-amount*pulse(t))
     coin.Rotation=angle+(amount*.9)*pulse(t)
    end)
   end
   if ratio==1 and Motion.paid then Motion.paid() end
  end
  countLast=entered
 end
 animate(fill,{Size=UDim2.fromScale(ratio,1)},.12)
end
local strip=box(drive,loadstring(base64decode("TGl2ZSBzcGVlZA=="))(),20,60,348,79,C.card,14)
shade(strip,loadstring(base64decode("NDMyODZF"))(),loadstring(base64decode("MzUyMzUz"))(),18)
stroke(strip,color(loadstring(base64decode("NkY1NDk1"))()))
local gearNote=label(strip,loadstring(base64decode("TW9kZQ=="))(),loadstring(base64decode("Q3VycmVudCBzcGVlZA=="))(),16,9,140,23,14,C.sub)
local speed=fit(label(strip,loadstring(base64decode("U3BlZWQ="))(),loadstring(base64decode("4oCU"))(),16,29,138,39,26,C.text,bold),14)
local ticks={}
for i=1,20 do
 ticks[i]=box(strip,loadstring(base64decode("VGljaw=="))(),155+(i-1)*9,28,6,24,C.track,2)
end
local shownTicks=-1
local function speedDisplay(kmh)
 local s=kmh and string.format(loadstring(base64decode("JS4xZiBrbS9o"))(),kmh) or loadstring(base64decode("Tm8gdmVoaWNsZQ=="))()
 if speed.Text~=s then speed.Text=s end
 local count=math.clamp(math.round((kmh or 0)/cfg.cap*20),0,20)
 if count~=shownTicks then
  for i,v in ticks do
   v.BackgroundColor3=i>count and C.track or color(loadstring(base64decode("QjU5NkZG"))()):Lerp(color(loadstring(base64decode("RkZDOEY4"))()),i/20)
  end
  shownTicks=count
 end
end
-- Unfold the coin stack and light the instruments as their page arrives.
local shineCard,shineSpeed=gleam(card,17),gleam(strip,14)
local function revealCoins()
 local i=0
 for _,token in card[loadstring(base64decode("UGVzbyBzdGFjaw=="))()]:GetChildren() do
  if token.Name==loadstring(base64decode("Q29pbg=="))() or token.Name==loadstring(base64decode("Q3Jvd24="))() then
   i+=1
   local base=token:GetAttribute(loadstring(base64decode("UmVzdFBvaW50"))())
   local angle=token:GetAttribute(loadstring(base64decode("UmVzdEFuZ2xl"))())
   local order=i
   Motion.play(token,.57,function(t)
    local f=spring(phase(t,(order-1)*.075,.76))
    token.Position=base+offset(7*(1-f),-(8+order*3)*(1-f))
    token.Rotation=angle+(1-f)*(12+order*2)
   end)
  elseif token.Name==loadstring(base64decode("U3Bhcms="))() then
   Motion.play(token,.56,function(t)
    token.Rotation=90*ease(t)
    token.UIScale.Scale=.38+.62*spring(t)+.33*pulse(t)
   end)
  end
 end
 shineCard()
end
function Motion.reveal(first)
 if not screen.Parent or ui.reducedMotion() then return end
 if a.tab==loadstring(base64decode("ZmFybQ=="))() then ui.revealFarm() return end
 local page=ui:page()
 for _,row in page:GetChildren() do
  if not row:IsA(loadstring(base64decode("R3VpT2JqZWN0"))()) then continue end
  local rest=row:GetAttribute(loadstring(base64decode("UmVzdFBvaW50"))())
  if not rest then rest=row.Position row:SetAttribute(loadstring(base64decode("UmVzdFBvaW50"))(),rest) end
  local FGJDu6j1=rest.Y.Offset
  local delay=math.clamp(math.floor((FGJDu6j1+10)/52)*.075,0,.38)
  Motion.play(row,.52,function(t)
   local f=phase(t,delay,.62)
   row.Position=rest+offset(0,(FGJDu6j1>50 and 16 or 9)*(1-spring(f)))
  end)
 end
 if first then
  revealCoins()
 elseif page==drive then
  shineSpeed()
  Motion.play(loadstring(base64decode("bWV0ZXI="))(),.55,function(t)
   for i,tick in ticks do
    local eUDfxjvD=spring(phase(t,(i-1)*.022,.57))
    tick.Size=offset(6,5+19*eUDfxjvD)
    tick.Position=offset(155+(i-1)*9,37.5-9.5*eUDfxjvD)
   end
  end)
 end
end
Motion.paid=shineCard
local function field(id,title,FGJDu6j1)
 local row=box(drive,id,20,FGJDu6j1,348,54)
 label(row,loadstring(base64decode("TmFtZQ=="))(),title,0,5,134,23,16,C.text,bold)
 local unit=id==loadstring(base64decode("Y2Fw"))() and loadstring(base64decode("a20vaA=="))() or loadstring(base64decode("a20vaCBwZXIgc2Vjb25k"))()
 local hint=label(row,loadstring(base64decode("VW5pdHM="))(),unit,0,28,133,20,14,C.sub)
 local editable=box(row,title..loadstring(base64decode("IHZhbHVl"))(),138,5,id==loadstring(base64decode("Y2Fw"))() and 210 or 101,44,C.input,9,loadstring(base64decode("VGV4dEJveA=="))())
 if ui.touch then
  editable.Focused:Connect(function()
   if viewport.ScrollingEnabled then
    viewport.CanvasPosition=Vector2.new(0,math.max(0,FGJDu6j1+56-viewport.Size.Y.Offset))
   end
  end)
 end
 editable.Font=bold editable.TextSize=16 editable.TextColor3=C.text
 editable.Text=tostring(cfg[id]) editable.ClearTextOnFocus=false
 editable.TextTruncate=Enum.TextTruncate.AtEnd
 local border=stroke(editable,C.edge)
 local instant
 local function sync()
  local fast=instant and cfg[id..loadstring(base64decode("SW5zdGFudA=="))()] or false
  editable.TextEditable=not fast editable.Selectable=not fast
  editable.TextColor3=fast and C.muted or C.text
  editable.Text=fast and loadstring(base64decode("4oCU"))() or tostring(cfg[id])
  border.Color=fast and C.line or C.edge
  hint.Text=unit hint.TextColor3=C.sub
  if instant then
   animate(instant,{BackgroundColor3=fast and C.active or C.card},.16)
   instant.Label.TextColor3=fast and C.accent or C.sub
   instant.Indicator.BackgroundColor3=fast and C.accent or C.track
   instant.Indicator.Mark.Visible=fast
  end
 end
 editable.Focused:Connect(function()
  if editable.TextEditable then
   border.Color=C.accent hint.Text=unit hint.TextColor3=C.sub
   editable.CursorPosition=#editable.Text+1 editable.SelectionStart=1
  end
 end)
 editable.FocusLost:Connect(function()
  if not editable.TextEditable then return end
  local n=tonumber(editable.Text)
  if n and n>0 and n<math.huge then
   cfg[id]=n
   sync()
  else
   editable.Text=tostring(cfg[id])
   border.Color=C.warn hint.Text=loadstring(base64decode("TXVzdCBiZSBhYm92ZSAw"))() hint.TextColor3=C.warn
  end
 end)
 if id~=loadstring(base64decode("Y2Fw"))() then
  instant=button(row,loadstring(base64decode("SW5zdGFudA=="))(),247,5,101,44)
  instant.BackgroundTransparency=0
  local flag=box(instant,loadstring(base64decode("SW5kaWNhdG9y"))(),10,15,14,14,C.track,4)
  flag.AnchorPoint=Vector2.new(.5,.5)
  flag.Position=UDim2.fromOffset(17,22)
  local flagScale=Instance.new(loadstring(base64decode("VUlTY2FsZQ=="))(),flag)
  local ping=halo(instant,17,22,16,C.accent)
  local check=box(flag,loadstring(base64decode("TWFyaw=="))(),0,0,14,14)
  line(check,2,7,5,2,C.dark,45) line(check,5,6,8,2,C.dark,-48)
  label(instant,loadstring(base64decode("TGFiZWw="))(),loadstring(base64decode("SW5zdGFudA=="))(),31,0,70,44,14,C.sub,bold)
  instant.Activated:Connect(function()
   local eUDfxjvD=id..loadstring(base64decode("SW5zdGFudA=="))()
   cfg[eUDfxjvD]=not cfg[eUDfxjvD] sync() ping()
   Motion.play(flag,.32,function(t)
    flagScale.Scale=.63+.37*spring(t)
    flag.Rotation=(cfg[eUDfxjvD] and -32 or 32)*(1-spring(t))
   end)
  end)
 end
 sync()
end
field(loadstring(base64decode("YWNj"))(),loadstring(base64decode("QWNjZWxlcmF0aW9u"))(),146)
field(loadstring(base64decode("YnJha2U="))(),loadstring(base64decode("QnJha2luZw=="))(),202)
field(loadstring(base64decode("Y2Fw"))(),loadstring(base64decode("U3BlZWQgY2Fw"))(),258)
-- A movable launcher survives minimizing. Its hit area stays usable even on short screens.
local ball=button(screen,loadstring(base64decode("T3BlbiBGTFVYIEhVQg=="))(),0,0,56,56,28)
ball.BackgroundTransparency=0
ball.ZIndex=8
ball.Visible=false
shade(ball,loadstring(base64decode("QTQ3MUYw"))(),loadstring(base64decode("MzMyMDU1"))(),58)
stroke(ball,color(loadstring(base64decode("RDdCNkZG"))()),.08).Thickness=1.5
local ring=stroke(box(ball,loadstring(base64decode("SW5zZXQ="))(),5,5,46,46,nil,23),color(loadstring(base64decode("RUNEOUZG"))()),.69)
local glyph=spark(ball,27,29,15,color(loadstring(base64decode("RkZGM0ZG"))()))
spark(ball,40,16,4,color(loadstring(base64decode("RTlCRkZG"))()))
local ballLight=gleam(ball,28)
local ballScale=Instance.new(loadstring(base64decode("VUlTY2FsZQ=="))(),ball)
local drag,start,origin,moved
local function placeBall(pos)
 local v=ui.view or screen.AbsoluteSize
 local size=56*ballScale.Scale
 local x=math.clamp(pos.X.Offset,6,math.max(6,v.X-size-6))
 local FGJDu6j1=math.clamp(pos.Y.Offset,6,math.max(6,v.Y-size-6))
 ball.Position=offset(x,FGJDu6j1)
 a.ballPosition=ball.Position
end
local function defaultPanel()
 local v=ui.view
 local w,h=W*ui.limit,ui.maxHeight*ui.limit
 if ui.touch then
  local portrait=v.Y>=v.X
  return offset(portrait and math.floor((v.X-w)/2) or math.max(10,math.min(math.floor(v.X*.08),v.X-w-10)),
    math.max(8,math.floor((v.Y-h)*(portrait and .32 or .5))))
 end
 return offset(math.clamp(v.X-w-18,6,36),math.clamp(v.Y-h-18,6,100))
end
local function sizePanel(view)
 if a.dead or view.X<=0 or view.Y<=0 then return end
 local prev=ui.view
 local changed=prev and view~=prev
 ui.view=view
 local short=math.min(view.X,view.Y)
 local ideal=ui.touch and math.clamp(short/390,.94,1.13) or .90
 -- Keep the route status in view on landscape phones without shrinking
 -- touch targets excessively. Shorter screens retain vertical scrolling.
 if ui.touch and view.X>view.Y then ideal=math.min(ideal,math.max(.86,(view.Y-16)/H)) end
 ui.limit=math.max(.25,math.min(ideal,(view.X-20)/W,(view.Y-16)/220))
 ui.layoutTabs()
 ui.maxHeight=math.min(H,math.floor((view.Y-16)/ui.limit))
 ballScale.Scale=ui.touch and math.clamp(short/390,.91,1.13) or .93
 if changed then
  drag=nil
  glyph.Rotation=0 glyph.UIScale.Scale=1 ring.Transparency=.68
  ball.BackgroundTransparency=0
  Motion.jobs.window=nil Motion.jobs.contentHeight=nil
  local point=a.ballPosition
  if point then placeBall(offset(point.X.Offset*view.X/prev.X,point.Y.Offset*view.Y/prev.Y)) end
  local cur=a.panelHome or panel.Position
  local x=cur.X.Offset*view.X/prev.X
  local FGJDu6j1=cur.Y.Offset*view.Y/prev.Y
  a.panelHome=offset(math.clamp(x,8,math.max(8,view.X-W*ui.limit-8)),
   math.clamp(FGJDu6j1,8,math.max(8,view.Y-ui.maxHeight*ui.limit-8)))
  if ui.touch and (prev.X>prev.Y)~=(view.X>view.Y) then a.panelHome=defaultPanel() end
  panel.Position=a.panelHome
 end
 scale.Scale=ui.limit
 panel.Size=offset(W,pageHeight())
 ui.pageBounds()
 panel.Visible=expanded panel.Interactable=expanded
 panel.GroupTransparency=0
 ball.Visible=not expanded ball.Interactable=not expanded
 if a.ballPosition then placeBall(a.ballPosition) end
end
local function expand(show,immediate)
 if a.dead then return end
 if not immediate and show==expanded then return end
 if not show and expanded and not immediate then a.panelHome=panel.Position end
 if not show then ui.endSpeed() end
 expanded=show a.minimized=not show
 Motion.jobs.contentHeight=nil Motion.jobs.arrival=nil
 local home=a.panelHome or defaultPanel()
 if not a.ballPosition then
  local v=ui.view
  placeBall(offset(home.X.Offset+W*ui.limit/2<v.X/2 and 12 or v.X-12-56*ballScale.Scale,
   math.clamp(home.Y.Offset+28,math.min(74,v.Y*.22),v.Y*.72)))
 end
 local source=ball.Position+offset(28*ballScale.Scale,28*ballScale.Scale)
 local height=pageHeight()
 local pivot=offset(W*ui.limit/2,height*ui.limit/2)
 local target=home+pivot
 ui.pageBounds()
 panel.Size=offset(W,height)
 panel.Visible=true panel.Interactable=false
 ball.Visible=true ball.Interactable=false
 body.Visible=true
 local duration=immediate and 0 or (show and .4 or .28)
 Motion.play(loadstring(base64decode("d2luZG93"))(),duration,function(t)
  local eUDfxjvD=show and out(t) or (1-ease(t))
  local settle=show and .028*pulse(t)*math.sin(t*math.pi*2) or 0
  local factor=.14+.86*eUDfxjvD+settle
  local center=source:Lerp(target,eUDfxjvD)
  panel.Position=center-offset(pivot.X.Offset*factor,pivot.Y.Offset*factor)
  scale.Scale=ui.limit*factor
  panel.GroupTransparency=1-ease(phase(eUDfxjvD,.05,.72))
  ball.BackgroundTransparency=.08*eUDfxjvD
  ball.Visible=eUDfxjvD<.85
  glyph.Rotation=90*eUDfxjvD
  glyph.UIScale.Scale=1+.26*pulse(eUDfxjvD)
  ring.Transparency=.68-.48*pulse(eUDfxjvD)
 end,function()
  if show~=expanded then return end
  panel.Visible=show panel.Interactable=show panel.GroupTransparency=0
  body.Visible=show
  panel.Position=home scale.Scale=ui.limit
  ball.Visible=not show ball.Interactable=not show
  if not show and not immediate then ballLight() end
  if show and pageHeight()~=height then fitPage() end
  if ui.checkHandle then ui.checkHandle() end
 end)
 if show and not immediate then Motion.reveal(a.tab==loadstring(base64decode("ZmFyZQ=="))()) end
end
function ui.startDrag(obj,i)
 if drag or a.dead or Motion.jobs.window then return end
 if i.UserInputType~=Enum.UserInputType.MouseButton1 and i.UserInputType~=Enum.UserInputType.Touch then return end
 drag={input=i,obj=obj} start=i.Position origin=obj.Position moved=false
end
head.InputBegan:Connect(function(i) ui.startDrag(panel,i) end)
ball.InputBegan:Connect(function(i) ui.startDrag(ball,i) end)
function ui.endDrag(i)
 if drag and (i==drag.input or (drag.input.UserInputType==Enum.UserInputType.MouseButton1 and i.UserInputType==Enum.UserInputType.MouseButton1)) then
  drag=nil
 end
end
listen(input.InputEnded,ui.endDrag)
listen(input.WindowFocusReleased,function() drag=nil end)
function ui.moveDrag(i)
 if not drag then return end
 if i~=drag.input and not (drag.input.UserInputType==Enum.UserInputType.MouseButton1 and i.UserInputType==Enum.UserInputType.MouseMovement) then return end
 local d=i.Position-start
 if not moved and d.Magnitude<(ui.touch and 9 or 4) then return end
 moved=true
 local pos=origin+offset(d.X,d.Y)
 if drag.obj==ball then
  placeBall(pos)
 else
  panel.Position=pos a.panelHome=pos
 end
end
listen(input.InputChanged,ui.moveDrag)
mini.Activated:Connect(function()
 if not Motion.jobs.window then drag=nil moved=false expand(false) end
end)
ball.Activated:Connect(function(i)
 if not moved or (i and i.UserInputType==Enum.UserInputType.Gamepad1) then
  drag=nil
  expand(true)
 end
end)
local recover=button(screen,loadstring(base64decode("UmVzdG9yZSBGTFVYIEhVQg=="))(),12,72,150,44,17)
recover.BackgroundColor3=C.panel recover.BackgroundTransparency=0
label(recover,loadstring(base64decode("TGFiZWw="))(),loadstring(base64decode("UmVzdG9yZSBGTFVYIEhVQg=="))(),0,0,150,44,14,C.accent,bold,mid)
recover.Visible=false
function ui.checkHandle()
 local view=ui.view or screen.AbsoluteSize
 local pos=Vector2.new(panel.Position.X.Offset,panel.Position.Y.Offset)
 local size=Vector2.new(head.Size.X.Offset,head.Size.Y.Offset)*scale.Scale
 local horizontal=math.min(pos.X+size.X,view.X)-math.max(0,pos.X)
 local vertical=math.min(pos.Y+size.Y,view.Y)-math.max(0,pos.Y)
 recover.Visible=not a.dead and expanded and not Motion.jobs.window and (horizontal<22 or vertical<16)
end
recover.Activated:Connect(function() drag=nil a.panelHome=defaultPanel() expand(true,true) end)
listen(panel:GetPropertyChangedSignal(loadstring(base64decode("UG9zaXRpb24="))()),ui.checkHandle)
listen(scale:GetPropertyChangedSignal(loadstring(base64decode("U2NhbGU="))()),ui.checkHandle)
local previous,lastSeat,refresh=nil,nil,0
local lastStatus,lastOn
local function updatePanel()
 ui:refresh()
 if a.tab==loadstring(base64decode("ZmFybQ=="))() then ui.refreshFarm() end
 if lastOn~=faresOn(a) or lastStatus~=a.status then
  showFare()
  lastOn=faresOn(a) lastStatus=a.status
 end
end
updatePanel()
if old then old.stop() end
env.AutoSukli=a
screen.Parent=gui
local function refreshViewport()
 sizePanel(screen.AbsoluteSize)
 ui.checkHandle()
end
local initial=screen.AbsoluteSize
if initial.X<=0 or initial.Y<=0 then initial=workspace.CurrentCamera.ViewportSize end
sizePanel(initial)
a.panelHome=position or defaultPanel()
if old and old.ballPosition then placeBall(old.ballPosition) end
expand(not minimized,true)
ui.checkHandle()
listen(screen:GetPropertyChangedSignal(loadstring(base64decode("QWJzb2x1dGVTaXpl"))()),refreshViewport)
if not ui.reducedMotion() and not minimized then
 panel.GroupTransparency=1
 Motion.play(loadstring(base64decode("YXJyaXZhbA=="))(),.4,function(t) panel.GroupTransparency=1-out(t) end)
 Motion.reveal(a.tab==loadstring(base64decode("ZmFyZQ=="))())
end
local function tickDrive(dt)
 local draw=os.clock()>=refresh
 if draw then
  refresh=os.clock()+.1
  updatePanel()
 end
 if not cfg.enabled and not (draw and body.Visible and drive.Visible) then previous=nil return end
 local c=gui:FindFirstChild(loadstring(base64decode("QS1DaGFzc2lzIEludGVyZmFjZQ=="))())
 local car=c and c:FindFirstChild(loadstring(base64decode("Q2Fy"))()) and c.Car.Value
 local seat=car and car:FindFirstChild(loadstring(base64decode("RHJpdmVTZWF0"))())
 local values=c and c:FindFirstChild(loadstring(base64decode("VmFsdWVz"))())
 local seated=seat and seat.Occupant and seat.Occupant.Parent==game.Players.LocalPlayer.Character and values
 local vel=seated and seat.AssemblyLinearVelocity
 local flat=Vector3.new(1,0,1)
 local forward=seated and seat.CFrame.LookVector*flat
 local eUDfxjvD=1.008
 if draw and body.Visible and drive.Visible then
  speedDisplay(seated and (vel*flat).Magnitude*eUDfxjvD or nil)
 end
 if a.autoDrive or a.landing or (old and old.landing) or not cfg.enabled or not seated or forward.Magnitude<.5 or values.Gear.Value<1 or values.PBrake.Value or not c.IsOn.Value then previous=nil return end
 forward=forward.Unit
 local v=vel:Dot(forward)*eUDfxjvD
 if v< -1 then previous=nil return end
 local base=previous or math.max(v,0)
 if seat~=lastSeat or math.abs(v-base)>5 then base=math.max(v,0) end
 lastSeat=seat
 local target=v
 dt=math.min(dt,.1)
 if values.Brake.Value>.05 then
  target=cfg.brakeInstant and 0 or math.max(0,base-cfg.brake*dt)
 elseif values.Throttle.Value>.1 and not values.Clutch.Value then
  target=cfg.accInstant and cfg.cap or base+cfg.acc*dt
 else previous=nil end
 target=math.min(target,cfg.cap)
 if target~=v then seat.AssemblyLinearVelocity=vel+forward*((target-v)/eUDfxjvD) end
 previous=target
end
listen(run.Heartbeat,function(dt)
 local ok,e=pcall(tickDrive,dt)
 if not ok then cfg.enabled=false speed.Text=loadstring(base64decode("UGF1c2Vk"))() gearNote.Text=loadstring(base64decode("Q2hlY2sgdmVoaWNsZQ=="))() a.driveError=tostring(e) end
end)
local function disconnect()
 if a.dead then return end
 save(a)
 if Auto.enable then Auto.enable(false) end
 a.dead=true a.on=false
 for _,link in links do link:Disconnect() end
 table.clear(links)
 ui.unbindStats()
 if ui.restoreScene then ui.restoreScene() end
 Motion.clear()
end
listen(screen.Destroying,function() if not a.dead then disconnect() end end)
function a.stop()
 disconnect()
 screen:Destroy()
end
close.Activated:Connect(function()
 if a.dead then return end
 -- The worker stops at the click. Only the last visual frames remain.
 disconnect()
 recover.Visible=false
 panel.Interactable=false
 local origin=panel.Position
 local rest=scale.Scale
 local base=origin+offset(32*rest,29*rest)
 local start=panel.GroupTransparency
 local burst=box(screen,loadstring(base64decode("Q29tZXQ="))(),base.X.Offset,base.Y.Offset,1,1)
 local flash=spark(burst,0,0,15,color(loadstring(base64decode("RjZEQ0ZG"))()))
 local rays={}
 for i=1,8 do
  local ray=box(burst,loadstring(base64decode("VGFpbA=="))(),0,0,12,3,i%2==1 and C.accent or color(loadstring(base64decode("RkZDQUY5"))()),3)
  ray.AnchorPoint=Vector2.new(.5,.5)
  rays[i]=ray
 end
 Motion.play(loadstring(base64decode("ZXhpdA=="))(),.34,function(t)
  local take=phase(t,0,.72)
  local shrink=1-.92*take*take*take+.028*pulse(take)
  scale.Scale=rest*shrink
  panel.Position=origin+offset(32*rest*(1-shrink),29*rest*(1-shrink))
  panel.GroupTransparency=start+(1-start)*ease(phase(t,.22,.49))
  local endPhase=phase(t,.31,.69)
  flash.Rotation=135*ease(t)
  flash.UIScale.Scale=math.max(.01,1.4*pulse(endPhase))
  for i,ray in rays do
   local angle=i*45+28*endPhase
   local rad=math.rad(angle)
   local r=5+(i%2==1 and 30 or 22)*out(endPhase)
   ray.Position=offset(math.cos(rad)*r,math.sin(rad)*r)
   ray.Size=offset(2+9*pulse(endPhase),2)
   ray.Rotation=angle
   ray.BackgroundTransparency=1-pulse(endPhase)
  end
 end,function() screen:Destroy() end)
end)
-- A yielding exchange cannot stall the fare queue or the driving controls.
local up=Vector3.new(0,1,0)
local player=game.Players.LocalPlayer
local function balances()
 local screenGui=gui:FindFirstChild(loadstring(base64decode("U2NyZWVu"))())
 local labels=screenGui and screenGui:FindFirstChild(loadstring(base64decode("TGFiZWxz"))())
 local top=labels and labels:FindFirstChild(loadstring(base64decode("VG9wTGFiZWxz"))())
 local function read(name)
  local item=top and top:FindFirstChild(name)
  local value=item and item:FindFirstChild(loadstring(base64decode("VGV4dExhYmVs"))())
  return value and balance(value.Text)
 end
 return read(loadstring(base64decode("QmFyeWE="))()),read(loadstring(base64decode("Q2FzaA=="))())
end
local function available(book,t)
 local screenGui=gui:FindFirstChild(loadstring(base64decode("U2NyZWVu"))())
 local frames=screenGui and screenGui:FindFirstChild(loadstring(base64decode("RnJhbWVz"))())
 local menu=frames and frames:FindFirstChild(loadstring(base64decode("UGFiYXJ5YQ=="))())
 local form=menu and menu:FindFirstChild(loadstring(base64decode("RnJhbWU="))())
 local cap=workspace:FindFirstChild(loadstring(base64decode("UGFiYXJ5YUxpbWl0"))())
 local limit=form and form:FindFirstChild(loadstring(base64decode("TGltaXQ="))())
 local confirm=form and form:FindFirstChild(loadstring(base64decode("Q29uZmlybQ=="))())
 readQuota(book,limit and limit.Text,cap and cap.Value)
 refill.timer(book,t,retrySeconds(confirm and confirm.Text) or retrySeconds(limit and limit.Text))
end
local function pollCoins(t)
 local book=a.refills
 if a.dead or not a.pabarya then return loadstring(base64decode("T2Zm"))() end
 local coins,cash=balances()
 available(book,t)
 if book.inFlight then return loadstring(base64decode("UmVxdWVzdGluZyBleGNoYW5nZeKApg=="))() end
 -- Carry forward any active reservations from the former counter workflow.
 if book.times and not book.migrated then
  for _,stamp in book.times do
   local entry=book.entries and book.entries[stamp]
   book.untilTime=math.max(book.untilTime or 0,(entry and entry.expires) or stamp+book.window)
  end
  book.migrated=true
 end
 local nextAt=math.max(book.untilTime or 0,book.menuUntil or 0,book.estimatedUntil or 0,book.retryAt or 0)
 if t<nextAt then return (book.notice or loadstring(base64decode("Q29vbGRvd24="))())..loadstring(base64decode("IA=="))()..waitText(nextAt-t) end
 if not coins then return loadstring(base64decode("UmVhZGluZyBjb2luIGJhbGFuY2XigKY="))() end
 if coins>lowCoins then return loadstring(base64decode("UmVhZHk="))() end
 local amount=book.amount
 if not amount then return book.cap==0 and loadstring(base64decode("TGltaXQgcmVhY2hlZA=="))() or loadstring(base64decode("V2FpdGluZyBmb3IgbGltaXTigKY="))() end
 if not cash then return loadstring(base64decode("UmVhZGluZyBjYXNoIGJhbGFuY2XigKY="))() end
 if cash<amount then return loadstring(base64decode("TmVlZCDigrE="))()..amount..loadstring(base64decode("IGNhc2g="))() end
 local remotes=game:GetService(loadstring(base64decode("UmVwbGljYXRlZFN0b3JhZ2U="))()):FindFirstChild(loadstring(base64decode("UmVtb3Rlcw=="))())
 local event=remotes and remotes:FindFirstChild(loadstring(base64decode("UGFiYXJ5YQ=="))())
 if not event then return loadstring(base64decode("V2FpdGluZyBmb3IgUGFiYXJ5YeKApg=="))() end
 book.inFlight=t book.requestWindow=book.window book.notice=nil
 task.spawn(function()
  if a.dead or not a.pabarya then book.inFlight=nil return end
  local ok,reply,extra=pcall(function()
   return event:InvokeServer({Amount=amount})
  end)
  refillReply(book,os.clock(),t,ok,reply,extra)
 end)
 return loadstring(base64decode("UmVxdWVzdGluZyBleGNoYW5nZeKApg=="))()
end

local checkAfter=0
listen(run.Heartbeat,function()
 local now=os.clock()
 if a.dead or now<checkAfter then return end
 checkAfter=now+.25
 local ok,description=pcall(pollCoins,now)
 if not ok then
  a.refillError=tostring(description)
  description=loadstring(base64decode("V2FpdGluZyBmb3IgY29pbiBjb250cm9sc+KApg=="))()
 else
  a.refillError=nil
 end
 a.refillStatus=description
 local nextText=refill.description(a.refills,description)
 if refillInfo.Text~=nextText then refillInfo.Text=nextText end
end)
local step=newQueue(a,function(button)
 if faresOn(a) and not a.dead and ready(button) then firesignal(button.MouseButton1Click) end
end)
-- One scheduler, independent of the driving tab. Recover if the payment GUI is replaced.
local nextCheck=0
local list
function Auto.pendingBayad()
 local ok,n=pcall(function()
  return Auto.countBayad(gui.Screen.Frames.ChatBox.Frame.ScrollingFrame.Frame,balances())
 end)
 a.remainingBayad=ok and n or nil
 return ok and n or math.huge
end
local function poll(t)
 if not list or not list:IsDescendantOf(gui) then
  list=gui.Screen.Frames.ChatBox.Frame.ScrollingFrame.Frame
 end
 return step(list,t,balances())
end
listen(run.Heartbeat,function()
 local t=os.clock()
 if a.dead or not faresOn(a) or t<nextCheck then return end
 nextCheck=t+2
 local ok,delay=pcall(poll,t)
 if ok then
  nextCheck=t+delay
 else
  list=nil
  a.lastError=tostring(delay)
  a.status=loadstring(base64decode("V2FpdGluZyBmb3IgY29udHJvbHPigKY="))()
  nextCheck=t+.35
 end
end)
-- Client-only scenery removal. Keep originals outside Workspace for cleanup.
do
 local removed,queued={},{}
 local stash,added,heartbeat
 local function protected(name)
  local key=name:lower():gsub(loadstring(base64decode("WyVzXyUtXQ=="))(),loadstring(base64decode(""))())
  if key:match(loadstring(base64decode("XmhpZ2h3YXlidWlsZGluZyVkKyQ="))()) or key==loadstring(base64decode("d2FyZWhvdXNlYmVoaW5kZ2Fzc3RhdGlvbg=="))() or key==loadstring(base64decode("Y29ybmVyZWF0ZXJ5aGlnaHdheQ=="))() then return false end
  for _,word in {loadstring(base64decode("dGVybWluYWw="))(),loadstring(base64decode("ZHJvcG9mZg=="))(),loadstring(base64decode("ZHJvcG9pbnQ="))(),loadstring(base64decode("ZHJvcHBvaW50"))(),loadstring(base64decode("cm9hZA=="))(),loadstring(base64decode("YnJpZGdl"))(),loadstring(base64decode("cXVldWU="))(),loadstring(base64decode("aGlnaHdheQ=="))(),loadstring(base64decode("cGF2ZW1lbnQ="))(),loadstring(base64decode("YnVzc3RvcA=="))(),loadstring(base64decode("cGFzc2VuZ2Vyc3Bhd24="))(),loadstring(base64decode("c3RhdGlvbg=="))(),loadstring(base64decode("amVlcG5leXN0b3A="))(),loadstring(base64decode("bG9hZGluZ2JheQ=="))(),loadstring(base64decode("c2lkZXdhbGs="))()} do
   if key:find(word,1,true) then return true end
  end
  return false
 end
 local function category(v)
  local parent=v.Parent
  if not parent then return end
  if parent.Name==loadstring(base64decode("QWlWZWhpY2xlcw=="))() and parent.Parent==workspace then return loadstring(base64decode("dHJhZmZpYw=="))() end
  if parent:IsA(loadstring(base64decode("Rm9sZGVy"))()) and parent.Parent and parent.Parent.Name==loadstring(base64decode("QWlWZWhpY2xlcw=="))() and parent.Parent.Parent==workspace then return loadstring(base64decode("dHJhZmZpYw=="))() end
  local town=parent.Parent
  local structures=town and town.Parent
  local map=structures and structures.Parent
  if structures and structures.Name==loadstring(base64decode("U3RydWN0dXJlcw=="))() and map and map.Name==loadstring(base64decode("TWFw"))() and map.Parent==workspace then
   if not protected(parent.Name) and not protected(town.Name) then return loadstring(base64decode("YnVpbGRpbmc="))() end
  end
 end
 local function keep(v)
  if protected(v.Name) or (v:IsA(loadstring(base64decode("TW9kZWw="))()) and game.Players:GetPlayerFromCharacter(v)) then return true end
  for _,part in v:GetDescendants() do
   if protected(part.Name) then return true end
   if part:IsA(loadstring(base64decode("U2VhdA=="))()) or part:IsA(loadstring(base64decode("VmVoaWNsZVNlYXQ="))()) then
    local occupant=part.Occupant
    if occupant and game.Players:GetPlayerFromCharacter(occupant.Parent) then return true end
   end
  end
  return false
 end
 local function enqueue(v)
  if a.dead or not a.autoDrive or not stash or not (v:IsA(loadstring(base64decode("TW9kZWw="))()) or v:IsA(loadstring(base64decode("QmFzZVBhcnQ="))())) or not category(v) then return end
  queued[v]=true
 end
 local function scan()
  local map=workspace:FindFirstChild(loadstring(base64decode("TWFw"))())
  local structures=map and map:FindFirstChild(loadstring(base64decode("U3RydWN0dXJlcw=="))())
  if structures then
   for _,town in structures:GetChildren() do
    for _,group in town:GetChildren() do
     for _,model in group:GetChildren() do enqueue(model) end
    end
   end
  end
  local traffic=workspace:FindFirstChild(loadstring(base64decode("QWlWZWhpY2xlcw=="))())
  if traffic then
   for _,vehicle in traffic:GetChildren() do
    enqueue(vehicle)
    if vehicle:IsA(loadstring(base64decode("Rm9sZGVy"))()) then for _,item in vehicle:GetChildren() do enqueue(item) end end
   end
  end
 end
 function ui.restoreScene()
  if not stash then return end
  added:Disconnect()
  heartbeat:Disconnect()
  added,heartbeat=nil,nil
  table.clear(queued)
  for model,parent in removed do
   if model.Parent==stash and parent:IsDescendantOf(workspace) then
    pcall(function() model.Parent=parent end)
   end
  end
  table.clear(removed)
  stash:Destroy()
  stash=nil
 end
 local function processScene()
  if a.dead or not a.autoDrive or not stash or not next(queued) then return end
  local untilTime=os.clock()+.002
  for v in queued do
   queued[v]=nil
   local kind=category(v)
   if kind and not keep(v) then
    local parent=v.Parent
    if pcall(function() v.Parent=stash end) then removed[v]=parent end
   end
   if os.clock()>=untilTime then break end
  end
 end
 function ui.hideScene()
  if a.dead or not a.autoDrive or stash then return end
  stash=Instance.new(loadstring(base64decode("Rm9sZGVy"))())
  stash.Name=loadstring(base64decode("T3JiaXRTY2VuZXJ5"))()
  added=workspace.DescendantAdded:Connect(enqueue)
  heartbeat=run.Heartbeat:Connect(processScene)
  scan()
 end
end
-- Auto Drive reads only the local driver's route, seats, terminal prompts and passenger notices.
do
local function flat(p) return Vector3.new(p.X,0,p.Z) end
local function distance(p,q) return flat(p-q).Magnitude end
local function child(obj,...)
 for i=1,select(loadstring(base64decode("Iw=="))(),...) do
  if not obj then return nil end
  obj=obj:FindFirstChild((select(i,...)))
 end
 return obj
end
local function shown(v)
 if not v or not v:IsDescendantOf(gui) then return false end
 while v and v~=gui do
  if v:IsA(loadstring(base64decode("R3VpT2JqZWN0"))()) and not v.Visible or v:IsA(loadstring(base64decode("TGF5ZXJDb2xsZWN0b3I="))()) and not v.Enabled then return false end
  v=v.Parent
 end
 return true
end
local function truth(v) return v==true or v==1 or v==loadstring(base64decode("dHJ1ZQ=="))() end
local function ownerCar()
 return child(workspace,loadstring(base64decode("SmVlcG5pZXM="))(),player.Name)
end
local function mySeat(f)
 local h=player.Character and player.Character:FindFirstChildOfClass(loadstring(base64decode("SHVtYW5vaWQ="))())
 return f and f.car==ownerCar() and h and h.Health>0 and f.seat.Parent==f.car and h.SeatPart==f.seat and f.seat.Occupant==h
end
-- Nearby obstacles only. Exclusions belong to our rig, never to map objects.
do
 local params=OverlapParams.new()
 params.RespectCanCollide=true
 local barriers={RoadSigns=true,RoadBarriers=true,BridgeBarriers=true,RoadEndBarriers=true}
 local function obstacle(p,airborne)
  if not p.CanCollide or p:IsA(loadstring(base64decode("VGVycmFpbg=="))()) then return false end
  local root=p
  while root.Parent and root.Parent~=workspace do root=root.Parent end
  if root.Parent~=workspace then return false end
  if root.Name==loadstring(base64decode("UGFzc2VuZ2Vycw=="))() or root.Name==loadstring(base64decode("QXJraWxhUGFzc2VuZ2Vycw=="))() or root.Name==loadstring(base64decode("UGVkZXN0cmlhbnM="))() then
   local model=p
   while model.Parent~=root do model=model.Parent end
   if model:IsA(loadstring(base64decode("TW9kZWw="))()) and game.Players:GetPlayerFromCharacter(model) then return false end
   local h=model:FindFirstChildOfClass(loadstring(base64decode("SHVtYW5vaWQ="))())
   return not h or not (h.Sit or h.SeatPart)
  end
  if root.Name==loadstring(base64decode("QWlWZWhpY2xlcw=="))() then return true end
  if root.Name~=loadstring(base64decode("TWFw"))() then return false end
  local folder=p
  while folder.Parent~=root do folder=folder.Parent end
  -- Roofs and wide solid building shells overlap the direct transfer.
  -- Only the seated driver's rig gets pair exclusions while in flight.
  if airborne and folder.Name==loadstring(base64decode("U3RydWN0dXJlcw=="))() then return true end
  if folder.Name==loadstring(base64decode("Um9hZHM="))() then
   local group=p
   while group.Parent~=folder do group=group.Parent end
   return barriers[group.Name]==true
  end
  if folder.Name==loadstring(base64decode("RGVzaWducw=="))() and child(folder,loadstring(base64decode("U2FoaWdz"))()) and p:IsDescendantOf(folder.Sahigs) then return false end
  if folder.Name~=loadstring(base64decode("U3RydWN0dXJlcw=="))() and folder.Name~=loadstring(base64decode("RGVzaWducw=="))() and folder.Name~=loadstring(base64decode("TWlzYw=="))() and folder.Name~=loadstring(base64decode("VHJlZXM="))() then return false end
  -- Leave potential supporting floors and ramps alone.
  local s=p.Size
  return folder.Name==loadstring(base64decode("VHJlZXM="))() or s.Y>math.min(s.X,s.Z) and math.abs(p.CFrame.UpVector.Y)>.55
 end
 function Auto.clearPairs(record)
  if not record.pairs then return end
  for _,group in record.pairs do for _,joint in group do joint:Destroy() end end
  record.pairs=nil a.ignoredPairs=0
 end
 -- The nose may be facing away from the actual path during a turn.
 function Auto.sweep(seat,dt)
  local v=flat(seat.AssemblyLinearVelocity)
  local lead=v*math.clamp((dt or 0)*2+.04,.09,.32)
  local center=seat.Position+lead*.5
  local facing=v.Magnitude>1 and v.Unit or flat(seat.CFrame.LookVector)
  if facing.Magnitude<.1 then facing=Vector3.zAxis end
  return CFrame.lookAt(center,center+facing),Vector3.new(34,28,42+lead.Magnitude)
 end
 function Auto.environment(record,dt)
  local car=record.car
  local seat=car:FindFirstChild(loadstring(base64decode("RHJpdmVTZWF0"))())
  if not seat or not mySeat({car=car,seat=seat}) then return Auto.clearPairs(record) end
  local driver=player.Character
  local sources={}
  for _,part in driver:GetDescendants() do
   if part:IsA(loadstring(base64decode("QmFzZVBhcnQ="))()) and part.CanCollide then sources[part]=true end
  end
  if not record.airborne then
   local wheels=car:FindFirstChild(loadstring(base64decode("V2hlZWxz"))())
   if wheels then
    for _,p in wheels:GetDescendants() do
     if p:IsA(loadstring(base64decode("QmFzZVBhcnQ="))()) and p.CanCollide then sources[p]=true end
    end
   end
  end
  local pairs=record.pairs or {}
  record.pairs=pairs
  local near={}
  local region,size=Auto.sweep(seat,dt)
  if record.filterDriver~=driver then
   record.filterDriver=driver
   params.FilterDescendantsInstances={car,driver}
  end
  local groups={}
  for source in sources do
   local group=source.CollisionGroup
   if groups[group] then continue end
   groups[group]=true
   params.CollisionGroup=group
   for _,p in workspace:GetPartBoundsInBox(region,size,params) do
    if not near[p] and obstacle(p,record.airborne) then near[p]=true end
   end
  end
  for source,group in pairs do
   for p,joint in group do
    if not sources[source] or not near[p] or joint.Parent~=seat or not joint.Enabled or joint.Part0~=source or joint.Part1~=p then joint:Destroy() group[p]=nil end
   end
   if not sources[source] then pairs[source]=nil end
  end
  local n=0
  for source in sources do
   local group=pairs[source] or {}
   pairs[source]=group
   for p in near do
    if not group[p] then
     local joint=Instance.new(loadstring(base64decode("Tm9Db2xsaXNpb25Db25zdHJhaW50"))())
     joint.Name=loadstring(base64decode("T3JiaXRQYXNz"))() joint.Part0=source joint.Part1=p joint.Parent=seat
     group[p]=joint
    end
    n+=1
   end
  end
  a.ignoredPairs=n
 end
end
-- Only this driver's jeep. Body contact stays off for Auto Drive. Original
-- wheel contact supports the jeep until lift and comes back before touchdown.
function Auto.collision(car,airborne)
 if not a.autoDrive or a.dead or car and car~=ownerCar() then car=nil end
 local record=Auto.contacts
 if record and record.car~=car then
  Auto.contacts=nil
  if record.pairs then Auto.clearPairs(record) end
  for _,link in record.links do link:Disconnect() end
  for part,on in record.original do
   if part.CanCollide~=on then part.CanCollide=on end
  end
  record=nil
 end
 if not car then return end
 if not record then
  record={car=car,links={},original={},airborne=false}
  Auto.contacts=record
  local function apply(part,on,wheels)
   local target=on and wheels and part:IsDescendantOf(wheels) or false
   if part.CanCollide~=target then part.CanCollide=target end
  end
  local function track(part)
   if Auto.contacts~=record or not part:IsA(loadstring(base64decode("QmFzZVBhcnQ="))()) or not part:IsDescendantOf(car) then return end
   if record.original[part]~=nil then return end
   record.original[part]=part.CanCollide
   -- Correct a chassis reset as soon as Roblox delivers the property event.
   -- The equality guard in apply keeps our own writes from looping.
   record.links[part]=part:GetPropertyChangedSignal(loadstring(base64decode("Q2FuQ29sbGlkZQ=="))()):Connect(function()
    if Auto.contacts~=record or not a.autoDrive or a.dead or record.original[part]==nil then return end
    if not part:IsDescendantOf(car) or ownerCar()~=car then return end
    apply(part,record.original[part],not record.airborne and car:FindFirstChild(loadstring(base64decode("V2hlZWxz"))()))
   end)
   apply(part,record.original[part],not record.airborne and car:FindFirstChild(loadstring(base64decode("V2hlZWxz"))()))
  end
  local function enforce()
   if Auto.contacts~=record then return end
   if not a.autoDrive or a.dead or ownerCar()~=car then
    Auto.collision(nil)
    return
   end
   local wheels=not record.airborne and car:FindFirstChild(loadstring(base64decode("V2hlZWxz"))())
   for part,on in record.original do apply(part,on,wheels) end
  end
  record.enforce=enforce
  table.insert(record.links,car.DescendantAdded:Connect(track))
  table.insert(record.links,car.DescendantRemoving:Connect(function(part)
   local on=record.original[part]
   if Auto.contacts~=record or on==nil then return end
   record.links[part]:Disconnect()
   record.links[part]=nil
   record.original[part]=nil
   if part.CanCollide~=on then part.CanCollide=on end
  end))
  -- Chassis scripts can re-enable contacts between route updates. Check the
  -- cached parts before physics, without traversing the whole model each frame.
  table.insert(record.links,run.PreSimulation:Connect(function(dt)
   enforce()
   if Auto.contacts==record and Auto.environment then
    local ok,err=pcall(Auto.environment,record,dt)
    if not ok then Auto.clearPairs(record) a.contactError=tostring(err) end
   end
  end))
  if airborne~=nil then record.airborne=airborne end
  for _,part in car:GetDescendants() do track(part) end
  return
 end
 if airborne~=nil then record.airborne=airborne end
 record.enforce()
end
function Auto.message(title,detail,tone)
 Auto.status=title
 Auto.detail=detail or loadstring(base64decode(""))()
 Auto.tone=tone or loadstring(base64decode("Z28="))()
 a.autoStatus=title
end
function Auto.routeOf(car)
 if not car then return end
 local pv=car:FindFirstChild(loadstring(base64decode("UGFzc2VuZ2VyVmFsdWVz"))())
 local seat=car:FindFirstChild(loadstring(base64decode("RHJpdmVTZWF0"))())
 if not pv or not seat then return end
 local route,first,second=pv:GetAttribute(loadstring(base64decode("Um91dGU="))()),pv:GetAttribute(loadstring(base64decode("UG9pbnRB"))()),pv:GetAttribute(loadstring(base64decode("UG9pbnRC"))())
 if type(route)~=loadstring(base64decode("c3RyaW5n"))() or route==loadstring(base64decode(""))() or type(first)~=loadstring(base64decode("c3RyaW5n"))() or type(second)~=loadstring(base64decode("c3RyaW5n"))() or first==second then return end
 local misc=child(workspace,loadstring(base64decode("TWFw"))(),loadstring(base64decode("TWlzYw=="))())
 local queues=child(misc,loadstring(base64decode("UXVldWVCb3VuZEJveGVz"))(),route)
 local ends=child(misc,loadstring(base64decode("UGFzc2VuZ2VyU3Bhd25Qb2ludHM="))(),route)
 local loads=child(misc,loadstring(base64decode("VGVybWluYWxQYXJ0cw=="))(),route)
 local A,B=child(queues,first),child(queues,second)
 local dropA,dropB=child(ends,first..loadstring(base64decode("VGVybWluYWxEcm9wUG9pbnQ="))()),child(ends,second..loadstring(base64decode("VGVybWluYWxEcm9wUG9pbnQ="))())
 if not (A and B and dropA and dropB) then return end
 return {car=car,seat=seat,pv=pv,key=route,first=first,second=second,
  box={[first]=A,[second]=B},drop={[first]=dropA,[second]=dropB},
  load={[first]=child(loads,loadstring(base64decode("VG8="))()..second..loadstring(base64decode("VGVybWluYWxMb2FkUG9pbnQ="))()) or A,
        [second]=child(loads,loadstring(base64decode("VG8="))()..first..loadstring(base64decode("VGVybWluYWxMb2FkUG9pbnQ="))()) or B}}
end
local function other(r,p) return p==r.first and r.second or r.first end
local function inBox(area,p)
 local localPos=area.CFrame:PointToObjectSpace(p)
 return math.abs(localPos.X)<=area.Size.X*.5 and math.abs(localPos.Z)<=area.Size.Z*.5 and math.abs(localPos.Y)<=area.Size.Y*.5
end
-- A terminal may release a jeep with one or more unavailable seats.
-- Verify the actual seats. Ignore the driver's seat and the rear standing spots.
-- A vacancy alone, a timeout, or a partial streamed model never proves loadstring(base64decode("ZnVsbA=="))().
function Auto.releasedFull(r,x)
 if x.count<=0 or x.count>=x.capacity or not x.dest then return false end
 if not x.released or x.queued or x.held or x.boarding or x.leaving or x.para or x.kicking then return false end
 local origin=other(r,x.dest)
 local atOrigin=inBox(r.box[origin],x.point) or distance(x.point,r.load[origin].Position)<=10
 local seats=child(r.car,loadstring(base64decode("Qm9keQ=="))(),loadstring(base64decode("RnVuY3Rpb25hbFN0dWZm"))(),loadstring(base64decode("U2VhdHM="))()) or child(r.car,loadstring(base64decode("RnVuY3Rpb25hbFN0dWZm"))(),loadstring(base64decode("U2VhdHM="))()) or child(r.car,loadstring(base64decode("U2VhdHM="))())
 if not seats then return false end
 local occupied,disabled=0,0
 for _,seat in seats:GetChildren() do
  if not seat:IsA(loadstring(base64decode("U2VhdA=="))()) or seat==r.seat then continue end
  if seat.Occupant then
   if seat:GetAttribute(loadstring(base64decode("T2NjdXBpZWQ="))())==false then return false end
   occupied+=1
  elseif seat.Disabled and not truth(seat:GetAttribute(loadstring(base64decode("T2NjdXBpZWQ="))())) and not truth(seat:GetAttribute(loadstring(base64decode("TmFwaWxpTmE="))())) then
   disabled+=1
  else
   return false
  end
 end
 if occupied~=x.count or disabled==0 or occupied+disabled~=x.capacity then return false end
 x.usable=occupied
 return atOrigin
end
function Auto.snapshot(r)
 local pv=r.pv
 local function read(eUDfxjvD) return pv:GetAttribute(eUDfxjvD) end
 local n,cap=tonumber(read(loadstring(base64decode("Q3VycmVudFBhc3NlbmdlcnM="))())),tonumber(read(loadstring(base64decode("TWF4UGFzc2VuZ2Vycw=="))()))
 if not n or not cap or cap<1 or n<0 then return end
 local heading=read(loadstring(base64decode("RGVzdGluYXRpb24="))())
 local queued,frozen=read(loadstring(base64decode("SXNJblF1ZXVl"))()),r.car:GetAttribute(loadstring(base64decode("SXNGcm96ZW4="))())
 local x={count=n,capacity=cap,listed=cap,dest=r.box[heading] and heading or nil,
  queued=truth(queued),front=truth(read(loadstring(base64decode("VW5hU2FQaWxh"))())),
  boarding=truth(read(loadstring(base64decode("TWF5U3VtYXNha2F5UGE="))())) or (tonumber(read(loadstring(base64decode("TnVtT2ZQYXNzR2V0dGluZ0xvYWRlZA=="))())) or 0)>0,
  leaving=(tonumber(read(loadstring(base64decode("TnVtT2ZQYXNzR2V0dGluZ1VubG9hZGVk"))())) or 0)>0,
  para=truth(read(loadstring(base64decode("TWF5UHVtYXBhcmE="))())),point=r.seat.Position,
  kicking=truth(read(loadstring(base64decode("SXNLaWNraW5nUGFzc2VuZ2Vycw=="))())),held=truth(frozen),
  released=queued==false and frozen==false and (tonumber(read(loadstring(base64decode("UXVldWVQb3NpdGlvbg=="))())) or 0)<=0}
 if Auto.releasedFull(r,x) then
  x.capacity=x.usable
  x.adjusted=true
 end
 return x
end
function Auto.isPara(text)
 return type(text)==loadstring(base64decode("c3RyaW5n"))() and plain(text):lower():find(loadstring(base64decode("JWZbJWFdcGFyYSslZlslQV0="))())~=nil
end
-- Only new game passenger rows count. Do not treat old chat history as a new stop.
function Auto.chatStop(f)
 local list=child(gui,loadstring(base64decode("U2NyZWVu"))(),loadstring(base64decode("RnJhbWVz"))(),loadstring(base64decode("Q2hhdEJveA=="))(),loadstring(base64decode("RnJhbWU="))(),loadstring(base64decode("U2Nyb2xsaW5nRnJhbWU="))(),loadstring(base64decode("RnJhbWU="))())
 if not list then return false end
 local fresh=false
 if f.list~=list then f.list=list f.seen=setmetatable({},{__mode=loadstring(base64decode("aw=="))()}) f.startedChat=false end
 for _,row in list:GetChildren() do
  if row.Name~=loadstring(base64decode("UGFzc2VuZ2VyQ2hhdFRlbXBsYXRl"))() or not row:IsA(loadstring(base64decode("R3VpT2JqZWN0"))()) then continue end
  local caption=row:FindFirstChild(loadstring(base64decode("VGV4dExhYmVs"))())
  local txt=row.Visible and caption and caption.Text or loadstring(base64decode(""))()
  if f.startedChat and f.seen[row]~=txt and Auto.isPara(txt) then fresh=true end
  f.seen[row]=txt
 end
 f.startedChat=true
 return fresh
end
-- Surveyed studded parts. Keep fixed coordinates, since these local objects
-- need not persist on a new server. Heights come from the road follower.
do
 local marks={
  -- Confirmed Bulakan loading point, distinct from the nearby Balagtas route.
  [5]=Vector3.new(0.2621917724609375,10.279109954833984,-3027.37255859375),
  [2]=Vector3.new(-1455.9263916015625,11.326998710632324,-3466.893310546875),
  [3]=Vector3.new(-1439.3834228515625,13.326972007751465,-3061.93603515625),
  [4]=Vector3.new(-670.4015502929688,13.326972007751465,-3060.6962890625),
  [6]=Vector3.new(-587.9486083984375,11.326995849609375,-3063.145263671875),
  [7]=Vector3.new(-583.3280029296875,10.326995849609375,-1942.134033203125),
  [8]=Vector3.new(-415.89300537109375,10.326995849609375,-1436.0302734375),
  [9]=Vector3.new(-390.7355651855469,13.411887168884277,-1267.97900390625),
  [10]=Vector3.new(-393.97100830078125,13.251982688903809,-881.3942260742188),
  [11]=Vector3.new(-411.92022705078125,14.251958847045898,-671.6065673828125),
  [12]=Vector3.new(-412.7202453613281,14.251981735229492,870.6838989257812),
  [13]=Vector3.new(-394.1609191894531,15.251958847045898,920.1262817382812),
  [14]=Vector3.new(721.1500244140625,14.251958847045898,2869.448974609375),
  [15]=Vector3.new(918.8380126953125,14.251958847045898,3294.60595703125),
  [16]=Vector3.new(1041.1201171875,14.001958847045898,3181.511474609375),
 }
 local bend=Vector3.new(-569.4689331054688,10.326995849609375,-1857.650390625)
 local function matches(r)
  return r.key==loadstring(base64decode("R3VpZ3VpbnRvIC0gQnVsYWthbg=="))() and r.load.Guiguinto and r.drop.Bulakan
   and r.load.Bulakan and distance(r.load.Bulakan.Position,marks[5])<35
   and distance(r.load.Guiguinto.Position,marks[16])<35
   and distance(r.drop.Bulakan.Position,marks[2])<65
 end
 function Auto.dropPoint(f,r)
  if not f.mapDrop and matches(r) then return f.to==loadstring(base64decode("R3VpZ3VpbnRv"))() and marks[15] or marks[2] end
  return r.drop[f.to].Position
 end
 function Auto.loadPoint(f,r)
  if matches(r) then return f.from==loadstring(base64decode("R3VpZ3VpbnRv"))() and marks[16] or marks[5] end
  return r.load[f.from].Position
 end
 -- The queue in Bulakan is east of the junction. The road runs along
 -- Z=-3060 before the final turn onto the terminal pad.
 local approach=Vector3.new(-36,13,-3060)
 function Auto.markerChain(f,r,goal)
  if not matches(r) or f.mapDrop then return end
  local points={}
  local function add(p) table.insert(points,p) end
  if f.phase==loadstring(base64decode("b3V0Ym91bmQ="))() and f.from==loadstring(base64decode("R3VpZ3VpbnRv"))() and f.to==loadstring(base64decode("QnVsYWthbg=="))() then
   for i=16,8,-1 do add(marks[i]) end
   add(bend) add(marks[7]) add(marks[6])
   add(marks[4]) add(marks[3])
  elseif f.phase==loadstring(base64decode("b3V0Ym91bmQ="))() and f.from==loadstring(base64decode("QnVsYWthbg=="))() and f.to==loadstring(base64decode("R3VpZ3VpbnRv"))() then
   add(marks[5]) add(approach)
   add(marks[6]) add(marks[7]) add(bend)
   for i=8,14 do add(marks[i]) end
  elseif f.phase==loadstring(base64decode("dGVybWluYWw="))() and f.from==loadstring(base64decode("QnVsYWthbg=="))() then
   add(marks[2]) add(marks[3]) add(marks[4]) add(marks[6]) add(approach)
  elseif f.phase==loadstring(base64decode("dGVybWluYWw="))() and f.from==loadstring(base64decode("R3VpZ3VpbnRv"))() then
   add(marks[15])
  else
   return
  end
  add(goal)
  return points
 end
end
function Auto.beginLeg(f,r,origin)
 f.markPhase=nil f.markNext=nil f.markBase=nil f.markGap=nil f.bypass=nil
 f.retryRoute=nil f.merge=nil f.overrun=nil f.obstacle=nil
 f.mapDrop=nil f.dropCheck=nil f.dropCount=nil
 f.directQueue=nil f.earlyQueue=nil f.vacantAt=nil
 f.from=origin f.to=other(r,origin)
 f.pickup=nil f.drop=nil f.recenterAt=nil f.recentering=nil
 f.phase=loadstring(base64decode("dGVybWluYWw="))() f.waiting=false f.stop=nil f.fullAt=nil f.arrival=nil
 f.tripCapacity=nil f.tripListed=nil f.fullCount=nil f.fullDest=nil f.fullAdjusted=nil
 f.signAt=nil f.signAttempts=0 f.joinAt=nil f.joinAttempts=0
 f.progress=0 f.plan=nil f.goal=nil f.planAt=nil f.blocked=nil
 f.para=nil f.lastExit=nil f.unloadPulse=nil f.stopSignal=nil f.emptyAt=nil
end
function Auto.init(f,r,x)
 local near=distance(r.box[r.first].Position,x.point)<=distance(r.box[r.second].Position,x.point) and r.first or r.second
 local origin=x.dest and other(r,x.dest)
 if x.queued or x.count>0 then near=origin or near end
 Auto.beginLeg(f,r,near)
 if x.queued then f.waiting=true
 elseif x.count>0 and origin and not inBox(r.box[near],x.point) and distance(r.load[near].Position,x.point)>100 and not x.boarding then
  -- Enabling halfway through a trip must not send a partially occupied jeep back to queue.
  f.phase=loadstring(base64decode("b3V0Ym91bmQ="))() f.tripCapacity=x.usable f.tripListed=x.listed
 end
end
function Auto.stopRequested(f,x,t)
 local raised=x.para and not f.para
 f.para=x.para
 local before=f.lastCount or x.count
 f.lastCount=x.count
 if before>x.count then f.lastExit=t end
 local newChat=x.chat and (before>x.count or not f.lastExit or t-f.lastExit>.6)
 if not f.stop and (raised or newChat or x.leaving or f.stopSignal) and (x.count>0 or x.leaving or before>x.count) then
  f.stop={before=math.max(before,x.count),at=t}
 end
 f.stopSignal=nil
 local pulse=f.unloadPulse
 f.unloadPulse=nil
 local stop=f.stop
 if not stop then return false end
 -- A complete unload can occur between the two snapshot reads.
 if x.leaving or pulse then stop.unloading=true end
 if pulse and not x.leaving then f.lastExit=t end
 if x.count<stop.before or x.count==0 or (stop.unloading and not x.leaving) then stop.confirmed=true end
 local ready=f.motor and f.motor.hoverReady==stop
 if not stop.confirmed or (Auto.unsettled(f) and not ready) or x.leaving or x.boarding or x.kicking or (x.para and x.count>0) then
  stop.clear=nil
  return true
 end
 stop.clear=stop.clear or t
 if t-stop.clear<(f.motor and f.motor.parked and .65 or .5) then return true end
 f.stop=nil
 -- Revalidate the lane on departure. Preserve the next unpassed waypoint.
 f.scanAt=nil f.safe=nil f.watch=nil f.floorAt=0
 if f.obstacle or f.overrun then f.retryRoute=0 end
 return false
end
-- One decision per step. A click alone never confirms a queue or a signboard change.
function Auto.insideQueue(f,area,p)
 local m=f.motor
 if m and not m.parked and m.ground and m.rest then
  p=Vector3.new(p.X,m.ground+m.rest,p.Z)
 end
 return inBox(area,p)
end
-- Disagreeing or partly streamed seats cannot confirm the final passenger's exit.
function Auto.vacant(r,x)
 if x.count~=0 or x.boarding or x.leaving or x.kicking or x.held or x.queued then return false end
 local seats=child(r.car,loadstring(base64decode("Qm9keQ=="))(),loadstring(base64decode("RnVuY3Rpb25hbFN0dWZm"))(),loadstring(base64decode("U2VhdHM="))()) or child(r.car,loadstring(base64decode("RnVuY3Rpb25hbFN0dWZm"))(),loadstring(base64decode("U2VhdHM="))()) or child(r.car,loadstring(base64decode("U2VhdHM="))())
 if not seats then return false end
 local seen=0
 for _,seat in seats:GetChildren() do
  if seat==r.seat or not seat:IsA(loadstring(base64decode("U2VhdA=="))()) then continue end
  if seat.Occupant or truth(seat:GetAttribute(loadstring(base64decode("T2NjdXBpZWQ="))())) then return false end
  seen+=1
 end
 return seen>=(x.listed or x.capacity)
end
function Auto.decide(f,r,x,t)
 if not f.phase then Auto.init(f,r,x) end
 if f.earlyQueue then
  if x.queued or Auto.insideQueue(f,r.box[f.from],x.point) or distance(x.point,Auto.loadPoint(f,r))<6 then
   f.earlyQueue=nil
  elseif x.count>0 then
   -- A corrected count before reaching the queue restores the original trip.
   Auto.beginLeg(f,r,f.to)
   f.phase=loadstring(base64decode("b3V0Ym91bmQ="))()
  elseif not Auto.vacant(r,x) then
   return loadstring(base64decode("Y2hlY2tpbmc="))()
  end
 end
 if f.phase==loadstring(base64decode("b3V0Ym91bmQ="))() then
  if not f.arrival and distance(x.point,Auto.dropPoint(f,r))>30 and Auto.vacant(r,x) then
   f.vacantAt=f.vacantAt or t
  else
   f.vacantAt=nil
  end
  if Auto.stopRequested(f,x,t) then f.recenterAt=nil f.dropCheck=nil return loadstring(base64decode("cGFyYQ=="))() end
  if f.vacantAt then
   if t-f.vacantAt>=.5 then
    Auto.beginLeg(f,r,f.to)
    f.directQueue=true f.earlyQueue=true
   elseif not Auto.unsettled(f) then
    return loadstring(base64decode("Y2hlY2tpbmc="))()
   end
  end
 end
 if f.phase==loadstring(base64decode("dGVybWluYWw="))() then
  f.lastCount=x.count
  if x.queued or x.count>0 then f.waiting=true end
  if x.count>=x.capacity and not x.boarding and not x.leaving and not x.kicking then
   -- Debounce the terminal handoff. A roster or direction change restarts the check.
   if not f.fullAt or f.fullCount~=x.count or f.fullDest~=x.dest or f.fullAdjusted~=x.adjusted then
    f.fullAt=t f.fullCount=x.count f.fullDest=x.dest f.fullAdjusted=x.adjusted
   end
   if t-f.fullAt<(x.adjusted and 1 or .65) then return loadstring(base64decode("Ym9hcmRpbmc="))() end
   if x.queued and not x.front or x.held then return loadstring(base64decode("cmVsZWFzZQ=="))() end
   if not x.dest or x.dest~=f.to then return loadstring(base64decode("c2lnbg=="))() end
   if x.bayad and x.bayad>3 then return loadstring(base64decode("YmF5YWQ="))() end
   f.tripCapacity=x.adjusted and x.capacity or nil
   f.tripListed=x.listed
   f.directQueue=nil
   f.phase=loadstring(base64decode("b3V0Ym91bmQ="))() f.goal=nil f.plan=nil f.planAt=nil f.progress=0
  else
   f.fullAt=nil
   if x.queued or x.boarding or x.leaving or x.kicking then return loadstring(base64decode("Ym9hcmRpbmc="))() end
   if x.held then return loadstring(base64decode("cmVsZWFzZQ=="))() end
   local here=Auto.insideQueue(f,r.box[f.from],x.point) or distance(x.point,r.load[f.from].Position)<6
   if not here then
    if f.waiting and x.count>0 then return loadstring(base64decode("Ym9hcmRpbmc="))() end
    return loadstring(base64decode("cGlja3Vw"))(),f.directQueue and Auto.loadPoint(f,r) or Auto.berth(f,r,loadstring(base64decode("cGlja3Vw"))(),x.point)
   end
   if x.dest~=f.to then
    if x.count>0 then return loadstring(base64decode("ZGlyZWN0aW9u"))() end
    return loadstring(base64decode("c2lnbg=="))()
   end
   if f.waiting and x.count>0 then return loadstring(base64decode("Ym9hcmRpbmc="))() end
   return loadstring(base64decode("am9pbg=="))()
  end
 end
 if x.held then f.recenterAt=nil f.dropCheck=nil return loadstring(base64decode("cmVsZWFzZQ=="))() end
 local center=Auto.dropPoint(f,r)
 local goal=Auto.berth(f,r,loadstring(base64decode("ZHJvcA=="))(),x.point)
 local near=distance(x.point,goal)
 if not f.arrival and near<=3 and distance(x.point,center)>5 then
  f.drop=center goal=center near=distance(x.point,center)
 end
 local radius=f.recentering and 1.75 or (goal==center and 5 or 3.6)
 if distance(x.point,center)<=5 and near<=radius then f.arrival=true f.recentering=nil end
 -- Crossing the drop zone for a single frame is not a settled arrival.
 if f.arrival and x.count>0 and distance(x.point,center)>6 and not Auto.unsettled(f)
  and not x.leaving and not x.boarding and not x.kicking then
  f.arrival=nil f.dropCheck=nil f.drop=center f.recentering=true
  f.plan=nil f.planAt=0 f.retryRoute=0
  return loadstring(base64decode("ZHJvcA=="))(),center
 end
 -- A stricter terminal may require the exact marker. Retry there only after
 -- a settled stop with no active passenger movement and no terminal hold.
 if f.arrival and goal~=center and x.count>0 and not Auto.unsettled(f) and not x.leaving and not x.boarding and not x.kicking then
  f.recenterAt=f.recenterAt or t+3
  if t>=f.recenterAt and distance(x.point,center)>3 then
   f.drop=center f.arrival=nil f.recenterAt=nil f.recentering=true
   return loadstring(base64decode("ZHJvcA=="))(),center
  end
 else
  f.recenterAt=nil
 end
 if f.arrival then
  -- Some servers may require the named terminal after a marked drop.
  -- Only retry if the jeep has parked and unloading has made no progress.
  if center~=r.drop[f.to].Position and x.count>0 then
   if Auto.unsettled(f) or x.leaving or x.boarding or x.kicking or x.count~=f.dropCount then
    f.dropCheck=nil f.dropCount=x.count
   else
    f.dropCheck=f.dropCheck or t+6
    if t>=f.dropCheck then
     f.mapDrop=true f.arrival=nil f.drop=nil f.recentering=nil f.recenterAt=nil
     return loadstring(base64decode("ZHJvcA=="))(),r.drop[f.to].Position
    end
   end
  end
  if Auto.unsettled(f) or x.count>0 or x.leaving or x.boarding then return loadstring(base64decode("dW5sb2Fk"))() end
  f.emptyAt=f.emptyAt or t
  if t-f.emptyAt<1 then return loadstring(base64decode("dW5sb2Fk"))() end
  f.emptyAt=nil
  Auto.beginLeg(f,r,f.to)
  f.directQueue=true
  return loadstring(base64decode("dHVybg=="))()
 end
 if x.boarding then return loadstring(base64decode("Ym9hcmRpbmc="))() end
 return loadstring(base64decode("ZHJvcA=="))(),goal
end
-- Resolve only the signboard that matches both endpoints of this jeep's assigned route.
function Auto.sign(r,to)
 local picker=child(gui,loadstring(base64decode("U2NyZWVu"))(),loadstring(base64decode("RnJhbWVz"))(),loadstring(base64decode("U2lnbmJvYXJk"))(),loadstring(base64decode("RnJhbWU="))(),loadstring(base64decode("U2Nyb2xsaW5nRnJhbWU="))(),loadstring(base64decode("RnJhbWU="))(),loadstring(base64decode("RGVmYXVsdCBTaWduYm9hcmQ="))(),loadstring(base64decode("TGlzdA=="))(),loadstring(base64decode("RnJhbWU="))())
 if picker then
  for _,v in picker:GetChildren() do
   if v:IsA(loadstring(base64decode("VGV4dEJ1dHRvbg=="))()) and v.Name~=loadstring(base64decode("VGVtcGxhdGU="))() and v.Name:match(loadstring(base64decode("XiV4KyUtJXgrJS0leCslLSV4KyUtJXgrJA=="))()) then
    local u,w=plain(v.Text):match(loadstring(base64decode("XiVzKiguLSklcyovJXMqKC4tKSVzKiQ="))())
    if u and ((u==r.first and w==r.second) or (w==r.first and u==r.second)) then
     return v.Name,to==u and 1 or 2
    end
   end
  end
 end
 if (r.first==loadstring(base64decode("R3VpZ3VpbnRv"))() and r.second==loadstring(base64decode("QnVsYWthbg=="))()) or (r.first==loadstring(base64decode("QnVsYWthbg=="))() and r.second==loadstring(base64decode("R3VpZ3VpbnRv"))()) then
  return loadstring(base64decode("ZmM5MDhlMjEtY2IxNS00NDU1LTg1NjYtYjU0ZTZiNzc2ZWU1"))(),to==loadstring(base64decode("R3VpZ3VpbnRv"))() and 1 or 2
 end
end
function Auto.setSign(f,r,t)
 local id,side=Auto.sign(r,f.to)
 if not id then return Auto.message(loadstring(base64decode("Q2hlY2sgdGhlIHNpZ25ib2FyZA=="))(),loadstring(base64decode("U2VsZWN0IHRoZSBkZWZhdWx0IHNpZ24gZm9yIA=="))()..r.key..loadstring(base64decode("Lg=="))(),loadstring(base64decode("d2FpdA=="))()) end
 if f.signAttempts>=3 then return Auto.message(loadstring(base64decode("U2lnbiBub3QgY29uZmlybWVk"))(),loadstring(base64decode("Q2hlY2sgdGhlIGRlc3RpbmF0aW9uIG9uIHlvdXIgamVlcCwgdGhlbiBzd2l0Y2ggQXV0byBEcml2ZSBvZmYgYW5kIG9uLg=="))(),loadstring(base64decode("d2FpdA=="))()) end
 Auto.message(loadstring(base64decode("U2V0dGluZyB0aGUgc2lnbmJvYXJk"))(),loadstring(base64decode("V2FpdGluZyBmb3Ig"))()..f.to..loadstring(base64decode("IHRvIGFwcGVhciBvbiB5b3VyIGplZXAu"))(),loadstring(base64decode("d2FpdA=="))())
 if (f.signAt or 0)>t or not a.autoDrive or not mySeat(f) then return end
 f.signAt=t+3 f.signAttempts+=1
 local event=child(game:GetService(loadstring(base64decode("UmVwbGljYXRlZFN0b3JhZ2U="))()),loadstring(base64decode("UmVtb3Rlcw=="))(),loadstring(base64decode("RWRpdFNpZ25ib2FyZHM="))())
 if event then event:FireServer(r.car,loadstring(base64decode("RGVmYXVsdCBTaWduYm9hcmQ="))(),id,side,false) end
end
function Auto.join(f,r,t)
 local button=child(gui,loadstring(base64decode("U2NyZWVu"))(),loadstring(base64decode("Tm90aWZz"))(),loadstring(base64decode("TWFpbg=="))(),loadstring(base64decode("Sm9pblF1ZXVl"))(),loadstring(base64decode("WWVz"))())
 if f.joinAttempts>=3 then
  return Auto.message(loadstring(base64decode("UXVldWUgbm90IGNvbmZpcm1lZA=="))(),loadstring(base64decode("VXNlIEpvaW4gUXVldWUgYXQgdGhlIHRlcm1pbmFsLiBEcml2aW5nIHJlc3VtZXMgb25jZSB0aGUgZ2FtZSBjb25maXJtcyBpdC4="))(),loadstring(base64decode("d2FpdA=="))())
 end
 if not (button and shown(button) and ready(button)) then
  return Auto.message(loadstring(base64decode("V2FpdGluZyBmb3IgdGhlIHF1ZXVl"))(),loadstring(base64decode("TG9va2luZyBmb3IgdGhlIEpvaW4gUXVldWUgcHJvbXB0IGF0IA=="))()..f.from..loadstring(base64decode("Lg=="))(),loadstring(base64decode("d2FpdA=="))())
 end
 Auto.message(loadstring(base64decode("Sm9pbmluZyB0aGUgcXVldWU="))(),loadstring(base64decode("V2FpdGluZyBmb3IgY29uZmlybWF0aW9uIGZyb20g"))()..f.from..loadstring(base64decode("Lg=="))(),loadstring(base64decode("d2FpdA=="))())
 if t<(f.joinAt or 0) or not a.autoDrive or not mySeat(f) then return end
 if truth(r.pv:GetAttribute(loadstring(base64decode("SXNJblF1ZXVl"))())) or r.pv:GetAttribute(loadstring(base64decode("RGVzdGluYXRpb24="))())~=f.to then return end
 f.joinAt=t+2.5 f.joinAttempts+=1
 if f.joinAttempts==2 then firesignal(button.Activated) else firesignal(button.MouseButton1Click) end
end

-- Use the loaded, directed road lanes. Rebuild at the streamed edge, not on every frame.
function Auto.roads()
 local lanes=child(workspace,loadstring(base64decode("TWFw"))(),loadstring(base64decode("TWlzYw=="))(),loadstring(base64decode("QWlWZWhpY2xlc1dheVBvaW50cw=="))())
 local graph={edges={},nodes={}}
 if not lanes then return graph end
 local function node(v)
  local n=graph.nodes[v]
  if not n then n={p=v.Position,links={}} graph.nodes[v]=n end
  return n
 end
 for _,area in lanes:GetChildren() do
  for _,p in area:GetChildren() do
   if not p:IsA(loadstring(base64decode("QmFzZVBhcnQ="))()) then continue end
   local start=node(p)
   for _,link in p:GetChildren() do
    if not link:IsA(loadstring(base64decode("T2JqZWN0VmFsdWU="))()) then continue end
    local target=link.Value
    if not target then start.edge=true continue end
    if not target:IsA(loadstring(base64decode("QmFzZVBhcnQ="))()) or not target:IsDescendantOf(lanes) then continue end
    local last=node(target)
    local size=distance(start.p,last.p)
    if size<.1 then continue end
    local edge={a=start,b=last,size=size}
    table.insert(start.links,edge)
    table.insert(graph.edges,edge)
   end
  end
 end
 return graph
end
local function closest(a,b,p)
 local d=flat(b-a)
 local len=d:Dot(d)
 local eUDfxjvD=len<.001 and 0 or math.clamp(flat(p-a):Dot(d)/len,0,1)
 local pt=a:Lerp(b,eUDfxjvD)
 return pt,distance(pt,p)
end
function Auto.plan(graph,start,goal,heading,exit)
 local direct=distance(start,goal)
 if direct<45 then return {goal},true end
 local nearest=math.huge
 local dist,prev,seed,done,stops={},{},{},{},{}
 local finish,partial
 local function offer(last,cost,pt,d,src)
  if d<140 then
   local score=cost+d*3.8
   if not finish or score<finish.score then finish={score=score,last=last,pt=pt,src=src} end
  elseif d+25<direct and last then
   local score=d+cost*.20
   if not partial or score<partial.score then partial={score=score,last=last} end
  end
 end
 for _,e in graph.edges do
  local p,d=closest(e.a.p,e.b.p,start)
  nearest=math.min(nearest,d)
  if d<=175 then table.insert(stops,{e=e,p=p,d=d}) end
 end
 for _,v in stops do
  if not exit and v.d>nearest+13 then continue end
  local nextNode=v.e.b
  local direction=flat(nextNode.p-v.e.a.p).Unit
  local cost=v.d*3+math.max(0,-flat(heading):Dot(direction))*12
  local last,sep=closest(v.p,nextNode.p,goal)
  offer(nil,cost+distance(v.p,last),last,sep,v.p)
  cost+=distance(v.p,nextNode.p)
  if cost<(dist[nextNode] or math.huge) then dist[nextNode]=cost seed[nextNode]=v.p end
 end
 while true do
  local n,best=nil,math.huge
  for candidate,score in dist do
   if not done[candidate] and score<best then n=candidate best=score end
  end
  if not n then break end
  done[n]=true
  offer(n,best,n.p,distance(n.p,goal))
  for _,edge in n.links do
   local dest=edge.b
   local endPoint,d=closest(n.p,dest.p,goal)
   if d<140 then offer(n,best+distance(n.p,endPoint),endPoint,d) end
   if not done[dest] and best+edge.size<(dist[dest] or math.huge) then
    dist[dest]=best+edge.size prev[dest]=n seed[dest]=nil
   end
  end
 end
 local result=finish or partial
 if not result then
  if not exit and #stops>0 then return Auto.plan(graph,start,goal,heading,true) end
  if direct<=115 then return {goal},true end
  return nil,false
 end
 local path={}
 local n=result.last
 while n do
  table.insert(path,1,n.p)
  if seed[n] then table.insert(path,1,seed[n]) end
  n=prev[n]
 end
 if result.src then table.insert(path,result.src) end
 if result.pt then table.insert(path,result.pt) end
 if finish then table.insert(path,goal) end
 local points={} local last=start
 for _,v in path do
  if distance(v,last)>3 then table.insert(points,v) last=v end
 end
 if #points==0 then return nil,false end
 return points,finish~=nil
end

-- A dead-end lane can point directly at a distant destination while the
-- through road starts with a detour. Prefer a reachable long road when its
-- far end makes substantially more progress than the streamed markers do.
function Auto.routePlan(graph,start,goal,heading)
 local path,final=Auto.plan(graph,start,goal,heading)
 if final then return path,true end
 local direct=distance(start,goal)
 local remaining=path and distance(path[#path],goal) or direct
 if direct<400 or remaining<direct*.62 then return path,false end
 local roads=child(workspace,loadstring(base64decode("TWFw"))(),loadstring(base64decode("Um9hZHM="))())
 if not roads then return path,false end
 local options={}
 for _,kind in {loadstring(base64decode("TWFpbg=="))(),loadstring(base64decode("U2Vjb25kYXJ5"))(),loadstring(base64decode("T3RoZXI="))(),loadstring(base64decode("Rmx5b3ZlcnM="))()} do
  local folder=child(roads,kind)
  if not folder then continue end
  for _,tile in folder:GetDescendants() do
   if not tile:IsA(loadstring(base64decode("QmFzZVBhcnQ="))()) or not tile.CanCollide then continue end
   local z=tile.Size.Z>=tile.Size.X
   local length=z and tile.Size.Z or tile.Size.X
   local width=z and tile.Size.X or tile.Size.Z
   if length<350 or width<9 or width>72 then continue end
   local axis=z and tile.CFrame.LookVector or tile.CFrame.RightVector
   if math.abs(axis.Y)>.16 then continue end
   if flat(axis):Dot(flat(goal-tile.Position))<0 then axis=-axis end
   local lane=flat(axis).Unit:Cross(up)*math.min(5,width*.2)
   local entry=tile.Position-axis*(length*.5-8)+lane
   local exit=tile.Position+axis*(length*.5-12)+lane
   local left=distance(exit,goal)
   if left>remaining*.64 then continue end
   local point,offset=closest(entry,exit,start)
   if offset<=width*.5+3 and math.abs(start.Y-point.Y)<=14 then entry=point end
   local approach=distance(start,entry)
   local span=distance(entry,exit)
   if span<100 or approach>1700 or approach+span+left>direct*2.1 then continue end
   table.insert(options,{entry=entry,exit=exit,score=approach+span+left*2.3})
  end
 end
 table.sort(options,function(a,b) return a.score<b.score end)
 for i,route in options do
  if i>4 then break end
  local chain,arrives=Auto.plan(graph,start,route.entry,heading)
  if not chain or not arrives then continue end
  if distance(start,route.entry)<4 then chain={} end
  table.insert(chain,route.exit)
  return chain,false
 end
 return path,false
end

-- Spawn lots can sit beyond the lane graph. Find a short drivable connection to it.
function Auto.connectLane(f,graph,start,goal,t)
 if f.connecting or t<(f.connectionAt or 0) then return end
 local best,entry=520,nil
 for _,edge in graph.edges do
  local p,d=closest(edge.a.p,edge.b.p,start)
  if d<best then entry=p best=d end
 end
 if best<=175 or not entry then return end
 f.connectionAt=t+5 f.connecting=true
 local request={}
 f.request=request
 task.spawn(function()
  local ok,points=pcall(function()
   local path=game:GetService(loadstring(base64decode("UGF0aGZpbmRpbmdTZXJ2aWNl"))()):CreatePath({AgentRadius=5,AgentHeight=9,AgentCanJump=false,AgentCanClimb=false,WaypointSpacing=28})
   path:ComputeAsync(start,entry)
   if path.Status~=Enum.PathStatus.Success then return end
   local chain={}
   for _,node in path:GetWaypoints() do
    if node.Action~=Enum.PathWaypointAction.Walk then return end
    if distance(start,node.Position)>5 then table.insert(chain,node.Position) end
   end
   return chain
  end)
  f.connecting=false
  if not ok or not points or #points==0 or f.request~=request or Auto.session~=f or not a.autoDrive or a.dead then return end
  if not mySeat(f) or f.goal~=goal or f.plan or distance(f.seat.Position,start)>10 then return end
  f.plan=points f.final=false f.segment=start f.waypoint=1 f.watch=nil
 end)
end

-- Some straight road meshes extend past the last streamed traffic node.
-- Advance along the existing lane only while the road surface still covers it.
-- At a streaming boundary, several short road meshes may separate the last
-- traffic marker from the next long tile. Trace only connected, driveable
-- surfaces, preferring the current bearing. Leave room on both sides.
local function traceRoad(roads,start,goal,heading)
 local surfaces={}
 for _,name in {loadstring(base64decode("TWFpbg=="))(),loadstring(base64decode("U2Vjb25kYXJ5"))(),loadstring(base64decode("T3RoZXI="))(),loadstring(base64decode("Rmx5b3ZlcnM="))()} do
  local folder=child(roads,name)
  if folder then table.insert(surfaces,folder) end
 end
 if #surfaces==0 then return end
 local rp=RaycastParams.new()
 rp.FilterType=Enum.RaycastFilterType.Include
 rp.FilterDescendantsInstances=surfaces
 rp.RespectCanCollide=true rp.IgnoreWater=true
 local function floorAt(at,ref)
  local origin=Vector3.new(at.X,ref+5,at.Z)
  local hit=workspace:Raycast(origin,-up*22,rp)
  if hit and hit.Normal.Y>=.78 then return hit.Position.Y end
 end
 local floor=floorAt(start,start.Y)
 if not floor then return end
 local right=heading:Cross(up)
 local toward=flat(goal-start)
 local best,score=nil,0
 for _,turn in {0,-.052,.052,-.105,.105,-.18,.18,-.30,.30,-.48,.48,-.7,.7} do
  local dir=(heading+right*turn).Unit
  local along=toward:Dot(dir)
  if along<25 or along<.12*toward.Magnitude then continue end
  local side=dir:Cross(up)*2
  local last=floor
  local reach=0
  for span=6,math.min(180,along),6 do
   local at=start+dir*span
   local FGJDu6j1=floorAt(at,last)
   if not FGJDu6j1 or math.abs(FGJDu6j1-last)>1.85 then break end
   if span%12==0 then
    local left=floorAt(at-side,FGJDu6j1)
    local rightY=floorAt(at+side,FGJDu6j1)
    if not left or not rightY or math.abs(left-FGJDu6j1)>.9 or math.abs(rightY-FGJDu6j1)>.9 then break end
   end
   reach=span last=FGJDu6j1
  end
  if reach<30 then continue end
  local quality=reach*(1-.5*math.abs(turn))*(.8+.2*along/toward.Magnitude)
  if quality>score then
   score=quality
   local p=start+dir*(reach-5)
   best=Vector3.new(p.X,last+2.65,p.Z)
  end
  if reach>=180 and math.abs(turn)<.08 then break end
 end
 if best then return {best} end
end
function Auto.roadGap(start,goal,heading)
 local roads=child(workspace,loadstring(base64decode("TWFw"))(),loadstring(base64decode("Um9hZHM="))())
 local toward=flat(goal-start)
 local face=flat(heading)
 if not roads or toward.Magnitude<70 or face.Magnitude<.01 then return end
 local best,score=nil,0
 for _,name in {loadstring(base64decode("TWFpbg=="))(),loadstring(base64decode("U2Vjb25kYXJ5"))(),loadstring(base64decode("T3RoZXI="))()} do
  local folder=roads:FindFirstChild(name)
  if not folder then continue end
  for _,road in folder:GetDescendants() do
   if not road:IsA(loadstring(base64decode("QmFzZVBhcnQ="))()) or math.abs(start.Y-road.Position.Y)>14 then continue end
   local z=road.Size.Z>=road.Size.X
   local length=z and road.Size.Z or road.Size.X
   local width=z and road.Size.X or road.Size.Z
   if length<55 or width<8 or width>92 or length<width*1.4 then continue end
   local axis=flat(z and road.CFrame.LookVector or road.CFrame.RightVector)
   if axis.Magnitude<.9 then continue end
   axis=axis.Unit
   if axis:Dot(face)<0 then axis=-axis end
   local alignment=axis:Dot(face.Unit)
   if alignment<.8 or axis:Dot(toward.Unit)<.19 then continue end
   local side=axis:Cross(up)
   local delta=flat(start-road.Position)
   local offset=delta:Dot(side)
   local along=delta:Dot(axis)
   if math.abs(offset)>width*.5+1 or math.abs(along)>length*.5+8 then continue end
   local span=math.min(320,length*.5-along-12,axis:Dot(toward))
   if span<28 then continue end
   local grade=span*alignment
   if grade>score then
    local bias=math.clamp(offset,-width*.5+3,width*.5-3)
    best=start+axis*span+side*(bias-offset)
    score=grade
   end
  end
 end
 if best then return {best} end
 return traceRoad(roads,start,goal,face.Unit)
end

-- Motion is force-limited. A route point changes the guide, never the chassis velocity.
local cruise={lift=6,riseTime=.48,accel=120,brake=145,paraBrake=96,planning=28}
local function clearance(car,seat)
 local rest=0
 local wheels=child(car,loadstring(base64decode("V2hlZWxz"))())
 if wheels then
  for _,wheel in wheels:GetChildren() do
   if not wheel:IsA(loadstring(base64decode("QmFzZVBhcnQ="))()) then continue end
   local FGJDu6j1=wheel.Size.Y*.5-seat.CFrame:PointToObjectSpace(wheel.Position).Y
   if FGJDu6j1>=1 and FGJDu6j1<=6 then rest=math.max(rest,FGJDu6j1) end
  end
 end
 return rest>0 and rest or 2.65
end
-- Profile only the road. Cars, pedestrians, roadside walls and overhead props
-- must not be mistaken for a change in elevation or a stop request.
local function roadLevel(f,at,reference)
 local t=os.clock()
 if not f.floor or t>=(f.floorAt or 0) then
  local map=child(workspace,loadstring(base64decode("TWFw"))())
  local roads=child(map,loadstring(base64decode("Um9hZHM="))())
  local surfaces={}
  local function add(item) if item then table.insert(surfaces,item) end end
  for _,name in {loadstring(base64decode("TWFpbg=="))(),loadstring(base64decode("U2Vjb25kYXJ5"))(),loadstring(base64decode("T3RoZXI="))(),loadstring(base64decode("Rmx5b3ZlcnM="))(),loadstring(base64decode("SHVtcHM="))(),loadstring(base64decode("Um9hZFN1cmZhY2VBZGRPbnM="))()} do
   add(child(roads,name))
  end
  add(child(map,loadstring(base64decode("RGVzaWducw=="))(),loadstring(base64decode("U2FoaWdz"))()))
  add(child(map,loadstring(base64decode("RHJhaW5hZ2Vz"))()))
  -- The paved approach can end on a short Terrain pad inside a terminal.
  add(child(workspace,loadstring(base64decode("VGVycmFpbg=="))()))
  local rp=RaycastParams.new()
  rp.FilterType=Enum.RaycastFilterType.Include
  rp.FilterDescendantsInstances=surfaces
  rp.RespectCanCollide=true rp.IgnoreWater=true
  f.floor=rp f.floorAt=t+2
 end
 local top=reference and reference+6 or at.Y+4
 local hit=workspace:Raycast(Vector3.new(at.X,top,at.Z),-up*23,f.floor)
 if hit and hit.Normal.Y>=.7 and hit.Position.Y>math.max(-80,(workspace.FallenPartsDestroyHeight or -500)+60) and (not reference or hit.Position.Y>=reference-5) then return hit.Position.Y end
end
local function surface(f,at,ref)
 local FGJDu6j1=roadLevel(f,at,ref)
 if FGJDu6j1 then return FGJDu6j1 end
 -- Small seams and painted medians sometimes split an otherwise continuous lane.
 local right=flat(f.seat.CFrame.RightVector)*3.25
 return roadLevel(f,at+right,ref) or roadLevel(f,at-right,ref)
end
-- Keep the same destination through replans and passenger stops. Pick a side
-- only on the final approach, when the terminal surface is streamed in.
local lastSide={}
function Auto.berth(f,r,kind,here)
 local pickup=kind==loadstring(base64decode("cGlja3Vw"))()
 local name=pickup and f.from or f.to
 local center=pickup and Auto.loadPoint(f,r) or Auto.dropPoint(f,r)
 if f[kind] then return f[kind] end
 local approach=flat(center-here)
 if approach.Magnitude>40 then return center end
 f[kind]=center
 if approach.Magnitude<=5 then return center end
 local area=r.box[name]
 local direction=approach.Unit
 local across=pickup and flat(area.CFrame.RightVector) or direction:Cross(up)
 if across.Magnitude<.5 then return center end
 -- The seat must still reach the original five-stud drop-off radius.
 local offset=pickup and math.min(11,area.Size.X*.22) or 3.25
 if offset<2 then return center end
 local key=r.key..loadstring(base64decode("Lw=="))()..name..loadstring(base64decode("Lw=="))()..kind
 local side=-(lastSide[key] or (math.random(2)==1 and 1 or -1))
 local function supported(p)
  if pickup and not inBox(area,p) then return false end
  local FGJDu6j1=roadLevel(f,p,center.Y)
  if not FGJDu6j1 or math.abs(FGJDu6j1-center.Y)>4 then return false end
  local front=flat(p-here).Unit
  local right=front:Cross(up)
  for _,z in {-7,4.5} do
   for _,x in {-2,4} do
    local wheel=p+front*z+right*x
    local ground=roadLevel(f,wheel,FGJDu6j1)
    if not ground or math.abs(ground-FGJDu6j1)>1.2 then return false end
   end
  end
  return true
 end
 for _,sign in {side,-side} do
  local point=center+across.Unit*(offset*sign)
  if distance(point,here)>3 and supported(point) then
   lastSide[key]=sign
   f[kind]=point
   break
  end
 end
 return f[kind]
end
local function massOf(f)
 local seen,total={},0
 for _,part in f.car:GetDescendants() do
  if not part:IsA(loadstring(base64decode("QmFzZVBhcnQ="))()) then continue end
  local root=part.AssemblyRootPart
  if not root or seen[root] then continue end
  seen[root]=true
  local mass=root.AssemblyMass
  if mass>0 and mass<math.huge then total+=mass end
 end
 return math.max(1,total)
end
-- A frozen chassis has infinite assembly mass. Its finite wheel assemblies
-- alone cannot size the lift. Recheck on release, even during a landing.
function Auto.refreshMass(f,m)
 local seat=f.seat
 local root=seat.AssemblyRootPart
 local body=root and root.AssemblyMass
 if not body or not (body>0 and body<math.huge) then
  m.massRoot=nil
  return
 end
 local now=os.clock()
 if root==m.massRoot and math.abs(body-m.bodyMass)<.001 and now<m.massAt then return end
 m.massRoot=root m.bodyMass=body m.massAt=now+.25
 local mass=massOf(f)
 if math.abs(mass-m.mass)<.001 then return end
 -- Keep the current acceleration request, including a partial para ramp.
 local scale=mass/m.mass
 m.height.MaxAxesForce=up*mass*(workspace.Gravity+165)
 m.heading.MaxTorque=mass*460
 m.traction.MaxForce=m.traction.MaxForce*scale
 m.mass=mass
 local center=m.traction.Attachment0
 if center then center.Position=seat.CFrame:PointToObjectSpace(seat.AssemblyCenterOfMass) end
end
-- A side ray is enough for road tracking, but never for releasing lift.
function Auto.supported(f,m,at,ref)
 local level=roadLevel(f,at,ref)
 if not level or math.abs(level-ref)>3 then return end
 local wheels=child(f.car,loadstring(base64decode("V2hlZWxz"))())
 if not wheels then return end
 local delta=flat(at-f.seat.Position)
 local n=0
 for _,p in wheels:GetChildren() do
  if not p:IsA(loadstring(base64decode("QmFzZVBhcnQ="))()) then continue end
  local FGJDu6j1=roadLevel(f,p.Position+delta,level)
  if not FGJDu6j1 or math.abs(FGJDu6j1-level)>1.65 then return end
  n+=1
 end
 if n>=4 then return level end
end
function Auto.canSupport(f)
 return f.car==ownerCar() and f.seat.Parent==f.car and (not f.seat.Occupant or mySeat(f))
end
function Auto.savePad(f,m)
 local p=f.seat.Position
 local FGJDu6j1=Auto.supported(f,m,p,m.ground)
 if FGJDu6j1 then m.pad=Vector3.new(p.X,FGJDu6j1,p.Z) end
end
function Auto.holdLift(f,m)
 m.parked=false m.approach=nil m.hoverReady=nil m.stablePad=0 m.trim=0
 m.phase=1
 m.height.Position=f.seat.Position+up*(m.ground+m.rest+m.lift-f.seat.Position.Y)
 m.height.Enabled=true m.heading.Enabled=true
 if Auto.contacts and Auto.contacts.car==f.car then Auto.collision(f.car,true) end
end
function Auto.recoverPad(f,m)
 local seat=f.seat
 if not Auto.canSupport(f) or flat(seat.AssemblyLinearVelocity).Magnitude>.14 or math.abs(seat.AssemblyLinearVelocity.Y)>2 then return end
 local now=os.clock()
 if now<(m.retryPad or 0) then return end
 m.retryPad=now+.4
 local function try(p,ref)
  local FGJDu6j1=Auto.supported(f,m,p,ref)
  if not FGJDu6j1 then return false end
  local target=Vector3.new(p.X,FGJDu6j1+m.rest+m.lift,p.Z)
  f.car:PivotTo(f.car:GetPivot()+(target-seat.Position))
  m.ground=FGJDu6j1 m.height.Position=target m.pad=Vector3.new(p.X,FGJDu6j1,p.Z)
  f.scanAt=nil f.lastRoad=target f.floorAt=0 f.safe=nil f.watch=nil
  if f.obstacle or f.overrun then f.retryRoute=0 f.next=0 end
  return true
 end
 if m.pad and try(m.pad,m.pad.Y) then return end
 for _,radius in {8,18,36,72} do
  for i=0,7 do
   local angle=i*math.pi/4
   if try(seat.Position+Vector3.new(math.cos(angle)*radius,0,math.sin(angle)*radius),m.ground) then return end
  end
 end
 if a.autoDrive and not a.dead then Auto.message(loadstring(base64decode("SG9sZGluZyBhYm92ZSBhIGdhcA=="))(),loadstring(base64decode("V2FpdGluZyBmb3Igc29saWQgZ3JvdW5kIHVuZGVyIGFsbCBmb3VyIHRpcmVzLg=="))(),loadstring(base64decode("d2FpdA=="))()) end
end
-- Use actual tire bottoms, including the rear axle behind the driver's seat.
-- Partial samples can warn of penetration but cannot authorize a landing.
function Auto.tireGap(f,ref)
 local wheels=child(f.car,loadstring(base64decode("V2hlZWxz"))())
 local low,n=math.huge,0
 if wheels then
  for _,w in wheels:GetChildren() do
   if not w:IsA(loadstring(base64decode("QmFzZVBhcnQ="))()) then continue end
   local FGJDu6j1=roadLevel(f,w.Position,ref)
   if not FGJDu6j1 then continue end
   low=math.min(low,w.Position.Y-w.Size.Y*.5-FGJDu6j1)
   n+=1
  end
 end
 return low,n
end
function Auto.guardFall(f,m)
 if f.motor~=m or not Auto.canSupport(f) or not m.height.Parent then return end
 local p=f.seat.Position
 local base=m.ground+m.rest
 local vy=f.seat.AssemblyLinearVelocity.Y
 if p.Y<base+4 and p.Y>=base-6 and flat(f.seat.AssemblyLinearVelocity).Magnitude<20 then
  local gap=Auto.tireGap(f,m.ground)
  if gap<-.28 then
   local seat=f.seat
   local forward=flat(seat.CFrame.LookVector)
   if forward.Magnitude>.1 then m.heading.CFrame=CFrame.lookAt(Vector3.zero,forward.Unit) end
   m.parked=false m.guided=true m.still=0 m.hoverReady=nil m.stablePad=0 m.trim=0
   m.height.Enabled=true m.heading.Enabled=true
   m.height.MaxVelocity=12
   local correction=up*(.4-gap)
   -- Free embedded tires together, without moving along the road.
   if gap<-.65 then
    Auto.collision(f.car,true)
    f.car:PivotTo(f.car:GetPivot()+correction)
   end
   m.height.Position=p+up*math.max(correction.Y,base+.6-p.Y)
   m.phase=math.max(m.phase,math.acos(1-2*math.min(1,.6/m.lift))/math.pi)
   return
  end
 end
 if p.Y<base-2 or (p.Y<base+.6 and vy < -32) then
  Auto.holdLift(f,m)
  m.guided=true
  if p.Y<base-6 then
   -- Restore vertical clearance without changing horizontal position or velocity.
   local room=math.max(m.lift,math.min(55,vy*vy/200+4))
   f.car:PivotTo(f.car:GetPivot()+up*(base+room-p.Y))
  end
 end
end

local function cleanup(f)
 local m=f and f.motor
 if not m then return end
 if m.guard then m.guard:Disconnect() end
 f.motor=nil f.speed=0 f.scanAt=nil f.safe=nil
 if a.lastMotor==m then a.lastMotor=nil end
 if a.landing==m then a.landing=nil end
 for i=#m.items,1,-1 do m.items[i]:Destroy() end
 if Auto.contacts and Auto.contacts.car==f.car then Auto.collision(f.car,false) end
end
local function motor(f,ground)
 local seat=f.seat
 local m={ground=ground,rest=clearance(f.car,seat),mass=massOf(f),phase=0,items={},
  limit=flat(seat.AssemblyLinearVelocity).Magnitude,still=0}
 m.lift=a.tweenHeight or cruise.lift
 m.duration=math.max(cruise.riseTime,m.lift*.048)
 f.motor=m a.lastMotor=m
 local function make(class)
  local v=Instance.new(class)
  v.Name=loadstring(base64decode("T3JiaXQ="))()..class
  table.insert(m.items,v)
  return v
 end
 local post=make(loadstring(base64decode("QXR0YWNobWVudA=="))()) post.Parent=seat
 local center=make(loadstring(base64decode("QXR0YWNobWVudA=="))())
 center.Position=seat.CFrame:PointToObjectSpace(seat.AssemblyCenterOfMass)
 center.Parent=seat
 local height=make(loadstring(base64decode("QWxpZ25Qb3NpdGlvbg=="))())
 height.Mode=Enum.PositionAlignmentMode.OneAttachment
 height.Attachment0=post height.ApplyAtCenterOfMass=true
 height.ForceLimitMode=Enum.ForceLimitMode.PerAxis
 height.ForceRelativeTo=Enum.ActuatorRelativeTo.World
 height.MaxAxesForce=up*m.mass*(workspace.Gravity+165)
 height.MaxVelocity=38 height.Responsiveness=24
 height.Position=seat.Position height.Parent=seat m.height=height
 local heading=make(loadstring(base64decode("QWxpZ25PcmllbnRhdGlvbg=="))())
 heading.Mode=Enum.OrientationAlignmentMode.OneAttachment
 heading.Attachment0=post heading.MaxTorque=m.mass*460
 heading.MaxAngularVelocity=1.05 heading.Responsiveness=8
 local facing=flat(seat.CFrame.LookVector)
 heading.CFrame=facing.Magnitude>.1 and CFrame.lookAt(Vector3.zero,facing.Unit) or seat.CFrame.Rotation
 heading.Parent=seat m.heading=heading
 local traction=make(loadstring(base64decode("TGluZWFyVmVsb2NpdHk="))())
 traction.Attachment0=center
 traction.RelativeTo=Enum.ActuatorRelativeTo.World
 traction.VelocityConstraintMode=Enum.VelocityConstraintMode.Plane
 traction.PrimaryTangentAxis=Vector3.xAxis traction.SecondaryTangentAxis=Vector3.zAxis
 traction.ForceLimitsEnabled=true traction.ForceLimitMode=Enum.ForceLimitMode.Magnitude
 traction.MaxForce=m.mass*cruise.brake
 local vel=seat.AssemblyLinearVelocity
 traction.PlaneVelocity=Vector2.new(vel.X,vel.Z)
 traction.Parent=seat m.traction=traction
 Auto.savePad(f,m)
 m.guard=run.PreSimulation:Connect(function()
  if f.motor~=m or not m.height.Parent then return end
  Auto.refreshMass(f,m)
  Auto.guardFall(f,m)
 end)
 return m
end
function Auto.unsettled(f)
 return f and f.motor and not f.motor.parked
end

-- Start slowing on the first stop signal and keep support throughout descent.
-- Keep the fast follower below the vertical actuator's 38 studs/s limit.
-- Use the smaller of requested and current lift while the slider is moving.
function Auto.roadRate(f)
 local lift=math.min(a.tweenHeight or cruise.lift,f.motor and f.motor.lift or math.huge)
 return 5+27*math.clamp((lift-3)/3,0,1),lift
end
-- Probe the same route the passenger brake will steer along.
function Auto.brakeRoom(f,m,velocity,speed,age,steering)
 if speed<5 or age<(m.probeAt or 0) then return end
 m.probeAt=age+.12
 local here,ref=f.seat.Position,m.ground
 local horizon=math.max(30,(m.stopSpeed or speed)*(m.stopTime or 2)*.5+32)
 local gap
 local index,start,span=f.waypoint,here,0
 for d=8,horizon,10 do
  local p
  if steering then
   while f.plan[index] do
    local point=f.plan[index]
    local len=distance(start,point)
    if len>.001 and span+len>=d then
     p=start:Lerp(point,(d-span)/len)
     break
    end
    span+=len start=point index+=1
   end
   if not p then
    local needed=speed^2/(2*math.max(1,span-2))
    m.reserve=math.max(m.reserve or 0,math.min(cruise.brake,needed))
    return
   end
  else
   p=here+velocity.Unit*d
  end
  local FGJDu6j1=surface(f,p,ref)
  if not FGJDu6j1 or math.abs(FGJDu6j1-ref)>3.5 then
   if gap then
    local required=speed*speed/(2*math.max(1,gap-14))
    m.reserve=math.max(m.reserve or 0,math.min(cruise.brake,required))
    if not FGJDu6j1 then Auto.requestRoad(f,p) end
    return
   end
   gap=d
  else
   gap=nil ref=FGJDu6j1
  end
 end
end
local function applyMotion(f,dir,wanted,dt,fly,level)
 local m=f.motor local seat=f.seat
 local velocity=flat(seat.AssemblyLinearVelocity)
 local speed=velocity.Magnitude f.speed=speed
 local step=math.clamp(dt,0,.08)
 if m.parked then
  m.traction.PlaneVelocity=Vector2.zero
  return
 end
 if level then
  local change=Auto.roadRate(f)*step
  m.ground+=math.clamp(level-m.ground,-change,change)
 end
 if not fly and speed<.14 and m.limit<.15 then m.still+=step else m.still=0 end
 local landing=not fly and (m.urgent and m.still>0 or m.still>=.14) and level~=nil and math.abs(m.ground-level)<.4
 -- Start translating on takeoff. During braking lower toward a clearance
 -- floor, then settle the final distance only at rest on verified pavement.
 if fly then
  local target=math.clamp(a.tweenHeight or cruise.lift,3,40)
  m.lift+=math.clamp(target-m.lift,-24*step,24*step)
  m.duration=math.max(cruise.riseTime,m.lift*.048)
 end
 -- A roadside stop can finish on lift. Only this stop's confirmed exit
 -- may release the hold. Terminals and shutdown still land normally.
 m.hoverReady=nil
 local stop=not fly and m.urgent and f.action==loadstring(base64decode("cGFyYQ=="))() and f.phase==loadstring(base64decode("b3V0Ym91bmQ="))()
  and a.autoDrive and not a.dead and not a.landing and mySeat(f) and f.stop
 -- The hover timer must progress even if suspension never meets the
 -- preferred clearance. Fall back once per stop, never during unloading.
 if stop and landing and not stop.land then
  stop.restTime=(stop.restTime or 0)+step
  if stop.restTime>=5 and not stop.unloading and not stop.confirmed then stop.land=true end
  -- A confirmed exit must also have a way out of an unstable hover.
  if stop.confirmed and stop.restTime>=5 and not stop.clear then stop.land=true end
 end
 local hover=stop and not stop.land and landing
 local descending=not fly or m.approach
 if descending and level and Auto.supported(f,m,seat.Position,level) then
  local clearance=2.5+math.min(5,speed*.04)
  if hover then clearance=.75 end
  local floor=(landing and not hover) and 0 or math.acos(1-2*math.min(1,clearance/m.lift))/math.pi
  local duration=math.max(.85,m.lift/12)
  local above=seat.Position.Y-m.ground-m.rest
  m.height.MaxVelocity=math.clamp(above*1.8,2,16)
  if fly and m.phase<floor then
   -- A departure inside the terminal approach must still lift off.
   m.phase=math.min(floor,m.phase+step/m.duration)
  else
   m.phase=math.max(math.min(m.phase,floor),m.phase-step/duration)
  end
 elseif fly then
  m.height.MaxVelocity=38
  m.phase=math.min(1,m.phase+step/m.duration)
 end
 if landing and seat.CFrame.UpVector.Y<.995 then
  landing=false
  m.phase=math.max(m.phase,math.acos(1-2*math.min(1,1.2/m.lift))/math.pi)
 end
 local rise=m.lift*tween:GetValue(m.phase,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut)
 if hover then rise=math.max(.75,rise) end
 local offset=seat.Position.Y-m.ground-m.rest
 m.height.Position=Vector3.new(seat.Position.X,m.ground+m.rest+rise,seat.Position.Z)
 local gap,count=math.huge,0
 if landing then
  gap,count=Auto.tireGap(f,level)
  if count<4 then landing=false end
  -- Raise the target on uneven pavement before enabling wheel collisions.
  if gap<math.huge then
   local extra=offset-gap
   if hover then
    -- Track the lowest tire over uneven pavement without requiring contact.
    m.height.Position+=up*math.max(extra,.75-rise)
   elseif extra>rise then
    m.height.Position+=up*(extra-rise)
   end
  end
 end
 -- Gravity compensation and suspension can hold the entire chassis
 -- above its commanded height. Measure a stable pad independently.
 local stable=landing and count>=4 and gap>=-.12 and gap<=1.65
  and math.abs(offset)<3.5 and math.abs(seat.AssemblyLinearVelocity.Y)<1.6
  and Auto.supported(f,m,seat.Position,level)~=nil
 m.stablePad=stable and (m.stablePad or 0)+step or 0
 local backup=m.stablePad>=.65
 if landing and not hover and m.phase==0 and count>=4 and gap>.55 and m.still>.7 then
  -- Lower the set point gradually if the lift itself prevents settling.
  m.trim=math.min(.85,(m.trim or 0)+step*.55)
  m.height.Position-=up*math.min(m.trim,gap-.35)
 else
  m.trim=0
 end
 if stop and stable and (gap<=1.1 or backup) then
  if hover and gap>=.4 then
   stop.held=(stop.held or 0)+step
   if stop.held>=2.5 and not stop.confirmed and not stop.unloading then stop.land=true end
  end
  if gap>=.4 or stop.land or backup then m.hoverReady=stop end
 end
 if hover then
  m.height.Enabled=true m.heading.Enabled=true
  landing=false
 end
 -- Wheels are the last surfaces disabled on takeoff and the first restored at rest.
 if Auto.contacts and Auto.contacts.car==f.car then
  if (hover or fly and offset>1) and not Auto.contacts.airborne then Auto.collision(f.car,true)
  elseif landing and gap>=-.12 and (gap<.65 or backup and gap<.9) and math.abs(seat.AssemblyLinearVelocity.Y)<3 and Auto.contacts.airborne then Auto.collision(f.car,false) end
 end
 local forward=flat(seat.CFrame.LookVector)
 forward=forward.Magnitude>.4 and forward.Unit or Vector3.new(0,0,-1)
 local steer=dir or forward
 local dot=math.clamp(forward:Dot(steer),-1,1)
 -- Heading follows independently. Translation never waits for alignment.
 local yaw=speed<12 and 1.12 or math.clamp(190/speed,1.4,3.5)
 if fly and offset>1 and speed<10 then
  yaw+=2.48*math.clamp((10-speed)/5,0,1)
 end
 m.heading.MaxAngularVelocity=yaw
 if dir then m.heading.CFrame=CFrame.lookAt(Vector3.zero,dir) end
 local axis=steer
 if not fly and not dir then
  axis=speed>.08 and velocity.Unit or forward
 end
 if not fly then wanted=0
 elseif offset<1 then
  -- Limit travel on the tires if lift is delayed or obstructed.
  wanted=math.min(wanted,offset<-.75 and 0 or 18)
 end
 do
  m.traction.ForceLimitsEnabled=true
  if m.urgent and not fly then
   -- Integrate a trapezoidal deceleration curve. Feather the pedal at both
   -- ends, and never accelerate to catch up if the chassis slows early.
   local duration=m.stopTime or 2
   local age=math.min(duration,(m.stopAge or 0)+step)
   local ramp=math.min(.58,duration*.32)
   local left=duration-age
   local area=left<ramp and left*left/(2*ramp)
    or age<ramp and duration-ramp-age*age/(2*ramp) or left-ramp*.5
   local target=(m.stopSpeed or speed)*area/(duration-ramp)
   m.stopAge=age
   local rate=math.clamp((speed-target)/math.max(step,.001),0,cruise.paraBrake)
   if left<=0 then rate=math.clamp(speed*8,4,cruise.paraBrake) end
   Auto.brakeRoom(f,m,velocity,speed,age,dir)
   if m.reserve then rate=math.max(rate,math.min(m.reserve,speed*5)) end
   m.limit=math.max(0,speed-rate*step)
   if speed<.14 then m.limit=0 end
   local force=speed<.14 and 45 or math.max(1,rate)
   if dir and step>0 then
    -- Match cruise steering force while retaining the decreasing speed target.
    force=math.max(force,(axis*m.limit-velocity).Magnitude/step)
   end
   m.traction.MaxForce=m.mass*force
   m.traction.PlaneVelocity=Vector2.new(axis.X,axis.Z)*m.limit
  else
   m.stopAge=nil
   local braking=wanted<m.limit or wanted<speed-.15
   local rate=cruise.brake
   if braking and fly and not f.roadNote then
    -- Anticipate the stop and progressively load the brakes on approach.
    rate=math.min(100,(m.service or 0)+250*step,math.max(10,math.sqrt(600*math.max(0,m.limit-wanted))))
    m.service=rate
   else
    m.service=0
    if not fly and not f.obstacle and not f.overrun then rate=math.clamp(speed*4,6,90) end
   end
   local accel=math.clamp((a.tweenSpeed or 48)/2.5,18,cruise.accel)
   m.limit+=math.clamp(wanted-m.limit,-rate*step,accel*step)
   m.limit=math.clamp(m.limit,math.max(0,speed-cruise.brake*step),speed+math.max(1.5,accel*step))
   local force=braking and cruise.brake or accel
   if step>0 and fly and wanted>0 then
    -- Slew the nose with AlignOrientation. Give the planar constraint
    -- enough force to redirect this frame without losing cruise speed.
    force=math.max(force,(axis*m.limit-velocity).Magnitude/step)
   end
   m.traction.MaxForce=m.mass*force
   m.traction.PlaneVelocity=Vector2.new(axis.X,axis.Z)*m.limit
   if not fly and m.limit<=.05 then
    m.traction.PlaneVelocity=Vector2.zero
    m.traction.MaxForce=m.mass*math.max(45,force)
   end
  end
 end
 if stable and not hover and m.phase==0 and (gap<.55 or backup and gap<.9)
  and not (Auto.contacts and Auto.contacts.airborne) and math.abs(offset)<2.4 then
  if not a.autoDrive or a.dead or a.landing==m then cleanup(f) return end
  m.height.Enabled=m.guided==true m.heading.Enabled=true
  m.traction.ForceLimitsEnabled=true m.traction.MaxForce=m.mass*45
  m.parked=true m.hoverReady=nil
  if a.lastMotor==m then a.lastMotor=nil end
 end
end
function Auto.brake(f,urgent)
 if not f then return end
 f.aim=nil f.command=nil f.watch=nil f.driven=false
 if urgent and f.motor and f.motor.traction and not f.motor.parked and not f.motor.urgent then
  f.motor.urgent=true f.motor.traction.ForceLimitsEnabled=true
  local v=flat(f.seat.AssemblyLinearVelocity).Magnitude
  f.motor.reserve=nil f.motor.probeAt=nil
  f.motor.stopSpeed=v
  f.motor.stopTime=math.max(1.5,v/cruise.paraBrake+.58)
  f.motor.stopAge=0
  -- Braking begins on the same event, with a finite force even at full speed.
  local planar=flat(f.seat.AssemblyLinearVelocity)
  f.motor.traction.MaxForce=f.motor.mass*2
  f.motor.traction.PlaneVelocity=Vector2.new(planar.X,planar.Z)*math.max(0,1-.03/math.max(v,.03))
 end
end
-- Three seconds of horizontal immobility with an active command, or a
-- completed passenger stop with the axle physically below the pavement.
function Auto.rescue(f,m,t,driving)
 local seat=f.seat local pos=seat.Position
 if f.rescuedAt and distance(pos,f.rescuedAt)>6 then f.rescuedAt=nil end
 local buried=not driving and f.action==loadstring(base64decode("cGFyYQ=="))() and f.stop and f.stop.confirmed
  and pos.Y<m.ground+m.rest-.85 and not m.parked
 local intended=driving and f.aim and (f.command or 0)>.6 and not f.obstacle
 if not (intended or buried) or f.rescueBlocked or f.rescuedAt or not a.autoDrive or a.dead
  or a.landing or not mySeat(f) or flat(seat.AssemblyLinearVelocity).Magnitude>.65 then
  m.stuck=nil return
 end
 if not m.stuck or m.stuck.drive~=driving or distance(pos,m.stuck.pos)>.6 then
  m.stuck={pos=pos,time=t,drive=driving}
  return
 end
 if t-m.stuck.time<3 or math.abs(seat.AssemblyLinearVelocity.Y)>4 then return end
 local FGJDu6j1=Auto.supported(f,m,pos,m.ground)
 if not FGJDu6j1 then Auto.requestRoad(f,pos) return end
 local lift=math.clamp(a.tweenHeight or cruise.lift,3,40)
 local target=Vector3.new(pos.X,FGJDu6j1+m.rest+lift,pos.Z)
 local dir=flat(seat.CFrame.LookVector)
 if dir.Magnitude<.25 or target.Y<pos.Y+.35 then return end
 local face=CFrame.lookAt(target,target+dir.Unit)
 local pivot=face*seat.CFrame:ToObjectSpace(f.car:GetPivot())
 m.ground=FGJDu6j1 m.lift=lift m.still=0 m.guided=true
 Auto.holdLift(f,m)
 m.heading.CFrame=face.Rotation
 m.height.Position=target
 f.car:PivotTo(pivot)
 m.stuck=nil f.rescuedAt=target f.watch=nil f.scanAt=nil f.next=0
 a.lastRescue={at=t,lift=lift,from=pos,to=target}
 return true
end

function Auto.coast(f,dt)
 local m=f and f.motor
 if not m then return end
 if not Auto.canSupport(f) or not m.traction or not m.traction.Parent or not m.height.Parent or not m.heading.Parent then
  cleanup(f) return
 end
 local seat=f.seat
 if m.parked and os.clock()<(m.padCheck or 0) then return end
 m.padCheck=os.clock()+.15
 local level=surface(f,seat.Position,m.ground)
 if level and math.abs(level-m.ground)>4 then level=nil end
 if m.parked or flat(seat.AssemblyLinearVelocity).Magnitude<.15 then
  local verified=Auto.supported(f,m,seat.Position,m.ground)
  if not verified then
   Auto.holdLift(f,m)
   Auto.recoverPad(f,m)
   level=nil
  else
   level=verified
   if m.parked then return end
  end
 end
 if Auto.rescue(f,m,os.clock(),false) then return end
 local dir
 if f.plan and f.waypoint and not f.obstacle and not f.overrun then
  if m.urgent then
   local speed=flat(seat.AssemblyLinearVelocity).Magnitude
   if a.autoDrive and not a.dead and not a.landing and mySeat(f) and speed>.14 then
    local at=seat.Position
    -- Use the same crossing tolerance as cruise, keeping the final stop marker.
    local p=Auto.advance(f,at,false,dt,true)
    if p then
     local leg=flat(p-at)
     local last=f.waypoint==#f.plan
     if last and (leg.Magnitude<=math.max(.15,speed*dt*.5)
       or f.segment and leg:Dot(flat(p-f.segment))<=0) then
      m.reserve=cruise.brake
     elseif leg.Magnitude>.001 then
      dir=leg.Unit
     end
    end
   end
  else
   Auto.advance(f,f.seat.Position,true)
  end
 end
 applyMotion(f,dir,0,dt,false,level)
end
-- A shutdown or route replacement can happen in mid-air. Finish the stop
-- independently of the disconnected UI heartbeat, then remove every actuator.
function Auto.release(f)
 local m=f and f.motor
 if not m or a.landing==m then return end
 if not Auto.canSupport(f) or not m.traction or (m.parked and Auto.supported(f,m,f.seat.Position,m.ground)) then cleanup(f) return end
 m.padCheck=nil
 a.landing=m
 -- Do not remove the final support just because a streaming timeout elapsed.
 task.spawn(function()
  while f.motor==m do
   local dt=run.Heartbeat:Wait()
   if f.motor~=m then break end
   if not Auto.canSupport(f) then cleanup(f) break end
   local ok,err=pcall(Auto.coast,f,dt)
   if not ok then
    a.autoError=tostring(err)
    if f.motor==m and m.height.Parent then Auto.holdLift(f,m) end
   elseif f.motor==m and m.parked then
    cleanup(f)
   end
  end
 end)
end

-- Allow for guide refresh and a comfortable braking distance, including a
-- speed reduction from the slider. Only the end of a connected route is a stop.
local function safeSpeed(room,rate)
 rate=rate or cruise.planning
 local margin=rate*.38
 return math.max(0,math.sqrt(margin^2+2*rate*math.max(0,room))-margin)
end
local function sight(speed)
 local future=speed+math.min(36,math.max(0,(a.tweenSpeed or 48)-speed))
 return math.max(64,46+future*.65+future*future/(2*cruise.planning))
end
function Auto.advance(f,here,coasting,dt,keepLast)
 local plan=f.plan
 while plan and plan[f.waypoint] do
  local point=plan[f.waypoint]
  local v=flat(point-here)
  local remaining=v.Magnitude
  local last=f.waypoint==#plan
  local reach=last and (f.recentering and 1.25 or 3) or math.clamp(2.8+(f.speed or 0)*.10,3.5,10)
  local segment=flat(point-(f.segment or here))
  if not last and not coasting then
   -- Take the turn on the frame closest to the marker.
   reach=math.max(.2,(f.speed or 0)*math.min(dt or 0,.08)*.5)
  elseif not last and segment.Magnitude>12 and distance(point,plan[f.waypoint+1])>12 then
   reach=math.max(reach,math.clamp((f.speed or 0)*.30,7,30))
  end
  local passed=not last and segment.Magnitude>.1 and v:Dot(segment)<=0 and remaining<math.max(20,(f.speed or 0)*.48)
  if (last and (coasting or keepLast)) or (remaining>reach and not passed) then return point,remaining end
  f.waypoint+=1 f.watch=nil f.segment=point
  if f.markBase then f.markNext=f.markBase+f.waypoint-1 end
 end
end
-- Look past the current marker. The target keeps moving onto the next segment
-- even when a single physics step crosses multiple closely spaced waypoints.
local function guidePoint(f,here,lead)
 local cursor=f.segment or here
 for i=f.waypoint,#f.plan do
  local p=f.plan[i]
  local leg=flat(p-cursor)
  local length=leg.Magnitude
  if length>.05 then
   local start=i==f.waypoint and math.clamp(flat(here-cursor):Dot(leg.Unit),0,length) or 0
   if length-start>=lead then return cursor:Lerp(p,(start+lead)/length) end
   lead-=length-start
  end
  cursor=p
 end
 return f.plan[#f.plan]
end
-- Sample along the route (including turns), never into traffic or a side wall.
-- Tolerate a single small seam. A missing stretch of map limits speed in advance.
-- A missing road is not permission to drive blind. Request the missing
-- section and let fresh raycasts and the existing braking checks decide.
function Auto.requestRoad(f,point)
 if not workspace.StreamingEnabled or not a.autoDrive or a.dead or Auto.session~=f then return end
 local now=os.clock()
 if f.requestingRoad or now<(f.nextRoadRequest or 0) then return end
 f.nextRoadRequest=now+2.5 f.requestingRoad=true
 a.lastRoadRequest=point
 task.spawn(function()
  local ok,err=pcall(function() player:RequestStreamAroundAsync(point,1.5) end)
  f.requestingRoad=nil
  if Auto.session~=f or not a.autoDrive or a.dead then return end
  a.roadRequestError=not ok and tostring(err) or nil
  f.floorAt=0 f.scanAt=0 f.next=0
 end)
end
function Auto.scan(f,here,ground,speed)
 local horizon=sight(speed)
 local span,sample,ref=0,8,ground
 local spacing=math.clamp(9+speed*.05,9,17)
 local last=here
 -- Scan just as far for missing road, but reserve stopping room using
 -- the stronger service brake with a margin for delayed physics frames.
 local follow,lift=Auto.roadRate(f)
 local planning=follow>5 and 85 or cruise.planning
 local climbRate=3.9+(follow-5)*.9
 local limit=safeSpeed(horizon-10)
 local previous=0
 local gap
 for i=f.waypoint,#f.plan do
  local p=f.plan[i]
  local leg=flat(p-last)
  local len=leg.Magnitude
  if len>.05 then
   while sample<=span+len and sample<=horizon do
    local pos=last+leg.Unit*(sample-span)
    local level=surface(f,pos,ref)
    if not level or math.abs(level-ref)>2.6+spacing*.15 then
     if gap then
      if not level then Auto.requestRoad(f,Vector3.new(pos.X,ref,pos.Z)) end
      return math.min(limit,safeSpeed(gap-12,planning)),loadstring(base64decode("V2FpdGluZyBmb3Igcm9hZCBkYXRh"))()
     end
     gap=sample
    else
     -- Reserve headroom below the lift actuator's vertical limit on slopes.
     local rise=math.abs(level-ref)
     if rise>.35 then
      local grade=rise/(sample-previous)
      -- Keep the conservative approach on steeper grades at low clearance.
      local steep=lift<10 and grade>.10
      local climb=(steep and 3.9 or climbRate)/grade
      local ahead=safeSpeed(previous-9,steep and cruise.planning or planning)
      limit=math.min(limit,math.sqrt(climb*climb+ahead*ahead))
     end
     gap=nil ref=level previous=sample
    end
    sample+=spacing
   end
   span+=len
  end
  if span>=horizon then break end
  last=p
 end
 return limit
end
function Auto.pace(f,here,goal)
 -- Intermediate markers specify direction only, even beside a drop-off.
 if not f.final then
  -- Brake for the end of streamed road until extend() finds a connection.
  local room,prev=0,here
  local horizon=sight(f.speed or 0)
  for i=f.waypoint,#f.plan do
   local p=f.plan[i]
   room+=distance(prev,p)
   if room>=horizon then return a.tweenSpeed end
   prev=p
  end
  return math.min(a.tweenSpeed,safeSpeed(math.max(1,room-2)))
 end
 -- Reserve only the distance needed for the actual stop. Count the path
 -- through bends, never the straight-line distance across adjacent lanes.
 local rate,margin=72,24
 local speed=a.tweenSpeed
 local horizon=2+speed*(speed+2*margin)/(2*rate)
 if f.phase==loadstring(base64decode("dGVybWluYWw="))() and f.waypoint==#f.plan then horizon+=44 end
 local remaining,prev=0,here
 for i=f.waypoint,#f.plan do
  local p=f.plan[i]
  remaining+=distance(prev,p)
  if remaining>=horizon then return speed end
  prev=p
 end
 speed=math.min(speed,math.sqrt(margin^2+2*rate*math.max(1,remaining-2))-margin)
 if f.phase==loadstring(base64decode("dGVybWluYWw="))() and f.waypoint==#f.plan then
  speed=math.min(speed,math.sqrt((18+margin)^2+2*rate*math.max(0,remaining-46))-margin)
 end
 return speed
end
local function extend(f,here,goal,t)
 if f.final or t<(f.planAt or 0) then return end
 local tail=f.plan[#f.plan]
 if distance(here,tail)>math.max(165,sight(f.speed or 0)+65) then return end
 f.planAt=t+.75
 local heading=flat(tail-(f.plan[#f.plan-1] or f.segment or here))
 heading=heading.Magnitude>.1 and heading.Unit or f.seat.CFrame.LookVector
 local graph=Auto.roads()
 local nextPath,final=Auto.routePlan(graph,tail,goal,heading)
 if not nextPath then nextPath=Auto.roadGap(tail,goal,heading) end
 if not nextPath or (not final and distance(nextPath[#nextPath],goal)+10>=distance(tail,goal)) then return end
 local prev=tail
 for _,p in nextPath do
  local diff=flat(p-prev)
  if diff.Magnitude<2.5 then continue end
  if prev==tail and diff:Dot(heading)<-.45*diff.Magnitude and diff.Magnitude<40 then continue end
  table.insert(f.plan,p)
  prev=p
 end
 if prev~=tail then
  f.final=final f.scanAt=nil
 end
end
-- A stopped jeep may be on solid terrain beside the lane. Check the
-- crossing and the merge with the current tire footprint before moving.
function Auto.rejoinPoint(f,here,entry,start,finish)
 local seat=f.seat
 if not seat or not mySeat(f) or f.rescueBlocked or f.stop or
  flat(seat.AssemblyLinearVelocity).Magnitude>.14 or math.abs(seat.AssemblyLinearVelocity.Y)>2 then return end
 local ref=surface(f,here,f.motor and f.motor.ground)
 if not ref or not Auto.supported(f,f.motor,here,ref) then return end
 local leg=flat(finish-start)
 if leg.Magnitude<1 then return end
 local function clear(p)
  local steps=math.ceil(distance(here,p)/4)
  local FGJDu6j1=ref
  for i=1,steps do
   local nextY=Auto.supported(f,f.motor,here:Lerp(p,i/steps),FGJDu6j1)
   if not nextY or math.abs(nextY-FGJDu6j1)>1.2 then return false end
   FGJDu6j1=nextY
  end
  return true
 end
 for _,shift in {0,-12,12,-24,24} do
  local p=entry+leg.Unit*shift
  if flat(p-start):Dot(leg)>=0 and flat(finish-p):Dot(leg)>=0 and clear(p) then return p end
 end
end
-- Select the closest segment on resume, not the closest endpoint, which
-- could be a kilometre behind. Never step back to a marker already passed.
function Auto.markerPlan(f,r,here,goal)
 if f.recentering or distance(here,goal)<45 then return end
 local chain=Auto.markerChain(f,r,goal)
 if not chain then return end
 if f.markPhase~=f.phase then
  f.markPhase=f.phase f.markNext=nil f.markGap=nil f.bypass=nil
 end
 if f.bypass and distance(f.bypass,here)<65 then return end
 local best,index,entry=f.retryRoute and 360 or 180
 for i=f.markNext or 2,#chain do
  local at,d=closest(chain[i-1],chain[i],here)
  if d<=best then best=d index=i entry=at end
 end
 if not index then return end
 local path={}
 f.merge=nil
 if best>80 or best>10 and f.retryRoute then
  local point=Auto.rejoinPoint(f,here,entry,chain[index-1],chain[index])
  if not point then
   Auto.requestRoad(f,entry)
   return
  end
  f.merge=point
  if distance(point,chain[index])>.5 then table.insert(path,point) end
 elseif best>10 and distance(entry,chain[index])>8 then
  table.insert(path,entry)
 end
 f.markBase=index-#path
 for i=index,#chain do table.insert(path,chain[i]) end
 f.markNext=index f.markGap=nil f.bypass=nil
 return path
end
local function bypassMarkers(f,here,t)
 f.bypass=here f.markGap=nil f.markBase=nil f.merge=nil
 f.plan=nil f.planAt=t f.watch=nil f.scanAt=nil f.next=0
end
function Auto.guide(f,r,goal,t)
 local seat=f.seat local here=seat.Position
 if f.goal~=goal then
  if not f.goal or distance(goal,f.goal)>15 then
   f.startDistance=math.max(distance(here,goal),1)
   f.progress=0
  end
  f.goal=goal f.plan=nil f.planAt=0 f.merge=nil f.overrun=nil
  f.retryRoute=nil f.obstacle=nil f.roadNote=nil f.safe=nil
  f.watch=nil f.waypoint=nil f.scanAt=nil
 end
 if f.phase==loadstring(base64decode("b3V0Ym91bmQ="))() then f.progress=math.max(f.progress,1-distance(here,goal)/f.startDistance) end
 if f.overrun then
  if flat(seat.AssemblyLinearVelocity).Magnitude>.14 then return loadstring(base64decode("QnJha2luZyBhZnRlciBvdmVyc2hvb3Q="))() end
  f.overrun=nil f.retryRoute=0
 end
 -- A bypass normally expires after travelling 65 studs. A stalled jeep
 -- must also be able to retry the surveyed route without moving first.
 if f.retryRoute and t>=f.retryRoute and flat(seat.AssemblyLinearVelocity).Magnitude<=.14 then
  f.floorAt=0 f.scanAt=nil f.safe=nil f.roadNote=nil f.watch=nil
  f.bypass=nil f.markGap=nil f.planAt=0 f.rejoinAt=nil
  f.plan=nil f.markBase=nil f.merge=nil f.request=nil
  f.retryRoute=t+2.5
 end
 if not f.directQueue and f.bypass and f.plan and distance(f.bypass,here)>=65 and t>=(f.rejoinAt or 0) then
  f.rejoinAt=t+1
  local path=Auto.markerPlan(f,r,here,goal)
  if path then
   f.plan=path f.final=true f.waypoint=1 f.watch=nil f.segment=here f.scanAt=nil
  end
 end
 if not f.plan and t>=(f.planAt or 0) then
  f.planAt=t+.8
  f.markBase=nil
  f.plan=f.directQueue and {goal} or Auto.markerPlan(f,r,here,goal)
  if f.plan then
   f.final=true
  else
   local roads=Auto.roads()
   f.plan,f.final=Auto.routePlan(roads,here,goal,seat.CFrame.LookVector)
   if not f.plan then f.plan=Auto.roadGap(here,goal,seat.CFrame.LookVector) end
   if not f.plan then Auto.connectLane(f,roads,here,goal,t) end
  end
  f.waypoint=1 f.watch=nil f.segment=here f.scanAt=nil
 end
 if not f.plan then
  f.retryRoute=f.retryRoute or t+2.5
  Auto.requestRoad(f,here)
  return f.connecting and loadstring(base64decode("RmluZGluZyB0aGUgbmVhcmVzdCBsYW5l"))() or loadstring(base64decode("V2FpdGluZyBmb3Igcm9hZCBkYXRh"))()
 end
 extend(f,here,goal,t)
 local p,remaining=Auto.advance(f,here)
 if not p then
  f.plan=nil f.planAt=t+.1
  return f.final and loadstring(base64decode("QXQgdGhlIHRlcm1pbmFs"))() or loadstring(base64decode("TG9hZGluZyB0aGUgbmV4dCByb2Fk"))()
 end
 local goalSpeed=Auto.pace(f,here,goal)
 if not f.watch or remaining<f.watch.distance-1 then
  f.watch={time=t,distance=remaining}
 elseif t-f.watch.time>4 then
  a.lastStall={position=here,speed=f.speed,contacts=a.ignoredPairs,road=f.roadNote,error=a.contactError}
  Auto.requestRoad(f,guidePoint(f,here,60))
  if f.markBase then bypassMarkers(f,here,t) end
  f.retryRoute=f.retryRoute or t+2.5
  f.plan=nil f.planAt=t+.5
  return loadstring(base64decode("UmVjaGVja2luZyB0aGUgcm9hZA=="))()
 end
 f.aim=p f.command=goalSpeed
 return nil
end

function Auto.drive(f,dt,t)
 if not a.autoDrive or a.dead or not f.aim or not f.plan or not mySeat(f) then return Auto.brake(f) end
 local seat=f.seat local at=seat.Position
 local velocity=flat(seat.AssemblyLinearVelocity)
 local speed=velocity.Magnitude f.speed=speed
 local face=flat(seat.CFrame.LookVector)
 if face.Magnitude<.45 or seat.CFrame.UpVector.Y<.65 then
  Auto.message(loadstring(base64decode("Q2hlY2sgdGhlIGplZXA="))(),loadstring(base64decode("V2FpdGluZyBmb3IgdGhlIGplZXAgdG8gbGV2ZWwgb3V0Lg=="))(),loadstring(base64decode("d2FpdA=="))())
  return Auto.brake(f)
 end
 face=face.Unit
 local waypoint=f.waypoint
 local p=Auto.advance(f,at,false,dt)
 if not p then f.next=0 return Auto.brake(f) end
 if f.waypoint~=waypoint then
  f.aim=p f.next=0 f.scanAt=nil
 end
 if f.waypoint~=waypoint or f.final then
  f.command=Auto.pace(f,at,f.goal)
 end
 -- A delayed physics frame can carry us past the stop. Brake to rest
 -- before re-approaching instead of commanding an instant reversal.
 if f.segment and speed>4
  and (f.final and f.waypoint==#f.plan or distance(at,p)>=math.max(20,speed*.48))
  and flat(at-p):Dot(flat(p-f.segment))>0 and velocity:Dot(flat(at-p))>0 then
  f.overrun=true f.next=0
  return Auto.brake(f)
 end
 local point=p
 local leg=flat(point-at)
 local dir=leg.Magnitude>.15 and leg.Unit or face
 local ground=surface(f,at,f.motor and not f.motor.parked and f.motor.ground or nil)
 if f.directQueue and f.motor and not f.motor.parked and distance(at,f.goal)>65 then
  -- Cruise across the empty transfer at the departure datum. Reacquire
  -- the terminal pavement on approach; coast still checks actual ground.
  ground=f.motor.ground
 end
 if ground then
  f.lastRoad=at
 elseif f.lastRoad and f.motor and not f.motor.parked and distance(at,f.lastRoad)<13 then
  ground=f.motor.ground
 else
  Auto.requestRoad(f,at)
  f.obstacle=loadstring(base64decode("V2FpdGluZyBmb3Igcm9hZCBkYXRh"))()
  f.retryRoute=f.retryRoute or t+2.5
  Auto.message(f.obstacle,loadstring(base64decode("TG9va2luZyBmb3IgdGhlIHJvYWQgc3VyZmFjZS4="))(),loadstring(base64decode("d2FpdA=="))())
  return Auto.brake(f)
 end
 if t>=(f.scanAt or 0) then
  f.scanAt=t+math.clamp(5/math.max(1,speed),.04,.13)
  if f.directQueue then
   f.safe=a.tweenSpeed f.roadNote=nil
  else
   f.safe,f.roadNote=Auto.scan(f,at,ground,speed)
  end
 end
 f.obstacle=nil
 if f.markBase and f.safe and f.safe<=.1 then
  f.markGap=f.markGap or t
  if t-f.markGap>=2 and speed<1 then bypassMarkers(f,at,t) end
 else
  f.markGap=nil
 end
 if f.safe and f.safe<=.1 then
  f.obstacle=f.roadNote or loadstring(base64decode("Q2hlY2tpbmcgdGhlIHJvYWQ="))()
  f.retryRoute=f.retryRoute or t+2.5
  Auto.message(f.obstacle,loadstring(base64decode("U2xvd2luZyB1bnRpbCB0aGUgbmV4dCByb2FkIHNlY3Rpb24gbG9hZHMu"))(),loadstring(base64decode("d2FpdA=="))())
  return Auto.brake(f)
 end
 f.retryRoute=nil
 if f.motor and f.motor.parked then cleanup(f) end
 local m=f.motor or motor(f,ground)
 if t>=(m.saveAt or 0) then
  m.saveAt=t+.18
  Auto.savePad(f,m)
 end
 local limit=math.min(a.tweenSpeed,f.command or 0,f.safe or 0)
 if f.merge and f.merge==p then limit=math.min(42,limit) else f.merge=nil end
 if m.phase<.9 then f.watch=nil end
 m.urgent=nil
 m.approach=f.final and f.waypoint==#f.plan and f.command<a.tweenSpeed
 -- Allow for the vertical follower's response time on a sloping road.
 if speed>4 and not f.directQueue then
  local follow=Auto.roadRate(f)
  local lead=follow>5 and 14 or 8
  local offset=math.max(.48,follow*.045)
  local nextLevel=roadLevel(f,at+velocity*math.min(.045,lead/speed),ground)
  if nextLevel then ground+=math.clamp(nextLevel-ground,-offset,offset) end
 end
 Auto.rescue(f,m,t,true)
 applyMotion(f,dir,limit,dt,true,ground)
 f.driven=true
end
-- Approach the driver's side only when the player's own seat is empty.
function Auto.pressDrive(j,cam)
 for _,v in gui.BillboardGuis:GetDescendants() do
  if not v:IsA(loadstring(base64decode("QmlsbGJvYXJkR3Vp"))()) or not v.Enabled or not v.Adornee then continue end
  local target=v.Adornee
  if target~=j.seat and not target:IsDescendantOf(j.seat) and not target:IsDescendantOf(j.seat.Parent) then continue end
  local frame=v:FindFirstChild(loadstring(base64decode("RnJhbWU="))())
  local caption=frame and frame:FindFirstChild(loadstring(base64decode("VGV4dExhYmVs"))())
  local b=frame and frame:FindFirstChild(loadstring(base64decode("QnV0dG9u"))())
  if not caption or caption.Text~=loadstring(base64decode("RHJpdmU="))() or not frame.Visible or not ready(b) then continue end
  local cf=target:IsA(loadstring(base64decode("QXR0YWNobWVudA=="))()) and target.WorldCFrame or target:IsA(loadstring(base64decode("QmFzZVBhcnQ="))()) and target.CFrame
  if not cf or (j.root.Position-cf.Position).Magnitude>math.min(v.MaxDistance>0 and v.MaxDistance or 5,5) then continue end
  local _,onScreen=cam:WorldToViewportPoint(cf.Position)
  if onScreen and not j.seat.Occupant and not j.h.SeatPart then
   firesignal(b.MouseButton1Click)
   return true
  end
 end
 return false
end
function Auto.board(f,t)
 local char=player.Character
 local h=char and char:FindFirstChildOfClass(loadstring(base64decode("SHVtYW5vaWQ="))())
 local root=char and char:FindFirstChild(loadstring(base64decode("SHVtYW5vaWRSb290UGFydA=="))())
 if not root or not h or h.Health<=0 or h.SeatPart or f.seat.Occupant then
  return Auto.message(loadstring(base64decode("V2FpdGluZyBmb3IgdGhlIGRyaXZlciBzZWF0"))(),loadstring(base64decode("WW91ciBqZWVwIG11c3QgYmUgZW1wdHkgYXQgdGhlIHdoZWVsLg=="))(),loadstring(base64decode("d2FpdA=="))())
 end
 if f.seat.AssemblyLinearVelocity.Magnitude>1.2 then
  return Auto.message(loadstring(base64decode("V2FpdGluZyBmb3IgdGhlIGplZXA="))(),loadstring(base64decode("Qm9hcmRpbmcgc3RhcnRzIHdoZW4gdGhlIGplZXAgc3RvcHMu"))(),loadstring(base64decode("d2FpdA=="))())
 end
 local d=distance(root.Position,f.seat.Position)
 if d>5 then
  Auto.message(loadstring(base64decode("V2Fsa2luZyB0byB5b3VyIGplZXA="))(),loadstring(base64decode("SGVhZGluZyB0byB0aGUgZHJpdmVy4oCZcyBzaWRlLg=="))())
  if t<(f.walkAt or 0) or f.searching then return end
  f.walkAt=t+1.8 f.searching=true
  local path=game:GetService(loadstring(base64decode("UGF0aGZpbmRpbmdTZXJ2aWNl"))()):CreatePath({WaypointSpacing=6})
  local side=f.seat.CFrame.RightVector*(f.flipSide and 4 or -4)
  local goal=f.seat.Position+side
  task.spawn(function()
   local ok=pcall(function() path:ComputeAsync(root.Position,goal) end)
   if a.dead or not a.autoDrive or Auto.session~=f or f.car~=ownerCar() or h.SeatPart or f.seat.Occupant or player.Character~=char then f.searching=false return end
   if ok and path.Status==Enum.PathStatus.Success then
    local pts=path:GetWaypoints()
    for i,p in pts do
     if i==1 or distance(root.Position,p.Position)<1 then continue end
     if not a.autoDrive or Auto.session~=f or a.dead or not h.Parent or h.SeatPart or f.seat.Occupant or f.car~=ownerCar() then break end
     if distance(root.Position,f.seat.Position)<=5 then break end
     if p.Action==Enum.PathWaypointAction.Jump then h.Jump=true end
     f.walker=h
     h:MoveTo(p.Position)
     local untilT=os.clock()+1.6
     repeat task.wait(.08) until distance(root.Position,p.Position)<2 or os.clock()>untilT or a.dead or not a.autoDrive or h.SeatPart or Auto.session~=f
     if os.clock()>untilT then break end
    end
   else
    f.flipSide=not f.flipSide
    Auto.message(loadstring(base64decode("V2FpdGluZyBmb3IgYSBjbGVhciBwYXRo"))(),loadstring(base64decode("TW92ZSBjbG9zZXIgdG8gdGhlIGRyaXZlcuKAmXMgc2lkZS4="))(),loadstring(base64decode("d2FpdA=="))())
   end
   f.searching=false
  end)
  return
 end
 if t<(f.boardAt or 0) then return end
 f.boardAt=t+1.5
 Auto.message(loadstring(base64decode("Qm9hcmRpbmcgeW91ciBqZWVw"))(),loadstring(base64decode("V2FpdGluZyBmb3IgdGhlIERyaXZlIHByb21wdC4="))(),loadstring(base64decode("d2FpdA=="))())
 local cam=workspace.CurrentCamera
 if not cam then return end
 local before=cam.CFrame
 cam.CFrame=CFrame.lookAt(root.Position+up*2.4,f.seat.Position)
 local ok,pressed=pcall(Auto.pressDrive,{seat=f.seat,h=h,root=root},cam)
 cam.CFrame=before
 if not ok or not pressed then
  f.walker=h
  h:MoveTo(f.seat.Position-f.seat.CFrame.RightVector*3.2)
 end
end

local function abandon()
 local f=Auto.session
 if not f then return end
 Auto.session=nil
 a.paraWaiting=nil
 Auto.brake(f)
 Auto.release(f)
 for _,c in f.signals do c:Disconnect() end
 if f.walker and f.walker.Parent and not f.walker.SeatPart then f.walker:Move(Vector3.zero) end
end
function Auto.enable(on)
 if on and (a.dead or not a.canPress) then return end
 if on==a.autoDrive then return end
 a.autoDrive=on
 if on then ui.hideScene() else ui.restoreScene() end
 Auto.collision(on and ownerCar() or nil)
 abandon()
 Auto.progress=0
 if on then
  a.autoError=nil
  Auto.message(loadstring(base64decode("RmluZGluZyB5b3VyIGplZXA="))(),loadstring(base64decode("V2FpdGluZyBmb3IgeW91ciBhc3NpZ25lZCByb3V0ZS4="))(),loadstring(base64decode("d2FpdA=="))())
 else
  Auto.message(loadstring(base64decode("QXV0byBEcml2ZSBpcyBvZmY="))(),loadstring(base64decode("WW91ciBtYW51YWwgZmFyZSBzZXR0aW5ncyBhcmUgcmVzdG9yZWQu"))(),loadstring(base64decode("aWRsZQ=="))())
 end
 ui.refreshFarm()
end
local function session(r)
 local f={car=r.car,seat=r.seat,pv=r.pv,key=r.key,signals={},progress=0,speed=0}
 Auto.session=f
 local function stop()
  if Auto.session~=f or not a.autoDrive or not r.pv.Parent then return end
  local unloading=(tonumber(r.pv:GetAttribute(loadstring(base64decode("TnVtT2ZQYXNzR2V0dGluZ1VubG9hZGVk"))())) or 0)>0
  if unloading and f.phase==loadstring(base64decode("b3V0Ym91bmQ="))() then f.unloadPulse=true end
  if truth(r.pv:GetAttribute(loadstring(base64decode("TWF5UHVtYXBhcmE="))())) or unloading then
   f.stopSignal=true
   if f.phase==loadstring(base64decode("b3V0Ym91bmQ="))() then a.paraWaiting=true Auto.brake(f,true) end
  end
  f.next=0
 end
 for _,name in {loadstring(base64decode("TWF5UHVtYXBhcmE="))(),loadstring(base64decode("TnVtT2ZQYXNzR2V0dGluZ1VubG9hZGVk"))()} do
  table.insert(f.signals,r.pv:GetAttributeChangedSignal(name):Connect(stop))
 end
 return f
end
local function showRoute(r,x,f)
 Auto.count=x and x.count
 Auto.capacity=x and x.capacity
 if x and f and f.phase==loadstring(base64decode("b3V0Ym91bmQ="))() and f.tripCapacity then
  if x.count>f.tripCapacity or x.listed~=f.tripListed then
   f.tripCapacity=nil
  else
   Auto.capacity=f.tripCapacity
  end
 end
 Auto.from=f and f.from or (x and x.dest and other(r,x.dest)) or (r and r.first)
 Auto.to=f and f.to or (x and x.dest) or (r and r.second)
 Auto.progress=f and (f.arrival and 1 or f.progress) or 0
end
-- The automatic guide runs independently of the engine. Never toggle an idle engine on.
function Auto.engineOff(f)
 if not a.autoDrive or a.dead or not mySeat(f) then return end
 local control=gui:FindFirstChild(loadstring(base64decode("QS1DaGFzc2lzIEludGVyZmFjZQ=="))())
 local bound=child(control,loadstring(base64decode("Q2Fy"))())
 if not bound or bound.Value~=f.car then return end
 local ignition=child(control,loadstring(base64decode("SXNPbg=="))())
 if ignition and ignition:IsA(loadstring(base64decode("Qm9vbFZhbHVl"))()) and ignition.Value then
  ignition.Value=false
 end
 return control
end
local function roadReady(f,t,control)
 if not control then return loadstring(base64decode("V2FpdGluZyBmb3IgamVlcCBjb250cm9scw=="))() end
 local parking=child(control,loadstring(base64decode("VmFsdWVz"))(),loadstring(base64decode("UEJyYWtl"))())
 if not parking or not parking.Value then return end
 if t>=(f.parkAt or 0) then
  local item=control:FindFirstChild(loadstring(base64decode("UGFya2luZ0JyYWtl"))(),true)
  if item and item:IsA(loadstring(base64decode("R3VpQnV0dG9u"))()) and shown(item) and ready(item) then
   f.parkAt=t+2.5
   firesignal(item.MouseButton1Click)
  end
 end
 return loadstring(base64decode("UmVsZWFzZSB0aGUgcGFya2luZyBicmFrZQ=="))()
end
local function perform(f,r,x,t)
 local control=Auto.engineOff(f)
 if not mySeat(f) then
  Auto.brake(f)
  f.plan=nil
  return Auto.board(f,t)
 end
 f.rescueBlocked=x.queued or x.held or x.boarding or x.leaving or x.kicking or x.para
 x.chat=f.freshPara or Auto.chatStop(f)
 f.freshPara=nil
 local grounded=not f.motor or f.motor.parked
 if grounded or f.phase==loadstring(base64decode("dGVybWluYWw="))() or not f.phase then x.bayad=Auto.pendingBayad() end
 local op,goal=Auto.decide(f,r,x,t)
 if goal and grounded and x.bayad>3 then op=loadstring(base64decode("YmF5YWQ="))() goal=nil end
 a.paraWaiting=op==loadstring(base64decode("cGFyYQ=="))() or op==loadstring(base64decode("dW5sb2Fk"))()
 f.action=op
 showRoute(r,x,f)
 if not goal then
  Auto.brake(f,op==loadstring(base64decode("cGFyYQ=="))())
  if Auto.unsettled(f) and (op==loadstring(base64decode("am9pbg=="))() or op==loadstring(base64decode("c2lnbg=="))() or op==loadstring(base64decode("dHVybg=="))()) then
   return Auto.message(loadstring(base64decode("UHVsbGluZyBpbg=="))(),loadstring(base64decode("TGFuZGluZyBiZWZvcmUgdXNpbmcgdGhlIHRlcm1pbmFsLg=="))(),loadstring(base64decode("d2FpdA=="))())
  end
 end
 if op==loadstring(base64decode("YmF5YWQ="))() then
  local note=x.bayad==math.huge and loadstring(base64decode("UmVhZGluZyBwYXltZW50c+KApg=="))() or x.bayad..loadstring(base64decode("IHBlbmRpbmcg4oCiIExlYXZpbmcgYXQgMyBvciBmZXdlci4="))()
  return Auto.message(loadstring(base64decode("UHJvY2Vzc2luZyBiYXlhZA=="))(),note,loadstring(base64decode("d2FpdA=="))())
 elseif op==loadstring(base64decode("cGFyYQ=="))() then
  local state=loadstring(base64decode("V2FpdGluZyBmb3IgdGhlIHBhc3NlbmdlciB0byBnZXQgb2ZmLg=="))()
  if f.motor and f.motor.hoverReady and f.stop and not f.stop.land then
   state=f.stop.confirmed and loadstring(base64decode("Q2hlY2tpbmcgdGhlIHJvdXRlIGFmdGVyIHVubG9hZGluZy4="))() or loadstring(base64decode("SG9sZGluZyBhYm92ZSB0aGUgcm9hZCBmb3IgcGFzc2VuZ2Vycy4="))()
  elseif f.stop and f.stop.land and Auto.unsettled(f) then
   state=loadstring(base64decode("U2V0dGxpbmcgb250byB0aGUgcm9hZCBmb3IgcGFzc2VuZ2Vycy4="))()
  elseif Auto.unsettled(f) then
   state=(f.speed or 0)>.15 and loadstring(base64decode("Rm9sbG93aW5nIHRoZSByb3V0ZSB3aGlsZSBicmFraW5nLg=="))() or loadstring(base64decode("TG93ZXJpbmcgZm9yIHBhc3NlbmdlcnMu"))()
  end
  return Auto.message(loadstring(base64decode("UGFyYSBwbw=="))(),state,loadstring(base64decode("d2FpdA=="))())
 elseif op==loadstring(base64decode("Y2hlY2tpbmc="))() then
  return Auto.message(loadstring(base64decode("Q2hlY2tpbmcgc2VhdHM="))(),loadstring(base64decode("Q29uZmlybWluZyB0aGUgbGFzdCBwYXNzZW5nZXIgaGFzIGxlZnQu"))(),loadstring(base64decode("d2FpdA=="))())
 elseif op==loadstring(base64decode("Ym9hcmRpbmc="))() then
  if x.adjusted then return Auto.message(loadstring(base64decode("Q2hlY2tpbmcgZGVwYXJ0dXJl"))(),loadstring(base64decode("QWxsIHVzYWJsZSBzZWF0cyBhcmUgZmlsbGVkLg=="))(),loadstring(base64decode("d2FpdA=="))()) end
  return Auto.message(x.queued and loadstring(base64decode("SW4gdGhlIHF1ZXVl"))() or loadstring(base64decode("Qm9hcmRpbmc="))(),x.count>=x.capacity and loadstring(base64decode("RnVsbC4gV2FpdGluZyBmb3IgYm9hcmRpbmcgdG8gZmluaXNoLg=="))() or loadstring(base64decode("V2FpdGluZyBmb3IgdGhlIHJlbWFpbmluZyBwYXNzZW5nZXJzLg=="))(),loadstring(base64decode("d2FpdA=="))())
 elseif op==loadstring(base64decode("cmVsZWFzZQ=="))() then
  return Auto.message(loadstring(base64decode("V2FpdGluZyBmb3IgZGVwYXJ0dXJl"))(),loadstring(base64decode("VGhlIHRlcm1pbmFsIGhhc27igJl0IHJlbGVhc2VkIHlvdXIgamVlcCB5ZXQu"))(),loadstring(base64decode("d2FpdA=="))())
 elseif op==loadstring(base64decode("dW5sb2Fk"))() then
  return Auto.message(loadstring(base64decode("QXQg"))()..f.to,loadstring(base64decode("V2FpdGluZyBmb3IgdGhlIGxhc3QgcGFzc2VuZ2VyIHRvIGdldCBvZmYu"))(),loadstring(base64decode("d2FpdA=="))())
 elseif op==loadstring(base64decode("dHVybg=="))() then
  return Auto.message(loadstring(base64decode("U3RhcnRpbmcgdGhlIHJldHVybiB0cmlw"))(),loadstring(base64decode("TmV4dCBxdWV1ZSBhdCA="))()..f.from..loadstring(base64decode("Lg=="))())
 elseif op==loadstring(base64decode("c2lnbg=="))() then
  return Auto.setSign(f,r,t)
 elseif op==loadstring(base64decode("ZGlyZWN0aW9u"))() then
  return Auto.message(loadstring(base64decode("Q2hlY2sgdGhlIHNpZ25ib2FyZA=="))(),loadstring(base64decode("Q29uZmlybSB5b3VyIHBhc3NlbmdlcnPigJkgZGVzdGluYXRpb24gYmVmb3JlIGxlYXZpbmcu"))(),loadstring(base64decode("d2FpdA=="))())
 elseif op==loadstring(base64decode("am9pbg=="))() then
  return Auto.join(f,r,t)
 end
 if not goal then return end
 local waitFor=roadReady(f,t,control)
 if waitFor then
  Auto.brake(f)
  return Auto.message(waitFor,loadstring(base64decode("RHJpdmluZyByZXN1bWVzIHdoZW4gdGhlIGplZXAgaXMgcmVhZHku"))(),loadstring(base64decode("d2FpdA=="))())
 end
 local why=Auto.guide(f,r,goal,t)
 if why then
  Auto.brake(f)
  return Auto.message(why,loadstring(base64decode("V2FpdGluZyBmb3IgYSBjb25uZWN0ZWQgbGFuZSB0byB0aGUgdGVybWluYWwu"))(),loadstring(base64decode("d2FpdA=="))())
 end
 if f.obstacle then return Auto.message(f.obstacle,loadstring(base64decode("UGF1c2VkIHVudGlsIHRoZSBsYW5lIGlzIGNsZWFyLg=="))(),loadstring(base64decode("d2FpdA=="))()) end
 if f.merge then Auto.message(loadstring(base64decode("UmVqb2luaW5nIHRoZSByb2Fk"))(),loadstring(base64decode("Rm9sbG93aW5nIGEgY2hlY2tlZCBwYXRoIGJhY2sgdG8gdGhlIHJvdXRlLg=="))())
 elseif op==loadstring(base64decode("cGlja3Vw"))() then Auto.message(loadstring(base64decode("SGVhZGluZyB0byB0aGUgcXVldWU="))(),f.from..loadstring(base64decode("IHRlcm1pbmFs"))())
 elseif not f.motor or f.motor.parked or (f.motor.phase<.9) then Auto.message(loadstring(base64decode("TGlmdGluZyB0aGUgamVlcA=="))(),loadstring(base64decode("UmlzaW5nIA=="))()..(f.motor and not f.motor.parked and f.motor.lift or a.tweenHeight)..loadstring(base64decode("IHN0dWRzIGFib3ZlIHRoZSByb2FkLg=="))())
 else Auto.message(loadstring(base64decode("T24gdGhlIHJvYWQ="))(),math.round(f.speed or 0)..loadstring(base64decode("IHN0dWRzL3Mg4oCiIA=="))()..(Auto.contacts and Auto.contacts.airborne and loadstring(base64decode("Tm9jbGlwIG9u"))() or loadstring(base64decode("TGlmdGluZw=="))())..loadstring(base64decode("IOKAoiBMaXN0ZW5pbmcgZm9yIHBhcmEgcG8u"))()) end
end
-- Always wait for a fresh Auto Drive toggle after loading or replacing this worker.
local checkAt=0
local function tick(t,dt)
 if a.dead then return end
 local f=Auto.session
 if not a.autoDrive then
  if t>=checkAt and farm.Visible and panel.Visible then
   checkAt=t+.7
   local r=Auto.routeOf(ownerCar())
   showRoute(r,r and Auto.snapshot(r))
   ui.refreshFarm()
  end
  return
 end
 if a.landing or (old and old.landing) then
  return Auto.message(loadstring(base64decode("TGFuZGluZyB0aGUgamVlcA=="))(),loadstring(base64decode("V2FpdGluZyBmb3IgdGhlIHdoZWVscyB0byBzZXR0bGUu"))(),loadstring(base64decode("d2FpdA=="))())
 end
 if not f and t<checkAt then return end
 if f and f.phase==loadstring(base64decode("b3V0Ym91bmQ="))() and f.aim and t<(f.next or 0) and Auto.chatStop(f) then
  f.freshPara=true f.next=0
 end
 -- Check the assigned zone every frame during approach, even if the
 -- next guide update is still pending. Boarding checks remain authoritative.
 if f and f.aim and f.action==loadstring(base64decode("cGlja3Vw"))() and f.queueArea and f.queueArea.Parent and Auto.insideQueue(f,f.queueArea,f.seat.Position) then f.next=0 end
 if f and f.aim and distance(f.seat.Position,f.aim)<math.max(7,(f.speed or 0)*.19+6) then f.next=0 end
 if not f or t>=(f.next or 0) then
  checkAt=t+.25
  local c=ownerCar()
  local r=Auto.routeOf(c)
  Auto.collision(r and (r.key==loadstring(base64decode("R3VpZ3VpbnRvIC0gQnVsYWthbg=="))() or r.key==loadstring(base64decode("QnVsYWthbiAtIEd1aWd1aW50bw=="))()) and c or nil)
  if f and (not r or f.car~=r.car or f.pv~=r.pv or f.seat~=r.seat or f.key~=r.key) then
   abandon() f=nil
   if a.landing then return end
  end
  if not r then
   showRoute()
   if not c then return Auto.message(loadstring(base64decode("V2FpdGluZyBmb3IgeW91ciBqZWVw"))(),loadstring(base64decode("U3Bhd24geW91ciBvd24gamVlcCB0byBzdGFydCBBdXRvIERyaXZlLg=="))(),loadstring(base64decode("d2FpdA=="))()) end
   return Auto.message(loadstring(base64decode("Q2hlY2tpbmcgeW91ciByb3V0ZQ=="))(),loadstring(base64decode("V2FpdGluZyBmb3IgdGhlIGFzc2lnbmVkIHRlcm1pbmFscyB0byBsb2FkLg=="))(),loadstring(base64decode("d2FpdA=="))())
  end
  if r.key~=loadstring(base64decode("R3VpZ3VpbnRvIC0gQnVsYWthbg=="))() and r.key~=loadstring(base64decode("QnVsYWthbiAtIEd1aWd1aW50bw=="))() then
   Auto.collision(nil)
   return Auto.message(loadstring(base64decode("Um91dGUgdW5hdmFpbGFibGU="))(),loadstring(base64decode("Q2hvb3NlIGEgQnVsYWthbiAtIEd1aWd1aW50byBqZWVwIHRvIHN0YXJ0Lg=="))(),loadstring(base64decode("d2FpdA=="))())
  end
  local x=Auto.snapshot(r)
  if not x then
   if f then
    f.vacantAt=nil
    if f.stop then f.stop.clear=nil end
   end
   Auto.brake(f)
   Auto.coast(f,dt)
   return Auto.message(loadstring(base64decode("UmVhZGluZyBzZWF0cw=="))(),loadstring(base64decode("V2FpdGluZyBmb3IgdGhlIHBhc3NlbmdlciBjb3VudC4="))(),loadstring(base64decode("d2FpdA=="))())
  end
  f=f or session(r)
  f.next=t+.12
  showRoute(r,x,f)
  perform(f,r,x,t)
  f.queueArea=r.box[f.from]
 end
 if f and f.aim then Auto.drive(f,dt,t) end
 if f and not f.aim and f.motor then Auto.coast(f,dt) end
end
listen(run.Heartbeat,function(dt)
 local ok,err=pcall(tick,os.clock(),dt)
 if ok then return end
 a.autoError=tostring(err)
 checkAt=os.clock()+1
 local f=Auto.session
 if f then f.next=checkAt Auto.brake(f) Auto.release(f) end
 Auto.message(loadstring(base64decode("UmVjaGVja2luZyB5b3VyIGplZXA="))(),loadstring(base64decode("V2FpdGluZyBmb3Igcm91dGUgZGF0YSB0byByZXR1cm4u"))(),loadstring(base64decode("d2FpdA=="))())
end)
end

task.spawn(function()
 while not a.dead do
  save(a)
  task.wait(.5)
 end
end)
return a.stop

end
return startHub()
end
WcRquQ52(YrRx8)
end)(...)
