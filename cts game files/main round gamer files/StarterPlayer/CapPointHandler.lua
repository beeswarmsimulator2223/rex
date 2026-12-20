-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.CapPointHandler
-- Decompile time: 106.83 ms

local LocalPlayer = game.Players.LocalPlayer
require(game.ReplicatedStorage:WaitForChild("DistanceFade"))

local u11 = nil
local CapIcon = require(game.ReplicatedStorage:WaitForChild("CapIcon"))

CapIcon.watch()

local TweenService = game:GetService("TweenService")
game:GetService("CollectionService")
game:GetService("RunService")

local GameGui = LocalPlayer.PlayerGui:WaitForChild("GameGui")
local MapBG = GameGui:WaitForChild("MapBG")
local Caps = GameGui:WaitForChild("Caps")
local leaderboard = GameGui:WaitForChild("leaderboard")
local v1 = leaderboard:WaitForChild("main")
local title = (v1:WaitForChild("topbar")):WaitForChild("title")
local guide = v1:WaitForChild("guide")
local u76 = Color3.fromRGB(15, 15, 15)
local u81 = Color3.fromRGB(255, 255, 255)
local u86 = Color3.fromRGB(70, 70, 70)
local u91 = Color3.fromRGB(255, 255, 255)
local Position = Caps.Position
local u93 = {}

local function setCapProgress(a1, a2, a3, a4) -- Line: 40; upvalues: u86 (val)
    if not a1 then
        return
    end

    local v1 = a4 or u86
    local v2 = math.clamp(a2, 0, 1)

    if v2 ~= v2 then
        v2 = 0
    end

    if v2 <= 0.004 then
        a1.Color = ColorSequence.new(v1)
        return
    end

    if v2 >= 0.996 then
        a1.Color = ColorSequence.new(a3)
        return
    end

    a1.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, a3),
        ColorSequenceKeypoint.new(v2, a3),
        ColorSequenceKeypoint.new(v2 + 0.004, v1),
        (ColorSequenceKeypoint.new(1, v1)),
    })
end

local function getProgressGradient(a1) -- Line: 63
    local UIGradient = a1:FindFirstChildOfClass("UIGradient")

    if not UIGradient then
        UIGradient = Instance.new("UIGradient")
        UIGradient.Name = "Progress"
        UIGradient.Parent = a1
    end

    if UIGradient.Rotation ~= 0 then
        UIGradient.Rotation = 0
    end

    if UIGradient.Offset ~= Vector2.zero then
        UIGradient.Offset = Vector2.zero
    end

    return UIGradient
end

local function absoluteProgress(a1, a2, a3) -- Line: 75
    local X = a1.AbsoluteSize.X
    local X_2 = a2.AbsoluteSize.X

    if not (X <= 0) and not (X_2 <= 0) then
        return (a1.AbsolutePosition.X + a3 * X - a2.AbsolutePosition.X) / X_2
    end

    return a3
end

local function getCapBillboard(a1) -- Line: 82
    local CapPoints = workspace:FindFirstChild("CapPoints")
    local v1 = CapPoints and CapPoints:FindFirstChild("Cap" .. a1)
    local v2 = v1 and v1:FindFirstChild("SmokeGen")
    local Attachment = v2 and v2:FindFirstChild("Attachment")
    v2 = Attachment and Attachment:FindFirstChild("BillboardGui")

    return v2 and v2:FindFirstChild("ImageLabel")
end

local function setImageProgress(a1, a2, a3) -- Line: 91; upvalues: CapIcon (val), setCapProgress (val), u91 (val)
    if not a1 then
        return
    end

    local v1, v2 = CapIcon.fill(a1, a2)

    if v1 then
        setCapProgress(v1, v2, a3, u91)
        return
    end

    if a1.ImageColor3 ~= u91 then
        a1.ImageColor3 = u91
    end

    local UIGradient = a1:FindFirstChildOfClass("UIGradient")

    if not UIGradient then
        UIGradient = Instance.new("UIGradient")
        UIGradient.Name = "Progress"
        UIGradient.Parent = a1
    end

    if UIGradient.Rotation ~= 0 then
        UIGradient.Rotation = 0
    end

    if UIGradient.Offset ~= Vector2.zero then
        UIGradient.Offset = Vector2.zero
    end

    setCapProgress(UIGradient, a2, a3, u91)
end

local function setCapImagesProgress(a1, a2, a3, a4)
    -- Line: 107
    -- upvalues: setImageProgress (val), MapBG (val), getCapBillboard (val)
    local ImageLabel = a2 and a2:FindFirstChild("ImageLabel")

    if ImageLabel then
        local X = a2.AbsoluteSize.X
        local X_2 = ImageLabel.AbsoluteSize.X

        setImageProgress(ImageLabel, if X <= 0 then a3 else if not (X_2 <= 0) then (a2.AbsolutePosition.X + a3 * X - ImageLabel.AbsolutePosition.X) / X_2 else a3, a4)
    end

    setImageProgress(MapBG:FindFirstChild("CapLabel" .. a1, true), a3, a4)
    setImageProgress(getCapBillboard(a1), a3, a4)
end

local u100 = {}
local u101 = {persistent = {}, perMap = {}}

