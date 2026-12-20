-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.CapPointHandler
-- Decompile time: 137.65 ms

local LocalPlayer = game.Players.LocalPlayer
require(game.ReplicatedStorage:WaitForChild("DistanceFade"))

local u11 = nil
local TweenService = game:GetService("TweenService")

game:GetService("CollectionService")

local RunService = game:GetService("RunService")
local GameGui = LocalPlayer.PlayerGui:WaitForChild("GameGui")
local MapBG = GameGui:WaitForChild("MapBG")
local Caps = GameGui:WaitForChild("Caps")
local main = (GameGui:WaitForChild("leaderboard")):WaitForChild("main")
local u56 = (main:WaitForChild("topbar")):WaitForChild("title")
local guide = main:WaitForChild("guide")
local u61 = {"spawn", "gameplay"}

local function activeHud() -- Line: 22; upvalues: u61 (val), LocalPlayer (val)
    local v1

    for i, v in ipairs(u61) do
        v1 = LocalPlayer.PlayerGui:FindFirstChild(v)

        if v1 and v1:IsA("ScreenGui") and v1.Enabled then
            return v1
        end
    end

    return nil
end

local u65 = nil

local function getPointsRefs() -- Line: 32; upvalues: activeHud (val), u65 (ref)
    local v1 = activeHud()

    if not v1 then
        return nil
    end

    if u65 and u65.gui == v1 and u65.left.Parent then
        return u65
    end

    local top = v1:FindFirstChild("top")
    local points = top and top:FindFirstChild("points")

    if not points then
        return nil
    end

    local v2 = points:FindFirstChild("left")
    local right = points:FindFirstChild("right")

    if v2 and right then
        u65 = {gui = v1, left = v2, right = right}
        return u65
    end

    return nil
end

local u67 = {}
local u68 = {persistent = {}, perMap = {}}

local function trackConn(a1, a2) -- Line: 59; upvalues: u68 (val)
    table.insert(u68[a2 or "perMap"], a1)
    return a1
end

local function clearPool(a1) -- Line: 64; upvalues: u68 (val)
    local v1

    for i, v in ipairs(u68[a1]) do
        if typeof(v) == "RBXScriptConnection" then
            v:Disconnect()
        end

        v1 = u68[v2]
        v1[i] = nil
    end
end

local u73 = {}
local u74 = {}
local u75 = {}
local u76 = {}
local u77 = {}
local u78 = {}

local function getTractorbeamDecals(a1) -- Line: 80; upvalues: u75 (val)
    local v1 = u75[a1]

    if v1 and #v1 > 0 then
        return v1
    end

    v1 = {}

    for i, v in ipairs(a1:GetChildren()) do
        if v:IsA("Decal") then
            table.insert(v1, v)
        end
    end

    if #v1 > 0 then
        u75[a1] = v1
    end

    return v1
end

local function getCapCircleParts(a1) -- Line: 95; upvalues: u76 (val)
    local v1 = u76[a1]
    local v2 = #a1:GetChildren()

    if v1 and v1.childCount == v2 then
        local v3 = #v1.parts

        if v3 > 0 then
            v3 = true

            for i, v in ipairs(v1.parts) do
                if v.Parent ~= a1 then
                    v3 = false
                    break
                end
            end

            if v3 then
                return v1.parts
            end
        end
    end

    v1 = {}

    for i2, i3 in ipairs(a1:GetChildren()) do
        if i3:IsA("BasePart") then
            table.insert(v1, i3)
        end
    end

    if #v1 > 0 then
        u76[a1] = {parts = v1, childCount = v2}
    end

    return v1
end

local u81 = {}
local u82 = {}

local function setTractorbeamColor(a1, a2) -- Line: 125; upvalues: u81 (val), getTractorbeamDecals (val)
    if u81[a1] == a2 then
        return
    end

    u81[a1] = a2
    a1.Color = a2

    for i, v in ipairs((getTractorbeamDecals(a1))) do
        v.Color3 = a2
    end
end

local u84 = {}
local u85 = {}
local u86 = {}

local function setCapCircleColor(a1, a2) -- Line: 138; upvalues: getCapCircleParts (val), u84 (val)
    local v1 = getCapCircleParts(a1)

    if u84[a1] == a2 then
        local v2 = true

        for i, v in ipairs(v1) do
            if v.Color ~= a2 then
                v2 = false
                break
            end
        end

        if v2 then
            return
        end
    end

    u84[a1] = a2

    for i2, i3 in ipairs(v1) do
        i3.Color = a2
    end
end

local function invalidateCapColorCaches() -- Line: 156; upvalues: u85 (val), u81 (val), u84 (val), u86 (val)
    table.clear(u85)
    table.clear(u81)
    table.clear(u84)
    table.clear(u86)
end

local function clearCapInstanceCaches()
    -- Line: 163
    -- upvalues: u75 (val), u76 (val), u77 (val), u78 (val), u81 (val), u82 (val), u84 (val), u85 (val)
    table.clear(u75)
    table.clear(u76)
    table.clear(u77)
    table.clear(u78)
    table.clear(u81)
    table.clear(u82)
    table.clear(u84)
    table.clear(u85)
end

local u90 = nil
local u91 = nil
local v1 = {
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
    (ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255))),
}
local u111 = ColorSequence.new(v1)
local u112 = nil
local u113 = nil

local function rebuildColorSequences() -- Line: 184; upvalues: u90 (ref), u91 (ref), u112 (ref), u113 (ref)
    u90 = {
        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
        ColorSequenceKeypoint.new(0.2, _G.allycolor),
        (ColorSequenceKeypoint.new(1, _G.allycolor)),
    }
    u91 = {
        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
        ColorSequenceKeypoint.new(0.2, _G.enemycolor),
        (ColorSequenceKeypoint.new(1, _G.enemycolor)),
    }
    u112 = ColorSequence.new(u90)
    u113 = ColorSequence.new(u91)
end

rebuildColorSequences()

local u124 = TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0)
local u129 = TweenInfo.new(0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut)
shared.tixMultLocal = shared.tixMultLocal or 1

local function getTixMult() -- Line: 205
    local Attribute = workspace:GetAttribute("ticketmult")

    if type(Attribute) == "number" and Attribute > 0 then
        return Attribute
    end

    return shared.tixMultLocal or 1
end

