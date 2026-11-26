if not game:IsLoaded() then game.Loaded:Wait() end
local P=game:GetService("Players")
local RS=game:GetService("RunService")
local L=game:GetService("Lighting")
local TS=game:GetService("TeleportService")
local W=game:GetService("Workspace")
local Rep=game:GetService("ReplicatedStorage")
local CG=game:GetService("CoreGui")
local HS=game:GetService("HttpService")
local St=game:GetService("Stats")
local UIS=game:GetService("UserInputService")
local SG=game:GetService("StarterGui")
local LP=P.LocalPlayer
while not LP do task.wait() LP=P.LocalPlayer end

local function GuiRoot()
    local ok,h=pcall(function() return gethui and gethui() end)
    if ok and h then return h end
    if pcall(function() return CG.Name end) then return CG end
    return LP:WaitForChild("PlayerGui")
end

pcall(function() RS:UnbindFromRenderStep("KitPvP_AimbotLock") end)
for _,r in ipairs({GuiRoot(),CG,LP:FindFirstChild("PlayerGui")}) do
    if r then local o=r:FindFirstChild("ProHub_Overlay") if o then pcall(function() o:Destroy() end) end end
end

local WindUI=nil
for _,u in ipairs({"https://github.com/Footagesus/WindUI/releases/latest/download/main.lua","https://raw.githubusercontent.com/Footagesus/WindUI/main/dist/main.lua"}) do
    local ok,res=pcall(function() return loadstring(game:HttpGet(u))() end)
    if ok and res then WindUI=res break end
end
if not WindUI then pcall(function() SG:SetCore("SendNotification",{Title="ProHub",Text="Ошибка загрузки WindUI",Duration=5}) end) return end

local Themes={
    ["Pitch Black"]={"#000000","#050505","#1C1C1C","#FFFFFF","#0D0D0D","#1A1A1A","#000000"},
    ["Midnight"]={"#1E293B","#090D16","#1E293B","#38BDF8","#111827","#1E293B","#38BDF8"},
    ["Crimson"]={"#DC2626","#0D0707","#7F1D1D","#EF4444","#180C0C","#DC2626","#DC2626"},
    ["Amethyst"]={"#9333EA","#0B0712","#581C87","#A855F7","#140D21","#9333EA","#9333EA"},
    ["Emerald"]={"#10B981","#060E0B","#065F46","#34D399","#0B1914","#10B981","#10B981"},
    ["Ocean"]={"#0284C7","#060C12","#075985","#38BDF8","#0B1622","#0284C7","#0284C7"},
    ["Amber"]={"#D97706","#0F0B05","#78350F","#FBBF24","#1C1409","#D97706","#D97706"},
    ["Rose"]={"#E11D48","#100609","#881337","#FB7185","#1D0B11","#E11D48","#E11D48"},
    ["Cyberpunk"]={"#EAB308","#0A0910","#06B6D4","#FACC15","#141221","#06B6D4","#06B6D4"},
    ["Sakura"]={"#F472B6","#12080E","#9D174D","#F9A8D4","#1F0E18","#F472B6","#F472B6"},
    ["Obsidian Gold"]={"#CA8A04","#080808","#854D0E","#FDE047","#121212","#CA8A04","#EAB308"},
    ["Arctic Frost"]={"#0EA5E9","#071018","#0369A1","#7DD3FC","#0D1C29","#0EA5E9","#38BDF8"},
    ["Toxic Lime"]={"#65A30D","#080E05","#3F6212","#A3E635","#101A0A","#65A30D","#84CC16"},
    ["Blood Moon"]={"#991B1B","#0A0404","#7F1D1D","#F87171","#160808","#991B1B","#B91C1C"},
    ["Sunset"]={"#EA580C","#120805","#9A3412","#FB923C","#1F0F09","#EA580C","#F97316"},
    ["Phantom Violet"]={"#6366F1","#080814","#3730A3","#818CF8","#101024","#6366F1","#6366F1"}
}
local Palette={
    ["White"]=Color3.fromRGB(255,255,255),["Black"]=Color3.fromRGB(15,15,15),["Red"]=Color3.fromRGB(239,68,68),
    ["Crimson"]=Color3.fromRGB(185,28,28),["Orange"]=Color3.fromRGB(249,115,22),["Yellow"]=Color3.fromRGB(250,204,21),
    ["Gold"]=Color3.fromRGB(234,179,8),["Lime"]=Color3.fromRGB(132,204,22),["Green"]=Color3.fromRGB(34,197,94),
    ["Emerald"]=Color3.fromRGB(16,185,129),["Mint"]=Color3.fromRGB(52,211,153),["Cyan"]=Color3.fromRGB(6,182,212),
    ["Sky Blue"]=Color3.fromRGB(56,189,248),["Blue"]=Color3.fromRGB(59,130,246),["Navy"]=Color3.fromRGB(30,64,175),
    ["Indigo"]=Color3.fromRGB(99,102,241),["Purple"]=Color3.fromRGB(168,85,247),["Violet"]=Color3.fromRGB(139,92,246),
    ["Magenta"]=Color3.fromRGB(217,70,239),["Pink"]=Color3.fromRGB(244,114,182),["Rose"]=Color3.fromRGB(244,63,94),
    ["Brown"]=Color3.fromRGB(146,64,14),["Gray"]=Color3.fromRGB(156,163,175),["Silver"]=Color3.fromRGB(226,232,240)
}
local ColorNames={"White","Black","Red","Crimson","Orange","Yellow","Gold","Lime","Green","Emerald","Mint","Cyan","Sky Blue","Blue","Navy","Indigo","Purple","Violet","Magenta","Pink","Rose","Brown","Gray","Silver"}
local EffectColorNames={"White","Rainbow","Black","Red","Crimson","Orange","Yellow","Gold","Lime","Green","Emerald","Mint","Cyan","Sky Blue","Blue","Navy","Indigo","Purple","Violet","Magenta","Pink","Rose","Brown","Gray","Silver"}

for name,t in pairs(Themes) do
    pcall(function() WindUI:AddTheme({Name=name,Accent=t[1],Dialog=t[2],Outline=t[3],Text="#FFFFFF",Placeholder="#8A8A8A",Background=t[2],Button=t[5],Icon=t[4],Toggle=t[6],Slider=t[6],Checkbox=t[6],PanelBackground=t[2],ElementBackground=t[5],WindowBackground=t[2],WindowShadow="#000000"}) end)
end

local S={
    AutoTotem=false,TotemHealth=0,
    Aimbot=false,AimMode="To The Nearest Player",AimPriority="No Ignore Walls",
    AimDistance=35,AimSmooth=1,AimPart="Torso",AimFlickRelease=true,
    TargetEsp=false,TargetEspStyle="Ромб",TargetEspColor="Rainbow",
    TargetHud=false,PinTargetHud=false,Skybox=false,SkyStyle="Cloudy Horizon",Shaders=false,MotionBlur=false,MotionBlurStrength=0.5,
    NoLag=false,FpsBoost=false,FovOn=false,Fov=70,Circle=false,CircleColor="White",Rainbow=false,CircleSize=300,
    Crosshair=false,RainbowCrosshair=false,CrosshairStyle="Plus",CrosshairColor="White",CrosshairSize=14,
    Speed=16,JumpPower=50,Fly=false,Bhop=false,BhopPower=3,
    Watermark=false,PinWatermark=false,WatermarkTransparency=15,UnlockFps=false,OptimizePing=false,
    ShowMessages=true,ShowComments=false,Theme="Pitch Black",PlateIcon="zap"
}

local Unloaded,Conns,PlayingReplay=false,{},false
local function Track(c) if c then table.insert(Conns,c) end return c end
local function Notify(m,d) if not Unloaded and S.ShowMessages then pcall(function() WindUI:Notify({Title="ProHub",Content=m,Duration=d or 2.5}) end) end end

local Window=WindUI:CreateWindow({
    Title="ProHub",Icon="zap",Author="PvP 1.8",Size=UDim2.fromOffset(550,410),Transparent=true,Theme="Pitch Black",Resizable=true,SideBarWidth=165,
    OpenButton={Title="ProHub",Icon="zap",CornerRadius=UDim.new(1,0),StrokeThickness=2,Color=ColorSequence.new(Color3.new(0,0,0),Color3.new(0,0,0)),OnlyMobile=false,Enabled=true,Draggable=true}
})

local OGui=Instance.new("ScreenGui",GuiRoot())
OGui.Name,OGui.IgnoreGuiInset,OGui.ResetOnSpawn,OGui.DisplayOrder="ProHub_Overlay",true,false,998
local env=(type(getgenv)=="function" and getgenv()) or _G

-- Watermark
local savedWm=env.ProHub_WmPos
local WmFrame=Instance.new("Frame",OGui)
WmFrame.Name,WmFrame.AnchorPoint="ProHub_Watermark",Vector2.new(0,0)
WmFrame.Position=UDim2.fromOffset(savedWm and savedWm.X or 48,savedWm and savedWm.Y or 54)
WmFrame.Size,WmFrame.AutomaticSize,WmFrame.BackgroundColor3,WmFrame.BackgroundTransparency,WmFrame.BorderSizePixel,WmFrame.Visible,WmFrame.Active=UDim2.fromOffset(0,28),Enum.AutomaticSize.X,Color3.fromHex("#050505"),0.15,0,false,true
Instance.new("UICorner",WmFrame).CornerRadius=UDim.new(0,8)
local WmStroke=Instance.new("UIStroke",WmFrame)
WmStroke.Color,WmStroke.Thickness,WmStroke.ApplyStrokeMode=Color3.fromRGB(45,45,45),1.5,Enum.ApplyStrokeMode.Border
local WmPad=Instance.new("UIPadding",WmFrame) WmPad.PaddingLeft,WmPad.PaddingRight=UDim.new(0,10),UDim.new(0,11)
local WmLayout=Instance.new("UIListLayout",WmFrame)
WmLayout.FillDirection,WmLayout.HorizontalAlignment,WmLayout.VerticalAlignment,WmLayout.SortOrder,WmLayout.Padding=Enum.FillDirection.Horizontal,Enum.HorizontalAlignment.Left,Enum.VerticalAlignment.Center,Enum.SortOrder.LayoutOrder,UDim.new(0,6)

local function MakeWmText(txt,font,col,order)
    local l=Instance.new("TextLabel",WmFrame)
    l.BackgroundTransparency,l.AutomaticSize,l.Size,l.Font,l.TextSize,l.TextColor3,l.Text,l.LayoutOrder=1,Enum.AutomaticSize.X,UDim2.fromOffset(0,28),font,12,col,txt,order
    return l