local function trackConn(a1, a2) -- Line: 124; upvalues: u101 (val)
    table.insert(u101[a2 or "perMap"], a1)
    return a1
end

local function clearPool(a1) -- Line: 129; upvalues: u101 (val)
    local v1

    for i, v in ipairs(u101[a1]) do
        if typeof(v) == "RBXScriptConnection" then
            v:Disconnect()
        end

        v1 = u101[v2]
        v1[i] = nil
    end
end

local u106 = {}
local u107 = {}
local u108 = {}
local u109 = {}
local u110 = {}
local u111 = {}

local function getTractorbeamDecals(a1) -- Line: 145; upvalues: u108 (val)
    local v1 = u108[a1]

    if v1 then
        return v1
    end

    v1 = {}

    for i, v in ipairs(a1:GetChildren()) do
        if v:IsA("Decal") then
            table.insert(v1, v)
        end
    end

    u108[a1] = v1

    return v1
end

local function getCapCircleParts(a1) -- Line: 158; upvalues: u109 (val)
    local v1 = u109[a1]

    if v1 then
        return v1
    end

    v1 = {}

    for i, v in ipairs(a1:GetChildren()) do
        if v:IsA("BasePart") then
            table.insert(v1, v)
        end
    end

    u109[a1] = v1

    return v1
end

local u114 = {}
local u115 = {}

local function setTractorbeamColor(a1, a2) -- Line: 174; upvalues: u114 (val), getTractorbeamDecals (val)
    if u114[a1] == a2 then
        return
    end

    u114[a1] = a2
    a1.Color = a2

    for i, v in ipairs((getTractorbeamDecals(a1))) do
        v.Color3 = a2
    end
end

local u117 = {}

local function setCapCircleColor(a1, a2) -- Line: 185; upvalues: u117 (val), getCapCircleParts (val)
    if u117[a1] == a2 then
        return
    end

    u117[a1] = a2

    for i, v in ipairs((getCapCircleParts(a1))) do
        v.Color = a2
    end
end

local u119 = nil
local u120 = nil
local v2 = {
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
    (ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255))),
}
local u140 = ColorSequence.new(v2)
local u141 = nil
local u142 = nil

local function rebuildColorSequences() -- Line: 203; upvalues: u119 (ref), u120 (ref), u141 (ref), u142 (ref)
    u119 = {
        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
        ColorSequenceKeypoint.new(0.2, _G.allycolor),
        (ColorSequenceKeypoint.new(1, _G.allycolor)),
    }
    u120 = {
        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
        ColorSequenceKeypoint.new(0.2, _G.enemycolor),
        (ColorSequenceKeypoint.new(1, _G.enemycolor)),
    }
    u141 = ColorSequence.new(u119)
    u142 = ColorSequence.new(u120)
end

rebuildColorSequences()

local u153 = TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0)
local u158 = TweenInfo.new(0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut)
shared.tixMultLocal = shared.tixMultLocal or 1

local function getTixMult() -- Line: 224
    local Attribute = workspace:GetAttribute("ticketmult")

    if type(Attribute) == "number" and Attribute > 0 then
        return Attribute
    end

    return shared.tixMultLocal or 1
end

local function updateFlagSpawnsColors() -- Line: 233; upvalues: LocalPlayer (val)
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

local function updateKillConfirmedColors() -- Line: 252; upvalues: LocalPlayer (val)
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
    u101.persistent,
    (workspace.Interactive.ChildAdded:Connect(function(a1) -- Line: 264; upvalues: updateFlagSpawnsColors (val)
        if a1:IsA("Folder") and a1.Name == "FlagSpawns" then
            task.wait()
            updateFlagSpawnsColors()
        end
    end))
)