local function updateFlagSpawnsColors() -- Line: 214; upvalues: LocalPlayer (val)
    local BillboardGui, allycolor, team
    local FlagSpawns = workspace.Interactive:FindFirstChild("FlagSpawns")

    if not FlagSpawns then
        return
    end

    local v1 = LocalPlayer.Team.Name:gsub(" ", "")

    for i, v in ipairs(FlagSpawns:GetChildren()) do
        if v:IsA("Model") and v.Name:match("Flag") then
            team = v:FindFirstChild("team")
            BillboardGui = v:FindFirstChild("BillboardGui")

            if team and BillboardGui and v:GetAttribute("team") then
                allycolor = not (v:GetAttribute("team") ~= v1) and _G.allycolor
                    or _G.enemycolor

                if team.Color ~= allycolor then
                    team.Color = allycolor
                    BillboardGui.TextLabel.TextColor3 = allycolor
                end
            end
        end
    end
end

local function updateKillConfirmedColors() -- Line: 233; upvalues: LocalPlayer (val)
    local allycolor
    local Name = LocalPlayer.Team.Name

    for i, v in ipairs(workspace.Interactive:GetChildren()) do
        if v:IsA("BasePart") and v:GetAttribute("team") then
            allycolor = not (v:GetAttribute("team") == Name) and _G.allycolor or _G.enemycolor

            if v.Color ~= allycolor then
                v.Color = allycolor
            end
        end
    end
end

table.insert(
    u68.persistent,
    (workspace.Interactive.ChildAdded:Connect(function(a1) -- Line: 245; upvalues: updateFlagSpawnsColors (val)
        if a1:IsA("Folder") and a1.Name == "FlagSpawns" then
            task.wait()
            updateFlagSpawnsColors()
        end
    end))
)

task.spawn(function() -- Line: 252; upvalues: updateFlagSpawnsColors (val), updateKillConfirmedColors (val)
    local Attribute

    while true do
        task.wait(1)

        Attribute = workspace:GetAttribute("gamemode")

        if Attribute == "Capture The Flag" then
            updateFlagSpawnsColors()
        elseif Attribute == "Kill Confirmed" then
            updateKillConfirmedColors()
        end
    end
end)

local u151 = nil
local u152 = nil

local function getTournamentRefs() -- Line: 267; upvalues: u152 (ref), LocalPlayer (val), u151 (ref)
    if u152 then
        return u152
    end

    if not LocalPlayer:GetAttribute("ref") then
        return nil
    end

    local Freecam = LocalPlayer.PlayerGui:FindFirstChild("Freecam")

    if not Freecam then
        return nil
    end

    local Tournament = Freecam:FindFirstChild("Tournament")

    if not Tournament then
        return nil
    end

    local v1 = Tournament:FindFirstChild("Points")

    if not v1 then
        return nil
    end

    local Left = v1:FindFirstChild("Left")
    local Right = v1:FindFirstChild("Right")

    if Left and Right then
        v1 = Left:FindFirstChild("Points")
        local v2 = Right:FindFirstChild("Points")

        if v1 and v2 then
            local Top = Tournament:FindFirstChild("Top")
            local v3 = nil
            local v4 = nil

            if Top then
                v3 = Top:FindFirstChild("Team 1")
                v4 = Top:FindFirstChild("Team 2")
            end

            u151 = Tournament
            u152 = {left = v1, right = v2, f1 = v3, f2 = v4}

            return u152
        end

        return nil
    end

    return nil
end

local u154 = nil
local u155 = nil

local function withCommas(a1) -- Line: 305
    local v1, v2
    local v3 = tostring((math.floor(((tonumber(a1)) or 0) + 0.5)))

    repeat
        v1, v2 = v3:gsub("^(-?%d+)(%d%d%d)", "%1,%2")
        v3 = v1
    until v2 == 0

    return v3
end

local function ptsHandler(a1, a2)
    -- Line: 314
    -- upvalues: u154 (ref), u155 (ref), LocalPlayer (val), guide (val), withCommas (val), getPointsRefs (val)
    -- upvalues: TweenService (val), u124 (val), getTournamentRefs (val)
    local v1
    u154 = a1
    u155 = a2
    local v2 = LocalPlayer.Team == game.Teams["Team 1"] and a1 or a2
    local v3 = v1 and a2 or a1
    guide.left.points.Text = ("POINTS // %*"):format((withCommas(v2)))
    guide.right.points.Text = ("POINTS // %*"):format((withCommas(v3)))
    local Attribute = workspace:GetAttribute("ticketmult")
    local v4 = 1200
        * (if type(Attribute) ~= "number" then
            shared.tixMultLocal or 1
        else
            if not (Attribute > 0) then shared.tixMultLocal or 1 else Attribute)
    local v5 = UDim2.new(math.clamp(v2 / v4, 0, 1), 0, 1, 0)
    v2 = UDim2.new(math.clamp(v3 / v4, 0, 1), 0, 1, 0)
    v4 = ("%*|%*|%*"):format(v5.X.Scale, v2.X.Scale, v1)
    v3 = getPointsRefs()

    if v3 then
        if v3.leftColor ~= _G.allycolor then
            v3.left.BackgroundColor3 = _G.allycolor
            v3.leftColor = _G.allycolor
        end

        if v3.rightColor ~= _G.enemycolor then
            v3.right.BackgroundColor3 = _G.enemycolor
            v3.rightColor = _G.enemycolor
        end

        if v3.sizeKey ~= v4 then
            v3.sizeKey = v4
            TweenService:Create(
                v3.left,
                u124,
                {Size = UDim2.new(v5.X.Scale * 0.5, 0, 1, 0)}
            ):Play()

            TweenService:Create(
                v3.right,
                u124,
                {Size = UDim2.new(v2.X.Scale * 0.5, 0, 1, 0)}
            ):Play()
        end
    end

    v3 = getTournamentRefs()

    if v3 then
        if v3.sizeKey ~= v4 then
            v3.sizeKey = v4
            local left_3 = v3.left

            TweenService:Create(
                left_3,
                u124,
                {Size = v1 and v5 or v2}
            ):Play()

            local right_3 = v3.right
            TweenService:Create(
                right_3,
                u124,
                {Size = v1 and v2 or v5}
            ):Play()
        end

        if v3.f1 and v3.f2 then
            local v6 = v1 and a1 or a2
            v3.f1.Tickets.Text = v6
            v6 = v1 and a2 or a1
            v3.f2.Tickets.Text = v6
            local Tag = v3.f1.Tag
            local Attribute_2 = v1 and workspace:GetAttribute("t1")
                or workspace:GetAttribute("t2") or (if not v1 then "B" else "A")
            Tag.Text = Attribute_2
            local Tag_2 = v3.f2.Tag
            local Attribute_3 = v1 and workspace:GetAttribute("t2")
                or workspace:GetAttribute("t1") or (if not v1 then "A" else "B")
            Tag_2.Text = Attribute_3
        end
    end
