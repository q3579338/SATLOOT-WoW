-- A strict subset of WoW widgets for offline interaction and layout tests.
local methods = {}
local function node(kind, name, parent, layer, font)
  local self = setmetatable({kind=kind,name=name,parent=parent,layer=layer,font=font,children={},
    hooks={},shown=true,level=parent and parent.level+1 or 0,scale=1}, {__index=methods})
  if name then _G[name]=self end
  if parent then table.insert(parent.children,self) end
  return self
end
function methods:CreateFontString(name,layer,font) return node("FontString",name,self,layer,font) end
function methods:CreateTexture(name,layer,_,sub)
  local t=node("Texture",name,self,layer)
  t.sub=sub
  return t
end
function methods:SetSize(w,h) assert(w>0 and h>0); self.w=w; self.h=h end
function methods:GetWidth() return self.w end
function methods:GetHeight() return self.h end
function methods:SetHeight(h) self.h=h end
function methods:SetScale(s) self.scale=s end
function methods:GetCenter() return self.cx or UIParent.w-190, self.cy or UIParent.h/2-62 end
function methods:SetAllPoints(parent) self.all=parent end
function methods:SetPoint(pt,parent,rp,x,y)
  assert(pt and parent and rp and type(x)=="number" and type(y)=="number")
  self.point={pt,parent,rp,x,y}
end
function methods:ClearAllPoints() self.point=nil end
function methods:GetPoint(_) return unpack(self.point) end
function methods:SetFrameLevel(l) self.level=l end
function methods:GetFrameLevel() return self.level end
function methods:SetFrameStrata(s) self.strata=s end
function methods:SetClampedToScreen(v) self.clamped=v end
function methods:SetMovable(v) self.movable=v end
function methods:StartMoving() assert(self.movable); self.moving=true end
function methods:StopMovingOrSizing() self.moving=false end
function methods:SetUserPlaced(v) self.userPlaced=v end
function methods:EnableMouse(v) self.mouse=v end
function methods:IsMouseOver() return self.over==true end
function methods:SetPassThroughButtons(...) self.passThrough={...} end
function methods:EnableMouseWheel(v) self.wheel=v end
function methods:RegisterForDrag(...) self.drag={...} end
function methods:RegisterForClicks(...) self.clicks={...} end
function methods:SetScript(k,func) self.hooks[k]=func end
function methods:Run(k,...) if self.hooks[k] then return self.hooks[k](self,...) end end
function methods:IsShown() return self.shown end
function methods:Show() if not self.shown then self.shown=true; self:Run("OnShow") end end
function methods:Hide() if self.shown then self.shown=false; self:Run("OnHide") end end
function methods:SetColorTexture(...) self.color={...} end
function methods:SetTexture(v) self.texture=v end
function methods:SetDrawLayer(layer,sub) self.layer=layer; self.sub=sub end
function methods:SetVertexColor(...) self.color={...} end
function methods:SetJustifyH(v) self.align=v end
function methods:SetJustifyV(v) self.valign=v end
function methods:SetWordWrap(v) self.wrap=v end
function methods:SetAutoFocus(v) self.autofocus=v end
function methods:SetNumeric(v) self.numeric=v end
function methods:SetMaxLetters(v) self.max=v end
function methods:SetFontObject(v) assert(v); self.font=v end
function methods:GetFont() return self.face or "Fonts\\ARKai_T.ttf", self.fontsize or 14,"" end
function methods:SetFont(face,size,flags)
  if fontUnavailable and face=="Fonts\\ARHei.ttf" then return false end
  assert(face and size>=9 and size<=18)
  self.face,self.fontsize,self.fontflags=face,size,flags
  return true
end
function methods:ClearFocus() self.focused=false end
function methods:SetText(v) self.text=tostring(v); self:Run("OnTextChanged",false) end
function methods:GetText() return self.text or "" end
function methods:FindButton(s)
  for _,child in ipairs(self.children) do
    if child.caption and child.caption.text==s then return child end
  end
  error("Missing button: "..s)
end
function methods:Click(which) self:Run("OnClick",which or "LeftButton") end
UIParent=node("Frame","UIParent")
UIParent:SetSize(1440,850)
CreateFrame=function(kind,name,parent) return node(kind,name,parent or UIParent) end
GameFontHighlight, ChatFontNormal, UISpecialFrames="GameFontHighlight","ChatFontNormal",{}
GameTooltip={SetOwner=function(self,w) self.owner=w end, IsOwned=function(self,w) return self.owner==w end,
  SetText=function(self,text) self.title=text end,AddLine=function() end,Show=function() end,
  Hide=function(self) self.owner=nil end}
IsShiftKeyDown=function() return shift end
ChatFrame_OpenChat=function(txt) draft=txt end
C_Timer.NewTimer=function(delay,callback)
  local handle={Cancel=function(self) self.stop=true end}
  C_Timer.After(delay,function() if not handle.stop then callback() end end)
  return handle
end
function enterWorld()
  events.OnEvent(frame,"PLAYER_ENTERING_WORLD",true)
  advance(1)
end
function click(f,text) f:FindButton(text):Click() end
function find(term)
  local e=SATLOOTStockPanel.input
  e:SetText(term)
  e:Run("OnEnterPressed")
end
function assertPrivate()
  assert(#sent==0 and not draft and WoWStockVoiceSettings.sender=="Player-1")
end