task.spawn(function() -- Line: 271; upvalues: updateFlagSpawnsColors (val), updateKillConfirmedColors (val)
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

local u180 = nil
local u181 = nil

local function getTournamentRefs() -- Line: 286; upvalues: u181 (ref), LocalPlayer (val), u180 (ref)
    if u181 then
        return u181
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

            u180 = Tournament
            u181 = {left = v1, right = v2, f1 = v3, f2 = v4}

            return u181
        end

        return nil
    end

    return nil
end

local u183 = {"spawn", "gameplay"}

local function activeHud() -- Line: 324; upvalues: u183 (val), LocalPlayer (val)
    local v1

    for i, v in ipairs(u183) do
        v1 = LocalPlayer.PlayerGui:FindFirstChild(v)

        if v1 and v1:IsA("ScreenGui") and v1.Enabled then
            return v1
        end
    end

    return nil
end

local u187 = nil

local function getPointsRefs() -- Line: 334; upvalues: activeHud (val), u187 (ref)
    local v1 = activeHud()

    if not v1 then
        return nil
    end

    if u187 and u187.gui == v1 and u187.left.Parent then
        return u187
    end

    local top = v1:FindFirstChild("top")
    local points = top and top:FindFirstChild("points")

    if not points then
        return nil
    end

    local v2 = points:FindFirstChild("left")
    local right = points:FindFirstChild("right")

    if v2 and right then
        u187 = {gui = v1, left = v2, right = right}
        return u187
    end

    return nil
end

local function capsAnchor() -- Line: 354; upvalues: activeHud (val)
    local v1 = activeHud()

    if not v1 then
        return nil
    end

    local top = v1:FindFirstChild("top")
    v1 = top and top:FindFirstChild("points")

    if v1 and v1.Visible then
        return v1.AbsolutePosition.Y + v1.AbsoluteSize.Y
    end

    return nil
end

local function hudTimer() -- Line: 365; upvalues: activeHud (val)
    local v1 = activeHud()
    local top = v1 and v1:FindFirstChild("top")
    v1 = top and top:FindFirstChild("center")

    if v1 and v1.Visible then
        return (v1:FindFirstChild("timer")), v1
    end

    return nil
end

local function capsPopulated() -- Line: 375; upvalues: Caps (val)
    for i, v in ipairs(Caps:GetChildren()) do
        if v:IsA("GuiObject") then
            return true
        end
    end

    return false
end

local Frame = Instance.new("Frame")
Frame.Name = "CapsOrigin"
Frame.Size = UDim2.new(0, 0, 0, 0)
Frame.BackgroundTransparency = 1
Frame.Visible = false
Frame.Parent = Caps.Parent

local function placeCaps()
    -- Line: 391
    -- upvalues: activeHud (val), Caps (val), Position (val), Frame (val), capsPopulated (val)
    local v1, v2, v3
    local v4 = activeHud()

    if v4 then
        local top = v4:FindFirstChild("top")
        v4 = top and top:FindFirstChild("points")
        v1 = if not v4 then
            nil
        else
            if v4.Visible then v4.AbsolutePosition.Y + v4.AbsoluteSize.Y else nil
    else
        v1 = nil
    end

    if not v1 then
        if Caps.Position ~= Position then
            Caps.Position = Position
        end

        return
    end

    v4 = v1 + 12
    local v5 = UDim2.new(Position.X.Scale, Position.X.Offset, 0, (math.floor(v4 - Frame.AbsolutePosition.Y)))

    if Caps.Position ~= v5 then
        Caps.Position = v5
    end

    v5 = activeHud()
    v1 = v5 and v5:FindFirstChild("top")
    v5 = v1 and v1:FindFirstChild("center")

    if not v5 then
        v2 = nil
        v3 = nil
    elseif v5.Visible then
        v2 = v5:FindFirstChild("timer")
        v3 = v5
    else
        v2 = nil
        v3 = nil
    end

    if v2 and v2.Visible then
        local v6 = UDim2.new(v2.Position.X.Scale, v2.Position.X.Offset, 0, (math.floor(v4 + (capsPopulated() and Caps.AbsoluteSize.Y + 12 or 0) + v2.AbsoluteSize.Y * v2.AnchorPoint.Y - v3.AbsolutePosition.Y)))

        if v2.Position ~= v6 then
            v2.Position = v6
        end
    end
end

local function v3() -- Line: 422; upvalues: placeCaps (val)
    task.defer(placeCaps)
end

table.insert(u101.persistent, (Caps.ChildAdded:Connect(v3)))
table.insert(u101.persistent, (Caps.ChildRemoved:Connect(v3)))

local function bindCaps(a1) -- Line: 429; upvalues: placeCaps (val), u101 (val)
    if not a1 then
        return
    end

    table.insert(u101.persistent, ((a1:GetPropertyChangedSignal("Enabled")):Connect(placeCaps)))

    local top = a1:WaitForChild("top", 30)
    local points = top and top:WaitForChild("points", 30)

    if points then
        table.insert(u101.persistent, ((points:GetPropertyChangedSignal("AbsolutePosition")):Connect(placeCaps)))
        table.insert(u101.persistent, ((points:GetPropertyChangedSignal("AbsoluteSize")):Connect(placeCaps)))
        table.insert(u101.persistent, ((points:GetPropertyChangedSignal("Visible")):Connect(placeCaps)))
    end

    local center = top and top:FindFirstChild("center")
    local v1 = center and center:FindFirstChild("timer")

    if v1 then
        table.insert(u101.persistent, ((v1:GetPropertyChangedSignal("AbsoluteSize")):Connect(placeCaps)))
        table.insert(u101.persistent, ((v1:GetPropertyChangedSignal("Visible")):Connect(placeCaps)))
    end

    placeCaps()
end

for i, v in ipairs(u183) do
    task.spawn(function() -- Line: 455; upvalues: bindCaps (val), LocalPlayer (val), v (val)
        bindCaps(LocalPlayer.PlayerGui:WaitForChild(v, 30))
    end)
end

table.insert(
    u101.persistent,
    (LocalPlayer.PlayerGui.ChildAdded:Connect(function(a1)
        -- Line: 460
        -- upvalues: u183 (val), u187 (ref), bindCaps (val)
        if a1:IsA("ScreenGui") and table.find(u183, a1.Name) then
            u187 = nil
            task.spawn(bindCaps, a1)
        end
    end))
)

local u254 = nil
local u255 = nil

local function withCommas(a1) -- Line: 469
    local v1, v2
    local v3 = tostring((math.floor(((tonumber(a1)) or 0) + 0.5)))

    repeat
        v1, v2 = v3:gsub("^(-?%d+)(%d%d%d)", "%1,%2")
        v3 = v1
    until v2 == 0

    return v3
end

local u257 = nil

local function frozen() -- Line: 480; upvalues: leaderboard (val)
    return leaderboard:GetAttribute("dock") ~= nil
end

local function setLeaderboardTitle(a1) -- Line: 484; upvalues: leaderboard (val), u257 (ref), title (val)
    if leaderboard:GetAttribute("dock") ~= nil then
        u257 = a1
        return
    end

    title.Text = a1
end

local function ptsHandler(a1, a2)
    -- Line: 493
    -- upvalues: u254 (ref), u255 (ref), LocalPlayer (val), leaderboard (val), guide (val), withCommas (val)
    -- upvalues: getPointsRefs (val), TweenService (val), u153 (val), getTournamentRefs (val)
    local v1
    u254 = a1
    u255 = a2
    local v2 = LocalPlayer.Team == game.Teams["Team 1"] and a1 or a2
    local v3 = v1 and a2 or a1

    if not (leaderboard:GetAttribute("dock") ~= nil) then
        guide.left.points.Text = ("POINTS // %*"):format((withCommas(v2)))
        guide.right.points.Text = ("POINTS // %*"):format((withCommas(v3)))
    end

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
                u153,
                {Size = UDim2.new(v5.X.Scale * 0.5, 0, 1, 0)}
            ):Play()

            TweenService:Create(
                v3.right,
                u153,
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
                u153,
                {Size = v1 and v5 or v2}
            ):Play()

            local right_3 = v3.right
            TweenService:Create(
                right_3,
                u153,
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
    -- Line: 546
    -- upvalues: Caps (val), MapBG (val), CapIcon (val), u76 (val), u81 (val), u86 (val), u93 (val), LocalPlayer (val)
    -- upvalues: setCapProgress (val), setCapImagesProgress (val), u117 (val), getCapCircleParts (val), u114 (val)
    -- upvalues: getTractorbeamDecals (val)
    local v1, v2

    if not a1:IsA("Model") then
        return
    end

    local v3 = "CapLabel" .. a1.Name:sub(4, 4)
    local v4 = Caps:FindFirstChild(v3)

    if v4 then
        v4:Destroy()
    end

    v4 = MapBG:FindFirstChild(v3, true)

    if v4 then
        v4:Destroy()
    end

    v4 = a1:WaitForChild("CircularProgressBar"):Clone()
    v4.Parent = Caps
    v4.Name = v3
    v4.LayoutOrder = string.byte((a1.Name:sub(4, 4))) or 0

    CapIcon.setLetterTransparency(v4:FindFirstChild("ImageLabel"), 0.05)

    v4.BackgroundColor3 = u76
    v4.BackgroundTransparency = 0

    for i, v in ipairs({"Left", "Right"}) do
        v3 = v4:FindFirstChild(v)

        if v3 then
            v3:Destroy()
        end
    end

    local UICorner = Instance.new("UICorner")
    UICorner.CornerRadius = UDim.new(0, 4)
    UICorner.Parent = v4
    local UIStroke = Instance.new("UIStroke")
    UIStroke.Name = "Outline"
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke.Thickness = 2
    UIStroke.Transparency = 0
    UIStroke.Color = u81
    UIStroke.Parent = v4
    local UIGradient = Instance.new("UIGradient")
    UIGradient.Name = "Progress"
    UIGradient.Color = ColorSequence.new(u86)
    UIGradient.Parent = UIStroke
    u93[(a1.Name:sub(4, 4))] = nil
    local v5 = shared.mapScale or 1000
    local v6 = shared.mapCentre or Vector3.new(0, 0, 0)
    local ImageLabel_2 = Instance.new("ImageLabel")
    ImageLabel_2.AnchorPoint = Vector2.new(0.5, 0.5)
    local v7 = math.max(a1.CapCircle.Size.X / v5 * 2, 0.08)
    ImageLabel_2.Size = UDim2.new(v7, 0, v7, 0)
    ImageLabel_2.Position = UDim2.new(0.5 + (a1.CapCircle.Position.X - v6.X) / v5, 0, 0.5 + (a1.CapCircle.Position.Z - v6.Z) / v5, 0)
    ImageLabel_2.BackgroundTransparency = 1
    ImageLabel_2.Name = "CapLabel" .. a1.Name:sub(4, 4)

    CapIcon.apply(
        ImageLabel_2,
        a1.Name:sub(4, 4),
        {transparency = 0.5}
    )

    ImageLabel_2.Parent = MapBG
    local Forupazoid = a1:FindFirstChild("Forupazoid", true)
    local CapCircle = a1.CapCircle
    v6 = a1:GetAttribute("Team1Tix")
    v5 = a1:GetAttribute("Team2Tix")
    local v8 = LocalPlayer.Team == game.Teams["Team 1"]
    local allycolor = if not v8 then
        if v8 then
            if not v8 then
                if v8 then
                    Color3.fromRGB(255, 255, 255)
                else
                    if v6 ~= 36 then Color3.fromRGB(255, 255, 255) else _G.enemycolor
            else
                if v5 == 36 then
                    _G.enemycolor
                else
                    if v8 then
                        Color3.fromRGB(255, 255, 255)
                    else
                        if v6 ~= 36 then Color3.fromRGB(255, 255, 255) else _G.enemycolor
        else
            if v5 ~= 36 then
                if not v8 then
                    if v8 then
                        Color3.fromRGB(255, 255, 255)
                    else
                        if v6 ~= 36 then Color3.fromRGB(255, 255, 255) else _G.enemycolor
                else
                    if v5 == 36 then
                        _G.enemycolor
                    else
                        if v8 then
                            Color3.fromRGB(255, 255, 255)
                        else
                            if v6 ~= 36 then Color3.fromRGB(255, 255, 255) else _G.enemycolor
            else
                _G.allycolor
    else
        if v6 == 36 then
            _G.allycolor
        else
            if v8 then
                if not v8 then
                    if v8 then
                        Color3.fromRGB(255, 255, 255)
                    else
                        if v6 ~= 36 then Color3.fromRGB(255, 255, 255) else _G.enemycolor
                else
                    if v5 == 36 then
                        _G.enemycolor
                    else
                        if v8 then
                            Color3.fromRGB(255, 255, 255)
                        else
                            if v6 ~= 36 then Color3.fromRGB(255, 255, 255) else _G.enemycolor
            else
                if v5 ~= 36 then
                    if not v8 then
                        if v8 then
                            Color3.fromRGB(255, 255, 255)
                        else
                            if v6 ~= 36 then Color3.fromRGB(255, 255, 255) else _G.enemycolor
                    else
                        if v5 == 36 then
                            _G.enemycolor
                        else
                            if v8 then
                                Color3.fromRGB(255, 255, 255)
                            else
                                if v6 ~= 36 then Color3.fromRGB(255, 255, 255) else _G.enemycolor
                else
                    _G.allycolor

    if 0 < (v6 or 0) then
        v1 = v6
        v2 = v8 and _G.allycolor or _G.enemycolor
    elseif not (0 < (v5 or 0)) then
        v1 = 0
        v2 = u86
    else
        v1 = v5
        v2 = not v8 and _G.allycolor or _G.enemycolor
    end

    setCapProgress(UIGradient, v1 / 36, v2)
    setCapImagesProgress(a1.Name:sub(4, 4), v4, v1 / 36, v2)

    if u117[CapCircle] ~= allycolor then
        u117[CapCircle] = allycolor

        for i2, i3 in ipairs((getCapCircleParts(CapCircle))) do
            i3.Color = allycolor
        end
    end

    if Forupazoid and u114[Forupazoid] ~= allycolor then
        u114[Forupazoid] = allycolor
        Forupazoid.Color = allycolor

        for i4, j in ipairs((getTractorbeamDecals(Forupazoid))) do
            j.Color3 = allycolor
        end
    end

    v4:SetAttribute("Built", true)
end

local function createSpawnFrame(a1, a2, a3, a4, a5, a6) -- Line: 639; upvalues: u101 (val), MapBG (val)
    local v1, v2

    if a5 ~= "friendly" then
        v1 = Instance.new("Frame")
    else
        local v3
        v1 = Instance.new("TextButton")
        v1.Text = ""
        v3, v2 = v1.MouseButton1Click:Connect(function() -- Line: 646; upvalues: a6 (val)
            if shared.selectspawn then
                shared.selectspawn(a6)
                return
            end

            shared.selspawn = a6
        end)

        table.insert(u101[v2 or "perMap"], v3)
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

local function clientSetSpawn() -- Line: 703; upvalues: LocalPlayer (val), createSpawnFrame (val)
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
    u101.persistent,
    ((game.ReplicatedStorage:WaitForChild("ChangeTeam")).OnClientEvent:Connect(function()
        -- Line: 716
        -- upvalues: MapBG (val), clientSetSpawn (val)
        for i, v in ipairs(MapBG:GetDescendants()) do
            if string.find(v.Name, "Spawn") then
                v:Destroy()
            end
        end

        clientSetSpawn()
    end))
)