end

local function checkCaps(a1)
    -- Line: 365
    -- upvalues: Caps (val), MapBG (val), LocalPlayer (val), setCapCircleColor (val), u81 (val)
    -- upvalues: getTractorbeamDecals (val)
    if not a1:IsA("Model") then
        return
    end

    local CircularProgressBar = a1:FindFirstChild("CircularProgressBar")
    local CapCircle = a1:FindFirstChild("CapCircle")

    if CircularProgressBar and CapCircle then
        local allycolor
        local v1 = "CapLabel" .. a1.Name:sub(4, 4)
        local v2 = Caps:FindFirstChild(v1)

        if v2 then
            v2:Destroy()
        end

        v2 = MapBG:FindFirstChild(v1, true)

        if v2 then
            v2:Destroy()
        end

        v2 = CircularProgressBar:Clone()
        v2.Parent = Caps
        v2.Name = v1
        v2.BackgroundTransparency = 0.85
        local v3 = Instance.new("UICorner")
        v3.CornerRadius = UDim.new(1, 0)
        v3.Parent = v2
        v3 = shared.mapScale or 1000
        local v4 = shared.mapCentre or Vector3.new(0, 0, 0)
        local ImageLabel = Instance.new("ImageLabel")
        ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
        local v5 = math.max(CapCircle.Size.X / v3 * 2, 0.08)
        ImageLabel.Size = UDim2.new(v5, 0, v5, 0)
        ImageLabel.Position = UDim2.new(math.clamp(0.5 + (CapCircle.Position.X - v4.X) / v3, 0, 1), 0, math.clamp(0.5 + (CapCircle.Position.Z - v4.Z) / v3, 0, 1), 0)
        ImageLabel.BackgroundTransparency = 1
        ImageLabel.ImageTransparency = 0.5
        local SmokeGen = a1:FindFirstChild("SmokeGen")

        if SmokeGen
            and SmokeGen:FindFirstChild("Attachment")
            and SmokeGen.Attachment:FindFirstChild("BillboardGui")
            and SmokeGen.Attachment.BillboardGui:FindFirstChild("ImageLabel") then
            ImageLabel.Image = SmokeGen.Attachment.BillboardGui.ImageLabel.Image
        end

        ImageLabel.Name = v1
        ImageLabel.Parent = MapBG
        local UIStroke = Instance.new("UIStroke")
        UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke.Thickness = 2.9
        UIStroke.Transparency = 0.5
        UIStroke.Enabled = false
        UIStroke.Color = Color3.fromRGB(255, 255, 255)
        UIStroke.Parent = v2
        local Forupazoid = a1:FindFirstChild("Forupazoid", true)
        v4 = a1:GetAttribute("Team1Tix")
        v1 = a1:GetAttribute("Team2Tix")
        v3 = LocalPlayer.Team == game.Teams["Team 1"]
        ImageLabel.ImageColor3 = if not v3 then
            if v3 then
                if not v3 then
                    if v3 then
                        Color3.fromRGB(255, 255, 255)
                    else
                        if v4 ~= 36 then Color3.fromRGB(255, 255, 255) else _G.enemycolor
                else
                    if v1 == 36 then
                        _G.enemycolor
                    else
                        if v3 then
                            Color3.fromRGB(255, 255, 255)
                        else
                            if v4 ~= 36 then Color3.fromRGB(255, 255, 255) else _G.enemycolor
            else
                if v1 ~= 36 then
                    if not v3 then
                        if v3 then
                            Color3.fromRGB(255, 255, 255)
                        else
                            if v4 ~= 36 then Color3.fromRGB(255, 255, 255) else _G.enemycolor
                    else
                        if v1 == 36 then
                            _G.enemycolor
                        else
                            if v3 then
                                Color3.fromRGB(255, 255, 255)
                            else
                                if v4 ~= 36 then Color3.fromRGB(255, 255, 255) else _G.enemycolor
                else
                    _G.allycolor
        else
            if v4 == 36 then
                _G.allycolor
            else
                if v3 then
                    if not v3 then
                        if v3 then
                            Color3.fromRGB(255, 255, 255)
                        else
                            if v4 ~= 36 then Color3.fromRGB(255, 255, 255) else _G.enemycolor
                    else
                        if v1 == 36 then
                            _G.enemycolor
                        else
                            if v3 then
                                Color3.fromRGB(255, 255, 255)
                            else
                                if v4 ~= 36 then Color3.fromRGB(255, 255, 255) else _G.enemycolor
                else
                    if v1 ~= 36 then
                        if not v3 then
                            if v3 then
                                Color3.fromRGB(255, 255, 255)
                            else
                                if v4 ~= 36 then Color3.fromRGB(255, 255, 255) else _G.enemycolor
                        else
                            if v1 == 36 then
                                _G.enemycolor
                            else
                                if v3 then
                                    Color3.fromRGB(255, 255, 255)
                                else
                                    if v4 ~= 36 then
                                        Color3.fromRGB(255, 255, 255)
                                    else
                                        _G.enemycolor
                    else
                        _G.allycolor

        setCapCircleColor(CapCircle, allycolor)

        if Forupazoid and u81[Forupazoid] ~= allycolor then
            u81[Forupazoid] = allycolor
            Forupazoid.Color = allycolor

            for i, v in ipairs((getTractorbeamDecals(Forupazoid))) do
                v.Color3 = allycolor
            end
        end

        v2:SetAttribute("Built", true)
    end
end

local u159 = false
local u160 = {}

local function currentCapColor(a1) -- Line: 445; upvalues: MapBG (val)
    local v1 = MapBG:FindFirstChild("CapLabel" .. a1.Name:sub(4, 4), true)
    return v1 and v1.ImageColor3 or Color3.fromRGB(255, 255, 255)
end

local function watchCapCircle(a1, a2) -- Line: 450; upvalues: u160 (val), MapBG (val)
    if u160[a2] then
        return
    end

    u160[a2] = (a2.ChildAdded:Connect(function(a1_2) -- Line: 452; upvalues: a1 (val), MapBG (upval)
        if a1_2:IsA("BasePart") and a1_2.Name == "circle" then
            local v1 = MapBG:FindFirstChild("CapLabel" .. a1.Name:sub(4, 4), true)
            a1_2.Color = v1 and v1.ImageColor3 or Color3.fromRGB(255, 255, 255)
        end
    end))
