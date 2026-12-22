local Players = game:GetService("Players")
local LP = Players.LocalPlayer
local RS = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local TS = game:GetService("TweenService")
local WS = game:GetService("Workspace")
local VU = game:GetService("VirtualUser")
local SG = game:GetService("StarterGui")
local HS = game:GetService("HttpService")
local R = game:GetService("ReplicatedStorage")
local M = LP:GetMouse()

local isfile = isfile or function() return false end
local readfile = readfile or function() return "" end
local writefile = writefile or function() end
local makefolder = makefolder or function() end
local isfolder = isfolder or function() return false end

local CF = "BlackHub"
local CFG = CF .. "/c.json"

local S = {
    a = true, b = false, c = 500, d = false, e = false, f = 20,
    g = false, h = false, i = false, j = 16, k = 50,
    l = true, m = true, n = false, p = "Fruit",
    r = "Sea3", s = nil, t = false, u = 80, v = "stop",
    w = false, x = true, y = true, z = true,
    afMode = "quest"
}

local function tw(o, pr, t)
    pcall(function() TS:Create(o, TweenInfo.new(t or 0.2), pr):Play() end)
end
local function nt(t, d, du)
    pcall(function() SG:SetCore("SendNotification", {Title = t or "Black Hub", Text = d or "", Duration = du or 3}) end)
end
local function cp(txt)
    pcall(function()
        if setclipboard then setclipboard(txt) elseif toclipboard then toclipboard(txt) end
    end)
end
local function sc()
    pcall(function()
        if not isfolder(CF) then makefolder(CF) end
        writefile(CFG, HS:JSONEncode({
            j=S.j, k=S.k, l=S.l, m=S.m, c=S.c, p=S.p, a=S.a, n=S.n,
            u=S.u, w=S.w, x=S.x, y=S.y, z=S.z, am=S.afMode
        }))
    end)
end
local function lc()
    pcall(function()
        if isfolder(CF) and isfile(CFG) then
            local d = HS:JSONDecode(readfile(CFG))
            if type(d) == "table" then
                for kk, vv in pairs(d) do
                    if kk == "am" then S.afMode = vv
                    elseif S[kk] ~= nil then S[kk] = vv end
                end
            end
        end
    end)
end
lc()

local ID = {
    Sea1 = {
        {"Starter Island", CFrame.new(973,16,1413)}, {"Jungle", CFrame.new(-1612,37,147)}, {"Pirate Village", CFrame.new(-1146,22,3814)},
        {"Desert", CFrame.new(894,6,4371)}, {"Frozen Village", CFrame.new(1347,37,-1325)}, {"Marineford", CFrame.new(-4914,25,4281)},
        {"Skylands", CFrame.new(-4869,733,-2635)}, {"Prison", CFrame.new(4875,5,734)}, {"Magma Village", CFrame.new(-5242,8,8524)},
        {"Underwater City", CFrame.new(3780,22,-3498)}, {"Fountain City", CFrame.new(5345,15,1045)}, {"Colosseum", CFrame.new(-1503,219,1369)},
    },
    Sea2 = {
        {"Kingdom of Rose", CFrame.new(-1300,15,-340)}, {"Green Zone", CFrame.new(-2448,73,-3210)}, {"Graveyard", CFrame.new(-5600,50,-1200)},
        {"Hot and Cold", CFrame.new(-6127,15,-5040)}, {"Ice Castle", CFrame.new(6148,294,-6741)}, {"Forgotten Island", CFrame.new(-3032,317,-10075)},
        {"Desert Island", CFrame.new(1029,32,520)}, {"Diamond Island", CFrame.new(-1576,198,13)}, {"Cafe", CFrame.new(1087,18,-1220)},
        {"Cursed Ship", Vector3.new(923,125,32885)}, {"Flamingo Mansion", Vector3.new(-281,306,609)}, {"Flamingo Room", Vector3.new(2284,15,905)},
    },
    Sea3 = {
        {"Port Town", CFrame.new(-12463,22,-7552)}, {"Hydra Island", CFrame.new(5229,610,-6722)}, {"Great Tree", CFrame.new(2681,1682,-7190)},
        {"Floating Turtle", CFrame.new(-13274,531,-7579)}, {"Haunted Castle", CFrame.new(-9509,142,5535)}, {"Sea of Treats", CFrame.new(-11025,103,8780)},
        {"Tiki Outpost", CFrame.new(-16101,12,380)}, {"Peanut Island", CFrame.new(-9515,147,5636)}, {"Cake Land", CFrame.new(-12224,5,10515)},
        {"Castle on the Sea", Vector3.new(-5075,314,-3150)},
    }
}

local function clr()
    local c = LP.Character
    if not c then return end
    local r = c:FindFirstChild("HumanoidRootPart")
    if not r then return end
    for _, n in ipairs({"P1","P2","P3","P4","AFBP"}) do
        local x = r:FindFirstChild(n)
        if x then x:Destroy() end
    end
    r.Velocity = Vector3.zero
    r.RotVelocity = Vector3.zero
end

local function tp2(isl, f)
    local c = LP.Character
    if not c then return end
    local r = c:FindFirstChild("HumanoidRootPart")
    local h = c:FindFirstChild("Humanoid")
    if not r then return end
    local tc
    if type(isl[2]) == "Vector3" then
        pcall(function()
            local rem = R:FindFirstChild("Remotes")
            if rem then
                local cf = rem:FindFirstChild("CommF_")
                if cf then cf:InvokeServer("requestEntrance", isl[2]) end
            end
        end)
        tc = CFrame.new(isl[2])
    else tc = isl[2] end
    clr()
    if h then h.PlatformStand = false end
    if f then
        local pn = S.h
        S.h = true; S.t = true
        local d = (r.Position - tc.Position).Magnitude
        if d < 5 then S.h = pn; S.t = false; return end
        r.Anchored = true
        local du = math.max(0.5, d / 325)
        TS:Create(r, TweenInfo.new(du, Enum.EasingStyle.Linear), {CFrame = tc}):Play()
        nt("Black Hub", "Teleport: " .. isl[1])
        task.delay(du + 0.2, function()
            local c2 = LP.Character
            if c2 then
                local r2 = c2:FindFirstChild("HumanoidRootPart")
                if r2 then r2.Anchored = false; r2.CFrame = tc; r2.Velocity = Vector3.zero end
            end
            S.t = false
            if not pn then S.h = false end
        end)
    else
        local w = r.Anchored
        r.Anchored = true; r.CFrame = tc
        task.wait(0.12)
        r.Anchored = w
        task.wait(0.05)
        r.CFrame = tc
        nt("Black Hub", "Teleport: " .. isl[1])
    end
end

-- ============ AUTOFARM ============
local afBP = nil
local lastQuestTry = 0
local lastQuestNtf = 0

local BOSS_KEYWORDS = {
    "boss","king","queen","captain","magma","yeti","gorilla","bobby","fajita",
    "smoke","desert","snow","marine","pirate","brute","cyborg","diamond","jeremy",
    "obese","chief","warden","swan","lab","core","order","cursed","reborn",
    "dragon","hydra","tiki","cake","peanut","castle","haunted","floating","great",
    "tree","port","town"
}

local function isBoss(mob)
    if not mob or not mob:IsA("Model") then return false end
    local h = mob:FindFirstChild("Humanoid")
    if not h then return false end
    if h.MaxHealth and h.MaxHealth >= 800 then return true end
    local nm = mob.Name:lower()
    for _, kw in ipairs(BOSS_KEYWORDS) do
        if nm:find(kw, 1, true) then return true end
    end
    return false
end

local function clearAF()
    if afBP then pcall(function() afBP:Destroy() end); afBP = nil end
    local c = LP.Character
    if c then
        local r = c:FindFirstChild("HumanoidRootPart")
        if r then r.Anchored = false; r.Velocity = Vector3.zero end
    end
end

local function tpAnchor(cframe)
    local c = LP.Character
    if not c then return end
    local r = c:FindFirstChild("HumanoidRootPart")
    if not r then return end
    r.Velocity = Vector3.zero
    r.RotVelocity = Vector3.zero
    local was = r.Anchored
    r.Anchored = true
    r.CFrame = cframe
    task.wait(0.1)
    r.Anchored = was
    task.wait(0.05)
    r.CFrame = cframe
end