shared.cc1A = 0
shared.cc1B = 0
shared.cc1C = 0
shared.cc2A = 0
shared.cc2B = 0
shared.cc2C = 0
local u311 = {
    "<font color=\"#bdcbff\">Click the minimap to alert your team to a position</font>",
    "<font color=\"#bdcbff\">Select your spawn by clicking on your team's spawn on the minimap</font>",
    "<font color=\"#bdcbff\">You and the enemy have spawn protection. Shooting them won't do anything if they have it active</font>",
}
local u315 = nil
local u316 = nil
local u317 = nil
local u318 = nil

local function refreshCapProximity(a1, a2)
    -- Line: 753
    -- upvalues: u115 (val), getTractorbeamDecals (val), TweenService (val), u158 (val), Caps (val), LocalPlayer (val)
    local v1, v2
    local SmokeGen = a2:FindFirstChild("SmokeGen")
    local Forupazoid = SmokeGen and SmokeGen:FindFirstChild("Forupazoid")

    if Forupazoid then
        local Position = workspace.CurrentCamera.CFrame.Position
        local Position_2 = Forupazoid.Position
        local v3 = Position_2.X - Position.X
        v1 = Position_2.Z - Position.Z
        local v4 = math.sqrt(v3 * v3 + v1 * v1)
        v2 = if not (v4 <= 892.5) then
            0.4
        else
            0.4 + 0.6 * (1 - (v4 <= 535.5 and v4 / 2.5 or v4) * 0.0011204481792717086)
        v3 = u115[Forupazoid]

        if not v3 then
            u115[Forupazoid] = v2

            for i, v in ipairs((getTractorbeamDecals(Forupazoid))) do
                TweenService:Create(
                    v,
                    u158,
                    {Transparency = v2}
                ):Play()
            end
        elseif 0.01 <= (math.abs(v3 - v2)) then
            u115[Forupazoid] = v2

            for i2, i3 in ipairs((getTractorbeamDecals(Forupazoid))) do
                TweenService:Create(
                    i3,
                    u158,
                    {Transparency = v2}
                ):Play()
            end
        end
    end

    local v5 = Caps:FindFirstChild("CapLabel" .. a1)
    local Outline = v5 and v5:FindFirstChild("Outline")

    if Outline then
        v5 = workspace.Vehicles:FindFirstChild(LocalPlayer:GetAttribute("CrewChassis") or ("Chassis%*"):format(LocalPlayer.Name))
        local CapCircle = a2:FindFirstChild("CapCircle")

        if v5 and v5.PrimaryPart and CapCircle then
            v1 = CapCircle.Position.X - v5.PrimaryPart.Position.X
            v2 = CapCircle.Position.Z - v5.PrimaryPart.Position.Z
            v2 = if not ((math.sqrt(v1 * v1 + v2 * v2))
                <= CapCircle.Size.X / 2) then
                2
            else
                3.5

            if Outline.Thickness ~= v2 then
                Outline.Thickness = v2
            end
        end
    end