end
local WmTitle=MakeWmText("ProHub",Enum.Font.GothamBold,Color3.new(1,1,1),1)
MakeWmText("|",Enum.Font.Gotham,Color3.fromRGB(115,115,125),2)
MakeWmText(LP.Name,Enum.Font.GothamMedium,Color3.fromRGB(220,220,230),3)
MakeWmText("|",Enum.Font.Gotham,Color3.fromRGB(115,115,125),4)
local WmFps=MakeWmText("60 FPS",Enum.Font.GothamBold,Color3.new(1,1,1),5)
MakeWmText("|",Enum.Font.Gotham,Color3.fromRGB(115,115,125),6)
local WmPing=MakeWmText("0 ms",Enum.Font.GothamBold,Color3.new(1,1,1),7)

local function ApplyWatermarkTransparency(pct)
    pct=math.clamp(tonumber(pct) or 15,0,100)
    S.WatermarkTransparency=pct
    WmFrame.BackgroundTransparency=pct/100
    WmStroke.Transparency=math.clamp((pct/100)*0.85,0,1)
end
ApplyWatermarkTransparency(15)

local function ClampWatermarkPos()
    local cam=W.CurrentCamera
    local vw,vh=cam and cam.ViewportSize.X or 1280,cam and cam.ViewportSize.Y or 720
    local nx=math.clamp(WmFrame.Position.X.Offset,10,math.max(10,vw-math.max(WmFrame.AbsoluteSize.X,180)-10))
    local ny=math.clamp(WmFrame.Position.Y.Offset,10,math.max(10,vh-math.max(WmFrame.AbsoluteSize.Y,28)-10))
    WmFrame.Position=UDim2.fromOffset(nx,ny)
    env.ProHub_WmPos={X=nx,Y=ny}
end

local wmDrag,wmStart,wmPos=false,nil,nil
Track(WmFrame.InputBegan:Connect(function(i) if not S.PinWatermark and (i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch) then wmDrag,wmStart,wmPos=true,i.Position,WmFrame.Position end end))
Track(UIS.InputChanged:Connect(function(i)
    if wmDrag and not S.PinWatermark and (i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch) then
        local d=i.Position-wmStart
        local cam=W.CurrentCamera
        local nx=math.clamp(wmPos.X.Offset+d.X,10,cam and math.max(10,cam.ViewportSize.X-WmFrame.AbsoluteSize.X-10) or 1200)
        local ny=math.clamp(wmPos.Y.Offset+d.Y,10,cam and math.max(10,cam.ViewportSize.Y-WmFrame.AbsoluteSize.Y-10) or 600)
        WmFrame.Position=UDim2.fromOffset(nx,ny)
        env.ProHub_WmPos={X=nx,Y=ny}
    end
end))
Track(UIS.InputEnded:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then wmDrag=false end end))

-- Target HUD
local savedTh=env.ProHub_ThPos
local ThFrame=Instance.new("Frame",OGui)
ThFrame.Name,ThFrame.AnchorPoint="ProHub_TargetHUD",Vector2.new(0.5,0)
ThFrame.Position=savedTh and UDim2.fromOffset(savedTh.X,savedTh.Y) or UDim2.new(0.5,0,0.68,0)
ThFrame.Size,ThFrame.BackgroundColor3,ThFrame.BackgroundTransparency,ThFrame.BorderSizePixel,ThFrame.Visible,ThFrame.Active=UDim2.fromOffset(210,56),Color3.fromHex("#050505"),0.12,0,false,true
Instance.new("UICorner",ThFrame).CornerRadius=UDim.new(0,10)
local ThStroke=Instance.new("UIStroke",ThFrame) ThStroke.Color,ThStroke.Thickness,ThStroke.ApplyStrokeMode=Color3.fromRGB(45,45,45),1.6,Enum.ApplyStrokeMode.Border
local ThAvatar=Instance.new("ImageLabel",ThFrame) ThAvatar.Position,ThAvatar.Size,ThAvatar.BackgroundColor3,ThAvatar.BorderSizePixel=UDim2.fromOffset(8,8),UDim2.fromOffset(40,40),Color3.fromRGB(22,22,28),0
Instance.new("UICorner",ThAvatar).CornerRadius=UDim.new(0,8)
local ThName=Instance.new("TextLabel",ThFrame) ThName.Position,ThName.Size,ThName.BackgroundTransparency,ThName.Font,ThName.TextSize,ThName.TextColor3,ThName.TextXAlignment,ThName.TextTruncate=UDim2.fromOffset(56,7),UDim2.fromOffset(144,16),1,Enum.Font.GothamBold,13,Color3.new(1,1,1),Enum.TextXAlignment.Left,Enum.TextTruncate.AtEnd
local ThSub=Instance.new("TextLabel",ThFrame) ThSub.Position,ThSub.Size,ThSub.BackgroundTransparency,ThSub.Font,ThSub.TextSize,ThSub.TextColor3,ThSub.TextXAlignment=UDim2.fromOffset(56,23),UDim2.fromOffset(144,13),1,Enum.Font.GothamMedium,11,Color3.fromRGB(185,185,195),Enum.TextXAlignment.Left
local ThBarBg=Instance.new("Frame",ThFrame) ThBarBg.Position,ThBarBg.Size,ThBarBg.BackgroundColor3,ThBarBg.BorderSizePixel=UDim2.fromOffset(56,40),UDim2.fromOffset(144,8),Color3.fromRGB(30,30,36),0
Instance.new("UICorner",ThBarBg).CornerRadius=UDim.new(1,0)
local ThBarFill=Instance.new("Frame",ThBarBg) ThBarFill.Size,ThBarFill.BackgroundColor3,ThBarFill.BorderSizePixel=UDim2.fromScale(1,1),Color3.fromRGB(34,197,94),0
Instance.new("UICorner",ThBarFill).CornerRadius=UDim.new(1,0)

local thDrag,thStart,thPos=false,nil,nil
Track(ThFrame.InputBegan:Connect(function(i) if not S.PinTargetHud and (i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch) then thDrag,thStart,thPos=true,i.Position,ThFrame.Position end end))
Track(UIS.InputChanged:Connect(function(i)
    if thDrag and not S.PinTargetHud and (i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch) then
        local d=i.Position-thStart
        ThFrame.Position=UDim2.new(thPos.X.Scale,thPos.X.Offset+d.X,thPos.Y.Scale,thPos.Y.Offset+d.Y)
        env.ProHub_ThPos={X=ThFrame.AbsolutePosition.X+(ThFrame.AbsoluteSize.X*0.5),Y=ThFrame.AbsolutePosition.Y}
    end
end))
Track(UIS.InputEnded:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then thDrag=false end end))

local function ApplyPlateIcon(iconName)
    iconName=iconName or S.PlateIcon or "zap"
    S.PlateIcon=iconName
    local stroke=Color3.fromHex((Themes[S.Theme] or Themes["Pitch Black"])[7])
    pcall(function() if Window.EditOpenButton then Window:EditOpenButton({Title="ProHub",Icon=iconName,CornerRadius=UDim.new(1,0),Color=ColorSequence.new(stroke,stroke),StrokeThickness=2}) end end)
    task.spawn(function()
        task.wait(0.06)
        local okIc,icData=pcall(function() return WindUI.Creator and WindUI.Creator.Icon and WindUI.Creator.Icon(iconName) end)
        for _,r in ipairs({GuiRoot(),CG,LP:FindFirstChild("PlayerGui")}) do
            if r then for _,d in ipairs(r:GetDescendants()) do
                if d:IsA("TextLabel") and d.Text=="ProHub" and d.Parent then
                    local img=d.Parent:FindFirstChildOfClass("ImageLabel")
                    if img and okIc and type(icData)=="table" and icData.Image then
                        img.Image=icData.Image
                        if icData.ImageRectSize then img.ImageRectSize=icData.ImageRectSize end
                        if icData.ImageRectPosition then img.ImageRectOffset=icData.ImageRectPosition end
                    end
                end
            end end
        end
    end)
end

local function ApplyThemeVisuals(name)
    local t=Themes[name] or Themes["Pitch Black"]
    local bg,accent,stroke=Color3.fromHex(t[2]),Color3.fromHex(t[4]),Color3.fromHex(t[7])
    WmFrame.BackgroundColor3,WmStroke.Color,WmTitle.TextColor3=bg,(name=="Pitch Black") and Color3.fromRGB(45,45,45) or stroke,accent
    ThFrame.BackgroundColor3,ThStroke.Color=bg,(name=="Pitch Black") and Color3.fromRGB(45,45,45) or stroke
    ApplyPlateIcon(S.PlateIcon)
end
ApplyThemeVisuals("Pitch Black")

local CombatTab=Window:Tab({Title="Combat",Icon="swords"})
local VisualsTab=Window:Tab({Title="Visuals",Icon="eye"})
local PlayerTab=Window:Tab({Title="Player",Icon="user"})
local MiscTab=Window:Tab({Title="Misc",Icon="wrench"})
local SettingsTab=Window:Tab({Title="Settings",Icon="settings"})
local UI,TitleDescMap={},{}

local function RegDesc(title,el,text) if title and text and text~="" then TitleDescMap[title]=text end return el end
local function ApplyComments(show)
    S.ShowComments=show
    for _,r in ipairs({GuiRoot(),CG,LP:FindFirstChild("PlayerGui")}) do
        if r then for _,lbl in ipairs(r:GetDescendants()) do
            if lbl:IsA("TextLabel") and TitleDescMap[lbl.Text] then
                local holder=lbl.Parent
                if holder and holder:IsA("GuiObject") then
                    local custom=holder:FindFirstChild("PH_CustomComment")
                    if show then
                        if not custom then
                            custom=Instance.new("TextLabel",holder)
                            custom.Name,custom.BackgroundTransparency,custom.AutomaticSize="PH_CustomComment",1,Enum.AutomaticSize.Y
                            custom.Size,custom.Position=UDim2.new(1,0,0,0),UDim2.fromOffset(0,lbl.AbsoluteSize.Y>0 and (lbl.AbsoluteSize.Y+2) or 19)
                            custom.Font,custom.TextSize,custom.TextColor3=Enum.Font.Gotham,11,Color3.fromRGB(165,165,175)
                            custom.TextXAlignment,custom.TextWrapped,custom.LayoutOrder=Enum.TextXAlignment.Left,true,lbl.LayoutOrder+1
                        end
                        custom.Text,custom.Visible=TitleDescMap[lbl.Text],true
                    elseif custom then custom:Destroy() end
                end
            end
        end end
    end
