-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.killfeedscript
-- Decompile time: 79.24 ms

local v1
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local u29 = (LocalPlayer:WaitForChild("PlayerGui")):WaitForChild("GameGui")
local VehicleModuleScripts = ReplicatedStorage:WaitForChild("VehicleModuleScripts")
local u37 = UDim.new(0, 12)
local u38 = {ViewPort = true, ViewPort2 = true}
local u43 = Color3.fromRGB(10, 10, 10)
local u48 = Color3.fromRGB(255, 255, 255)
local u53 = Color3.fromRGB(170, 170, 170)
local u58 = Color3.fromRGB(220, 140, 0)
local u63 = Color3.fromRGB(106, 121, 255)
local u68 = Color3.fromRGB(255, 71, 126)
local u73 = Color3.fromRGB(189, 203, 255)
local u78 = Color3.new(0, 0, 0)
local u82 = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold)
local u86 = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium)
local u91 = TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
local u96 = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local u101 = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
local Frame = Instance.new("Frame")
Frame.Name = "moohonk"
Frame.AnchorPoint = Vector2.new(1, 1)
Frame.Position = UDim2.new(0.99, 0, 0.6, 0)
Frame.Size = UDim2.new(0.45, 0, 0.45, 0)
Frame.BackgroundTransparency = 1
Frame.Parent = u29
local u123 = {}