local npcCache, npcCacheTime = nil, 0
local function findQuestNpc()
    if os.clock() - npcCacheTime < 2 and npcCache ~= nil then
        return npcCache.model, npcCache.prompt, npcCache.cd
    end
    local c = LP.Character
    if not c then return nil end
    local hrp = c:FindFirstChild("HumanoidRootPart")
    if not hrp then return nil end
    local cpos = hrp.Position
    local bm, bd, bp, bcd = nil, math.huge, nil, nil
    local function chk(obj, depth)
        if depth > 6 then return end
        if obj:IsA("Model") and obj ~= c then
            local prompt = obj:FindFirstChildOfClass("ProximityPrompt")
            local cd = obj:FindFirstChildOfClass("ClickDetector")
            if not prompt and not cd then
                for _, d in pairs(obj:GetDescendants()) do
                    if not prompt and d:IsA("ProximityPrompt") then prompt = d end
                    if not cd and d:IsA("ClickDetector") then cd = d end
                    if prompt and cd then break end
                end
            end
            if prompt or cd then
                local nh = obj:FindFirstChild("HumanoidRootPart") or obj:FindFirstChild("Head")
                if nh then
                    local txt = ""
                    if prompt then txt = ((prompt.ActionText or "") .. " " .. (prompt.ObjectText or "") .. " " .. obj.Name):lower() end
                    if cd then txt = txt .. " " .. obj.Name:lower() end
                    local skip = txt:find("shop") or txt:find("buy") or txt:find("sell") or txt:find("store")
                        or txt:find("dealer") or txt:find("fish") or txt:find("boat") or txt:find("upgrade")
                        or txt:find("ability") or txt:find("spawn")
                    if not skip then
                        local isQ = txt:find("quest") or txt:find("talk") or txt:find("mission") or txt:find("bounty") or txt:find("accept") or txt:find("start")
                        if isQ then
                            local d = (nh.Position - cpos).Magnitude
                            if d < bd then bm, bd, bp, bcd = obj, d, prompt, cd end
                        end
                    end
                end
            end
        end
        for _, ch in pairs(obj:GetChildren()) do
            if ch:IsA("Folder") or ch:IsA("Model") then chk(ch, depth + 1) end
        end
    end
    for _, ch in pairs(WS:GetChildren()) do chk(ch, 0) end
    npcCache = {model=bm, prompt=bp, cd=bcd}
    npcCacheTime = os.clock()
    return bm, bp, bcd
end

local function tryAccDialog()
    local accepted = false
    local t0 = os.clock()
    while os.clock() - t0 < 1.5 do
        for _, obj in pairs(LP.PlayerGui:GetDescendants()) do
            if obj:IsA("TextButton") or obj:IsA("ImageButton") then
                local txt = (obj.Text or ""):lower()
                local nm = (obj.Name or ""):lower()
                if txt:find("accept") or txt == "yes" or txt == "ok" or txt:find("talk") or nm:find("accept") or nm == "yes" or nm:find("talk") then
                    if obj.Visible ~= false then
                        pcall(function() firesignal(obj.MouseButton1Click) end)
                        pcall(function() firesignal(obj.Activated) end)
                        pcall(function() obj:Activate() end)
                        pcall(function()
                            local vim = game:GetService("VirtualInputManager")
                            local pos, size = obj.AbsolutePosition, obj.AbsoluteSize
                            vim:SendMouseButtonEvent(pos.X + size.X/2, pos.Y + size.Y/2, 0, true, obj, 1)
                            task.wait(0.05)
                            vim:SendMouseButtonEvent(pos.X + size.X/2, pos.Y + size.Y/2, 0, false, obj, 1)
                        end)
                        accepted = true
                        break
                    end
                end
            end
        end
        if accepted then break end
        task.wait(0.1)
    end
    if not accepted then
        pcall(function()
            VU:CaptureController()
            VU:KeyDown(Enum.KeyCode.E)
            task.wait(0.05)
            VU:KeyUp(Enum.KeyCode.E)
        end)
    end
    return accepted
end

local function takeQuest()
    local npc, prompt, cd = findQuestNpc()
    if not npc then return false, false, nil end
    local nh = npc:FindFirstChild("HumanoidRootPart") or npc:FindFirstChild("Head")
    if not nh then return false, false, nil end
    if afBP then afBP:Destroy(); afBP = nil end
    tpAnchor(nh.CFrame + Vector3.new(0, 3, 0))
    task.wait(0.2)
    if prompt then
        if fireproximityprompt then pcall(function() fireproximityprompt(prompt) end)
        else pcall(function() prompt:Trigger() end) end
    end
    if cd then
        if fireclickdetector then pcall(function() fireclickdetector(cd) end)
        else pcall(function() cd:FireServer() end) end
    end
    pcall(function()
        VU:CaptureController()
        VU:KeyDown(Enum.KeyCode.E)
        task.wait(0.05)
        VU:KeyUp(Enum.KeyCode.E)
    end)
    task.wait(0.3)
    local accepted = tryAccDialog()
    return true, accepted, npc
end

local function equipWeapon()
    local c = LP.Character
    if not c then return nil end
    if S.p == "Melee" then
        local eq = c:FindFirstChildOfClass("Tool")
        local bp = LP:FindFirstChild("Backpack")
        if eq and bp then pcall(function() eq.Parent = bp end) end
        return nil
    end
    local bp = LP:FindFirstChild("Backpack")
    local function matches(tool)
        local nm = tool.Name:lower()
        local tt = (tool.ToolTip or ""):lower()
        if S.p == "Sword" then
            return nm:find("sword") or nm:find("cutlass") or nm:find("blade") or nm:find("saber") or nm:find("katana") or nm:find("trident") or nm:find("scythe") or nm:find("staff") or nm:find("wando")
        elseif S.p == "Gun" then
            return nm:find("gun") or nm:find("pistol") or nm:find("rifle") or nm:find("revolver") or nm:find("bazooka") or nm:find("shotgun") or nm:find("slingshot") or nm:find("flintlock") or nm:find("musket") or nm:find("cannon") or nm:find("bow") or nm:find("launcher")
        elseif S.p == "Fruit" then
            if tt:find("fruit") or tt:find("devil") then return true end
            local fruits = {"bomb","flame","quake","light","rubber","spring","ice","magma","quicksand","dark","door","sand","buddha","portal","dough","control","gravity","venom","shadow","blizzard","sound","phoenix","pain","love","leopard","kitsune","mammoth","gas","trex","t-rex","rocket","spin","chop","barrier","smoke","spike","blade","ghost","revive","diamond","falcon","dragon","spirit","rumble"}
            for _, fn in ipairs(fruits) do if nm:find(fn) then return true end end
            return false
        end
        return false
    end
    local eq = c:FindFirstChildOfClass("Tool")
    if eq and matches(eq) then return eq end
    if eq and bp then pcall(function() eq.Parent = bp end) end
    if bp then
        for _, it in pairs(bp:GetChildren()) do
            if it:IsA("Tool") and matches(it) then
                pcall(function() it.Parent = c end)
                task.wait(0.05)
                return it
            end
        end
    end
    if bp then
        for _, it in pairs(bp:GetChildren()) do
            if it:IsA("Tool") then
                pcall(function() it.Parent = c end)
                task.wait(0.05)
                return it
            end
        end
    end
    return nil
end

local function attackTarget(mob)
    local c = LP.Character
    if not c then return end
    local r = c:FindFirstChild("HumanoidRootPart")
    if not r then return end
    if not afBP or afBP.Parent ~= r then
        if afBP then afBP:Destroy() end
        afBP = Instance.new("BodyPosition")
        afBP.Name = "AFBP"
        afBP.MaxForce = Vector3.new(1e6, 1e6, 1e6)
        afBP.P = 10000
        afBP.D = 500
        afBP.Parent = r
    end
    local mh = mob:FindFirstChild("HumanoidRootPart")
    if mh then
        local target = mh.Position + Vector3.new(0, 5, 0)
        afBP.Position = target
        pcall(function() r.CFrame = CFrame.new(target, mh.Position) end)
    end
    local tool = equipWeapon()
    if tool then pcall(function() tool:Activate() end) end
    pcall(function()
        VU:CaptureController()
        VU:Button1Down(Vector2.new(0,0))
        task.wait(0.05)
        VU:Button1Up(Vector2.new(0,0))
    end)
end

local function findBoss()
    local c = LP.Character
    if not c then return nil end
    local r = c:FindFirstChild("HumanoidRootPart")
    if not r then return nil end
    local ef = WS:FindFirstChild("Enemies")
    local cl, bd = nil, math.huge
    if ef then
        for _, mb in pairs(ef:GetChildren()) do
            if mb:IsA("Model") and mb ~= c and isBoss(mb) then
                local mh = mb:FindFirstChild("HumanoidRootPart")
                local mhum = mb:FindFirstChild("Humanoid")
                if mh and mhum and mhum.Health > 0 then
                    local d = (mh.Position - r.Position).Magnitude
                    if d < bd then bd = d; cl = mb end
                end
            end
        end
    end
    return cl
end