end

local function clearCapCircleWatchers() -- Line: 459; upvalues: u160 (val)
    for k, v in pairs(u160) do
        if typeof(v) == "RBXScriptConnection" then
            v:Disconnect()
        end

        u160[k] = nil
    end
end

local function syncCaps(a1)
    -- Line: 466
    -- upvalues: MapBG (val), u160 (val), Caps (val), u85 (val), u81 (val), u84 (val), u86 (val), checkCaps (val)
    -- upvalues: setCapCircleColor (val)
    local v1, v2, v3
    local v4 = shared.mapScale or 1000
    local v5 = shared.mapCentre or Vector3.new(0, 0, 0)
    local CapPoints = workspace:FindFirstChild("CapPoints")

    if not CapPoints then
        return
    end

    local v6 = a1

    for i, v in ipairs(CapPoints:GetChildren()) do
        if v:IsA("Model") and v.Name:sub(1, 3) == "Cap" then
            v1 = "CapLabel" .. (v.Name:sub(4, 4))
            v3 = v:FindFirstChild("CapCircle")
            v2 = MapBG:FindFirstChild(v1, true)

            if v3 and not u160[v3] then
                u160[v3] = (v3.ChildAdded:Connect(function(a1) -- Line: 452; upvalues: v (val), MapBG (upval)
                    if a1:IsA("BasePart") and a1.Name == "circle" then
                        local v1 = MapBG:FindFirstChild("CapLabel" .. v.Name:sub(4, 4), true)
                        a1.Color = v1 and v1.ImageColor3 or Color3.fromRGB(255, 255, 255)
                    end
                end))
            end

            if v6 and v3 and v:FindFirstChild("CircularProgressBar") then
                if not Caps:FindFirstChild(v1) or not v2 then
                    pcall(function()
                        -- Line: 483
                        -- upvalues: u85 (upval), u81 (upval), u84 (upval), u86 (upval), checkCaps (upval), v (val)
                        table.clear(u85)
                        table.clear(u81)
                        table.clear(u84)
                        table.clear(u86)
                        checkCaps(v)
                    end)

                    v2 = MapBG:FindFirstChild(v1, true)
                end
            end

            if v2 and v3 then
                v1 = math.max(v3.Size.X / v4 * 2, 0.08)
                v2.Size = UDim2.new(v1, 0, v1, 0)
                v2.Position = UDim2.new(math.clamp(0.5 + (v3.Position.X - v5.X) / v4, 0, 1), 0, math.clamp(0.5 + (v3.Position.Z - v5.Z) / v4, 0, 1), 0)

                if v6 then
                    setCapCircleColor(v3, v2.ImageColor3)
                end
            end
        end
    end
end

local u165 = 0

table.insert(
    u68.persistent,
    (RunService.Heartbeat:Connect(function(a1) -- Line: 508; upvalues: u159 (ref), u165 (ref), syncCaps (val)
        if not u159 then
            return
        end

        u165 = u165 + a1

        if not (u165 >= 1) then
            syncCaps(false)
            return
        end

        u165 = 0
        syncCaps(true)
    end))
)

local function createSpawnFrame(a1, a2, a3, a4, a5, a6) -- Line: 519; upvalues: u68 (val), MapBG (val)
    local v1, v2

    if a5 ~= "friendly" then
        v1 = Instance.new("Frame")
    else
        local v3
        v1 = Instance.new("TextButton")
        v1.Text = ""
        v3, v2 = v1.MouseButton1Click:Connect(function() -- Line: 526; upvalues: a6 (val)
            if shared.selectspawn then
                shared.selectspawn(a6)
                return
            end

            shared.selspawn = a6
        end)

        table.insert(u68[v2 or "perMap"], v3)
    end

    local ObjectValue = Instance.new("ObjectValue")
    ObjectValue.Name = "part"
    ObjectValue.Value = a6
    ObjectValue.Parent = v1

    if a5 == "friendly" then
        local ImageLabel = Instance.new("ImageLabel")
        ImageLabel.Name = "selected"
        ImageLabel.BackgroundTransparency = 1
        ImageLabel.BorderSizePixel = 0
        ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
        ImageLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
        ImageLabel.Size = UDim2.new(1.5, 0, 1.5, 0)
        ImageLabel.Image = "rbxassetid://126003623114665"
        ImageLabel.ImageColor3 = _G.allycolor

        ImageLabel:AddTag("allycolor")

        ImageLabel.ScaleType = Enum.ScaleType.Fit
        ImageLabel.ZIndex = v1.ZIndex + 1
        ImageLabel.Visible = a6 == shared.selspawn
        ImageLabel.Parent = v1
    end

    v2 = shared.mapScale or 1000
    local v4 = shared.mapCentre or Vector3.new(0, 0, 0)
    local v5 = math.max(a3.X / v2 * 1.4142135623730951, 0.05)
    v1.AnchorPoint = Vector2.new(0.5, 0.5)
    v1.Size = UDim2.new(v5, 0, v5, 0)
    v1.SizeConstraint = Enum.SizeConstraint.RelativeXX
    v1.BorderSizePixel = 0
    v1.BackgroundTransparency = 0.25
    v1.Position = UDim2.new(0.5 + (a1.X - v4.X) / v2, 0, 0.5 + (a1.Z - v4.Z) / v2, 0)
    v1.Rotation = a2.Y
    v1.Name = "Spawn"

    if a5 ~= "friendly" then
        v1:AddTag("enemycolor")

        v1.BackgroundColor3 = _G.enemycolor
    else
        v1:AddTag("allycolor")

        v1.BackgroundColor3 = _G.allycolor
    end

    v1.Parent = MapBG
end

local function clientSetSpawn() -- Line: 583; upvalues: LocalPlayer (val), createSpawnFrame (val)
    local v1

    for i, v in ipairs(workspace.Spawns:GetChildren()) do
        if v:IsA("BasePart") then
            if v.Name ~= "Team1Spawn" then
                v1 = false

                if v.Name == "Team2Spawn" then
                    v1 = LocalPlayer.Team == game.Teams["Team 2"]
                end
            else
                v1 = true

                if LocalPlayer.Team ~= game.Teams["Team 1"] then
                    v1 = false

                    if v.Name == "Team2Spawn" then
                        v1 = LocalPlayer.Team == game.Teams["Team 2"]
                    end
                end
            end

            if not v1 then
                createSpawnFrame(v.Position, v.Orientation, v.Size, _G.enemycolor, "enemy", v)
            else
                createSpawnFrame(v.Position, v.Orientation, v.Size, _G.allycolor, "friendly", v)
            end
        end
    end