local function plain(a1) -- Line: 64
    return (((tostring(a1):gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;"))
end

local function hex(a1) -- Line: 68
    return string.format("#%02x%02x%02x", math.floor(a1.R * 255 + 0.5), math.floor(a1.G * 255 + 0.5), (math.floor(a1.B * 255 + 0.5)))
end

local function themeColour() -- Line: 72; upvalues: ReplicatedStorage (val), u73 (val)
    local THEME = ReplicatedStorage:FindFirstChild("THEME")
    return THEME and THEME:IsA("Color3Value") and THEME.Value or u73
end

local function teamName(a1) -- Line: 77
    if typeof(a1) == "Instance" then
        return a1.Name
    end

    if type(a1) == "string" then
        return a1
    end

    return nil
end

local function colourOf(a1) -- Line: 86; upvalues: u48 (val), LocalPlayer (val), u58 (val), u63 (val), u68 (val)
    if not a1 then
        return u48
    end

    if a1.Name == LocalPlayer.Name then
        return u58
    end

    local Team = LocalPlayer.Team
    local Name = if typeof(Team) ~= "Instance" then
        if type(Team) ~= "string" then nil else Team
    else
        Team.Name
    local Team_2 = a1.Team
    local Name_2 = if typeof(Team_2) ~= "Instance" then
        if type(Team_2) ~= "string" then nil else Team_2
    else
        Team_2.Name

    if Name and Name_2 and Name == Name_2 then
        return not (typeof(_G.allycolor) ~= "Color3") and _G.allycolor or u63
    end

    return not (typeof(_G.enemycolor) ~= "Color3") and _G.enemycolor or u68
end

local function nameOf(a1) -- Line: 100
    if not a1 then
        return ""
    end

    local DisplayName = a1.DisplayName or a1.Name or ""

    return (tostring(DisplayName):gsub("BOT__", "🤖 "))
end

local function sizes() -- Line: 108
    local CurrentCamera = workspace.CurrentCamera
    local v1 = math.max(CurrentCamera and CurrentCamera.ViewportSize.Y or 1080, 1)
    local v2 = v1 / 1080
    local v3 = math.max(12, (math.round(v2 * 15)))
    local v4 = math.max(10, (math.round(v2 * 12)))

    if v1 < 540 then
        return v3, v4, 0.6
    end

    return v3, v4, (math.max(1, v2))
end

local function feedScale() -- Line: 115
    local v1 = tonumber(shared.KillfeedScale)

    if v1 then
        return (math.clamp(v1, 0.5, 2))
    end

    return 1
end

local function iconFor(a1, a2, a3) -- Line: 120; upvalues: VehicleModuleScripts (val)
    if a1 == "crew" then
        return "rbxassetid://80995494634573"
    end

    local v1 = a2 and VehicleModuleScripts:FindFirstChild(a2)
    local Icon = v1 and v1:FindFirstChild("Icon")

    if not Icon and a3 == "Missile" then
        v1 = VehicleModuleScripts:FindFirstChild("ATGM")
        Icon = v1 and v1:FindFirstChild("Icon")
    end

    if Icon and Icon:IsA("StringValue") and Icon.Value ~= "" then
        return Icon.Value
    end

    return nil
end

local function make(a1, a2, a3) -- Line: 136
    local v1 = Instance.new(a1)

    for i, j in a2 do
        v1[i] = j
    end

    v1.Parent = a3

    return v1
end

local function track(a1, a2, a3, a4) -- Line: 145
    table.insert(
        a1.parts,
        {a2, a3, a4}
    )

    a2[a3] = 1
end

local function fade(a1, a2, a3) -- Line: 150; upvalues: TweenService (val)
    local v1, v2, v3
    local parts = a1.parts
    local v4 = nil
    local v5 = nil
    local v6, v7 = a3, a2

    for i, j in parts, v4, v5 do
        v2 = j[1]
        v3 = j[2]
        v1 = j[3]

        if v2.Parent then
            TweenService:Create(
                v2,
                v6,
                {[v3] = if not v7 then 1 else v1}
            ):Play()
        end
    end
end

local function label(a1, a2, a3, a4, a5, a6, a7, a8) -- Line: 159
    local v1 = {
        Name = "text",
        BackgroundTransparency = 1,
        RichText = true,
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.fromOffset(0, a5 + 3),
        FontFace = a4,
        TextSize = a5,
        TextColor3 = a6,
        Text = a3,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        LayoutOrder = a7,
    }
    local v2 = Instance.new("TextLabel")

    for i, j in v1 do
        v2[i] = j
    end

    v2.Parent = a2

    if a8 then
        v1 = {MaxSize = Vector2.new(a8, (1 / 0))}
        local UISizeConstraint = Instance.new("UISizeConstraint")

        for k, n in v1 do
            UISizeConstraint[k] = n
        end

        UISizeConstraint.Parent = v2
    end

    table.insert(
        a1.parts,
        {v2, "TextTransparency", 0}
    )

    v2.TextTransparency = 1

    return v2
end

local function line(a1, a2, a3) -- Line: 181
    local v1 = {
        Name = "line",
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.XY,
        Size = UDim2.new(),
        LayoutOrder = a2,
    }
    local v2 = Instance.new("Frame")

    for i, j in v1 do
        v2[i] = j
    end

    v2.Parent = a1
    v1 = {
        FillDirection = Enum.FillDirection.Horizontal,
        HorizontalAlignment = Enum.HorizontalAlignment.Right,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, a3),
    }
    local UIListLayout = Instance.new("UIListLayout")

    for k, n in v1 do
        UIListLayout[k] = n
    end

    UIListLayout.Parent = v2

    return v2
end

local function shell(a1) -- Line: 199; upvalues: u43 (val), make (val), u78 (val), u37 (val)
    local v1 = {parts = {}}
    local v2 = {
        Name = "row",
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(1, 1),
        Position = UDim2.new(1, 16, 1, 0),
        AutomaticSize = Enum.AutomaticSize.XY,
        Size = UDim2.new(),
        BackgroundColor3 = u43,
    }
    local v3 = Instance.new("Frame")

    for i, j in v2 do
        v3[i] = j
    end

    v3.Parent = nil
    table.insert(
        v1.parts,
        {v3, "BackgroundTransparency", 0.12}
    )

    v3.BackgroundTransparency = 1
    local success, err = pcall(
        make,
        "UIShadow",
        {Color = u78, BlurRadius = u37},
        v3
    )

    if success and err then
        table.insert(
            v1.parts,
            {err, "Transparency", 0.5}
        )

        err.Transparency = 1
    end

    local v4 = {
        PaddingLeft = UDim.new(0, (math.round(8 * a1))),
        PaddingRight = UDim.new(0, (math.round(8 * a1))),
        PaddingTop = UDim.new(0, (math.round(5 * a1))),
        PaddingBottom = UDim.new(0, (math.round(5 * a1))),
    }
    local v5 = Instance.new("UIPadding")

    for k, n in v4 do
        v5[k] = n
    end

    v5.Parent = v3
    v4 = {
        FillDirection = Enum.FillDirection.Vertical,
        HorizontalAlignment = Enum.HorizontalAlignment.Right,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, (math.round(2 * a1))),
    }
    v2 = Instance.new("UIListLayout")

    for m, i5 in v4 do
        v2[m] = i5
    end

    v2.Parent = v3
    local v6 = {}
    local v7 = tonumber(shared.KillfeedScale)
    v6.Scale = if not v7 then 1 else math.clamp(v7, 0.5, 2)
    v4 = Instance.new("UIScale")

    for i6, i7 in v6 do
        v4[i6] = i7
    end

    v4.Parent = v3
    v1.scale = v4
    v1.row = v3

    return v1
end

local function shown(a1) -- Line: 235
    local Parent = a1

    while Parent do
        if Parent:IsA("LayerCollector") then
            break
        end

        if Parent:IsA("GuiObject") and not Parent.Visible then
            return false
        end

        Parent = Parent.Parent
    end

    local Enabled = false

    if Parent ~= nil then
        Enabled = Parent.Enabled
    end

    return Enabled
end

local function smallMap(a1) -- Line: 246; upvalues: u29 (val)
    local AbsolutePosition_2 = u29.AbsolutePosition
    local AbsoluteSize_2 = u29.AbsoluteSize
    local AbsolutePosition = a1.AbsolutePosition
    local AbsoluteSize = a1.AbsoluteSize
    local v1 = false
    local X = AbsolutePosition.X

    if AbsolutePosition_2.X + AbsoluteSize_2.X / 2 <= X then
        local v2 = AbsolutePosition.Y + AbsoluteSize.Y
        v1 = AbsolutePosition_2.Y + AbsoluteSize_2.Y * 0.65 <= v2
    end

    return v1
end

local function hitcamRects(a1, a2) -- Line: 252; upvalues: shown (val)
    local HitCam = a1:FindFirstChild("HitCam")

    if HitCam and HitCam:IsA("ScreenGui") and HitCam.Enabled then
        local VP1 = HitCam:FindFirstChild("VP1")

        if VP1
            and VP1:IsA("GuiObject")
            and 0 < VP1.AbsoluteSize.X
            and 0 < VP1.AbsoluteSize.Y
            and shown(VP1) then
            local AbsolutePosition = VP1.AbsolutePosition
            local AbsoluteSize = VP1.AbsoluteSize

            table.insert(
                a2,
                {
                    AbsolutePosition.X,
                    AbsolutePosition.Y,
                    AbsoluteSize.X,
                    AbsoluteSize.Y,
                }
            )
        end

        local Labels = HitCam:FindFirstChild("Labels")

        if Labels then
            local AbsolutePosition_2, AbsoluteSize_2, v1

            for i, j in Labels:GetChildren() do
                if j:IsA("TextLabel") and j.Text ~= "" and shown(j) then
                    AbsolutePosition_2 = j.AbsolutePosition
                    AbsoluteSize_2 = j.AbsoluteSize
                    v1 = math.min(AbsoluteSize_2.X, j.TextBounds.X)

                    if v1 > 0 and 0 < AbsoluteSize_2.Y then
                        table.insert(
                            a2,
                            {
                                AbsolutePosition_2.X + AbsoluteSize_2.X - v1,
                                AbsolutePosition_2.Y,
                                v1,
                                AbsoluteSize_2.Y,
                            }
                        )
                    end
                end
            end
        end
    end
end

local function blockers()
    -- Line: 276
    -- upvalues: LocalPlayer (val), shown (val), u38 (val), u29 (val), hitcamRects (val)
    local AbsolutePosition, AbsolutePosition_2, AbsoluteSize, AbsoluteSize_2, Detached, RadarDock, Side, X, right,
        top, v1, v2, v3
    local u226 = {}
    local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui")

    if not PlayerGui then
        return u226
    end

    local function add(a1) -- Line: 282; upvalues: shown (upval), u226 (val)
        if a1:IsA("GuiObject")
            and 0 < a1.AbsoluteSize.X
            and 0 < a1.AbsoluteSize.Y
            and shown(a1) then
            local AbsolutePosition = a1.AbsolutePosition
            local AbsoluteSize = a1.AbsoluteSize

            table.insert(
                u226,
                {
                    AbsolutePosition.X,
                    AbsolutePosition.Y,
                    AbsoluteSize.X,
                    AbsoluteSize.Y,
                }
            )

            return true
        end

        return false
    end

    local function addKids(a1) -- Line: 290; upvalues: add (val)
        if a1 then
            for i, j in a1:GetChildren() do
                add(j)
            end
        end
    end

    for i, j in PlayerGui:GetChildren() do
        if j:IsA("ScreenGui") then
            if u38[j.Name] then
                for i8, i9 in j:GetChildren() do
                    if i9:IsA("GuiButton") then
                        add(i9)
                    end
                end
            elseif j.Name == "SSG" then
                Detached = j:FindFirstChild("Detached")

                if Detached then
                    for i6, i7 in Detached:GetChildren() do
                        add(i7)
                    end
                end

                RadarDock = j:FindFirstChild("RadarDock")

                if RadarDock then
                    add(RadarDock)
                end
            elseif j.Name == "gameplay" then
                top = j:FindFirstChild("top")
                right = top and top:FindFirstChild("right")

                if right then
                    for m, i5 in right:GetChildren() do
                        add(i5)
                    end
                end
            elseif j.Name == "Prompts" then
                Side = j:FindFirstChild("Side")

                if Side then
                    for k, n in Side:GetChildren() do
                        add(n)
                    end
                end
            end
        end
    end

    local secondaryobjectives = u29:FindFirstChild("secondaryobjectives")

    if secondaryobjectives then
        for i10, i11 in secondaryobjectives:GetChildren() do
            add(i11)
        end
    end

    local v4 = nil
    local v5 = {"MapBG", "LineBG"}
    local v6 = nil
    local v7 = nil

    for i12, i13 in v5, v6, v7 do
        v3 = u29:FindFirstChild(i13)

        if v3 and v3:IsA("GuiObject") then
            AbsolutePosition = u29.AbsolutePosition
            AbsoluteSize = u29.AbsoluteSize
            AbsolutePosition_2 = v3.AbsolutePosition
            AbsoluteSize_2 = v3.AbsoluteSize
            v1 = false
            X = AbsolutePosition_2.X

            if AbsolutePosition.X + AbsoluteSize.X / 2 <= X then
                v2 = AbsolutePosition_2.Y + AbsoluteSize_2.Y
                v1 = AbsolutePosition.Y + AbsoluteSize.Y * 0.65 <= v2
            end

            if v1 and add(v3) then
                v4 = math.min(v4 or (1 / 0), v3.AbsolutePosition.Y)
            end
        end
    end

    hitcamRects(PlayerGui, u226)

    return u226, v4
end

local function contentTop() -- Line: 331; upvalues: u29 (val)
    local Y = u29.AbsolutePosition.Y
    local UIPadding = u29:FindFirstChildOfClass("UIPadding")

    if UIPadding then
        Y = Y
            + (UIPadding.PaddingTop.Scale * u29.AbsoluteSize.Y
                + UIPadding.PaddingTop.Offset)
    end

    return Y
end

local function openings(a1, a2, a3, a4, a5) -- Line: 340
    local v1, v2, v3, v4, v5, v6
    local v7 = {}

    for i, j in a1 do
        v1 = j[1]
        v2 = j[2]
        v3 = j[3]
        v4 = j[4]

        if v1 - 6 < a3 and a2 < v1 + v3 + 6 then
            v5 = math.max(a4, v2 - 6)
            v6 = math.min(a5, v2 + v4 + 6)

            if v5 < v6 then
                table.insert(
                    v7,
                    {v5, v6}
                )
            end
        end
    end

    table.sort(
        v7,
        function(a1, a2) -- Line: 351
            return a1[1] < a2[1]
        end
    )

    local v8 = {}
    local v9 = a4
    local v10 = nil
    local v11 = nil
    local v12 = a5

    for k, n in v7, v10, v11 do
        if v9 < n[1] then
            table.insert(
                v8,
                {v9, n[1]}
            )
        end

        v9 = math.max(v9, n[2])
    end

    if v9 < v12 then
        table.insert(
            v8,
            {v9, v12}
        )
    end

    return v8
end

local function drop(a1) -- Line: 368; upvalues: u123 (val), fade (val), u101 (val)
    local v1 = table.find(u123, a1)

    if not v1 then
        return
    end

    table.remove(u123, v1)
    fade(a1, false, u101)

    task.delay(
        u101.Time,
        function() -- Line: 375; upvalues: a1 (val)
            a1.row:Destroy()
        end
    )
end

local function fits(a1, a2) -- Line: 380; upvalues: u123 (val)
    local Y, v1
    local v2 = 0
    local v3 = 0

    for i = #u123, 1, -1 do
        Y = u123[i].row.AbsoluteSize.Y
        v1 = Y + (if not (v3 > 0) then 0 else a2)

        if v4 < v2 + v1 then
            break
        end

        v2 = v2 + v1
        v3 = v3 + 1
    end

    return v3, v2
end

local function restack()
    -- Line: 393
    -- upvalues: u123 (val), Frame (val), blockers (val), openings (val), u29 (val), fits (val), TweenService (val)
    -- upvalues: u91 (val), fade (val), u96 (val), drop (val)
    local v1, v2, v3, v4

    if #u123 == 0 then
        return
    end

    local CurrentCamera = workspace.CurrentCamera
    local v5 = math.max(CurrentCamera and CurrentCamera.ViewportSize.Y or 1080, 1)
    local v6 = v5 / 1080

    math.max(12, (math.round(v6 * 15)))
    math.max(10, (math.round(v6 * 12)))

    local v7 = tonumber(shared.KillfeedScale)
    local v8 = math.round(4 * (if not (v5 < 540) then math.max(1, v6) else 0.6) * (if not v7 then 1 else math.clamp(v7, 0.5, 2)))
    local AbsolutePosition = Frame.AbsolutePosition
    local AbsoluteSize = Frame.AbsoluteSize
    local v9 = AbsolutePosition.X + AbsoluteSize.X
    local v10 = AbsolutePosition.Y + AbsoluteSize.Y
    v5 = 0

    for i, j in u123 do
        v5 = math.max(v5, j.row.AbsoluteSize.X)
    end

    local v11, v12 = blockers()
    local Y_2 = u123[#u123].row.AbsoluteSize.Y
    local v13 = nil
    local v14 = nil
    local v15 = nil
    local v16 = v9 - v5
    local Y_3 = u29.AbsolutePosition.Y
    local UIPadding = u29:FindFirstChildOfClass("UIPadding")

    if UIPadding then
        Y_3 = Y_3
            + (UIPadding.PaddingTop.Scale * u29.AbsoluteSize.Y
                + UIPadding.PaddingTop.Offset)
    end

    local v17 = if not v12 then v10 else math.max(v10, v12)

    for k, n in openings(v11, v16, v9, Y_3, v17) do
        v17, v1 = fits(n[2] - n[1], v8)
        v2 = math.min(math.max(v10, n[1] + (if not (v17 > 0) then Y_2 else v1)), n[2])

        if not v13 or v17 ~= v14 then
            v3 = not v13 or v14 < v17
        elseif not (v17 > 0) then
            v4 = n[2] - n[1]
            v3 = v13[2] - v13[1] < v4
        else
            v3 = (math.abs(v2 - v10)) < math.abs(v15 - v10)
        end

        if v3 then
            v13 = n
            v14 = v17
            v15 = v2
        end
    end

    v14 = math.max(v14 or 0, 1)
    v15 = v15 or v10
    v13 = 0
    v12 = {}

    for m = #u123, 1, -1 do
        v11 = u123[m]

        if not (v14 <= #u123 - m) then
            v5 = math.round(v10 - v15 + v13)
            v6 = UDim2.new(1, 0, 1, -v5)

            if not v11.placed then
                v11.placed = true
                v11.target = v6
                v11.row.Position = UDim2.new(1, 16, 1, -v5)

                TweenService:Create(
                    v11.row,
                    u91,
                    {Position = v6}
                ):Play()

                fade(v11, true, u96)
            elseif v11.target ~= v6 then
                v11.target = v6
                TweenService:Create(
                    v11.row,
                    u91,
                    {Position = v6}
                ):Play()
            end

            v13 = v13 + (v11.row.AbsoluteSize.Y + v8)
        else
            table.insert(v12, v11)
        end
    end

    for i5, i6 in v12 do
        drop(i6)
    end
end

local function remove(a1) -- Line: 453; upvalues: u123 (val), drop (val), restack (val)
    if table.find(u123, a1) then
        drop(a1)
        restack()
    end
end

local function push(a1)
    -- Line: 460
    -- upvalues: Frame (val), u123 (val), drop (val), restack (val), RunService (val), remove (val)
    local v1
    a1.row.Parent = Frame

    table.insert(u123, a1)

    while true do
        if not (#u123 > 5) then
            break
        end

        v1 = u123[1]

        if table.find(u123, v1) then
            drop(v1)
            restack()
        end
    end

    ;(a1.row:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
        -- Line: 466
        -- upvalues: u123 (upval), a1 (val), restack (upval)
        if table.find(u123, a1) then
            restack()
        end
    end)

    RunService.Heartbeat:Wait()

    if table.find(u123, a1) then
        restack()
    end

    task.delay(10, remove, a1)
end

local function kill(a1, a2, a3, a4, a5)
    -- Line: 478
    -- upvalues: shell (val), line (val), label (val), u82 (val), colourOf (val), iconFor (val), u86 (val), u48 (val)
    -- upvalues: ReplicatedStorage (val), u73 (val), u53 (val), push (val)
    local v1, v2, v3
    local CurrentCamera = workspace.CurrentCamera
    local v4 = math.max(CurrentCamera and CurrentCamera.ViewportSize.Y or 1080, 1)
    local v5 = v4 / 1080
    local v6 = math.max(12, (math.round(v5 * 15)))
    local v7 = math.max(10, (math.round(v5 * 12)))
    local v8 = if not (v4 < 540) then math.max(1, v5) else 0.6
    local CurrentCamera_2 = workspace.CurrentCamera
    v4 = math.floor((CurrentCamera_2 and CurrentCamera_2.ViewportSize.X or 1920) * 0.16)

    if type(a5) ~= "table" then
        a5 = {not (type(a5) ~= "string") and a5 or ""}
    end

    v5 = a5[1] ~= nil and tostring(a5[1]) or ""
    local v9 = a5[2] ~= nil and tostring(a5[2]) or nil
    local v10 = a5[3] ~= nil and tostring(a5[3]) or nil
    local v11 = not (type(a5[4]) ~= "string") and not (a5[4] == "") and a5[4] or nil
    local v12 = v5

    if v11 then
        v1 = v11

        if v9 == "Missile" then
            v12 = "Missile"
        end
    elseif v9 == "Main" then
        v1 = a4
    elseif v9 ~= "Missile" then
        v1 = (v9 or "") .. " " .. (v10 or "?") .. "mm"
    else
        v1 = (v10 or "?") .. "mm"
        v12 = "Missile"
    end

    v11 = shell(v8)
    local row = v11.row
    local v13 = line(row, 1, (math.round(6 * v8)))
    local v14 = v11

    if a1 then
        local DisplayName = a1.DisplayName or a1.Name or ""
        v2 = tostring(DisplayName):gsub("BOT__", "🤖 ")
    else
        v2 = ""
    end

    label(v14, v13, ((tostring(v2):gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;"), u82, v6, colourOf(a1), 1, v4)

    local v15 = iconFor(a3, v5, v9)

    if not v15 then
        label(v11, v13, "💥", u86, v6, u48, 2)
    else
        v9 = math.round(v6 * 1.4)
        v14 = {
            Name = "icon",
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            Size = UDim2.fromOffset(v9, v9),
            Image = v15,
            ScaleType = Enum.ScaleType.Fit,
        }
        v5 = Instance.new("ImageLabel")

        for i, j in v14 do
            v5[i] = j
        end

        v5.Parent = v13
        table.insert(
            v11.parts,
            {v5, "ImageTransparency", 0}
        )

        v5.ImageTransparency = 1
    end

    if a2 then
        local DisplayName_2 = a2.DisplayName or a2.Name or ""
        v3 = tostring(DisplayName_2):gsub("BOT__", "🤖 ")
    else
        v3 = ""
    end

    label(v11, v13, ((tostring(v3):gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;"), u82, v6, colourOf(a2), 3, v4)

    v13 = ((tostring(v1 or ""):gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;")

    if v12 ~= "" then
        v1 = ReplicatedStorage:FindFirstChild("THEME")
        local Value = v1 and v1:IsA("Color3Value") and v1.Value or u73
        v13 = v13
            .. ("  <font color=\"%*\">%*</font>"):format(string.format("#%02x%02x%02x", math.floor(Value.R * 255 + 0.5), math.floor(Value.G * 255 + 0.5), (math.floor(Value.B * 255 + 0.5))), (((tostring(v12):gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;")))
    end

    if v13 ~= "" then
        label(v11, line(row, 2, 0), v13, u86, v7, u53, 1, v4 * 2)
    end

    push(v11)
end

local function note(a1) -- Line: 541; upvalues: shell (val), line (val), label (val), u86 (val), u48 (val), push (val)
    local CurrentCamera = workspace.CurrentCamera
    local v1 = math.max(CurrentCamera and CurrentCamera.ViewportSize.Y or 1080, 1)
    local v2 = v1 / 1080
    local v3 = math.max(12, (math.round(v2 * 15)))

    math.max(10, (math.round(v2 * 12)))

    local CurrentCamera_2 = workspace.CurrentCamera
    v2 = shell(if not (v1 < 540) then math.max(1, v2) else 0.6)

    label(v2, line(v2.row, 1, 0), a1, u86, v3, u48, 1, (math.floor((CurrentCamera_2 and CurrentCamera_2.ViewportSize.X or 1920) * 0.16 * 2)))
    push(v2)
end

local _shared = shared

function _shared.killfeedPush(a1) -- Line: 550; upvalues: note (val)
    task.spawn(note, (tostring(a1 or "")))
end

local _shared_2 = shared

function _shared_2.refreshKillfeedScale() -- Line: 554; upvalues: u123 (val), restack (val)
    local v1 = tonumber(shared.KillfeedScale)
    local v2 = if not v1 then 1 else math.clamp(v1, 0.5, 2)

    for i, j in u123 do
        j.scale.Scale = v2
    end

    restack()
end

task.spawn(function() -- Line: 562; upvalues: u123 (val), restack (val)
    while true do
        task.wait(0.25)

        if #u123 > 0 then
            restack()
        end
    end
end)

;(ReplicatedStorage:WaitForChild("KillRemote")).OnClientEvent:Connect(function(a1, a2, a3, a4, a5)
    -- Line: 571
    -- upvalues: kill (val)
    if a2 and a2.Name and not a2.DisplayName then
        a2.DisplayName = a2.Name
    end

    task.spawn(kill, a1, a2, a3, a4, a5)
end)