local function findRegularEnemy()
    local c = LP.Character
    if not c then return nil end
    local r = c:FindFirstChild("HumanoidRootPart")
    if not r then return nil end
    local ef = WS:FindFirstChild("Enemies")
    local cl, bd = nil, math.huge
    if ef then
        for _, mb in pairs(ef:GetChildren()) do
            if mb:IsA("Model") and mb ~= c and not isBoss(mb) then
                local mh = mb:FindFirstChild("HumanoidRootPart")
                local mhum = mb:FindFirstChild("Humanoid")
                if mh and mhum and mhum.Health > 0 then
                    local d = (mh.Position - r.Position).Magnitude
                    if d < bd and d < S.c then bd = d; cl = mb end
                end
            end
        end
    end
    return cl
end

local function autoTick()
    local c = LP.Character
    if not c then return end
    local r = c:FindFirstChild("HumanoidRootPart")
    local h = c:FindFirstChild("Humanoid")
    if not r or not h then return end

    if S.afMode == "npc" then
        local boss = findBoss()
        if boss then
            attackTarget(boss)
            return
        end
        local reg = findRegularEnemy()
        if reg then
            attackTarget(reg)
            return
        end
    else
        local ef = WS:FindFirstChild("Enemies")
        local cl, bd = nil, math.huge
        if ef then
            for _, mb in pairs(ef:GetChildren()) do
                if mb:IsA("Model") and mb ~= c then
                    local mh = mb:FindFirstChild("HumanoidRootPart")
                    local mhum = mb:FindFirstChild("Humanoid")
                    if mh and mhum and mhum.Health > 0 then
                        local d = (mh.Position - r.Position).Magnitude
                        if d < bd then bd = d; cl = mb end
                    end
                end
            end
        end
        if cl then
            attackTarget(cl)
            return
        end
    end

    if afBP then afBP:Destroy(); afBP = nil end

    if os.clock() - lastQuestTry > 2 then
        lastQuestTry = os.clock()
        local ok, accepted, npc = takeQuest()
        if ok and npc then
            if os.clock() - lastQuestNtf > 1.5 then
                nt("Black Hub", accepted and ("Quest: " .. npc.Name) or ("Talked: " .. npc.Name))
                lastQuestNtf = os.clock()
            end
        else
            if os.clock() - lastQuestNtf > 5 then
                nt("Black Hub", "No quest NPC nearby")
                lastQuestNtf = os.clock()
            end
        end
    end
end

task.spawn(function()
    while task.wait(0.25) do
        if S.b then pcall(autoTick) end
    end
end)

-- ============ GUI ============
local G = Instance.new("ScreenGui")
G.Name = "BlackHub"
G.ResetOnSpawn = false
G.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
G.IgnoreGuiInset = true
G.Parent = LP:WaitForChild("PlayerGui")

local I = Instance.new("TextButton")
I.Size = UDim2.new(0,50,0,50)
I.Position = UDim2.new(0,20,0.5,-25)
I.BackgroundColor3 = Color3.fromRGB(5,5,6)
I.Text = "B"
I.TextColor3 = Color3.fromRGB(255,255,255)
I.TextSize = 26
I.Font = Enum.Font.GothamBlack
I.BorderSizePixel = 0
I.AutoButtonColor = false
I.Visible = true
I.ZIndex = 100
I.Parent = G
Instance.new("UICorner", I).CornerRadius = UDim.new(1,0)
local IS = Instance.new("UIStroke")
IS.Color = Color3.fromRGB(90,90,95); IS.Thickness = 2; IS.Parent = I

local F = Instance.new("Frame")
F.Size = UDim2.new(0,540,0,420)
F.Position = UDim2.new(0.5,-270,0.5,-210)
F.BackgroundColor3 = Color3.fromRGB(8,8,10)
F.BorderSizePixel = 0
F.Visible = false
F.Parent = G
Instance.new("UICorner", F).CornerRadius = UDim.new(0,10)
local FS = Instance.new("UIStroke")
FS.Color = Color3.fromRGB(55,55,60); FS.Transparency = 0.2; FS.Thickness = 1; FS.ApplyStrokeMode = Enum.ApplyStrokeMode.Border; FS.Parent = F

local TB = Instance.new("Frame")
TB.Size = UDim2.new(1,0,0,36)
TB.BackgroundColor3 = Color3.fromRGB(14,14,17)
TB.BorderSizePixel = 0
TB.Parent = F
Instance.new("UICorner", TB).CornerRadius = UDim.new(0,10)

local TL = Instance.new("TextLabel")
TL.Size = UDim2.new(0,110,1,0)
TL.Position = UDim2.new(0,14,0,0)
TL.BackgroundTransparency = 1
TL.Text = "Black Hub"
TL.TextColor3 = Color3.fromRGB(240,240,245)
TL.TextSize = 16
TL.Font = Enum.Font.GothamBold
TL.TextXAlignment = Enum.TextXAlignment.Left
TL.Parent = TB

local CT = Instance.new("TextButton")
CT.Size = UDim2.new(0, 210, 0, 18)
CT.Position = UDim2.new(0, 120, 0.5, -9)
CT.BackgroundTransparency = 1
CT.Text = "• @BlackHubSheat  Beta 1.0"
CT.TextColor3 = Color3.fromRGB(90, 180, 255)
CT.TextSize = 11
CT.Font = Enum.Font.GothamBold
CT.AutoButtonColor = false
CT.TextXAlignment = Enum.TextXAlignment.Left
CT.Parent = TB
CT.MouseButton1Click:Connect(function() cp("@BlackHubSheat") end)

local VB = Instance.new("Frame")
VB.Size = UDim2.new(0,60,0,20)
VB.Position = UDim2.new(1,-110,0.5,-10)
VB.BackgroundColor3 = Color3.fromRGB(25,25,28)
VB.BorderSizePixel = 0
VB.Parent = TB
Instance.new("UICorner", VB).CornerRadius = UDim.new(0,5)
local VS = Instance.new("UIStroke")
VS.Color = Color3.fromRGB(110,110,120); VS.Transparency = 0.3; VS.Thickness = 1; VS.ApplyStrokeMode = Enum.ApplyStrokeMode.Border; VS.Parent = VB
local VL = Instance.new("TextLabel")
VL.Size = UDim2.new(1,0,1,0); VL.BackgroundTransparency = 1
VL.Text = "1.7"; VL.TextColor3 = Color3.fromRGB(230,230,235); VL.TextSize = 10; VL.Font = Enum.Font.GothamBold; VL.Parent = VB

local X = Instance.new("TextButton")
X.Size = UDim2.new(0,28,0,28)
X.Position = UDim2.new(1,-34,0,4)
X.BackgroundColor3 = Color3.fromRGB(45,45,50)
X.Text = "x"
X.TextColor3 = Color3.fromRGB(240,240,245)
X.TextSize = 14
X.Font = Enum.Font.GothamBold
X.BorderSizePixel = 0
X.AutoButtonColor = false
X.Parent = TB
Instance.new("UICorner", X).CornerRadius = UDim.new(0,6)

local MN = Instance.new("TextButton")
MN.Size = UDim2.new(0,28,0,28)
MN.Position = UDim2.new(1,-66,0,4)
MN.BackgroundColor3 = Color3.fromRGB(35,35,40)
MN.Text = "-"
MN.TextColor3 = Color3.fromRGB(230,230,235)
MN.TextSize = 14
MN.Font = Enum.Font.GothamBold
MN.BorderSizePixel = 0
MN.AutoButtonColor = false
MN.Parent = TB
Instance.new("UICorner", MN).CornerRadius = UDim.new(0,6)

local TD = Instance.new("Frame")
TD.Size = UDim2.new(1,0,0,1)
TD.Position = UDim2.new(0,0,0,36)
TD.BackgroundColor3 = Color3.fromRGB(65,65,70)
TD.BackgroundTransparency = 0.3
TD.BorderSizePixel = 0
TD.Parent = F

local TBB = Instance.new("Frame")
TBB.Size = UDim2.new(0,110,1,-37)
TBB.Position = UDim2.new(0,0,0,37)
TBB.BackgroundColor3 = Color3.fromRGB(12,12,14)
TBB.BorderSizePixel = 0
TBB.Parent = F

local CT2 = Instance.new("Frame")
CT2.Size = UDim2.new(1,-110,1,-37)
CT2.Position = UDim2.new(0,110,0,37)
CT2.BackgroundColor3 = Color3.fromRGB(8,8,10)
CT2.BorderSizePixel = 0
CT2.Parent = F

local TN = {"Main","Info","Farm","PvP","ESP","Teleport","Ostr","Settings"}
local TF, TBT = {}, {}