end

table.insert(
    u68.persistent,
    ((game.ReplicatedStorage:WaitForChild("ChangeTeam")).OnClientEvent:Connect(function()
        -- Line: 596
        -- upvalues: MapBG (val), u85 (val), u81 (val), u84 (val), u86 (val), rebuildColorSequences (val)
        -- upvalues: clientSetSpawn (val)
        for i, v in ipairs(MapBG:GetDescendants()) do
            if string.find(v.Name, "Spawn") then
                v:Destroy()
            end
        end

        table.clear(u85)
        table.clear(u81)
        table.clear(u84)
        table.clear(u86)
        rebuildColorSequences()
        clientSetSpawn()
    end))
)

shared.cc1A = 0
shared.cc1B = 0
shared.cc1C = 0
shared.cc2A = 0
shared.cc2B = 0
shared.cc2C = 0
local u204 = {
    "<font color=\"#bdcbff\">Click the minimap to alert your team to a position</font>",
    "<font color=\"#bdcbff\">Select your spawn by clicking on your team's spawn on the minimap</font>",
    "<font color=\"#bdcbff\">You and the enemy have spawn protection. Shooting them won't do anything if they have it active</font>",
}
local u208 = nil
local u209 = nil
local u210 = nil

local function refreshCapProximity(a1, a2, a3)
    -- Line: 635
    -- upvalues: u82 (val), getTractorbeamDecals (val), TweenService (val), u129 (val), Caps (val), LocalPlayer (val)
    local v1, v2
    local SmokeGen = a2:FindFirstChild("SmokeGen")
    local Forupazoid = SmokeGen and SmokeGen:FindFirstChild("Forupazoid")

    if Forupazoid and not a3 then
        local Position = workspace.CurrentCamera.CFrame.Position
        local Position_2 = Forupazoid.Position
        local v3 = Position_2.X - Position.X
        v1 = Position_2.Z - Position.Z
        local v4 = math.sqrt(v3 * v3 + v1 * v1)
        v2 = if not (v4 <= 892.5) then
            0.4
        else
            0.4 + 0.6 * (1 - (v4 <= 535.5 and v4 / 2.5 or v4) * 0.0011204481792717086)
        v3 = u82[Forupazoid]

        if not v3 then
            u82[Forupazoid] = v2

            for i, v in ipairs((getTractorbeamDecals(Forupazoid))) do
                TweenService:Create(
                    v,
                    u129,
                    {Transparency = v2}
                ):Play()
            end
        elseif 0.01 <= (math.abs(v3 - v2)) then
            u82[Forupazoid] = v2

            for i2, i3 in ipairs((getTractorbeamDecals(Forupazoid))) do
                TweenService:Create(
                    i3,
                    u129,
                    {Transparency = v2}
                ):Play()
            end
        end
    end

    local v5 = Caps:FindFirstChild("CapLabel" .. a1)
    local UIStroke = v5 and v5:FindFirstChild("UIStroke")

    if UIStroke then
        v5 = workspace.Vehicles:FindFirstChild((("Chassis%*"):format(LocalPlayer.Name)))
        local CapCircle = a2:FindFirstChild("CapCircle")

        if v5 and v5.PrimaryPart and CapCircle then
            v1 = CapCircle.Position.X - v5.PrimaryPart.Position.X
            v2 = CapCircle.Position.Z - v5.PrimaryPart.Position.Z
            v2 = (math.sqrt(v1 * v1 + v2 * v2)) <= CapCircle.Size.X / 2

            if UIStroke.Enabled ~= v2 then
                UIStroke.Enabled = v2
            end
        end
    end
end

local u212 = nil
local u213 = nil

local function leaderboardTitleText(a1) -- Line: 683; upvalues: u213 (ref)
    if not u213 then
        local challenge_maps = game.ReplicatedStorage:FindFirstChild("challenge_maps")
        local success, err = pcall(require, challenge_maps)

        if challenge_maps and success and type(err) == "table" then
            u213 = {}

            for k, v in pairs(err) do
                if type(v) == "table" then
                    for k2, i in pairs(v) do
                        if type(i) == "table"
                            and type(i.map_base_name) == "string"
                            and type(i.map_name_dis) == "string" then
                            u213[i.map_base_name] = i.map_name_dis
                        end
                    end
                end
            end
        end
    end

    local Name = u213 and u213[a1.Name] or a1.Name
    local Attribute = workspace:GetAttribute("challenge_mode") or workspace:GetAttribute("gamemode") or ""

    return (Name .. " // " .. Attribute):upper()
end

local u215 = {}

local function updateCapVisuals(a1, a2, a3)
    -- Line: 707
    -- upvalues: u85 (val), Caps (val), setCapCircleColor (val), u81 (val), getTractorbeamDecals (val), MapBG (val)
    -- upvalues: u112 (ref), u113 (ref), u111 (val)
    local v1 = u85[a1]
    local v2 = Caps:FindFirstChild("CapLabel" .. a1)

    if not v2 then
        return
    end

    local v3 = workspace.CapPoints:FindFirstChild("Cap" .. a1)

    if not v3 then
        return
    end

    local CapCircle = v3:FindFirstChild("CapCircle")
    local SmokeGen = v3:FindFirstChild("SmokeGen")
    v3 = SmokeGen and SmokeGen:FindFirstChild("Forupazoid")

    if CapCircle then
        setCapCircleColor(CapCircle, a2)
    end

    if v3 and u81[v3] ~= a2 then
        u81[v3] = a2
        v3.Color = a2

        for i, v in ipairs((getTractorbeamDecals(v3))) do
            v.Color3 = a2
        end
    end

    local v4 = SmokeGen and SmokeGen:FindFirstChild("ParticleEmitter")
    v3 = SmokeGen
        and SmokeGen:FindFirstChild("Attachment")
            and SmokeGen.Attachment:FindFirstChild("BillboardGui")
                and SmokeGen.Attachment.BillboardGui:FindFirstChild("ImageLabel")
    local v5 = MapBG:FindFirstChild("CapLabel" .. a1, true)
    local ImageLabel = v2:FindFirstChild("ImageLabel")
    v2 = v1 == a2
    v1 = not ImageLabel or ImageLabel.ImageColor3 == a2
    local v6 = not v3 or v3.ImageColor3 == a2
    local v7 = not v5 or v5.ImageColor3 == a2

    if v2 and v1 and v6 and v7 then
        return
    end

    u85[a1] = a2

    if v3 then
        v3.ImageColor3 = a2
    end

    if v5 then
        v5.ImageColor3 = a2
    end

    if ImageLabel then
        ImageLabel.ImageColor3 = a2
    end

    if v4 then
        if a2 == _G.allycolor then
            v4.Color = u112
        elseif a2 ~= _G.enemycolor then
            v4.Color = u111
        else
            v4.Color = u113
        end
    end

    if a3 then
        if a2 == _G.allycolor then
            a3.FillColor = _G.allycolor
            a3.OutlineColor = _G.allycolor
            a3.Enabled = true

            return
        end

        if a2 == _G.enemycolor then
            a3.FillColor = Color3.fromRGB(240, 18, 18)
            a3.OutlineColor = _G.enemycolor
            a3.Enabled = true

            return
        end

        a3.FillColor = Color3.fromRGB(240, 240, 240)
        a3.OutlineColor = Color3.fromRGB(240, 240, 240)
        a3.Enabled = false
    end