end

local function CharParts(p)
    p=p or LP
    local c=p.Character
    if not c then return nil end
    return c,c:FindFirstChildOfClass("Humanoid"),c:FindFirstChild("HumanoidRootPart") or c:FindFirstChild("Torso") or c:FindFirstChild("UpperTorso") or c.PrimaryPart
end

local function IsValidTarget(p)
    if not p or p==LP then return false end
    local c,h,hrp=CharParts(p)
    return c and h and hrp and h.Health>0 and not c:FindFirstChildOfClass("ForceField")
end

local function ValidEnemies(maxD)
    local _,_,myHrp=CharParts(LP)
    if not myHrp then return {} end
    local list={}
    for _,p in ipairs(P:GetPlayers()) do
        if IsValidTarget(p) then
            local _,_,hrp=CharParts(p)
            local d=(hrp.Position-myHrp.Position).Magnitude
            if d<=maxD then table.insert(list,{p=p,d=d,hrp=hrp}) end
        end
    end
    table.sort(list,function(a,b) return a.d<b.d end)
    return list
end

local OffhandRemotes={}
for _,v in ipairs(Rep:GetDescendants()) do
    if v:IsA("RemoteEvent") or v:IsA("RemoteFunction") then
        local n=v.Name:lower()
        if n:find("offhand") or n:find("left") or n:find("totem") or n:find("equip") or n:find("slot") or n:find("swap") or n:find("hand") or n:find("inv") then table.insert(OffhandRemotes,v) end
    end
end

local CurrentTargetPos,LockedAimPlayer,UnmagnetizeUntil,ActiveCameraTouch,SwipeAccum,SwipeWindowStart,AimHookGuard=nil,nil,0,nil,Vector2.zero,0,false
local HudTargetPlayer,HudTargetTick=nil,0

UI.AutoTotem=RegDesc("Auto Totem",CombatTab:Toggle({Title="Auto Totem",Value=false,Callback=function(v) S.AutoTotem=v end}),"Мгновенный свап тотема в левую руку")
UI.TotemHealth=RegDesc("Totem Health %",CombatTab:Slider({Title="Totem Health %",Step=5,Value={Min=0,Max=90,Default=0},Callback=function(v) S.TotemHealth=tonumber(v) or 0 end}),"0% = всегда в левой руке, >0% = брать при низком HP")
UI.Aimbot=RegDesc("Aimbot",CombatTab:Toggle({Title="Aimbot",Value=false,Callback=function(v) S.Aimbot=v if not v then CurrentTargetPos,LockedAimPlayer,UnmagnetizeUntil,SwipeAccum=nil,nil,0,Vector2.zero end end}),"Магнитная наводка камеры")
UI.AimMode=CombatTab:Dropdown({Title="Aimbot Mode",Values={"To The Nearest Player","To Crosshair","Target Lock"},Value="To The Nearest Player",Multi=false,AllowNone=false,Callback=function(v) S.AimMode=v LockedAimPlayer=nil end})
UI.AimPriority=CombatTab:Dropdown({Title="Aimbot Priority",Values={"No Ignore Walls","Ignore Walls"},Value="No Ignore Walls",Multi=false,AllowNone=false,Callback=function(v) S.AimPriority=v end})
UI.AimDistance=RegDesc("Aimbot Distance",CombatTab:Slider({Title="Aimbot Distance",Step=1,Value={Min=5,Max=120,Default=35},Callback=function(v) S.AimDistance=tonumber(v) or 35 end}),"Дистанция действия аимбота")
UI.AimSmooth=RegDesc("Aimbot Smoothness",CombatTab:Slider({Title="Aimbot Smoothness",Step=0.05,Value={Min=0.1,Max=1,Default=1},Callback=function(v) S.AimSmooth=math.clamp(tonumber(v) or 1,0.1,1) end}),"Плавность магнита (0.1 - 1)")
UI.AimPart=CombatTab:Dropdown({Title="Aimbot Part",Values={"Torso","Head","Smart"},Value="Torso",Multi=false,AllowNone=false,Callback=function(v) S.AimPart=v end})
UI.AimFlickRelease=RegDesc("Aimbot Flick Release",CombatTab:Toggle({Title="Aimbot Flick Release",Value=true,Callback=function(v) S.AimFlickRelease=v end}),"Отмагничивание при резком взмахе")

local function IsStrongFlickAway(swipeVec)
    if not CurrentTargetPos then return false end
    local cam=W.CurrentCamera
    if not cam then return true end
    local sp,onScreen=cam:WorldToViewportPoint(CurrentTargetPos)
    if not onScreen or sp.Z<=0 then return true end
    local toTarget=Vector2.new(sp.X-(cam.ViewportSize.X*0.5),sp.Y-(cam.ViewportSize.Y*0.5))
    return toTarget.Magnitude<18 or swipeVec.Unit:Dot(toTarget.Unit)<=0.15
end

Track(UIS.InputBegan:Connect(function(inp,gp) if inp.UserInputType==Enum.UserInputType.Touch and not gp then ActiveCameraTouch,SwipeAccum,SwipeWindowStart=inp,Vector2.zero,tick() end end))
Track(UIS.InputEnded:Connect(function(inp) if inp==ActiveCameraTouch then ActiveCameraTouch,SwipeAccum=nil,Vector2.zero end end))
Track(UIS.InputChanged:Connect(function(inp)
    if not S.Aimbot or not S.AimFlickRelease or not CurrentTargetPos then return end
    local isSwipe=(inp.UserInputType==Enum.UserInputType.Touch and inp==ActiveCameraTouch)
    local isMouse=(inp.UserInputType==Enum.UserInputType.MouseMovement and (UIS.MouseBehavior==Enum.MouseBehavior.LockCenter or UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)))
    if isSwipe or isMouse then
        local delta=Vector2.new(inp.Delta.X,inp.Delta.Y)
        if delta.Magnitude<1 then return end
        local now=tick()
        if (now-SwipeWindowStart)>0.085 or (SwipeAccum.Magnitude>0 and SwipeAccum:Dot(delta)<0) then SwipeAccum,SwipeWindowStart=delta,now else SwipeAccum=SwipeAccum+delta end
        if (delta.Magnitude>=24 or SwipeAccum.Magnitude>=42) and IsStrongFlickAway(SwipeAccum) then
            UnmagnetizeUntil,CurrentTargetPos,LockedAimPlayer,SwipeAccum=now+0.45,nil,nil,Vector2.zero
        end
    end
end))

pcall(function()
    if type(hookmetamethod)=="function" and type(checkcaller)=="function" then
        local oldNewIndex
        oldNewIndex=hookmetamethod(game,"__newindex",function(self,key,val)
            if not Unloaded and not PlayingReplay and not checkcaller() and not AimHookGuard and S.Aimbot and CurrentTargetPos and tick()>=UnmagnetizeUntil and key=="CFrame" and self==W.CurrentCamera and typeof(val)=="CFrame" then
                AimHookGuard=true
                if (CurrentTargetPos-val.Position).Magnitude>0.05 then
                    local lookCf=CFrame.lookAt(val.Position,CurrentTargetPos)
                    val=(S.AimSmooth>=1) and lookCf or val:Lerp(lookCf,S.AimSmooth)
                end
                AimHookGuard=false
            end
            return oldNewIndex(self,key,val)
        end)
    end
end)

local function IsPartVisible(cam,targetPart,targetChar)
    if S.AimPriority=="Ignore Walls" then return true end
    local origin,dest=cam.CFrame.Position,targetPart.Position
    if (dest-origin).Magnitude<0.1 then return true end
    local ignore={targetChar,cam}
    if LP.Character then table.insert(ignore,LP.Character) end
    local rp=RaycastParams.new() rp.FilterType,rp.IgnoreWater=Enum.RaycastFilterType.Exclude,true
    for _=1,10 do
        rp.FilterDescendantsInstances=ignore
        local dir=dest-origin
        if dir.Magnitude<0.05 then return true end
        local res=W:Raycast(origin,dir,rp)
        if not res then return true end
        local hit=res.Instance
        if hit:IsDescendantOf(targetChar) then return true end
        if (res.Position-origin).Magnitude<2.2 or not hit.CanCollide or hit.Transparency>=0.35 or hit:FindFirstAncestorOfClass("Accessory") or hit:FindFirstAncestorOfClass("Tool") then table.insert(ignore,hit) else return false end
    end
    return false
end

local function PickAimPart(cam,char)
    local head=char:FindFirstChild("Head")
    local torso=char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso") or char:FindFirstChild("HumanoidRootPart")
    local list=(S.AimPart=="Head") and {head or torso} or ((S.AimPart=="Torso") and {torso or head} or {torso,head})
    for _,p in ipairs(list) do if p and p:IsA("BasePart") and IsPartVisible(cam,p,char) then return p end end
    return nil
end

local function GetAimbotTarget(cam)
    local center=Vector2.new(cam.ViewportSize.X*0.5,cam.ViewportSize.Y*0.5)
    local fovRad=S.CircleSize*0.5
    local _,_,myHrp=CharParts(LP)
    local myPos=myHrp and myHrp.Position or cam.CFrame.Position
    if S.AimMode=="Target Lock" and LockedAimPlayer and IsValidTarget(LockedAimPlayer) then
        local lc,_,lhrp=CharParts(LockedAimPlayer)
        if lc and lhrp and (lhrp.Position-myPos).Magnitude<=S.AimDistance then
            local part=PickAimPart(cam,lc)
            if part then
                local sp,on=cam:WorldToViewportPoint(part.Position)
                if not S.Circle or (on and sp.Z>0 and (Vector2.new(sp.X,sp.Y)-center).Magnitude<=fovRad) then return part,LockedAimPlayer end
            end
        end
        LockedAimPlayer=nil
    end
    local bestPart,bestPlayer,bestMetric=nil,nil,math.huge
    for _,player in ipairs(P:GetPlayers()) do
        if IsValidTarget(player) then
            local char,_,hrp=CharParts(player)
            local wDist=char and hrp and (hrp.Position-myPos).Magnitude or math.huge
            if wDist<=S.AimDistance then
                local part=PickAimPart(cam,char)
                if part then
                    local sp,on=cam:WorldToViewportPoint(part.Position)
                    local sDist=(Vector2.new(sp.X,sp.Y)-center).Magnitude
                    if not S.Circle or (on and sp.Z>0 and sDist<=fovRad) then
                        local m=(S.AimMode=="To Crosshair") and (on and sp.Z>0 and sDist or math.huge) or wDist
                        if m<bestMetric then bestMetric,bestPart,bestPlayer=m,part,player end
                    end
                end
            end
        end
    end
    if S.AimMode=="Target Lock" then LockedAimPlayer=bestPlayer end
    return bestPart,bestPlayer