local function mkT(nm, idx)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1,0,0,36)
    b.Position = UDim2.new(0,0,0,(idx-1)*38)
    b.BackgroundColor3 = (nm == "Main") and Color3.fromRGB(32,32,36) or Color3.fromRGB(12,12,14)
    b.Text = nm
    b.TextColor3 = (nm == "Main") and Color3.fromRGB(255,255,255) or Color3.fromRGB(160,160,170)
    b.TextSize = 14
    b.Font = Enum.Font.GothamMedium
    b.BorderSizePixel = 0
    b.AutoButtonColor = false
    b.Parent = TBB
    Instance.new("UICorner", b).CornerRadius = UDim.new(0,6)
    TBT[nm] = b
    local pg = Instance.new("ScrollingFrame")
    pg.Size = UDim2.new(1,-16,1,-16)
    pg.Position = UDim2.new(0,8,0,8)
    pg.BackgroundTransparency = 1
    pg.BorderSizePixel = 0
    pg.ScrollBarThickness = 3
    pg.ScrollBarImageColor3 = Color3.fromRGB(130,130,140)
    pg.CanvasSize = UDim2.new(0,0,0,0)
    pg.AutomaticCanvasSize = Enum.AutomaticSize.Y
    pg.Visible = (nm == "Main")
    pg.Parent = CT2
    TF[nm] = pg
    local lay = Instance.new("UIListLayout")
    lay.Padding = UDim.new(0,6)
    lay.SortOrder = Enum.SortOrder.LayoutOrder
    lay.Parent = pg
    b.MouseButton1Click:Connect(function()
        for tn, p in pairs(TF) do p.Visible = (tn == nm) end
        for tn, bb in pairs(TBT) do
            bb.BackgroundColor3 = (tn == nm) and Color3.fromRGB(32,32,36) or Color3.fromRGB(12,12,14)
            bb.TextColor3 = (tn == nm) and Color3.fromRGB(255,255,255) or Color3.fromRGB(160,160,170)
        end
    end)
end
for i, n in ipairs(TN) do mkT(n, i) end

local function addTg(tab, ltxt, key, cb)
    local fr = Instance.new("Frame")
    fr.Size = UDim2.new(1,-8,0,40); fr.BackgroundColor3 = Color3.fromRGB(18,18,21); fr.BorderSizePixel = 0; fr.Parent = TF[tab]
    Instance.new("UICorner", fr).CornerRadius = UDim.new(0,6)
    local s = Instance.new("UIStroke"); s.Color = Color3.fromRGB(55,55,60); s.Transparency = 0.3; s.Thickness = 1; s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border; s.Parent = fr
    local lb = Instance.new("TextLabel"); lb.Size = UDim2.new(1,-70,1,0); lb.Position = UDim2.new(0,12,0,0); lb.BackgroundTransparency = 1
    lb.Text = ltxt; lb.TextColor3 = Color3.fromRGB(235,235,240); lb.TextSize = 13; lb.Font = Enum.Font.Gotham; lb.TextXAlignment = Enum.TextXAlignment.Left; lb.Parent = fr
    local tg = Instance.new("TextButton"); tg.Size = UDim2.new(0,46,0,22); tg.Position = UDim2.new(1,-56,0.5,-11)
    tg.BackgroundColor3 = S[key] and Color3.fromRGB(220,220,225) or Color3.fromRGB(38,38,43); tg.Text = ""; tg.BorderSizePixel = 0; tg.AutoButtonColor = false; tg.Parent = fr
    Instance.new("UICorner", tg).CornerRadius = UDim.new(0,11)
    local kn = Instance.new("Frame"); kn.Size = UDim2.new(0,18,0,18); kn.Position = S[key] and UDim2.new(1,-20,0.5,-9) or UDim2.new(0,2,0.5,-9)
    kn.BackgroundColor3 = S[key] and Color3.fromRGB(10,10,12) or Color3.fromRGB(220,220,225); kn.BorderSizePixel = 0; kn.Parent = tg
    Instance.new("UICorner", kn).CornerRadius = UDim.new(0,9)
    tg.MouseButton1Click:Connect(function()
        S[key] = not S[key]
        tg.BackgroundColor3 = S[key] and Color3.fromRGB(220,220,225) or Color3.fromRGB(38,38,43)
        kn.BackgroundColor3 = S[key] and Color3.fromRGB(10,10,12) or Color3.fromRGB(220,220,225)
        tw(kn, {Position = S[key] and UDim2.new(1,-20,0.5,-9) or UDim2.new(0,2,0.5,-9)}, 0.15)
        if cb then cb(S[key]) end
    end)
end

local function addSl(tab, ltxt, key, mnV, mxV, st, sf, cb)
    local fr = Instance.new("Frame"); fr.Size = UDim2.new(1,-8,0,58); fr.BackgroundColor3 = Color3.fromRGB(18,18,21); fr.BorderSizePixel = 0; fr.Parent = TF[tab]
    Instance.new("UICorner", fr).CornerRadius = UDim.new(0,6)
    local s = Instance.new("UIStroke"); s.Color = Color3.fromRGB(55,55,60); s.Transparency = 0.3; s.Thickness = 1; s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border; s.Parent = fr
    local lb = Instance.new("TextLabel"); lb.Size = UDim2.new(1,-100,0,20); lb.Position = UDim2.new(0,12,0,6); lb.BackgroundTransparency = 1
    lb.Text = ltxt; lb.TextColor3 = Color3.fromRGB(235,235,240); lb.TextSize = 13; lb.Font = Enum.Font.Gotham; lb.TextXAlignment = Enum.TextXAlignment.Left; lb.Parent = fr
    local vl = Instance.new("TextLabel"); vl.Size = UDim2.new(0,80,0,20); vl.Position = UDim2.new(1,-92,0,6); vl.BackgroundTransparency = 1
    vl.Text = tostring(S[key]) .. (sf or ""); vl.TextColor3 = Color3.fromRGB(220,220,225); vl.TextSize = 13; vl.Font = Enum.Font.GothamBold; vl.TextXAlignment = Enum.TextXAlignment.Right; vl.Parent = fr
    local br = Instance.new("Frame"); br.Size = UDim2.new(1,-24,0,6); br.Position = UDim2.new(0,12,0,36); br.BackgroundColor3 = Color3.fromRGB(38,38,43); br.BorderSizePixel = 0; br.Parent = fr
    Instance.new("UICorner", br).CornerRadius = UDim.new(0,3)
    local fl = Instance.new("Frame"); fl.Size = UDim2.new(math.clamp((S[key]-mnV)/(mxV-mnV),0,1),0,1,0); fl.BackgroundColor3 = Color3.fromRGB(220,220,225); fl.BorderSizePixel = 0; fl.Parent = br
    Instance.new("UICorner", fl).CornerRadius = UDim.new(0,3)
    local dr = false
    local function upd(x)
        local rl = math.clamp((x - br.AbsolutePosition.X) / br.AbsoluteSize.X, 0, 1)
        local v = math.clamp(math.floor((mnV + rl*(mxV-mnV))/st + 0.5)*st, mnV, mxV)
        S[key] = v; fl.Size = UDim2.new(rl,0,1,0); vl.Text = tostring(v) .. (sf or "")
        if cb then cb(v) end
    end
    br.InputBegan:Connect(function(inp) if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then dr = true; upd(inp.Position.X) end end)
    UIS.InputChanged:Connect(function(inp) if dr and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then upd(inp.Position.X) end end)
    UIS.InputEnded:Connect(function(inp) if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then dr = false; sc() end end)
end

local function addBt(tab, ltxt, cb)
    local b = Instance.new("TextButton"); b.Size = UDim2.new(1,-8,0,38); b.BackgroundColor3 = Color3.fromRGB(28,28,32); b.Text = ltxt
    b.TextColor3 = Color3.fromRGB(240,240,245); b.TextSize = 13; b.Font = Enum.Font.GothamBold; b.BorderSizePixel = 0; b.AutoButtonColor = false; b.Parent = TF[tab]
    Instance.new("UICorner", b).CornerRadius = UDim.new(0,6)
    local s = Instance.new("UIStroke"); s.Color = Color3.fromRGB(70,70,78); s.Transparency = 0.3; s.Thickness = 1; s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border; s.Parent = b
    b.MouseButton1Click:Connect(function() pcall(cb) end)
end