end

local function enableMarkers()
    -- Line: 772
    -- upvalues: u159 (ref), clearCapCircleWatchers (val), clearPool (val), Caps (val), MapBG (val), u85 (val)
    -- upvalues: u81 (val), u84 (val), u86 (val), u11 (ref), u212 (ref), u204 (val), u208 (ref), u56 (val)
    -- upvalues: leaderboardTitleText (val), u209 (ref), rebuildColorSequences (val), refreshCapProximity (val)
    -- upvalues: clientSetSpawn (val), checkCaps (val), LocalPlayer (val), TweenService (val), u124 (val)
    -- upvalues: updateCapVisuals (val), ptsHandler (val), u210 (ref), u67 (val), u68 (val), syncCaps (val)
    local v1
    u159 = false

    clearCapCircleWatchers()
    clearPool("perMap")

    for i, v in ipairs(Caps:GetChildren()) do
        if not v:IsA("UIListLayout") then
            v:Destroy()
        end
    end

    for i2, i3 in ipairs(MapBG:GetDescendants()) do
        if string.find(i3.Name, "CapLabel") or string.find(i3.Name, "Spawn") then
            i3:Destroy()
        end
    end

    table.clear(u85)
    table.clear(u81)
    table.clear(u84)
    table.clear(u86)

    if u11 then
        u11:Clear()
    end

    for i4, j in ipairs(workspace.Spawns:GetChildren()) do
        if j:IsA("BasePart") then
            j.Transparency = 1
        end
    end

    for i5, k in ipairs(workspace.Map:GetDescendants()) do
        if k:IsA("BasePart") and k.CollisionGroup == "7BARRIERS" then
            k.Transparency = 1
        end
    end

    task.wait(3)

    repeat
        task.wait()
    until workspace:GetAttribute("gamemode")

    repeat
        task.wait()
    until (workspace.Map:FindFirstChildWhichIsA("Folder"))

    if u212 ~= v1.Name then
        u212 = v1.Name
        task.spawn(function() -- Line: 861; upvalues: u204 (upval), u208 (upval)
            local v1

            repeat
            until (("%*"):format(u204[(math.random(1, #u204))])) ~= u208

            u208 = v1
            game.TextChatService.TextChannels.RBXGeneral:DisplaySystemMessage(v1)
        end)
    end

    u56.Text = leaderboardTitleText(v1)

    if u209 then
        pcall(function() -- Line: 872; upvalues: u209 (upval)
            u209:Disconnect()
        end)

        u209 = nil
    end

    rebuildColorSequences()
    table.clear(u85)
    table.clear(u81)
    table.clear(u84)
    table.clear(u86)

    u209 = game.ReplicatedStorage.Cap.OnClientEvent:Connect(function(a1, a2, a3, a4, a5)
        -- Line: 879
        -- upvalues: u86 (upval), refreshCapProximity (upval), Caps (upval), MapBG (upval), clientSetSpawn (upval)
        -- upvalues: u85 (upval), u81 (upval), u84 (upval), checkCaps (upval), LocalPlayer (upval), TweenService (upval)
        -- upvalues: u124 (upval), updateCapVisuals (upval), ptsHandler (upval)
        local v1 = workspace.CapPoints:FindFirstChild((("Cap%*"):format(a5)))

        if not v1 then
            return
        end

        local Highlight = v1:FindFirstChild("Highlight")
        local v2 = true

        if a1 ~= 36 then
            v2 = a2 == 36
        end

        local v3 = u86[a5] == true
        refreshCapProximity(a5, v1, v2 and v3)

        local v4 = Caps:FindFirstChild("CapLabel" .. a5)
        local v5 = false

        if not v4 then
            table.clear(u85)
            table.clear(u81)
            table.clear(u84)
            table.clear(u86)

            for i, v in ipairs(workspace.CapPoints:GetChildren()) do
                checkCaps(v)
            end

            local v6 = LocalPlayer.Team == game.Teams["Team 1"]
            local allycolor_6 = if not v6 then
                if v6 then
                    if not v6 then
                        if v6 then
                            Color3.fromRGB(255, 255, 255)
                        else
                            if a1 ~= 36 then Color3.fromRGB(255, 255, 255) else _G.enemycolor
                    else
                        if a2 == 36 then
                            _G.enemycolor
                        else
                            if v6 then
                                Color3.fromRGB(255, 255, 255)
                            else
                                if a1 ~= 36 then Color3.fromRGB(255, 255, 255) else _G.enemycolor
                else
                    if a2 ~= 36 then
                        if not v6 then
                            if v6 then
                                Color3.fromRGB(255, 255, 255)
                            else
                                if a1 ~= 36 then Color3.fromRGB(255, 255, 255) else _G.enemycolor
                        else
                            if a2 == 36 then
                                _G.enemycolor
                            else
                                if v6 then
                                    Color3.fromRGB(255, 255, 255)
                                else
                                    if a1 ~= 36 then
                                        Color3.fromRGB(255, 255, 255)
                                    else
                                        _G.enemycolor
                    else
                        _G.allycolor
            else
                if a1 == 36 then
                    _G.allycolor
                else
                    if v6 then
                        if not v6 then
                            if v6 then
                                Color3.fromRGB(255, 255, 255)
                            else
                                if a1 ~= 36 then Color3.fromRGB(255, 255, 255) else _G.enemycolor
                        else
                            if a2 == 36 then
                                _G.enemycolor
                            else
                                if v6 then
                                    Color3.fromRGB(255, 255, 255)
                                else
                                    if a1 ~= 36 then
                                        Color3.fromRGB(255, 255, 255)
                                    else
                                        _G.enemycolor
                    else
                        if a2 ~= 36 then
                            if not v6 then
                                if v6 then
                                    Color3.fromRGB(255, 255, 255)
                                else
                                    if a1 ~= 36 then
                                        Color3.fromRGB(255, 255, 255)
                                    else
                                        _G.enemycolor
                            else
                                if a2 == 36 then
                                    _G.enemycolor
                                else
                                    if v6 then
                                        Color3.fromRGB(255, 255, 255)
                                    else
                                        if a1 ~= 36 then
                                            Color3.fromRGB(255, 255, 255)
                                        else
                                            _G.enemycolor
                        else
                            _G.allycolor
            u85[a5] = nil

            updateCapVisuals(a5, allycolor_6, Highlight)
            ptsHandler(a3, a4)

            return
        end

        if a5 == "A" and not MapBG:FindFirstChild("Spawn", true) then
            clientSetSpawn()
        end

        if not v4:GetAttribute("Built") then
            table.clear(u85)
            table.clear(u81)
            table.clear(u84)
            table.clear(u86)
            checkCaps(v1)

            v5 = true
            v4 = Caps:FindFirstChild("CapLabel" .. a5)
        end

        if not v4 then
            return
        end

        local Left = v4:FindFirstChild("Left") and v4:FindFirstChild("Right")

        if not Left then
            return
        end

        local UIGradient = v4.Left.ImageLabel.UIGradient
        local UIGradient_2 = v4.Right.ImageLabel.UIGradient

        if not v2 or not v3 or v5 then
            if not v2 then
                u86[a5] = false

                if a1 > 0 then
                    local allycolor_3 = not (LocalPlayer.Team.Name ~= "Team 1") and _G.allycolor
                        or _G.enemycolor
                    UIGradient.Parent.ImageColor3 = allycolor_3
                    UIGradient_2.Parent.ImageColor3 = allycolor_3

                    TweenService:Create(
                        UIGradient,
                        u124,
                        {Rotation = math.clamp(a1 * 10, 0, 180)}
                    ):Play()

                    TweenService:Create(
                        UIGradient_2,
                        u124,
                        {Rotation = math.clamp(a1 * 10, 180, 360)}
                    ):Play()
                elseif not (a2 > 0) then
                    TweenService:Create(
                        UIGradient,
                        u124,
                        {Rotation = 0}
                    ):Play()

                    TweenService:Create(
                        UIGradient_2,
                        u124,
                        {Rotation = 180}
                    ):Play()
                else
                    local allycolor_4 = not (LocalPlayer.Team.Name ~= "Team 2") and _G.allycolor
                        or _G.enemycolor
                    UIGradient.Parent.ImageColor3 = allycolor_4
                    UIGradient_2.Parent.ImageColor3 = allycolor_4

                    TweenService:Create(
                        UIGradient,
                        u124,
                        {Rotation = math.clamp(a2 * 10, 0, 180)}
                    ):Play()

                    TweenService:Create(
                        UIGradient_2,
                        u124,
                        {Rotation = math.clamp(a2 * 10, 180, 360)}
                    ):Play()
                end
            else
                local v7 = if a1 ~= 36 then
                    not (LocalPlayer.Team.Name ~= "Team 2") and _G.allycolor
                        or _G.enemycolor
                else
                    not (LocalPlayer.Team.Name ~= "Team 1") and _G.allycolor
                        or _G.enemycolor
                UIGradient.Parent.ImageColor3 = v7
                UIGradient_2.Parent.ImageColor3 = v7
                UIGradient.Rotation = 180
                UIGradient_2.Rotation = 360
                u86[a5] = true
            end
        end

        local v8 = LocalPlayer.Team == game.Teams["Team 1"]
        local allycolor_5 = if not v8 then
            if v8 then
                if not v8 then
                    if v8 then
                        Color3.fromRGB(255, 255, 255)
                    else
                        if a1 ~= 36 then Color3.fromRGB(255, 255, 255) else _G.enemycolor
                else
                    if a2 == 36 then
                        _G.enemycolor
                    else
                        if v8 then
                            Color3.fromRGB(255, 255, 255)
                        else
                            if a1 ~= 36 then Color3.fromRGB(255, 255, 255) else _G.enemycolor
            else
                if a2 ~= 36 then
                    if not v8 then
                        if v8 then
                            Color3.fromRGB(255, 255, 255)
                        else
                            if a1 ~= 36 then Color3.fromRGB(255, 255, 255) else _G.enemycolor
                    else
                        if a2 == 36 then
                            _G.enemycolor
                        else
                            if v8 then
                                Color3.fromRGB(255, 255, 255)
                            else
                                if a1 ~= 36 then Color3.fromRGB(255, 255, 255) else _G.enemycolor
                else
                    _G.allycolor
        else
            if a1 == 36 then
                _G.allycolor
            else
                if v8 then
                    if not v8 then
                        if v8 then
                            Color3.fromRGB(255, 255, 255)
                        else
                            if a1 ~= 36 then Color3.fromRGB(255, 255, 255) else _G.enemycolor
                    else
                        if a2 == 36 then
                            _G.enemycolor
                        else
                            if v8 then
                                Color3.fromRGB(255, 255, 255)
                            else
                                if a1 ~= 36 then Color3.fromRGB(255, 255, 255) else _G.enemycolor
                else
                    if a2 ~= 36 then
                        if not v8 then
                            if v8 then
                                Color3.fromRGB(255, 255, 255)
                            else
                                if a1 ~= 36 then Color3.fromRGB(255, 255, 255) else _G.enemycolor
                        else
                            if a2 == 36 then
                                _G.enemycolor
                            else
                                if v8 then
                                    Color3.fromRGB(255, 255, 255)
                                else
                                    if a1 ~= 36 then
                                        Color3.fromRGB(255, 255, 255)
                                    else
                                        _G.enemycolor
                    else
                        _G.allycolor

        if v5 then
            u85[a5] = nil
        end

        updateCapVisuals(a5, allycolor_5, Highlight)

        if v4 then
            local Left_2 = v4:FindFirstChild("Left") and v4.Left.ImageLabel
            local ImageLabel = v4:FindFirstChild("Right") and v4.Right.ImageLabel

            if Left_2 and ImageLabel and Left_2.ImageColor3 ~= ImageLabel.ImageColor3 then
                ImageLabel.ImageColor3 = Left_2.ImageColor3
            end
        end

        ptsHandler(a3, a4)
    end)
    local u143 = {}
    u210 = u143
    local u144 = u209

    task.spawn(function()
        -- Line: 1001
        -- upvalues: u210 (upval), u143 (val), u209 (upval), u144 (val), refreshCapProximity (upval), u86 (upval)
        local v1, v2, v3

        while u210 == u143 do
            if u209 ~= u144 or not u144.Connected then
                break
            end

            for i, v in ipairs({"A", "B", "C"}) do
                v1 = workspace.CapPoints:FindFirstChild((("Cap%*"):format(v)))

                if v1 then
                    v2 = refreshCapProximity
                    v3 = u86[v] == true

                    v2(v, v1, v3)
                end
            end

            task.wait(0.2)
        end
    end)

    table.insert(u67, u209)
    table.insert(u68.perMap, u209)

    u159 = true
    syncCaps(true)
end

if game.ReplicatedStorage.MatchTimer.Value ~= 0 then
    enableMarkers()
end

table.insert(
    u68.persistent,
    (game.ReplicatedStorage.GUIC.OnClientEvent:Connect(function(a1)
        -- Line: 1024
        -- upvalues: enableMarkers (val), u159 (ref), clearCapCircleWatchers (val), clearPool (val), u67 (val)
        -- upvalues: Caps (val), u73 (val), u74 (val), u75 (val), u76 (val), u77 (val), u78 (val), u85 (val), u215 (val)
        -- upvalues: u81 (val), u82 (val), u84 (val), u86 (val), u212 (ref), u151 (ref), u152 (ref)
        if a1 == "show game gui" then
            enableMarkers()
            return
        end

        if a1 == "hide game gui" then
            u159 = false
            clearCapCircleWatchers()
            clearPool("perMap")

            local _next = next
            local v1 = nil

            for k, v in _next, u67, v1 do
                if typeof(v) == "RBXScriptConnection" then
                    v:Disconnect()
                end

                u67[k] = nil
            end

            for i, i2 in ipairs(Caps:GetChildren()) do
                if not i2:IsA("UIListLayout") then
                    i2:Destroy()
                end
            end

            table.clear(u73)
            table.clear(u74)
            table.clear(u75)
            table.clear(u76)
            table.clear(u77)
            table.clear(u78)
            table.clear(u85)
            table.clear(u215)
            table.clear(u81)
            table.clear(u82)
            table.clear(u84)
            table.clear(u86)

            u212 = nil
            u151 = nil
            u152 = nil
        end
    end))
)

table.insert(
    u68.persistent,
    ((game.ReplicatedStorage:WaitForChild("updatemap")).OnClientEvent:Connect(function()
        -- Line: 1062
        -- upvalues: u75 (val), u76 (val), u77 (val), u78 (val), u81 (val), u82 (val), u84 (val), u85 (val), u86 (val)
        table.clear(u75)
        table.clear(u76)
        table.clear(u77)
        table.clear(u78)
        table.clear(u81)
        table.clear(u82)
        table.clear(u84)
        table.clear(u85)
        table.clear(u85)
        table.clear(u81)
        table.clear(u84)
        table.clear(u86)
    end))
)

table.insert(
    u68.persistent,
    (game.ReplicatedStorage.TDM.OnClientEvent:Connect(function(a1, a2) -- Line: 1067; upvalues: ptsHandler (val)
        ptsHandler(a1, a2)
    end))
)

table.insert(
    u68.persistent,
    ((workspace:GetAttributeChangedSignal("ticketmult")):Connect(function()
        -- Line: 1071
        -- upvalues: u154 (ref), u155 (ref), ptsHandler (val)
        if u154 and u155 then
            ptsHandler(u154, u155)
        end
    end))
)

local function renderFromAttributes() -- Line: 1077; upvalues: ptsHandler (val)
    local v1 = workspace:GetAttribute("t1pts")
    local Attribute = workspace:GetAttribute("t2pts")

    if type(v1) == "number" and type(Attribute) == "number" then
        ptsHandler(v1, Attribute)
    end
end

table.insert(u68.persistent, ((workspace:GetAttributeChangedSignal("t1pts")):Connect(renderFromAttributes)))
table.insert(u68.persistent, ((workspace:GetAttributeChangedSignal("t2pts")):Connect(renderFromAttributes)))

table.insert(
    u68.persistent,
    ((LocalPlayer:GetPropertyChangedSignal("Team")):Connect(function()
        -- Line: 1087
        -- upvalues: u154 (ref), u155 (ref), ptsHandler (val)
        if u154 and u155 then
            ptsHandler(u154, u155)
            return
        end

        local v1 = workspace:GetAttribute("t1pts")
        local Attribute = workspace:GetAttribute("t2pts")

        if type(v1) == "number" and type(Attribute) == "number" then
            ptsHandler(v1, Attribute)
        end
    end))
)

if LocalPlayer.Team then
    local v2 = workspace:GetAttribute("t1pts")
    local Attribute = workspace:GetAttribute("t2pts")

    if type(v2) == "number" and type(Attribute) == "number" then
        ptsHandler(v2, Attribute)
    end
end

local __G = _G

function __G.refreshpointsbar() -- Line: 1099; upvalues: u154 (ref), u155 (ref), ptsHandler (val)
    if u154 and u155 then
        ptsHandler(u154, u155)
        return
    end

    local v1 = workspace:GetAttribute("t1pts")
    local Attribute = workspace:GetAttribute("t2pts")

    if type(v1) == "number" and type(Attribute) == "number" then
        ptsHandler(v1, Attribute)
    end
end

table.insert(
    u68.persistent,
    (((game.ReplicatedStorage:WaitForChild("Shared")):WaitForChild("RemoteEvent")).OnClientEvent:Connect(function(a1, a2, a3)
        -- Line: 1107
        -- upvalues: ptsHandler (val), u56 (val), leaderboardTitleText (val)
        if a1 == "updatepoints" and a2 and a3 then
            ptsHandler(a2, a3)

            pcall(function() -- Line: 1111; upvalues: u56 (upval), leaderboardTitleText (upval)
                local v1

                repeat
                    task.wait()
                until (workspace.Map:FindFirstChildWhichIsA("Folder"))

                u56.Text = leaderboardTitleText(v1)
            end)
        end
    end))
)