end

local function ApplyCameraLock()
    if Unloaded or PlayingReplay or not S.Aimbot or tick()<UnmagnetizeUntil then CurrentTargetPos=nil return end
    local cam=W.CurrentCamera
    if not cam then return end
    local target,plr=GetAimbotTarget(cam)
    if target then
        CurrentTargetPos=target.Position
        if plr then HudTargetPlayer,HudTargetTick=plr,tick() end
        if (CurrentTargetPos-cam.CFrame.Position).Magnitude>0.05 then
            local lookCf=CFrame.lookAt(cam.CFrame.Position,CurrentTargetPos)
            AimHookGuard=true
            cam.CFrame=(S.AimSmooth>=1) and lookCf or cam.CFrame:Lerp(lookCf,S.AimSmooth)
            AimHookGuard=false
        end
    else CurrentTargetPos=nil end
end
RS:BindToRenderStep("KitPvP_AimbotLock",Enum.RenderPriority.Last.Value+10,ApplyCameraLock)

-- Target ESP (Ромб / Духи)
local EspBb=Instance.new("BillboardGui",OGui)
EspBb.Name,EspBb.Size,EspBb.AlwaysOnTop,EspBb.Enabled="ProHub_TargetEsp_Diamond",UDim2.fromOffset(74,74),true,false
local EspDia1=Instance.new("Frame",EspBb)
EspDia1.AnchorPoint,EspDia1.Position,EspDia1.Size,EspDia1.Rotation,EspDia1.BackgroundTransparency=Vector2.new(0.5,0.5),UDim2.fromScale(0.5,0.5),UDim2.fromOffset(44,44),45,1
local EspDia1St=Instance.new("UIStroke",EspDia1) EspDia1St.Thickness,EspDia1St.Color=2.4,Color3.new(1,1,1)
local EspDia2=Instance.new("Frame",EspBb)
EspDia2.AnchorPoint,EspDia2.Position,EspDia2.Size,EspDia2.Rotation,EspDia2.BackgroundTransparency=Vector2.new(0.5,0.5),UDim2.fromScale(0.5,0.5),UDim2.fromOffset(26,26),45,1
local EspDia2St=Instance.new("UIStroke",EspDia2) EspDia2St.Thickness,EspDia2St.Color,EspDia2St.Transparency=1.6,Color3.new(1,1,1),0.25

local SpiritFolder=Instance.new("Folder",W) SpiritFolder.Name="ProHub_Spirits"
local SpiritNodes={}
for i=1,3 do
    SpiritNodes[i]={}
    for j=1,4 do
        local p=Instance.new("Part")
        p.Anchored,p.CanCollide,p.CanQuery,p.CanTouch,p.CastShadow=true,false,false,false,false
        p.Shape,p.Material=Enum.PartType.Ball,Enum.Material.Neon
        local sz=0.52-(j*0.09)
        p.Size,p.Transparency=Vector3.new(sz,sz,sz),0.15+(j*0.18)
        p.CFrame=CFrame.new(0,-500,0)
        p.Parent=SpiritFolder
        SpiritNodes[i][j]=p
    end
end

local function HideTargetEsp()
    EspBb.Enabled,EspBb.Adornee=false,nil
    for i=1,3 do for j=1,4 do local p=SpiritNodes[i][j] if p and p.Parent then p.CFrame=CFrame.new(0,-500,0) end end end
end

-- Откат (4 удара -> скрытая запись POV -> завершение при смерти/убийстве/7с без ударов -> галерея)
local ClipDir,SavedClips,PreBuf,ActiveClip="ProHub_Clips",{},{},nil
local HitCounts,ClipTarget,LastHitOnClipTarget,PrevTargetHp,LastRecSample= {},nil,0,0,0
pcall(function() if isfolder and makefolder and not isfolder(ClipDir) then makefolder(ClipDir) end end)