local function mkSec(tab, hgt, ttl)
    local fr = Instance.new("Frame"); fr.Size = UDim2.new(1,-8,0,hgt); fr.BackgroundColor3 = Color3.fromRGB(18,18,21); fr.BorderSizePixel = 0; fr.Parent = TF[tab]
    Instance.new("UICorner", fr).CornerRadius = UDim.new(0,8)
    local s = Instance.new("UIStroke"); s.Color = Color3.fromRGB(65,65,72); s.Transparency = 0.3; s.Thickness = 1; s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border; s.Parent = fr
    if ttl then
        local h = Instance.new("TextLabel"); h.Size = UDim2.new(1,-14,0,13); h.Position = UDim2.new(0,9,0,5); h.BackgroundTransparency = 1
        h.Text = ttl; h.TextColor3 = Color3.fromRGB(200,200,210); h.TextSize = 10; h.Font = Enum.Font.GothamBold; h.TextXAlignment = Enum.TextXAlignment.Left; h.Parent = fr
        local d = Instance.new("Frame"); d.Size = UDim2.new(1,-14,0,1); d.Position = UDim2.new(0,7,0,20); d.BackgroundColor3 = Color3.fromRGB(80,80,90); d.BackgroundTransparency = 0.5; d.BorderSizePixel = 0; d.Parent = fr
    end
    return fr
end

local function secUser(tab)
    local fr = mkSec(tab, 74, "User Profile")
    local n = Instance.new("TextLabel"); n.Size = UDim2.new(1,-24,0,18); n.Position = UDim2.new(0,12,0,28); n.BackgroundTransparency = 1
    n.Text = LP.DisplayName; n.TextColor3 = Color3.fromRGB(240,240,245); n.TextSize = 16; n.Font = Enum.Font.GothamBold; n.TextXAlignment = Enum.TextXAlignment.Left; n.Parent = fr
    local u = Instance.new("TextLabel"); u.Size = UDim2.new(1,-24,0,14); u.Position = UDim2.new(0,12,0,50); u.BackgroundTransparency = 1
    u.Text = "@" .. LP.Name; u.TextColor3 = Color3.fromRGB(140,140,150); u.TextSize = 12; u.Font = Enum.Font.Gotham; u.TextXAlignment = Enum.TextXAlignment.Left; u.Parent = fr
end

local function secInfo(tab)
    local fr = mkSec(tab, 108, "Information")
    local rows = { {"Executor", "Mobile"}, {"Game", "Blox Fruits"}, {"Version", "1.7"}, {"Sea", S.r} }
    local y = 26
    for _, inf in ipairs(rows) do
        local k = Instance.new("TextLabel"); k.Size = UDim2.new(0,65,0,14); k.Position = UDim2.new(0,9,0,y); k.BackgroundTransparency = 1
        k.Text = inf[1]..":"; k.TextColor3 = Color3.fromRGB(130,130,140); k.TextSize = 10; k.Font = Enum.Font.GothamBold; k.TextXAlignment = Enum.TextXAlignment.Left; k.Parent = fr
        local v = Instance.new("TextLabel"); v.Size = UDim2.new(1,-85,0,14); v.Position = UDim2.new(0,75,0,y); v.BackgroundTransparency = 1
        v.Text = tostring(inf[2]); v.TextColor3 = Color3.fromRGB(220,220,225); v.TextSize = 10; v.Font = Enum.Font.Gotham; v.TextXAlignment = Enum.TextXAlignment.Left; v.TextTruncate = Enum.TextTruncate.AtEnd; v.Parent = fr
        y = y + 18
    end
end

local function secSt(tab)
    local fr = Instance.new("Frame"); fr.Size = UDim2.new(1,-8,0,28); fr.BackgroundColor3 = Color3.fromRGB(18,18,21); fr.BorderSizePixel = 0; fr.Parent = TF[tab]
    Instance.new("UICorner", fr).CornerRadius = UDim.new(0,6)
    local s = Instance.new("UIStroke"); s.Color = Color3.fromRGB(65,65,72); s.Transparency = 0.3; s.Thickness = 1; s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border; s.Parent = fr
    local d = Instance.new("Frame"); d.Size = UDim2.new(0,8,0,8); d.Position = UDim2.new(0,10,0.5,-4); d.BackgroundColor3 = Color3.fromRGB(240,240,245); d.BorderSizePixel = 0; d.Parent = fr
    Instance.new("UICorner", d).CornerRadius = UDim.new(1,0)
    local l = Instance.new("TextLabel"); l.Size = UDim2.new(1,-30,1,0); l.Position = UDim2.new(0,24,0,0); l.BackgroundTransparency = 1
    l.Text = "Active"; l.TextColor3 = Color3.fromRGB(200,200,210); l.TextSize = 10; l.Font = Enum.Font.GothamBold; l.TextXAlignment = Enum.TextXAlignment.Left; l.Parent = fr
end

local WB = {}
local function wSel(tab)
    local fr = mkSec(tab, 80, "Weapon")
    local opts = {"Fruit","Sword","Gun","Melee"}
    for i, nm in ipairs(opts) do
        local b = Instance.new("TextButton"); b.Size = UDim2.new(0.23,-4,0,34); b.Position = UDim2.new((i-1)*0.25,6,0,30)
        b.BackgroundColor3 = (S.p == nm) and Color3.fromRGB(220,220,225) or Color3.fromRGB(35,35,40)
        b.Text = nm; b.TextColor3 = (S.p == nm) and Color3.fromRGB(10,10,12) or Color3.fromRGB(220,220,225)
        b.TextSize = 12; b.Font = Enum.Font.GothamBold; b.BorderSizePixel = 0; b.AutoButtonColor = false; b.Parent = fr
        Instance.new("UICorner", b).CornerRadius = UDim.new(0,5)
        WB[nm] = b
        b.MouseButton1Click:Connect(function()
            S.p = nm
            for on, ob in pairs(WB) do
                local a = (on == nm)
                ob.BackgroundColor3 = a and Color3.fromRGB(220,220,225) or Color3.fromRGB(35,35,40)
                ob.TextColor3 = a and Color3.fromRGB(10,10,12) or Color3.fromRGB(220,220,225)
            end
            sc()
        end)
    end
end

local AFModeButtons = {}
local function afModeSel(tab)
    local fr = mkSec(tab, 80, "Auto Farm Mode")
    local opts = {"Quest", "NPC Kill"}
    local map = {Quest = "quest", ["NPC Kill"] = "npc"}
    for i, nm in ipairs(opts) do
        local b = Instance.new("TextButton")
        b.Size = UDim2.new(0.48, -6, 0, 34)
        b.Position = UDim2.new((i-1)*0.5, 6, 0, 30)
        local active = (S.afMode == map[nm])
        b.BackgroundColor3 = active and Color3.fromRGB(220,220,225) or Color3.fromRGB(35,35,40)
        b.Text = nm
        b.TextColor3 = active and Color3.fromRGB(10,10,12) or Color3.fromRGB(220,220,225)
        b.TextSize = 12
        b.Font = Enum.Font.GothamBold
        b.BorderSizePixel = 0
        b.AutoButtonColor = false
        b.Parent = fr
        Instance.new("UICorner", b).CornerRadius = UDim.new(0,5)
        AFModeButtons[nm] = b
        b.MouseButton1Click:Connect(function()
            S.afMode = map[nm]
            for on, ob in pairs(AFModeButtons) do
                local a = (on == nm)
                ob.BackgroundColor3 = a and Color3.fromRGB(220,220,225) or Color3.fromRGB(35,35,40)
                ob.TextColor3 = a and Color3.fromRGB(10,10,12) or Color3.fromRGB(220,220,225)
            end
            sc()
        end)
    end
end

local ILF, sBtns, iBtns = nil, {}, {}

local function rbl()
    if ILF then for _, ch in pairs(ILF:GetChildren()) do if ch:IsA("TextButton") then ch:Destroy() end end end
    iBtns = {}
    local lst = ID[S.r] or {}
    if #lst > 0 then S.s = lst[1] else S.s = nil end
    for i, isl in ipairs(lst) do
        local b = Instance.new("TextButton"); b.Size = UDim2.new(1,-12,0,32); b.Position = UDim2.new(0,6,0,(i-1)*34)
        local sel = (i == 1)
        b.BackgroundColor3 = sel and Color3.fromRGB(220,220,225) or Color3.fromRGB(30,30,35)
        b.Text = isl[1]; b.TextColor3 = sel and Color3.fromRGB(10,10,12) or Color3.fromRGB(230,230,235)
        b.TextSize = 12; b.Font = Enum.Font.Gotham; b.BorderSizePixel = 0; b.AutoButtonColor = false; b.Parent = ILF
        Instance.new("UICorner", b).CornerRadius = UDim.new(0,5)
        b.MouseButton1Click:Connect(function()
            S.s = isl
            for in2, ob in pairs(iBtns) do
                local a = (in2 == isl[1])
                ob.BackgroundColor3 = a and Color3.fromRGB(220,220,225) or Color3.fromRGB(30,30,35)
                ob.TextColor3 = a and Color3.fromRGB(10,10,12) or Color3.fromRGB(230,230,235)
            end
        end)
        iBtns[isl[1]] = b
    end
end