end

local u322 = {}
local u323 = {}

local function updateCapVisuals(a1, a2, a3)
    -- Line: 801
    -- upvalues: u322 (val), Caps (val), u141 (ref), u142 (ref), u140 (val), u117 (val), getCapCircleParts (val)
    -- upvalues: u114 (val), getTractorbeamDecals (val)
    if u322[a1] == a2 then
        return
    end

    u322[a1] = a2

    if not Caps:FindFirstChild("CapLabel" .. a1) then
        return
    end

    local v1 = workspace.CapPoints["Cap" .. a1]
    local ParticleEmitter = v1.SmokeGen.ParticleEmitter
    local CapCircle = v1.CapCircle
    local Forupazoid = v1.SmokeGen.Forupazoid

    if a2 == _G.allycolor then
        ParticleEmitter.Color = u141

        if a3 then
            a3.FillColor = _G.allycolor
            a3.OutlineColor = _G.allycolor
            a3.Enabled = true
        end
    elseif a2 ~= _G.enemycolor then
        ParticleEmitter.Color = u140

        if a3 then
            a3.FillColor = Color3.fromRGB(240, 240, 240)
            a3.OutlineColor = Color3.fromRGB(240, 240, 240)
            a3.Enabled = false
        end
    else
        ParticleEmitter.Color = u142

        if a3 then
            a3.FillColor = Color3.fromRGB(240, 18, 18)
            a3.OutlineColor = _G.enemycolor
            a3.Enabled = true
        end
    end

    if u117[CapCircle] ~= a2 then
        u117[CapCircle] = a2

        for i, v in ipairs((getCapCircleParts(CapCircle))) do
            v.Color = a2
        end
    end

    if u114[Forupazoid] == a2 then
        return
    end

    u114[Forupazoid] = a2
    Forupazoid.Color = a2

    for i2, i3 in ipairs((getTractorbeamDecals(Forupazoid))) do
        i3.Color3 = a2
    end