local function FinishClip(reason)
    if not ActiveClip then return end
    local clip=ActiveClip
    clip.reason,clip.dur=reason,math.max(0.5,tick()-clip.startTick)
    ActiveClip,ClipTarget=nil,nil
    table.clear(HitCounts)
    if #clip.frames>=5 then
        table.insert(SavedClips,1,clip)
        if #SavedClips>12 then table.remove(SavedClips) end
        pcall(function() if writefile then writefile(ClipDir.."/clip_"..os.time()..".json",HS:JSONEncode({target=clip.target,reason=reason,dur=clip.dur,frames=#clip.frames})) end end)
        Notify("Откат сохранен ("..clip.target..", "..reason..")! Нажмите «Откат»",3)
    end
end

Track(UIS.InputBegan:Connect(function(inp,gp)
    if Unloaded or gp then return end
    if inp.UserInputType==Enum.UserInputType.MouseButton1 or inp.UserInputType==Enum.UserInputType.Touch then
        local near=ValidEnemies(16)
        if near[1] then
            local trg=near[1].p
            HudTargetPlayer,HudTargetTick=trg,tick()
            HitCounts[trg]=(HitCounts[trg] or 0)+1
            if ActiveClip and ClipTarget==trg then LastHitOnClipTarget=tick() end
            if not ActiveClip and HitCounts[trg]>=4 then
                local _,th=CharParts(trg)
                ClipTarget,LastHitOnClipTarget,PrevTargetHp=trg,tick(),th and th.Health or 100
                local fCopy={}
                for _,fr in ipairs(PreBuf) do table.insert(fCopy,fr) end
                ActiveClip={target=trg.Name,startTick=tick(),frames=fCopy}
            end
        end
    end
end))

-- Галерея откатов (POV воспроизведение)
local GalFrame=Instance.new("Frame",OGui)
GalFrame.AnchorPoint,GalFrame.Position,GalFrame.Size=Vector2.new(0.5,0.5),UDim2.fromScale(0.5,0.5),UDim2.fromOffset(320,250)
GalFrame.BackgroundColor3,GalFrame.BackgroundTransparency,GalFrame.BorderSizePixel,GalFrame.Visible,GalFrame.Active=Color3.fromHex("#08080C"),0.06,0,false,true
Instance.new("UICorner",GalFrame).CornerRadius=UDim.new(0,10)
local GalSt=Instance.new("UIStroke",GalFrame) GalSt.Color,GalSt.Thickness=Color3.fromRGB(55,55,70),1.5
local GalTitle=Instance.new("TextLabel",GalFrame) GalTitle.Position,GalTitle.Size,GalTitle.BackgroundTransparency,GalTitle.Font,GalTitle.TextSize,GalTitle.TextColor3,GalTitle.Text,GalTitle.TextXAlignment=UDim2.fromOffset(12,8),UDim2.fromOffset(220,22),1,Enum.Font.GothamBold,13,Color3.new(1,1,1),"Галерея откатов (POV)",Enum.TextXAlignment.Left
local GalClose=Instance.new("TextButton",GalFrame) GalClose.Position,GalClose.Size,GalClose.BackgroundColor3,GalClose.Font,GalClose.TextSize,GalClose.TextColor3,GalClose.Text=UDim2.new(1,-34,0,6),UDim2.fromOffset(26,24),Color3.fromRGB(35,35,45),Enum.Font.GothamBold,12,Color3.new(1,1,1),"X"
Instance.new("UICorner",GalClose).CornerRadius=UDim.new(0,6)
GalClose.MouseButton1Click:Connect(function() GalFrame.Visible=false end)

local GalList=Instance.new("ScrollingFrame",GalFrame)
GalList.Position,GalList.Size,GalList.BackgroundTransparency,GalList.ScrollBarThickness,GalList.AutomaticCanvasSize=UDim2.fromOffset(10,36),UDim2.new(1,-20,1,-46),1,4,Enum.AutomaticSize.Y
local GalLayout=Instance.new("UIListLayout",GalList) GalLayout.Padding=UDim.new(0,6)

local function PlayClipPov(clip)
    if PlayingReplay or not clip or #clip.frames<2 then return end
    PlayingReplay,GalFrame.Visible=true,false
    local cam=W.CurrentCamera
    local oldType,oldFov=cam.CameraType,cam.FieldOfView
    cam.CameraType=Enum.CameraType.Scriptable
    Notify("Воспроизведение отката: "..clip.target,2)
    task.spawn(function()
        for _,fr in ipairs(clip.frames) do
            if Unloaded or not PlayingReplay then break end
            cam.CFrame,cam.FieldOfView=fr.cf,fr.fov
            task.wait(0.04)
        end
        cam.CameraType,cam.FieldOfView,PlayingReplay=oldType,oldFov,false
    end)
end

local function OpenReplayGallery()
    for _,ch in ipairs(GalList:GetChildren()) do if ch:IsA("Frame") then ch:Destroy() end end
    if #SavedClips==0 then
        Notify("Нет сохраненных откатов (нанесите 4 удара в PvP)",3)
        return
    end
    for idx,clip in ipairs(SavedClips) do
        local row=Instance.new("Frame",GalList)
        row.Size,row.BackgroundColor3,row.BorderSizePixel=UDim2.new(1,-4,0,38),Color3.fromRGB(20,20,28),0
        Instance.new("UICorner",row).CornerRadius=UDim.new(0,7)
        local lbl=Instance.new("TextLabel",row)
        lbl.Position,lbl.Size,lbl.BackgroundTransparency,lbl.Font,lbl.TextSize,lbl.TextColor3,lbl.TextXAlignment=UDim2.fromOffset(10,0),UDim2.new(1,-95,1,0),1,Enum.Font.GothamMedium,11,Color3.new(1,1,1),string.format("#%d %s | %.1fс (%s)",idx,clip.target,clip.dur,clip.reason),Enum.TextXAlignment.Left
        local playBtn=Instance.new("TextButton",row)
        playBtn.Position,playBtn.Size,playBtn.BackgroundColor3,playBtn.Font,playBtn.TextSize,playBtn.TextColor3,playBtn.Text=UDim2.new(1,-82,0.5,-13),UDim2.fromOffset(74,26),Color3.fromRGB(34,197,94),Enum.Font.GothamBold,11,Color3.new(1,1,1),"Смотреть"
        Instance.new("UICorner",playBtn).CornerRadius=UDim.new(0,6)
        playBtn.MouseButton1Click:Connect(function() PlayClipPov(clip) end)
    end
    GalFrame.Visible=true
end

-- Auto Totem
local TotemActive,LastSwapTick,PrevTotemCount,PrevHp=false,0,0,0
local function ScanTotems(c)
    local bp,count,best=LP:FindFirstChild("Backpack"),0,nil
    for _,cont in ipairs({bp,c}) do
        if cont then for _,it in ipairs(cont:GetChildren()) do
            if it:IsA("Tool") then
                local n=it.Name:lower()
                if n:find("totem") or n:find("тотем") or n:find("undying") then
                    local q=it:FindFirstChild("Amount") or it:FindFirstChild("Count") or it:FindFirstChild("Quantity")
                    count=count+((q and q:IsA("ValueBase") and tonumber(q.Value) and tonumber(q.Value)>0) and tonumber(q.Value) or 1)
                    if not best then best=it end
                end
            end
        end end
    end
    return count,best
end

local function ClearLeftTotemVisual(c) local o=c and c:FindFirstChild("ProHub_LeftTotem") if o then o:Destroy() end end
local function PutTotemInOffhand(c,totem,instant)
    local lh=c:FindFirstChild("LeftHand") or c:FindFirstChild("Left Arm")
    if lh and not c:FindFirstChild("ProHub_LeftTotem") then
        local hd=totem:FindFirstChild("Handle") or totem:FindFirstChildWhichIsA("BasePart")
        if hd then
            local cl=hd:Clone() cl.Name,cl.CanCollide,cl.CanQuery,cl.CanTouch,cl.Massless,cl.Anchored,cl.Parent="ProHub_LeftTotem",false,false,false,true,false,c
            local w=Instance.new("Weld",cl) w.Part0,w.Part1,w.C0=lh,cl,CFrame.new(0,-0.45,-0.25)*CFrame.Angles(math.rad(-90),0,0)
        end
    end
    if not instant and (tick()-LastSwapTick)<0.25 then return end
    LastSwapTick=tick()
    for _,re in ipairs(OffhandRemotes) do
        if re and re.Parent and re:IsA("RemoteEvent") then pcall(function() re:FireServer("Offhand",totem) re:FireServer(totem,"Offhand") re:FireServer("Left",totem) end) end
    end
end

local function EquipSwordBack(c,h)
    local bp=LP:FindFirstChild("Backpack")
    if bp then for _,it in ipairs(bp:GetChildren()) do
        if it:IsA("Tool") then local n=it.Name:lower() if n:find("sword") or n:find("меч") or n:find("blade") or n:find("axe") or n:find("mace") or n:find("spear") then pcall(function() h:EquipTool(it) end) return end end
    end end
end

-- Player Tab (Speed 16-50, Jump Power 50-100, Creative Fly, Bhop + Power)
UI.Speed=RegDesc("Speed",PlayerTab:Slider({Title="Speed",Step=1,Value={Min=16,Max=50,Default=16},Callback=function(v) S.Speed=math.clamp(tonumber(v) or 16,16,50) end}),"Скорость передвижения (16-50)")
UI.JumpPower=RegDesc("Jump Power",PlayerTab:Slider({Title="Jump Power",Step=1,Value={Min=50,Max=100,Default=50},Callback=function(v) S.JumpPower=math.clamp(tonumber(v) or 50,50,100) end}),"Сила прыжка (50-100)")
UI.Fly=RegDesc("Fly",PlayerTab:Toggle({Title="Fly",Value=false,Callback=function(v)
    S.Fly=v
    local _,h=CharParts(LP)
    if h and not v then pcall(function() h:ChangeState(Enum.HumanoidStateType.GettingUp) end) end
end}),"Полёт как в креативе Minecraft")
UI.Bhop=RegDesc("Bhop",PlayerTab:Toggle({Title="Bhop",Value=false,Callback=function(v) S.Bhop=v end}),"Автоматический распрыг с ускорением")
UI.BhopPower=RegDesc("Bhop Power",PlayerTab:Slider({Title="Bhop Power",Step=0.5,Value={Min=1,Max=10,Default=3},Callback=function(v) S.BhopPower=math.clamp(tonumber(v) or 3,1,10) end}),"Сила ускорения Bhop")

local LastHbStep=0
Track(RunService.Heartbeat:Connect(function()
    if Unloaded then return end
    local now=tick()
    local c,h,hrp=CharParts(LP)
    if not c or not h or not hrp then PrevTotemCount,PrevHp=0,0 if ActiveClip then FinishClip("Смерть") end return end

    if h.Health<=0 then
        PrevTotemCount,PrevHp=0,0
        if ActiveClip then FinishClip("Вы умерли") end
        return
    end

    -- Speed & JumpPower
    if S.Speed>16 or h.WalkSpeed~=16 then h.WalkSpeed=S.Speed end
    if S.JumpPower>50 or h.JumpPower~=50 then h.UseJumpPower,h.JumpPower=true,S.JumpPower end

    -- Creative Fly
    if S.Fly then
        local cam=W.CurrentCamera
        local md=h.MoveDirection
        local flySpd=math.max(S.Speed,28)
        if cam and md.Magnitude>0.05 then
            local flatLook=Vector3.new(cam.CFrame.LookVector.X,0,cam.CFrame.LookVector.Z)
            local fwd=(flatLook.Magnitude>0.01) and flatLook.Unit or Vector3.new(0,0,-1)
            local pitchY=cam.CFrame.LookVector.Y*md:Dot(fwd)
            local moveVec=Vector3.new(md.X,pitchY,md.Z)
            if UIS:IsKeyDown(Enum.KeyCode.Space) then moveVec=moveVec+Vector3.new(0,1,0) end
            if UIS:IsKeyDown(Enum.KeyCode.LeftShift) then moveVec=moveVec-Vector3.new(0,1,0) end
            hrp.AssemblyLinearVelocity=(moveVec.Magnitude>0.01 and moveVec.Unit or Vector3.zero)*flySpd
        else
            local vy=0
            if UIS:IsKeyDown(Enum.KeyCode.Space) then vy=flySpd elseif UIS:IsKeyDown(Enum.KeyCode.LeftShift) then vy=-flySpd end
            hrp.AssemblyLinearVelocity=Vector3.new(0,vy,0)
        end
    elseif S.Bhop and h.MoveDirection.Magnitude>0.05 then
        if h.FloorMaterial~=Enum.Material.Air then
            h.Jump=true
        else
            local boostSpd=S.Speed+(S.BhopPower*2.6)
            local curV=hrp.AssemblyLinearVelocity
            hrp.AssemblyLinearVelocity=Vector3.new(h.MoveDirection.X*boostSpd,curV.Y,h.MoveDirection.Z*boostSpd)
        end
    end

    if (now-LastHbStep)<0.04 then return end
    LastHbStep=now

    -- Auto Totem
    if S.AutoTotem then
        local count,totem=ScanTotems(c)
        local hpPct=(h.Health/math.max(h.MaxHealth,1))*100
        local shouldHold=(S.TotemHealth<=0) or (hpPct<=S.TotemHealth)
        local popped=(PrevTotemCount>0 and count<PrevTotemCount) or (PrevHp>0 and PrevHp<=15 and h.Health>PrevHp+12)
        PrevTotemCount,PrevHp=count,h.Health
        if shouldHold and totem and count>0 then
            if S.TotemHealth>0 and hpPct<=S.TotemHealth then
                TotemActive=true ClearLeftTotemVisual(c)
                if c:FindFirstChildOfClass("Tool")~=totem then pcall(function() h:EquipTool(totem) end) end
                pcall(function() totem:Activate() end)
            else
                if TotemActive then TotemActive=false EquipSwordBack(c,h) end
                PutTotemInOffhand(c,totem,popped)
            end
        else TotemActive=false ClearLeftTotemVisual(c) end
    else
        TotemActive=false PrevTotemCount,PrevHp=0,h.Health ClearLeftTotemVisual(c)
    end

    -- Откат: отслеживание окончания боя (убийство врага / враг ушёл > 7 сек)
    if ActiveClip then
        if not ClipTarget or not ClipTarget.Parent then
            FinishClip("Игрок вышел")
        else
            local _,th=CharParts(ClipTarget)
            if not th or th.Health<=0 then
                FinishClip("Убийство")
            else
                if th.Health<PrevTargetHp then LastHitOnClipTarget=now end
                PrevTargetHp=th.Health
                if (now-LastHitOnClipTarget)>7 then FinishClip("Ушел (>7с)") end
            end
        end
    end
end))

-- Visuals: Target ESP, Skybox, Shaders, Motion Blur, Circle, Crosshair
local SavedSky,SavedSkyAmbient={},nil
local Skies={
    ["Cloudy Horizon"]={"144933338","144931530","144933262","144933244","144933299","144931564",13.5,Color3.fromRGB(155,180,210),Color3.fromRGB(170,195,225)},
    ["Azure Sky"]={"570557514","570557775","570557559","570557620","570557672","570557727",12.5,Color3.fromRGB(145,185,240),Color3.fromRGB(160,200,245)},
    ["Starry Night"]={"12064107","12064152","12064121","12063984","12064115","12064131",0.5,Color3.fromRGB(95,115,155),Color3.fromRGB(115,135,175)},
    ["Anime Clouds"]={"600830446","600831635","600832720","600886090","600833862","600835177",14.0,Color3.fromRGB(165,190,235),Color3.fromRGB(180,205,245)},
    ["Realistic Sunset"]={"323494035","323494368","323494130","323494252","323494067","323493360",17.2,Color3.fromRGB(195,155,135),Color3.fromRGB(215,170,145)},
    ["Sun Glare"]={"271042516","271077243","271042556","271042310","271042467","271077958",14.5,Color3.fromRGB(180,190,205),Color3.fromRGB(200,210,225)},
    ["Cosmic Nebula"]={"159454299","159454296","159454293","159454286","159454300","159454288",14.0,Color3.fromRGB(145,125,190),Color3.fromRGB(160,140,205)}
}

local function UpdateSky()
    if not S.Skybox then
        local cur=L:FindFirstChild("ProHub_Sky") if cur then cur:Destroy() end
        for _,o in ipairs(SavedSky) do if o then o.Parent=L end end
        table.clear(SavedSky)
        if SavedSkyAmbient and not S.Shaders then L.Ambient,L.OutdoorAmbient=SavedSkyAmbient[1],SavedSkyAmbient[2] end
        SavedSkyAmbient=nil
        return
    end
    if not SavedSkyAmbient then SavedSkyAmbient={L.Ambient,L.OutdoorAmbient} end
    for _,ch in ipairs(L:GetChildren()) do
        if ch.Name~="ProHub_Sky" and (ch:IsA("Sky") or (not S.Shaders and (ch:IsA("Atmosphere") or ch:IsA("Clouds")))) then table.insert(SavedSky,ch) ch.Parent=nil end
    end
    local d=Skies[S.SkyStyle] or Skies["Cloudy Horizon"]
    local sky=L:FindFirstChild("ProHub_Sky") or Instance.new("Sky",L)
    sky.Name="ProHub_Sky"
    local pfx="http://www.roblox.com/asset/?id="
    sky.SkyboxBk,sky.SkyboxDn,sky.SkyboxFt,sky.SkyboxLf,sky.SkyboxRt,sky.SkyboxUp=pfx..d[1],pfx..d[2],pfx..d[3],pfx..d[4],pfx..d[5],pfx..d[6]
    sky.StarCount,sky.SunAngularSize,sky.MoonAngularSize=(S.SkyStyle=="Starry Night" and 3000 or 0),16,11
    L.ClockTime,L.FogEnd=d[7],100000
    if not S.Shaders then L.Ambient,L.OutdoorAmbient=d[8],d[9] end
end

local OrigLight=nil
local function ApplyShaders(on)
    for _,o in ipairs(L:GetChildren()) do if o.Name:find("ProHub_Shader") then o:Destroy() end end
    if not on then
        if OrigLight then
            L.Brightness,L.Ambient,L.OutdoorAmbient,L.ColorShift_Top,L.ColorShift_Bottom,L.GlobalShadows,L.EnvironmentDiffuseScale,L.EnvironmentSpecularScale=OrigLight[1],OrigLight[2],OrigLight[3],OrigLight[4],OrigLight[5],OrigLight[6],OrigLight[7],OrigLight[8]
        end
        return
    end
    if not OrigLight then OrigLight={L.Brightness,L.Ambient,L.OutdoorAmbient,L.ColorShift_Top,L.ColorShift_Bottom,L.GlobalShadows,L.EnvironmentDiffuseScale,L.EnvironmentSpecularScale} end
    pcall(function() sethiddenproperty(L,"Technology",Enum.Technology.Future) end)
    L.GlobalShadows,L.Brightness,L.EnvironmentDiffuseScale,L.EnvironmentSpecularScale=true,2.6,1,1
    L.Ambient,L.OutdoorAmbient=Color3.fromRGB(115,125,150),Color3.fromRGB(150,165,195)
    L.ColorShift_Top,L.ColorShift_Bottom=Color3.fromRGB(255,232,200),Color3.fromRGB(90,110,150)
    local bl=Instance.new("BloomEffect",L) bl.Name,bl.Intensity,bl.Size,bl.Threshold="ProHub_ShaderBloom",0.65,28,1.05
    local cc=Instance.new("ColorCorrectionEffect",L) cc.Name,cc.Brightness,cc.Contrast,cc.Saturation,cc.TintColor="ProHub_ShaderCC",0.04,0.24,0.32,Color3.fromRGB(255,248,240)
    local sr=Instance.new("SunRaysEffect",L) sr.Name,sr.Intensity,sr.Spread="ProHub_ShaderRays",0.18,0.75
    local at=Instance.new("Atmosphere",L) at.Name,at.Density,at.Offset,at.Glare,at.Haze,at.Color,at.Decay="ProHub_ShaderAtmo",0.24,0.25,0.35,1.2,Color3.fromRGB(190,215,250),Color3.fromRGB(115,140,185)
end

local MbEffect=L:FindFirstChild("ProHub_MotionBlur") or Instance.new("BlurEffect",L)
MbEffect.Name,MbEffect.Size,MbEffect.Enabled="ProHub_MotionBlur",0,false
local LastCamLook,CurrentBlur=nil,0

UI.TargetEsp=RegDesc("Target ESP",VisualsTab:Toggle({Title="Target ESP",Value=false,Callback=function(v) S.TargetEsp=v if not v then HideTargetEsp() end end}),"Подсветка цели (Ромб или Духи)")
UI.TargetEspStyle=VisualsTab:Dropdown({Title="Target ESP Style",Values={"Ромб","Духи"},Value="Ромб",Multi=false,AllowNone=false,Callback=function(v) S.TargetEspStyle=v HideTargetEsp() end})
UI.TargetEspColor=VisualsTab:Dropdown({Title="Target ESP Color",Values=EffectColorNames,Value="Rainbow",Multi=false,AllowNone=false,Callback=function(v) S.TargetEspColor=v end})
UI.Skybox=RegDesc("Custom Skybox",VisualsTab:Toggle({Title="Custom Skybox",Value=false,Callback=function(v) S.Skybox=v UpdateSky() end}),"Кастомное небо")
UI.SkyStyle=VisualsTab:Dropdown({Title="Skybox Style",Values={"Cloudy Horizon","Azure Sky","Starry Night","Anime Clouds","Realistic Sunset","Sun Glare","Cosmic Nebula"},Value="Cloudy Horizon",Multi=false,AllowNone=false,Callback=function(v) S.SkyStyle=v if S.Skybox then UpdateSky() end end})
UI.Shaders=RegDesc("Shaders",VisualsTab:Toggle({Title="Shaders",Value=false,Callback=function(v) S.Shaders=v ApplyShaders(v) end}),"Красивые шейдеры")
UI.MotionBlur=RegDesc("Motion Blur",VisualsTab:Toggle({Title="Motion Blur",Value=false,Callback=function(v) S.MotionBlur=v if not v then CurrentBlur,LastCamLook=0,nil if MbEffect then MbEffect.Size,MbEffect.Enabled=0,false end end end}),"Размытие при повороте камеры")
UI.MotionBlurStrength=RegDesc("Motion Blur Strength",VisualsTab:Slider({Title="Motion Blur Strength",Step=0.05,Value={Min=0.5,Max=1,Default=0.5},Callback=function(v) S.MotionBlurStrength=math.clamp(tonumber(v) or 0.5,0.5,1) end}),"Сила размытия (0.5-1)")

local Circ=Instance.new("Frame",OGui)
Circ.AnchorPoint,Circ.Position,Circ.Size,Circ.BackgroundTransparency,Circ.Visible=Vector2.new(0.5,0.5),UDim2.fromScale(0.5,0.5),UDim2.fromOffset(300,300),1,false
Instance.new("UIAspectRatioConstraint",Circ).AspectRatio=1
Instance.new("UICorner",Circ).CornerRadius=UDim.new(1,0)
local CircSt=Instance.new("UIStroke",Circ) CircSt.Color,CircSt.Thickness,CircSt.ApplyStrokeMode=Color3.new(1,1,1),2.2,Enum.ApplyStrokeMode.Border

local CrossHolder=Instance.new("Frame",OGui)
CrossHolder.AnchorPoint,CrossHolder.Position,CrossHolder.Size,CrossHolder.BackgroundTransparency,CrossHolder.Visible=Vector2.new(0.5,0.5),UDim2.fromScale(0.5,0.5),UDim2.fromOffset(40,40),1,false
local CrossParts={}

local function ToggleDefaultCrosshair(hide)
    local pg=LP:FindFirstChild("PlayerGui")
    if pg then for _,d in ipairs(pg:GetDescendants()) do if (d:IsA("ImageLabel") or d:IsA("TextLabel")) and d.Name:lower():find("cross") then d.Visible=not hide end end end
end

local function RebuildCrosshair()
    for _,p in ipairs(CrossParts) do if p then p:Destroy() end end
    table.clear(CrossParts)
    local sz=S.CrosshairSize
    local col=(S.RainbowCrosshair or S.CrosshairColor=="Rainbow") and Color3.fromHSV((tick()*0.45)%1,0.95,1) or (Palette[S.CrosshairColor] or Color3.new(1,1,1))
    local function addP(x,y,w,h,rot,rnd)
        local f=Instance.new("Frame",CrossHolder)
        f.AnchorPoint,f.Position,f.Size,f.Rotation,f.BackgroundColor3,f.BorderSizePixel=Vector2.new(0.5,0.5),UDim2.new(0.5,x,0.5,y),UDim2.fromOffset(w,h),rot or 0,col,0
        if rnd then Instance.new("UICorner",f).CornerRadius=UDim.new(1,0) end
        local st=Instance.new("UIStroke",f) st.Color,st.Thickness,st.ApplyStrokeMode=Color3.new(0,0,0),1,Enum.ApplyStrokeMode.Border
        table.insert(CrossParts,f)
    end
    local st,gap,len=S.CrosshairStyle,math.max(2,math.floor(sz*0.25)),math.max(4,math.floor(sz*0.65))
    if st=="Plus" then addP(0,-(gap+len*0.5),2,len) addP(0,(gap+len*0.5),2,len) addP(-(gap+len*0.5),0,len,2) addP((gap+len*0.5),0,len,2)
    elseif st=="Cross (X)" then addP(0,0,sz*1.3,2,45) addP(0,0,sz*1.3,2,-45)
    elseif st=="Dot" then local d=math.max(4,math.floor(sz*0.45)) addP(0,0,d,d,0,true)
    elseif st=="T-Shape" then addP(0,(gap+len*0.5),2,len) addP(-(gap+len*0.5),0,len,2) addP((gap+len*0.5),0,len,2)
    elseif st=="Circle Dot" then
        local r=Instance.new("Frame",CrossHolder)
        r.AnchorPoint,r.Position,r.Size,r.BackgroundTransparency=Vector2.new(0.5,0.5),UDim2.fromScale(0.5,0.5),UDim2.fromOffset(sz*1.4,sz*1.4),1
        Instance.new("UICorner",r).CornerRadius=UDim.new(1,0)
        local rs=Instance.new("UIStroke",r) rs.Color,rs.Thickness=col,1.8
        table.insert(CrossParts,r)
        addP(0,0,4,4,0,true)
    end
end
RebuildCrosshair()

UI.Fov=RegDesc("FOV",VisualsTab:Slider({Title="FOV",Step=1,Value={Min=30,Max=120,Default=70},Callback=function(v) local n=tonumber(v) or 70 S.Fov,S.FovOn=n,(n~=70) if W.CurrentCamera then W.CurrentCamera.FieldOfView=n end end}),"Угол обзора камеры")
UI.Circle=RegDesc("Show Circle",VisualsTab:Toggle({Title="Show Circle",Value=false,Callback=function(v) S.Circle=v Circ.Visible=v end}),"Круг по центру прицела")
UI.CircleColor=VisualsTab:Dropdown({Title="Circle Color",Values=ColorNames,Value="White",Multi=false,AllowNone=false,Callback=function(v) S.CircleColor=v if not S.Rainbow then CircSt.Color=Palette[v] or Color3.new(1,1,1) end end})
UI.Rainbow=RegDesc("Rainbow Circle",VisualsTab:Toggle({Title="Rainbow Circle",Value=false,Callback=function(v) S.Rainbow=v if not v then CircSt.Color=Palette[S.CircleColor] or Color3.new(1,1,1) end end}),"Радужный перелив круга")
UI.CircleSize=RegDesc("Circle Size",VisualsTab:Slider({Title="Circle Size",Step=1,Value={Min=60,Max=900,Default=300},Callback=function(v) local sz=tonumber(v) or 300 S.CircleSize=sz Circ.Size=UDim2.fromOffset(sz,sz) end}),"Размер круга и FOV Aimbot")
UI.Crosshair=RegDesc("Custom Crosshair",VisualsTab:Toggle({Title="Custom Crosshair",Value=false,Callback=function(v) S.Crosshair=v CrossHolder.Visible=v ToggleDefaultCrosshair(v) if v then RebuildCrosshair() end end}),"Кастомный прицел")
UI.RainbowCrosshair=RegDesc("Rainbow Custom Crosshair",VisualsTab:Toggle({Title="Rainbow Custom Crosshair",Value=false,Callback=function(v) S.RainbowCrosshair=v RebuildCrosshair() end}),"Радужный перелив прицела")
UI.CrosshairStyle=VisualsTab:Dropdown({Title="Crosshair Style",Values={"Plus","Cross (X)","Dot","T-Shape","Circle Dot"},Value="Plus",Multi=false,AllowNone=false,Callback=function(v) S.CrosshairStyle=v RebuildCrosshair() end})
UI.CrosshairColor=VisualsTab:Dropdown({Title="Crosshair Color",Values=EffectColorNames,Value="White",Multi=false,AllowNone=false,Callback=function(v) S.CrosshairColor=v RebuildCrosshair() end})
UI.CrosshairSize=RegDesc("Crosshair Size",VisualsTab:Slider({Title="Crosshair Size",Step=1,Value={Min=4,Max=40,Default=14},Callback=function(v) S.CrosshairSize=tonumber(v) or 14 RebuildCrosshair() end}),"Размер прицела")

local function ApplyLightFpsBoost(on)
    if not on then return end
    if not S.Shaders then
        L.GlobalShadows,L.FogEnd,L.ShadowSoftness=false,100000,0
        pcall(function() sethiddenproperty(L,"Technology",Enum.Technology.Compatibility) end)
    end
    pcall(function() if sethiddenproperty then sethiddenproperty(W.Terrain,"Decoration",false) end end)
    pcall(function() settings().Rendering.QualityLevel=Enum.QualityLevel.Level01 end)
    for _,fx in ipairs(L:GetChildren()) do if not fx.Name:find("ProHub_") and (fx:IsA("PostEffect") or fx:IsA("SunRaysEffect") or fx:IsA("DepthOfFieldEffect") or fx:IsA("BlurEffect")) then fx.Enabled=false end end
end

UI.NoLag=RegDesc("Enable No Lag",VisualsTab:Toggle({Title="Enable No Lag",Value=false,Callback=function(v) S.NoLag=v if v then L.GlobalShadows,L.FogEnd=false,100000 end end}),"Убирает тени и туман")
UI.FpsBoost=RegDesc("Fps Boost",VisualsTab:Toggle({Title="Fps Boost",Value=false,Callback=function(v) S.FpsBoost=v ApplyLightFpsBoost(v) end}),"Лёгкий буст FPS без просадок")

local wmFrames,wmAccum,LastAvatarId,LastHudTick=0,0,0,0
Track(RS.RenderStepped:Connect(function(dt)
    if Unloaded then return end
    local now=tick()
    local rb=Color3.fromHSV((now*0.45)%1,0.95,1)
    if S.Skybox then L.ClockTime,L.FogEnd=(Skies[S.SkyStyle] or Skies["Cloudy Horizon"])[7],100000 end
    local cam=W.CurrentCamera
    if cam and not PlayingReplay then
        if S.FovOn and math.abs(cam.FieldOfView-S.Fov)>0.1 then cam.FieldOfView=S.Fov end
        if S.MotionBlur then
            local look=cam.CFrame.LookVector
            if LastCamLook then
                local ang=math.acos(math.clamp(LastCamLook:Dot(look),-1,1))
                local target=(ang>0.01) and math.clamp((ang/math.max(dt,0.005))*(0.35+((S.MotionBlurStrength-0.5)*1.3)),0,8.5) or 0
                CurrentBlur=CurrentBlur+(target-CurrentBlur)*math.clamp(dt*22,0,1)
            end
            LastCamLook,MbEffect.Size,MbEffect.Enabled=look,CurrentBlur,CurrentBlur>0.12
        end
        if (now-LastRecSample)>=0.04 then
            LastRecSample=now
            local fr={cf=cam.CFrame,fov=cam.FieldOfView}
            if ActiveClip then
                if #ActiveClip.frames<1100 then table.insert(ActiveClip.frames,fr) end
            else
                table.insert(PreBuf,fr)
                if #PreBuf>45 then table.remove(PreBuf,1) end
            end
        end
    end
    if S.Circle then Circ.Position=UDim2.fromScale(0.5,0.5) CircSt.Color=S.Rainbow and rb or (Palette[S.CircleColor] or Color3.new(1,1,1)) end
    if S.Crosshair and (S.RainbowCrosshair or S.CrosshairColor=="Rainbow") then
        for _,p in ipairs(CrossParts) do if p and p.Parent then if p.BackgroundTransparency<1 then p.BackgroundColor3=rb end local st=p:FindFirstChildOfClass("UIStroke") if st and p.BackgroundTransparency==1 then st.Color=rb end end end
    end

    local trg=HudTargetPlayer
    if not trg or not IsValidTarget(trg) or (now-HudTargetTick)>2.5 then
        local near=ValidEnemies(22)
        trg=near[1] and near[1].p or nil
    end

    -- Target ESP
    if S.TargetEsp and trg and IsValidTarget(trg) then
        local _,_,thrp=CharParts(trg)
        if thrp then
            local espCol=(S.TargetEspColor=="Rainbow") and rb or (Palette[S.TargetEspColor] or Color3.new(1,1,1))
            if S.TargetEspStyle=="Ромб" then
                EspBb.Adornee,EspBb.Enabled=thrp,true
                local pulse=42+math.sin(now*6)*5
                EspDia1.Size=UDim2.fromOffset(pulse,pulse)
                EspDia1.Rotation=(now*95)%360
                EspDia2.Rotation=-(now*130)%360
                EspDia1St.Color,EspDia2St.Color=espCol,espCol
            else
                EspBb.Enabled,EspBb.Adornee=false,nil
                for i=1,3 do
                    local baseAng=(now*3.4)+(i*2.094)
                    for j=1,4 do
                        local a=baseAng-(j*0.24)
                        local off=Vector3.new(math.cos(a)*2.6,math.sin(a*1.7)*1.6,math.sin(a)*2.6)
                        local node=SpiritNodes[i][j]
                        if node and node.Parent then node.Color,node.CFrame=espCol,CFrame.new(thrp.Position+off) end
                    end
                end
            end
        else HideTargetEsp() end
    else HideTargetEsp() end

    -- Target HUD
    if S.TargetHud and (now-LastHudTick)>=0.08 then
        LastHudTick=now
        if trg and IsValidTarget(trg) then
            local _,th,thrp=CharParts(trg)
            local _,_,myHrp=CharParts(LP)
            local dist=(myHrp and thrp) and (thrp.Position-myHrp.Position).Magnitude or 0
            local ratio=math.clamp(th.Health/math.max(th.MaxHealth,1),0,1)
            ThFrame.Visible,ThName.Text=true,trg.Name
            ThSub.Text=string.format("%.1f / %.0f HP  |  %.1fm",th.Health,th.MaxHealth,dist)
            ThBarFill.Size=UDim2.fromScale(ratio,1)
            ThBarFill.BackgroundColor3=Color3.fromHSV(ratio*0.33,0.85,0.95)
            if LastAvatarId~=trg.UserId then
                LastAvatarId=trg.UserId
                task.spawn(function()
                    local ok,img=pcall(function() return P:GetUserThumbnailAsync(trg.UserId,Enum.ThumbnailType.HeadShot,Enum.ThumbnailSize.Size100x100) end)
                    if ok and img and not Unloaded then ThAvatar.Image=img end
                end)
            end
        else ThFrame.Visible=false end
    elseif not S.TargetHud then ThFrame.Visible=false end

    if S.Watermark then
        wmFrames,wmAccum=wmFrames+1,wmAccum+dt
        if wmAccum>=0.3 then
            local fps=math.max(1,math.floor((wmFrames/wmAccum)+0.5))
            wmFrames,wmAccum=0,0
            local ping=0
            pcall(function() ping=math.floor(St.Network.ServerStatsItem["Data Ping"]:GetValue()+0.5) end)
            if ping<=0 then pcall(function() ping=math.floor(LP:GetNetworkPing()*1000+0.5) end) end
            WmFps.Text,WmPing.Text=fps.." FPS",math.max(ping,0).." ms"
            if not wmDrag then ClampWatermarkPos() end
        end
    end
end))

local function ApplyUnlockFps(on)
    if on then
        pcall(function() if setfpscap then setfpscap(999) end end)
        pcall(function() if set_fps_cap then set_fps_cap(999) end end)
        ApplyLightFpsBoost(true)
        pcall(function() W.Terrain.WaterWaveSize,W.Terrain.WaterWaveSpeed,W.Terrain.WaterReflectance=0,0,0 end)
    else
        pcall(function() if setfpscap then setfpscap(60) end end)
        pcall(function() if set_fps_cap then set_fps_cap(60) end end)
    end
end

local function ApplyOptimizePing(on)
    if not on then return end
    pcall(function() settings().Network.IncomingReplicationLag=0 end)
    pcall(function() settings().Physics.AllowSleep=true end)
    pcall(function() settings().Physics.PhysicsEnvironmentalThrottle=Enum.EnviromentalPhysicsThrottle.DefaultAuto end)
    pcall(function() if sethiddenproperty then sethiddenproperty(W,"InterpolationThrottling",Enum.InterpolationThrottlingMode.Enabled) end end)
end

task.spawn(function()
    while not Unloaded and task.wait(2.5) do
        if S.UnlockFps then pcall(function() if setfpscap then setfpscap(999) end end) end
        if S.OptimizePing then pcall(function() settings().Network.IncomingReplicationLag=0 end) end
    end
end)

-- Misc Tab
RegDesc("Откат",MiscTab:Button({Title="Откат",Callback=OpenReplayGallery}),"Открывает галерею откатов PvP от первого лица")
UI.TargetHud=RegDesc("Target HUD",MiscTab:Toggle({Title="Target HUD",Value=false,Callback=function(v) S.TargetHud=v if not v then ThFrame.Visible=false end end}),"Панель с аватаром, ником и HP врага")
UI.PinTargetHud=RegDesc("Pin Target HUD",MiscTab:Toggle({Title="Pin Target HUD",Value=false,Callback=function(v) S.PinTargetHud=v if v then thDrag=false end end}),"Закрепить Target HUD на экране")
UI.Watermark=RegDesc("Watermark",MiscTab:Toggle({Title="Watermark",Value=false,Callback=function(v) S.Watermark=v WmFrame.Visible=v if v then task.defer(ClampWatermarkPos) end end}),"Вотермарка с пингом и FPS")
UI.PinWatermark=RegDesc("Pin Watermark",MiscTab:Toggle({Title="Pin Watermark",Value=false,Callback=function(v) S.PinWatermark=v if v then wmDrag=false end end}),"Закрепить вотермарку на экране")
UI.WatermarkTransparency=RegDesc("Watermark Transparency",MiscTab:Slider({Title="Watermark Transparency",Step=1,Value={Min=0,Max=100,Default=15},Callback=function(v) ApplyWatermarkTransparency(v) end}),"Прозрачность фона вотермарки (%)")
UI.UnlockFps=RegDesc("Unlock Fps",MiscTab:Toggle({Title="Unlock Fps",Value=false,Callback=function(v) S.UnlockFps=v ApplyUnlockFps(v) end}),"Максимальный FPS без изменения текстур")
UI.OptimizePing=RegDesc("Optimization Ping",MiscTab:Toggle({Title="Optimization Ping",Value=false,Callback=function(v) S.OptimizePing=v ApplyOptimizePing(v) end}),"Уменьшает пинг и сетевую задержку")

local function UnloadScript()
    if Unloaded then return end
    Unloaded,PlayingReplay=true,false
    for k,_ in pairs(S) do if type(S[k])=="boolean" then S[k]=false end end
    pcall(function() RS:UnbindFromRenderStep("KitPvP_AimbotLock") end)
    for _,c in ipairs(Conns) do pcall(function() c:Disconnect() end) end
    table.clear(Conns)
    local _,h=CharParts(LP)
    if h then h.WalkSpeed,h.JumpPower=16,50 end
    ClearLeftTotemVisual(LP.Character)
    ToggleDefaultCrosshair(false)
    UpdateSky()
    ApplyShaders(false)
    if SpiritFolder then pcall(function() SpiritFolder:Destroy() end) end
    if MbEffect then pcall(function() MbEffect:Destroy() end) end
    if W.CurrentCamera then W.CurrentCamera.FieldOfView=70 end
    if OGui then pcall(function() OGui:Destroy() end) end
    pcall(function() if Window and Window.Destroy then Window:Destroy() end end)
end

UI.ShowMessages=RegDesc("Show Messages",SettingsTab:Toggle({Title="Show Messages",Value=true,Callback=function(v) S.ShowMessages=v end}),"Показывать уведомления")
UI.ShowComments=RegDesc("Show Comments On Functions",SettingsTab:Toggle({Title="Show Comments On Functions",Value=false,Callback=function(v) ApplyComments(v) end}),"Показывать описания функций")
UI.Theme=SettingsTab:Dropdown({Title="Theme",Values={"Pitch Black","Midnight","Crimson","Amethyst","Emerald","Ocean","Amber","Rose","Cyberpunk","Sakura","Obsidian Gold","Arctic Frost","Toxic Lime","Blood Moon","Sunset","Phantom Violet"},Value="Pitch Black",Multi=false,AllowNone=false,Callback=function(v) S.Theme=v pcall(function() WindUI:SetTheme(v) end) ApplyThemeVisuals(v) task.defer(function() ApplyComments(S.ShowComments) end) end})
UI.PlateIcon=SettingsTab:Dropdown({Title="Plate Icon",Values={"zap","flame","crown","swords","shield","star","sparkles","skull","ghost","eye","rocket","target","heart","sun","moon","diamond"},Value="zap",Multi=false,AllowNone=false,Callback=function(v) ApplyPlateIcon(v) ApplyThemeVisuals(S.Theme) end})

local CfgDir,MemCfgs,CfgName,SelectedCfg="ProHub_Configs",{},"default","default"
local function EnsureCfgDir() pcall(function() if isfolder and makefolder and not isfolder(CfgDir) then makefolder(CfgDir) end end) end
EnsureCfgDir()

local function GetCfgList()
    local list,seen={},{}
    EnsureCfgDir()
    pcall(function() if listfiles then for _,f in ipairs(listfiles(CfgDir)) do local n=f:match("([^/\\]+)%.json$") if n and not seen[n] then seen[n]=true table.insert(list,n) end end end end)
    for n,_ in pairs(MemCfgs) do if not seen[n] then seen[n]=true table.insert(list,n) end end
    if #list==0 then table.insert(list,"default") end
    return list
end

local function SetElem(el,val)
    if not el then return end
    pcall(function() if el.Set then el:Set(val) end end)
    pcall(function() if el.Select then el:Select(val) end end)
end

local function SaveCfg(name)
    name=(name and name:gsub("[^%w_%-%s]","")) or "default"
    if name=="" then name="default" end
    local ok,enc=pcall(function() return HS:JSONEncode(S) end)
    if not ok then return end
    MemCfgs[name]=enc
    EnsureCfgDir()
    pcall(function() if writefile then writefile(CfgDir.."/"..name..".json",enc) end end)
    SelectedCfg=name
    local lst=GetCfgList()
    pcall(function() if UI.CfgDrop and UI.CfgDrop.Refresh then UI.CfgDrop:Refresh(lst) end end)
    SetElem(UI.CfgDrop,name)
    Notify("Конфиг сохранен: "..name,2.5)
end

local function LoadCfg(name)
    local raw=MemCfgs[name]
    pcall(function() local p=CfgDir.."/"..name..".json" if isfile and readfile and isfile(p) then raw=readfile(p) end end)
    if not raw then Notify("Конфиг не найден",2.5) return end
    local ok,data=pcall(function() return HS:JSONDecode(raw) end)
    if not ok or type(data)~="table" then return end
    for k,v in pairs(data) do if S[k]~=nil then S[k]=v end end
    if not Skies[S.SkyStyle] then S.SkyStyle="Cloudy Horizon" end
    S.MotionBlurStrength=math.clamp(tonumber(S.MotionBlurStrength) or 0.5,0.5,1)
    S.AimSmooth=math.clamp(tonumber(S.AimSmooth) or 1,0.1,1)
    S.WatermarkTransparency=math.clamp(tonumber(S.WatermarkTransparency) or 15,0,100)
    S.TotemHealth=math.clamp(tonumber(S.TotemHealth) or 0,0,90)
    S.Speed=math.clamp(tonumber(S.Speed) or 16,16,50)
    S.JumpPower=math.clamp(tonumber(S.JumpPower) or 50,50,100)
    for k,el in pairs(UI) do if S[k]~=nil then SetElem(el,S[k]) end end
    ApplyWatermarkTransparency(S.WatermarkTransparency)
    ApplyComments(S.ShowComments)
    Notify("Конфиг загружен: "..name,2.5)
end

local function DeleteCfg(name)
    MemCfgs[name]=nil
    pcall(function() local p=CfgDir.."/"..name..".json" if isfile and delfile and isfile(p) then delfile(p) end end)
    local lst=GetCfgList()
    SelectedCfg=lst[1] or "default"
    pcall(function() if UI.CfgDrop and UI.CfgDrop.Refresh then UI.CfgDrop:Refresh(lst) end end)
    SetElem(UI.CfgDrop,SelectedCfg)
    Notify("Конфиг удален: "..name,2.5)
end

RegDesc("Config Name",SettingsTab:Input({Title="Config Name",Value="default",Placeholder="Введите имя...",Callback=function(v) if v and v~="" then CfgName=v end end}),"Имя нового конфига")
UI.CfgDrop=SettingsTab:Dropdown({Title="Select Config",Values=GetCfgList(),Value="default",Multi=false,AllowNone=false,Callback=function(v) SelectedCfg=v end})
RegDesc("Save Config",SettingsTab:Button({Title="Save Config",Callback=function() SaveCfg(CfgName) end}),"Сохранить текущие настройки")
RegDesc("Load Config",SettingsTab:Button({Title="Load Config",Callback=function() LoadCfg(SelectedCfg) end}),"Загрузить выбранный конфиг")
RegDesc("Delete Config",SettingsTab:Button({Title="Delete Config",Callback=function() DeleteCfg(SelectedCfg) end}),"Удалить выбранный конфиг")
RegDesc("Unload Script",SettingsTab:Button({Title="Unload Script",Callback=UnloadScript}),"Полностью выгрузить скрипт и очистить эффекты")
RegDesc("Leave",SettingsTab:Button({Title="Leave",Callback=function() pcall(function() LP:Kick("ProHub Leave") end) task.wait(0.1) pcall(function() game:Shutdown() end) end}),"Выйти с сервера")
RegDesc("Rejoin",SettingsTab:Button({Title="Rejoin",Callback=function() if #P:GetPlayers()<=1 then TS:Teleport(game.PlaceId,LP) else TS:TeleportToPlaceInstance(game.PlaceId,game.JobId,LP) end end}),"Перезайти на сервер")
RegDesc("Respawn",SettingsTab:Button({Title="Respawn",Callback=function() local _,h=CharParts(LP) if h then h.Health=0 end end}),"Возродить персонажа")

task.defer(function()
    ApplyComments(false)
    Notify("ProHub успешно загружен!",2.5)
end)