local function tpTab(tab)
    local sp = mkSec(tab, 60, "Sea")
    local ss = {"Sea1","Sea2","Sea3"}
    for i, sea in ipairs(ss) do
        local b = Instance.new("TextButton"); b.Size = UDim2.new(0.3,-6,0,30); b.Position = UDim2.new((i-1)*0.33,6,0,26)
        b.BackgroundColor3 = (S.r == sea) and Color3.fromRGB(220,220,225) or Color3.fromRGB(35,35,40)
        b.Text = sea; b.TextColor3 = (S.r == sea) and Color3.fromRGB(10,10,12) or Color3.fromRGB(220,220,225)
        b.TextSize = 12; b.Font = Enum.Font.GothamBold; b.BorderSizePixel = 0; b.AutoButtonColor = false; b.Parent = sp
        Instance.new("UICorner", b).CornerRadius = UDim.new(0,5)
        sBtns[sea] = b
        b.MouseButton1Click:Connect(function()
            S.r = sea; S.s = nil
            for sn, sb in pairs(sBtns) do
                local a = (sn == sea)
                sb.BackgroundColor3 = a and Color3.fromRGB(220,220,225) or Color3.fromRGB(35,35,40)
                sb.TextColor3 = a and Color3.fromRGB(10,10,12) or Color3.fromRGB(220,220,225)
            end
            rbl()
        end)
    end
    local ip = mkSec(tab, 420, "Islands")
    ILF = Instance.new("Frame"); ILF.Size = UDim2.new(1,-12,1,-30); ILF.Position = UDim2.new(0,6,0,26); ILF.BackgroundTransparency = 1; ILF.Parent = ip
    rbl()
    addBt(tab, "Teleport to Selected", function() if S.s then tp2(S.s, false) end end)
    addBt(tab, "Fly to Selected (Noclip)", function() if S.s then tp2(S.s, true) end end)
    addBt(tab, "Stop Fly / Cancel TP", function()
        clearAF()
        local c = LP.Character
        if c then local r = c:FindFirstChild("HumanoidRootPart"); if r then r.Anchored = false; r.Velocity = Vector3.zero end end
        S.t = false
    end)
end

-- 2D ESP
local FRUITS = {"Rocket","Spin","Chop","Spring","Bomb","Smoke","Spike","Flame","Falcon","Ice","Sand","Dark","Diamond","Light","Rubber","Barrier","Ghost","Magma","Quake","Buddha","Love","Spider","Sound","Phoenix","Portal","Rumble","Pain","Blizzard","Gravity","Dough","Shadow","Control","Venom","Spirit","Mammoth","Gas","T-Rex","Dragon","Leopard","Kitsune"}
local RAR = {Rocket=1,Spin=1,Chop=1,Spring=1,Bomb=1,Smoke=1,Spike=2,Flame=2,Falcon=2,Ice=2,Sand=2,Dark=2,Diamond=2,Light=2,Rubber=2,Barrier=2,Ghost=2,Magma=3,Quake=3,Buddha=3,Love=3,Spider=3,Sound=3,Phoenix=3,Portal=3,Rumble=3,Pain=3,Blizzard=3,Gravity=4,Dough=4,Shadow=4,Control=4,Venom=4,Spirit=4,Mammoth=4,Gas=4,["T-Rex"]=4,Dragon=5,Leopard=5,Kitsune=5}
local FRUITS_LOW = {}
for _, fn in ipairs(FRUITS) do FRUITS_LOW[fn:lower()] = fn end
local BCOL = {Smoke=Color3.fromRGB(180,180,180), Flame=Color3.fromRGB(255,120,0), Ice=Color3.fromRGB(120,200,255), Light=Color3.fromRGB(255,230,100), Dark=Color3.fromRGB(120,0,160), Magma=Color3.fromRGB(255,60,0), Rubber=Color3.fromRGB(160,100,50), Quake=Color3.fromRGB(200,200,200), Revive=Color3.fromRGB(255,255,100), Bomb=Color3.fromRGB(255,100,100)}

local function fCol(n)
    local r = RAR[n] or 1
    if r == 1 then return Color3.fromRGB(200,200,200) end
    if r == 2 then return Color3.fromRGB(80,200,80) end
    if r == 3 then return Color3.fromRGB(70,130,255) end
    if r == 4 then return Color3.fromRGB(255,165,0) end
    return Color3.fromRGB(255,60,60)
end
local function bCol(n)
    for bn, col in pairs(BCOL) do if n:lower():find(bn:lower(), 1, true) then return col end end
    return Color3.fromRGB(200,200,200)
end

local espGui = Instance.new("ScreenGui")
espGui.Name = "BlackHubESP"
espGui.ResetOnSpawn = false
espGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
espGui.IgnoreGuiInset = true
espGui.Parent = LP:WaitForChild("PlayerGui")

local espTargets = {}
local espPool = {}

local function getRoot(obj)
    if obj:IsA("BasePart") then return obj end
    return obj:FindFirstChild("HumanoidRootPart") or obj:FindFirstChild("Handle") or obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart")
end

local function addTarget(t, obj, color, label, kind)
    table.insert(t, {obj=obj, color=color, label=label, kind=kind})
end

local function scanTargets()
    local t = {}
    local c = LP.Character

    local ef = WS:FindFirstChild("Enemies")
    if ef then
        for _, m in pairs(ef:GetChildren()) do
            if m:IsA("Model") and m ~= c then
                local h = m:FindFirstChild("Humanoid")
                if h and h.Health > 0 then
                    addTarget(t, m, Color3.fromRGB(255,70,70), m.Name, "enemy")
                end
            end
        end
    end

    if S.x then
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= LP and p.Character then
                local h = p.Character:FindFirstChild("Humanoid")
                if h and h.Health > 0 then
                    local lvl = "?"
                    pcall(function()
                        local ls = p:FindFirstChild("leaderstats")
                        if ls and ls:FindFirstChild("Level") then lvl = tostring(ls.Level.Value) end
                    end)
                    addTarget(t, p.Character, Color3.fromRGB(70,255,130), p.Name .. " [" .. lvl .. "]", "player")
                end
            end
        end
    end

    if S.y or S.z then
        local visited = {}
        local function scan(obj, depth)
            if depth > 3 then return end
            if visited[obj] then return end
            visited[obj] = true
            if obj ~= c and not obj:FindFirstChildOfClass("Humanoid") then
                local low = obj.Name:lower()
                if S.y then
                    for fl, fn in pairs(FRUITS_LOW) do
                        if low:find(fl, 1, true) then
                            addTarget(t, obj, fCol(fn), fn, "fruit")
                            break
                        end
                    end
                end
                if S.z and low:find("berry", 1, true) then
                    addTarget(t, obj, bCol(obj.Name), obj.Name, "berry")
                end
            end
            for _, ch in pairs(obj:GetChildren()) do
                if ch:IsA("Folder") or ch:IsA("Model") or ch:IsA("Tool") then
                    scan(ch, depth + 1)
                end
            end
        end
        local ef2 = WS:FindFirstChild("Enemies")
        for _, ch in pairs(WS:GetChildren()) do
            if ch ~= ef2 and ch ~= c then
                if ch:IsA("Folder") or ch:IsA("Model") or ch:IsA("Tool") then
                    scan(ch, 0)
                elseif ch:IsA("BasePart") then
                    local low = ch.Name:lower()
                    if S.y then for fl, fn in pairs(FRUITS_LOW) do if low:find(fl, 1, true) then addTarget(t, ch, fCol(fn), fn, "fruit"); break end end end
                    if S.z and low:find("berry", 1, true) then addTarget(t, ch, bCol(ch.Name), ch.Name, "berry") end
                end
            end
        end
    end

    espTargets = t
end

local function clearESP()
    espTargets = {}
    for _, g in pairs(espPool) do
        pcall(function() g.lbl:Destroy() end)
        pcall(function() g.box:Destroy() end)
        pcall(function() g.stroke:Destroy() end)
    end
    espPool = {}
end

local function makeESPGui(obj)
    local box = Instance.new("Frame")
    box.BackgroundTransparency = 1
    box.BorderSizePixel = 0
    box.Visible = false
    box.ZIndex = 20
    box.Parent = espGui

    local stroke = Instance.new("UIStroke")
    stroke.Thickness = 1.5
    stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    stroke.Color = Color3.new(1,1,1)
    stroke.Parent = box

    local lbl = Instance.new("TextLabel")
    lbl.BackgroundTransparency = 1
    lbl.Size = UDim2.new(0, 240, 0, 18)
    lbl.AnchorPoint = Vector2.new(0.5, 1)
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 13
    lbl.TextColor3 = Color3.new(1,1,1)
    lbl.TextStrokeTransparency = 0
    lbl.TextStrokeColor3 = Color3.new(0,0,0)
    lbl.Visible = false
    lbl.ZIndex = 21
    lbl.Parent = espGui

    local g = {lbl=lbl, box=box, stroke=stroke}
    espPool[obj] = g
    return g