end

local function enableMarkers()
    -- Line: 841
    -- upvalues: clearPool (val), Caps (val), MapBG (val), u322 (val), u93 (val), u11 (ref), u317 (ref), u311 (val)
    -- upvalues: u315 (ref), leaderboard (val), u257 (ref), title (val), u316 (ref), rebuildColorSequences (val)
    -- upvalues: refreshCapProximity (val), clientSetSpawn (val), checkCaps (val), LocalPlayer (val), u86 (val)
    -- upvalues: setCapProgress (val), setCapImagesProgress (val), updateCapVisuals (val), ptsHandler (val), u318 (ref)
    -- upvalues: u100 (val), u101 (val)
    local v1, v2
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

    table.clear(u322)
    table.clear(u93)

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

    local Attribute = workspace:GetAttribute("gamemode")

    repeat
        task.wait()
    until (workspace.Map:FindFirstChildWhichIsA("Folder"))

    if u317 ~= v1.Name then
        u317 = v1.Name
        v2 = v1.Name .. " // " .. Attribute
        local Attribute_2 = v1:GetAttribute("Desc")

        game.TextChatService.TextChannels.RBXGeneral:DisplaySystemMessage(v2)
        game.TextChatService.TextChannels.RBXGeneral:DisplaySystemMessage(Attribute_2)

        task.spawn(function() -- Line: 933; upvalues: u311 (upval), u315 (upval)
            local v1

            repeat
            until (("%*"):format(u311[(math.random(1, #u311))])) ~= u315

            u315 = v1
            game.TextChatService.TextChannels.RBXGeneral:DisplaySystemMessage(v1)
        end)
    end

    v2 = (v1.Name .. " // " .. Attribute):upper()

    if not (leaderboard:GetAttribute("dock") ~= nil) then
        title.Text = v2
    else
        u257 = v2
    end

    if u316 then
        pcall(function() -- Line: 944; upvalues: u316 (upval)
            u316:Disconnect()
        end)

        u316 = nil
    end

    rebuildColorSequences()

    u316 = game.ReplicatedStorage.Cap.OnClientEvent:Connect(function(a1, a2, a3, a4, a5)
        -- Line: 950
        -- upvalues: refreshCapProximity (upval), Caps (upval), MapBG (upval), clientSetSpawn (upval), checkCaps (upval)
        -- upvalues: LocalPlayer (upval), u86 (upval), u93 (upval), setCapProgress (upval), setCapImagesProgress (upval)
        -- upvalues: updateCapVisuals (upval), ptsHandler (upval)
        local v1 = workspace.CapPoints:FindFirstChild((("Cap%*"):format(a5)))

        if not v1 then
            return
        end

        local Highlight = v1:FindFirstChild("Highlight")
        refreshCapProximity(a5, v1)

        local v2 = Caps:FindFirstChild("CapLabel" .. a5)

        if not v2 then
            for i, v in ipairs(workspace.CapPoints:GetChildren()) do
                checkCaps(v)
            end

            return
        end

        if a5 == "A" and not MapBG:FindFirstChild("Spawn", true) then
            clientSetSpawn()
        end

        if not v2:GetAttribute("Built") then
            checkCaps(v1)

            v2 = Caps:FindFirstChild("CapLabel" .. a5)
        end

        if v2 and v2:FindFirstChild("Outline") then
            local v3, v4

            if a1 > 0 then
                v3 = a1
                v4 = not (LocalPlayer.Team.Name ~= "Team 1") and _G.allycolor
                    or _G.enemycolor
            elseif not (a2 > 0) then
                v3 = 0
                v4 = u86
            else
                v3 = a2
                v4 = not (LocalPlayer.Team.Name ~= "Team 2") and _G.allycolor
                    or _G.enemycolor
            end

            local v5 = ("%*|%*"):format(v3, (tostring(v4)))

            if u93[a5] ~= v5 then
                u93[a5] = v5
                local v6 = v3 / 36

                setCapProgress(v2.Outline:FindFirstChild("Progress"), v6, v4)
                setCapImagesProgress(a5, v2, v6, v4)
            end

            v5 = LocalPlayer.Team == game.Teams["Team 1"]
            local allycolor_3 = if not v5 then
                if v5 then
                    if not v5 then
                        if v5 then
                            Color3.fromRGB(255, 255, 255)
                        else
                            if a1 ~= 36 then Color3.fromRGB(255, 255, 255) else _G.enemycolor
                    else
                        if a2 == 36 then
                            _G.enemycolor
                        else
                            if v5 then
                                Color3.fromRGB(255, 255, 255)
                            else
                                if a1 ~= 36 then Color3.fromRGB(255, 255, 255) else _G.enemycolor
                else
                    if a2 ~= 36 then
                        if not v5 then
                            if v5 then
                                Color3.fromRGB(255, 255, 255)
                            else
                                if a1 ~= 36 then Color3.fromRGB(255, 255, 255) else _G.enemycolor
                        else
                            if a2 == 36 then
                                _G.enemycolor
                            else
                                if v5 then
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
                    if v5 then
                        if not v5 then
                            if v5 then
                                Color3.fromRGB(255, 255, 255)
                            else
                                if a1 ~= 36 then Color3.fromRGB(255, 255, 255) else _G.enemycolor
                        else
                            if a2 == 36 then
                                _G.enemycolor
                            else
                                if v5 then
                                    Color3.fromRGB(255, 255, 255)
                                else
                                    if a1 ~= 36 then
                                        Color3.fromRGB(255, 255, 255)
                                    else
                                        _G.enemycolor
                    else
                        if a2 ~= 36 then
                            if not v5 then
                                if v5 then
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
                                    if v5 then
                                        Color3.fromRGB(255, 255, 255)
                                    else
                                        if a1 ~= 36 then
                                            Color3.fromRGB(255, 255, 255)
                                        else
                                            _G.enemycolor
                        else
                            _G.allycolor

            updateCapVisuals(a5, allycolor_3, Highlight)
            ptsHandler(a3, a4)
        end
    end)
    local u166 = {}
    u318 = u166
    local u167 = u316

    task.spawn(function()
        -- Line: 1017
        -- upvalues: u318 (upval), u166 (val), u316 (upval), u167 (val), refreshCapProximity (upval)
        while u318 == u166 do
            if u316 ~= u167 or not u167.Connected then
                break
            end

            for i, v in ipairs(workspace.CapPoints:GetChildren()) do
                if v:IsA("Model") then
                    refreshCapProximity(v.Name:sub(4, 4), v)
                end
            end

            task.wait(0.2)
        end
    end)

    table.insert(u100, u316)
    table.insert(u101.perMap, u316)
end

if game.ReplicatedStorage.MatchTimer.Value ~= 0 then
    enableMarkers()
end

table.insert(
    u101.persistent,
    (game.ReplicatedStorage.GUIC.OnClientEvent:Connect(function(a1)
        -- Line: 1036
        -- upvalues: enableMarkers (val), clearPool (val), u100 (val), Caps (val), u106 (val), u107 (val), u108 (val)
        -- upvalues: u109 (val), u110 (val), u111 (val), u322 (val), u93 (val), u323 (val), u114 (val), u115 (val)
        -- upvalues: u117 (val), u317 (ref), u180 (ref), u181 (ref), u187 (ref)
        if a1 == "show game gui" then
            enableMarkers()
            return
        end

        if a1 == "hide game gui" then
            clearPool("perMap")

            local _next = next
            local v1 = nil

            for k, v in _next, u100, v1 do
                if typeof(v) == "RBXScriptConnection" then
                    v:Disconnect()
                end

                u100[k] = nil
            end

            for i, i2 in ipairs(Caps:GetChildren()) do
                if not i2:IsA("UIListLayout") then
                    i2:Destroy()
                end
            end

            table.clear(u106)
            table.clear(u107)
            table.clear(u108)
            table.clear(u109)
            table.clear(u110)
            table.clear(u111)
            table.clear(u322)
            table.clear(u93)
            table.clear(u323)
            table.clear(u114)
            table.clear(u115)
            table.clear(u117)

            u317 = nil
            u180 = nil
            u181 = nil
            u187 = nil
        end
    end))
)

table.insert(
    u101.persistent,
    (game.ReplicatedStorage.TDM.OnClientEvent:Connect(function(a1, a2) -- Line: 1072; upvalues: ptsHandler (val)
        ptsHandler(a1, a2)
    end))
)

table.insert(
    u101.persistent,
    ((leaderboard:GetAttributeChangedSignal("dock")):Connect(function()
        -- Line: 1076
        -- upvalues: leaderboard (val), u257 (ref), title (val), u254 (ref), u255 (ref), ptsHandler (val)
        if leaderboard:GetAttribute("dock") ~= nil then
            return
        end

        if u257 then
            title.Text = u257
            u257 = nil
        end

        if u254 and u255 then
            ptsHandler(u254, u255)
        end
    end))
)

table.insert(
    u101.persistent,
    ((workspace:GetAttributeChangedSignal("ticketmult")):Connect(function()
        -- Line: 1091
        -- upvalues: u254 (ref), u255 (ref), ptsHandler (val)
        if u254 and u255 then
            ptsHandler(u254, u255)
        end
    end))
)

local function renderFromAttributes() -- Line: 1097; upvalues: ptsHandler (val)
    local v1 = workspace:GetAttribute("t1pts")
    local Attribute = workspace:GetAttribute("t2pts")

    if type(v1) == "number" and type(Attribute) == "number" then
        ptsHandler(v1, Attribute)
    end
end

table.insert(u101.persistent, ((workspace:GetAttributeChangedSignal("t1pts")):Connect(renderFromAttributes)))
table.insert(u101.persistent, ((workspace:GetAttributeChangedSignal("t2pts")):Connect(renderFromAttributes)))

local __G = _G

function __G.refreshpointsbar() -- Line: 1107; upvalues: u254 (ref), u255 (ref), ptsHandler (val)
    if u254 and u255 then
        ptsHandler(u254, u255)
        return
    end

    local v1 = workspace:GetAttribute("t1pts")
    local Attribute = workspace:GetAttribute("t2pts")

    if type(v1) == "number" and type(Attribute) == "number" then
        ptsHandler(v1, Attribute)
    end
end

table.insert(
    u101.persistent,
    ((LocalPlayer:GetPropertyChangedSignal("Team")):Connect(function()
        -- Line: 1115
        -- upvalues: u254 (ref), u255 (ref), ptsHandler (val)
        if u254 and u255 then
            ptsHandler(u254, u255)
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
    local v4 = workspace:GetAttribute("t1pts")
    local Attribute = workspace:GetAttribute("t2pts")

    if type(v4) == "number" and type(Attribute) == "number" then
        ptsHandler(v4, Attribute)
    end
end

table.insert(
    u101.persistent,
    (((game.ReplicatedStorage:WaitForChild("Shared")):WaitForChild("RemoteEvent")).OnClientEvent:Connect(function(a1, a2, a3)
        -- Line: 1127
        -- upvalues: ptsHandler (val), leaderboard (val), u257 (ref), title (val)
        if a1 == "updatepoints" and a2 and a3 then
            ptsHandler(a2, a3)

            local Attribute = workspace:GetAttribute("gamemode")
            pcall(function()
                -- Line: 1132
                -- upvalues: Attribute (val), leaderboard (upval), u257 (upval), title (upval)
                local v1

                repeat
                    task.wait()
                until (workspace.Map:FindFirstChildWhichIsA("Folder"))

                local v2 = (v1.Name .. " // " .. Attribute):upper()

                if leaderboard:GetAttribute("dock") ~= nil then
                    u257 = v2
                    return
                end

                title.Text = v2
            end)
        end
    end))
)