end

RS.RenderStepped:Connect(function()
    if not S.w then
        for _, g in pairs(espPool) do
            g.lbl.Visible = false
            g.box.Visible = false
        end
        return
    end
    local cam = WS.CurrentCamera
    if not cam then return end
    local vp = cam.ViewportSize
    local camPos = cam.CFrame.Position
    local active = {}

    for _, t in ipairs(espTargets) do
        local obj = t.obj
        if obj and obj.Parent then
            local root = getRoot(obj)
            if root then
                local pos = root.Position
                local dist = (pos - camPos).Magnitude
                local sp = cam:WorldToViewportPoint(pos)
                local g = espPool[obj] or makeESPGui(obj)
                if sp.Z > 0 and sp.X >= 0 and sp.X <= vp.X and sp.Y >= 0 and sp.Y <= vp.Y then
                    active[obj] = true
                    g.lbl.Visible = true
                    g.box.Visible = true
                    g.lbl.Position = UDim2.new(0, sp.X, 0, sp.Y - 6)
                    g.lbl.Text = t.label .. " (" .. math.floor(dist) .. "m)"
                    g.lbl.TextColor3 = t.color
                    local hgt = math.clamp(2200 / math.max(dist, 8), 14, 180)
                    local wid = hgt * 0.55
                    g.box.Size = UDim2.new(0, wid, 0, hgt)
                    g.box.Position = UDim2.new(0, sp.X - wid/2, 0, sp.Y - hgt/2)
                    g.stroke.Color = t.color
                else
                    active[obj] = true
                    g.lbl.Visible = false
                    g.box.Visible = false
                end
            end
        end
    end

    for obj, g in pairs(espPool) do
        if not active[obj] then
            pcall(function() g.lbl:Destroy() end)
            pcall(function() g.box:Destroy() end)
            pcall(function() g.stroke:Destroy() end)
            espPool[obj] = nil
        end
    end
end)

task.spawn(function()
    while task.wait(2.5) do
        if S.w then pcall(scanTargets) end
    end
end)

local function eTab(tab)
    addTg(tab, "ESP Enabled", "w", function(v)
        if v then
            pcall(scanTargets)
        else
            clearESP()
        end
    end)
    addTg(tab, "ESP Players", "x", function() if S.w then pcall(scanTargets) end end)
    addTg(tab, "ESP Fruits", "y", function() if S.w then pcall(scanTargets) end end)
    addTg(tab, "ESP Berries", "z", function() if S.w then pcall(scanTargets) end end)
    addBt(tab, "Refresh ESP", function() pcall(scanTargets) end)
    addBt(tab, "Clear ESP", function() clearESP() end)
end

local function apSpd(v) local c = LP.Character; if c and c:FindFirstChild("Humanoid") then c.Humanoid.WalkSpeed = v end end
local function apJmp(v) local c = LP.Character; if c and c:FindFirstChild("Humanoid") then c.Humanoid.JumpPower = v; c.Humanoid.UseJumpPower = true end end
local function hkHum(h)
    if not h then return end
    h:GetPropertyChangedSignal("WalkSpeed"):Connect(function() if S.l and h.WalkSpeed ~= S.j then h.WalkSpeed = S.j end end)
    h:GetPropertyChangedSignal("JumpPower"):Connect(function() if S.m and h.JumpPower ~= S.k then h.JumpPower = S.k end end)
end
local function hkChr(c) if not c then return end; local h = c:WaitForChild("Humanoid", 10); if h then hkHum(h) end end
if LP.Character then hkChr(LP.Character) end
LP.CharacterAdded:Connect(hkChr)

secUser("Info"); secInfo("Info"); secSt("Info")

addTg("Main", "Anti-AFK", "a", function() sc() end)
addBt("Main", "Random Teleport", function()
    local c = LP.Character
    if c and c:FindFirstChild("HumanoidRootPart") then c.HumanoidRootPart.CFrame = CFrame.new(math.random(-2000,2000),200,math.random(-2000,2000)) end
end)
addBt("Main", "Respawn", function() if LP.Character then LP.Character:BreakJoints() end end)

addTg("Farm", "Auto Farm", "b", function(v)
    nt("Black Hub", v and "Auto Farm ON" or "Auto Farm OFF")
    if v then
        if S.g then S.g = false; clr() end
    else
        clearAF()
    end
end)
afModeSel("Farm")
wSel("Farm")
addSl("Farm", "Distance", "c", 50, 2000, 10, " studs", function() sc() end)
addBt("Farm", "Take Quest Now", function()
    lastQuestTry = 0
    lastQuestNtf = 0
    nt("Black Hub", "Searching quest...")
end)

addTg("PvP", "Aimbot", "d")
addTg("PvP", "Kill Aura", "e")
addSl("PvP", "Kill Aura Range", "f", 5, 100, 1, " studs", function() sc() end)

eTab("ESP")
tpTab("Teleport")

addTg("Ostr", "Fly", "g", function(v)
    nt("Black Hub", v and "Fly ON" or "Fly OFF")
    if not v then clr() end
end)
addTg("Ostr", "Noclip", "h")
addTg("Ostr", "Infinite Jump", "i")

addSl("Settings", "WalkSpeed", "j", 8, 500, 1, "", function(v) if S.l then apSpd(v) end end)
addTg("Settings", "Speed ON", "l", function(v) if v then apSpd(S.j) else apSpd(16) end sc() end)
addSl("Settings", "JumpPower", "k", 10, 500, 1, "", function(v) if S.m then apJmp(v) end end)
addTg("Settings", "Jump ON", "m", function(v) if v then apJmp(S.k) else apJmp(50) end sc() end)
addTg("Settings", "Walk on Water", "n")
addBt("Settings", "Save Config", function() sc(); nt("Black Hub", "Saved") end)
addBt("Settings", "Load Config", function() lc(); nt("Black Hub", "Loaded") end)

local WP = nil
RS.Heartbeat:Connect(function()
    if S.n then
        if not WP or not WP.Parent then
            WP = Instance.new("Part"); WP.Name = "P5"; WP.Size = Vector3.new(120,1,120); WP.Anchored = true; WP.CanCollide = true
            WP.CanQuery = false; WP.CanTouch = false; WP.CastShadow = false; WP.Transparency = 1; WP.Parent = WS
        end
        local c = LP.Character
        if c and c:FindFirstChild("HumanoidRootPart") then local p = c.HumanoidRootPart.Position; WP.Position = Vector3.new(p.X,1.5,p.Z) end
    elseif WP then WP:Destroy(); WP = nil end
end)

RS.Heartbeat:Connect(function()
    local c = LP.Character
    if c and c:FindFirstChild("Humanoid") then
        local h = c.Humanoid
        if S.l and h.WalkSpeed ~= S.j then h.WalkSpeed = S.j end
        if S.m and h.JumpPower ~= S.k then h.JumpPower = S.k; h.UseJumpPower = true end
    end
end)

RS.Stepped:Connect(function()
    if (S.h or S.t or S.g) and LP.Character then
        for _, p in pairs(LP.Character:GetDescendants()) do
            if p:IsA("BasePart") then p.CanCollide = false end
        end
    end
end)

UIS.JumpRequest:Connect(function()
    if S.i and LP.Character and LP.Character:FindFirstChild("Humanoid") then LP.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping) end
end)

local FP, FG = nil, nil
RS.Heartbeat:Connect(function()
    local c = LP.Character
    if not c then return end
    local r = c:FindFirstChild("HumanoidRootPart")
    local h = c:FindFirstChild("Humanoid")
    if not r or not h then return end
    if S.g and not S.t then
        if not FP or FP.Parent ~= r then
            if FP then FP:Destroy() end
            FP = Instance.new("BodyPosition"); FP.Name = "P1"; FP.MaxForce = Vector3.new(1e6,1e6,1e6); FP.P = 10000; FP.D = 500; FP.Position = r.Position; FP.Parent = r
        end
        if not FG or FG.Parent ~= r then
            if FG then FG:Destroy() end
            FG = Instance.new("BodyGyro"); FG.Name = "P2"; FG.MaxTorque = Vector3.new(1e6,1e6,1e6); FG.P = 10000; FG.D = 500; FG.Parent = r
        end
        local cam = WS.CurrentCamera
        local d = Vector3.zero
        if UIS:IsKeyDown(Enum.KeyCode.W) then d += cam.CFrame.LookVector end
        if UIS:IsKeyDown(Enum.KeyCode.S) then d -= cam.CFrame.LookVector end
        if UIS:IsKeyDown(Enum.KeyCode.A) then d -= cam.CFrame.RightVector end
        if UIS:IsKeyDown(Enum.KeyCode.D) then d += cam.CFrame.RightVector end
        if UIS:IsKeyDown(Enum.KeyCode.Space) then d += Vector3.new(0,1,0) end
        if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then d -= Vector3.new(0,1,0) end
        if S.v == "up" then d += Vector3.new(0,1,0) end
        if S.v == "down" then d -= Vector3.new(0,1,0) end
        if S.v == "left" then d -= cam.CFrame.RightVector end
        if S.v == "right" then d += cam.CFrame.RightVector end
        FP.Position = r.Position + d * S.u * 0.016
        FG.CFrame = cam.CFrame
    else
        if FP then FP:Destroy(); FP = nil end
        if FG then FG:Destroy(); FG = nil end
    end
end)

task.spawn(function()
    while task.wait(30) do if S.a then VU:CaptureController(); VU:ClickButton1(Vector2.new(0,0)) end end
end)

-- FLY v1
local FGUI = Instance.new("ScreenGui")
FGUI.Name = "Fly"
FGUI.ResetOnSpawn = false
FGUI.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
FGUI.IgnoreGuiInset = true
FGUI.Parent = LP:WaitForChild("PlayerGui")

local FF = Instance.new("Frame")
FF.Size = UDim2.new(0,210,0,250)
FF.Position = UDim2.new(0.5,90,0.5,-125)
FF.BackgroundColor3 = Color3.fromRGB(8,8,10)
FF.BorderSizePixel = 0
FF.Visible = false
FF.Parent = FGUI
Instance.new("UICorner", FF).CornerRadius = UDim.new(0,10)

local FTB = Instance.new("Frame")
FTB.Size = UDim2.new(1,0,0,30)
FTB.BackgroundColor3 = Color3.fromRGB(14,14,17)
FTB.BorderSizePixel = 0
FTB.Parent = FF
Instance.new("UICorner", FTB).CornerRadius = UDim.new(0,10)

local FTT = Instance.new("TextLabel")
FTT.Size = UDim2.new(1,-40,1,0); FTT.Position = UDim2.new(0,10,0,0); FTT.BackgroundTransparency = 1
FTT.Text = "Fly v1"; FTT.TextColor3 = Color3.fromRGB(240,240,245); FTT.TextSize = 14; FTT.Font = Enum.Font.GothamBold; FTT.TextXAlignment = Enum.TextXAlignment.Left; FTT.Parent = FTB

local FCL = Instance.new("TextButton")
FCL.Size = UDim2.new(0,22,0,22); FCL.Position = UDim2.new(1,-26,0.5,-11); FCL.BackgroundColor3 = Color3.fromRGB(45,45,50)
FCL.Text = "x"; FCL.TextColor3 = Color3.fromRGB(240,240,245); FCL.TextSize = 12; FCL.Font = Enum.Font.GothamBold; FCL.BorderSizePixel = 0; FCL.AutoButtonColor = false; FCL.Parent = FTB
Instance.new("UICorner", FCL).CornerRadius = UDim.new(0,5)

local function arBtn(txt, pos, dn)
    local b = Instance.new("TextButton"); b.Size = UDim2.new(0,54,0,54); b.Position = pos; b.BackgroundColor3 = Color3.fromRGB(28,28,32)
    b.Text = txt; b.TextColor3 = Color3.fromRGB(240,240,245); b.TextSize = 26; b.Font = Enum.Font.GothamBold; b.BorderSizePixel = 0; b.AutoButtonColor = false; b.Parent = FF
    Instance.new("UICorner", b).CornerRadius = UDim.new(0,8)
    local function prs() S.v = dn; b.BackgroundColor3 = Color3.fromRGB(220,220,225); b.TextColor3 = Color3.fromRGB(10,10,12) end
    local function rls() if S.v == dn then S.v = "stop" end; b.BackgroundColor3 = Color3.fromRGB(28,28,32); b.TextColor3 = Color3.fromRGB(240,240,245) end
    b.MouseButton1Down:Connect(prs); b.MouseButton1Up:Connect(rls); b.MouseLeave:Connect(rls)
end
arBtn("↑", UDim2.new(0.5,-27,0,60), "up")
arBtn("↓", UDim2.new(0.5,-27,0,120), "down")
arBtn("←", UDim2.new(0.5,-87,0,90), "left")
arBtn("→", UDim2.new(0.5,33,0,90), "right")

local SL = Instance.new("TextLabel"); SL.Size = UDim2.new(1,-20,0,16); SL.Position = UDim2.new(0,10,0,180); SL.BackgroundTransparency = 1
SL.Text = "Speed: " .. tostring(S.u); SL.TextColor3 = Color3.fromRGB(220,220,225); SL.TextSize = 12; SL.Font = Enum.Font.GothamBold; SL.TextXAlignment = Enum.TextXAlignment.Left; SL.Parent = FF
local SB = Instance.new("Frame"); SB.Size = UDim2.new(1,-20,0,6); SB.Position = UDim2.new(0,10,0,202); SB.BackgroundColor3 = Color3.fromRGB(38,38,43); SB.BorderSizePixel = 0; SB.Parent = FF
Instance.new("UICorner", SB).CornerRadius = UDim.new(0,3)
local SF = Instance.new("Frame"); SF.Size = UDim2.new((S.u-10)/290,0,1,0); SF.BackgroundColor3 = Color3.fromRGB(220,220,225); SF.BorderSizePixel = 0; SF.Parent = SB
Instance.new("UICorner", SF).CornerRadius = UDim.new(0,3)
local sdr = false
local function upS(x)
    local rl = math.clamp((x - SB.AbsolutePosition.X) / SB.AbsoluteSize.X, 0, 1)
    local v = math.floor((10 + rl * 290)/5 + 0.5) * 5
    S.u = v; SF.Size = UDim2.new(rl,0,1,0); SL.Text = "Speed: " .. tostring(v); sc()
end
SB.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then sdr = true; upS(i.Position.X) end end)
UIS.InputChanged:Connect(function(i) if sdr and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then upS(i.Position.X) end end)
UIS.InputEnded:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then sdr = false end end)

local fdr, fds, fsp
FTB.InputBegan:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
        fdr = true; fds = i.Position; fsp = FF.Position
        i.Changed:Connect(function() if i.UserInputState == Enum.UserInputState.End then fdr = false end end)
    end
end)
UIS.InputChanged:Connect(function(i)
    if fdr and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
        local d = i.Position - fds
        FF.Position = UDim2.new(fsp.X.Scale, fsp.X.Offset + d.X, fsp.Y.Scale, fsp.Y.Offset + d.Y)
    end
end)

FCL.MouseButton1Click:Connect(function()
    FF.Visible = false; S.v = "stop"; clr()
end)

RS.Heartbeat:Connect(function()
    if S.g and not FF.Visible then FF.Visible = true
    elseif not S.g and FF.Visible then FF.Visible = false; S.v = "stop" end
end)

local drg, dgi, dst, sps
TB.InputBegan:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
        drg = true; dst = i.Position; sps = F.Position
        i.Changed:Connect(function() if i.UserInputState == Enum.UserInputState.End then drg = false end end)
    end
end)
TB.InputChanged:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch then dgi = i end
end)
UIS.InputChanged:Connect(function(i)
    if i == dgi and drg then
        local d = i.Position - dst
        F.Position = UDim2.new(sps.X.Scale, sps.X.Offset + d.X, sps.Y.Scale, sps.Y.Offset + d.Y)
    end
end)

local idrg, idgs, isp, moved
I.InputBegan:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
        idrg = true; moved = false; idgs = i.Position; isp = I.Position
        i.Changed:Connect(function()
            if i.UserInputState == Enum.UserInputState.End then
                idrg = false
                if not moved then F.Visible = not F.Visible end
            end
        end)
    end
end)
UIS.InputChanged:Connect(function(i)
    if idrg and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
        local d = i.Position - idgs
        if math.abs(d.X) > 8 or math.abs(d.Y) > 8 then
            moved = true
            I.Position = UDim2.new(isp.X.Scale, isp.X.Offset + d.X, isp.Y.Scale, isp.Y.Offset + d.Y)
        end
    end
end)

X.MouseButton1Click:Connect(function()
    sc(); G:Destroy(); FGUI:Destroy(); espGui:Destroy()
end)

local mn2 = false
MN.MouseButton1Click:Connect(function()
    mn2 = not mn2
    F.Size = mn2 and UDim2.new(0,540,0,37) or UDim2.new(0,540,0,420)
end)

pcall(function() nt("Black Hub", "Loaded 1.7 | " .. S.r) end)
