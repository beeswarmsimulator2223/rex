-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.MobileLayoutEditor
-- Decompile time: 169.88 ms

local v1 = {}
local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local MobileLayout = require(ReplicatedStorage.VehicleModuleScripts.MobileLayout)
local u22 = 1 + MobileLayout.MAX_EXTRA_BUTTONS
local u24 = MobileLayout.MIN_SIZE or 0.04
local u26 = MobileLayout.MAX_SIZE or 0.3
local u28 = MobileLayout.TILE_SIZE or 0.12
local u29 = {"ViewPort", "HitCam", "SSG", "ownNotif"}
local u38 = Color3.fromRGB(10, 10, 10)
local u43 = Color3.fromRGB(35, 35, 35)
local u48 = Color3.fromRGB(189, 203, 255)
local u53 = Color3.fromRGB(125, 135, 168)
local v2 = Color3.fromRGB(168, 110, 110)
local u63 = Color3.fromRGB(255, 255, 255)
local u68 = Color3.fromRGB(128, 128, 128)
local u73 = Color3.fromRGB(236, 107, 107)
local u78 = Color3.fromRGB(150, 150, 150)
local u82 = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold)
local u86 = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium)
local u87 = {primary = {bg = u48, text = u63}}
u87.secondary = {bg = u53, text = u63}
u87.danger = {bg = v2, text = u63}
u87.plain = {bg = u43, text = u63}
u87.off = {bg = u43, text = u68}
local u93 = {
    fireMain = {"RightFire", "LeftFire"},
    zoom = {"MobileAim"},
    fireSecondary = {"RightMG"},
    fireMissile = {"RightRkt"},
}

local function make(a1, a2, a3) -- Line: 48
    local v1 = Instance.new(a1)

    for i, j in a2 do
        v1[i] = j
    end

    if a3 then
        v1.Parent = a3
    end

    return v1
end

local function label(a1, a2) -- Line: 59; upvalues: u82 (val), u63 (val)
    local v1 = {BackgroundTransparency = 1, BorderSizePixel = 0}
    local font = a2.font or u82
    v1.FontFace = font
    local color = a2.color or u63
    v1.TextColor3 = color
    local align = a2.align or Enum.TextXAlignment.Left
    v1.TextXAlignment = align
    v1.TextYAlignment = Enum.TextYAlignment.Center
    v1.TextTruncate = Enum.TextTruncate.AtEnd
    v1.Text = a2.text or ""
    local size = a2.size or UDim2.fromScale(1, 1)
    v1.Size = size
    local pos = a2.pos or UDim2.new()
    v1.Position = pos
    local anchor = a2.anchor or Vector2.zero
    v1.AnchorPoint = anchor
    v1.ZIndex = a2.z or 1
    local v2 = Instance.new("TextLabel")

    for i, j in v1 do
        v2[i] = j
    end

    if a1 then
        v2.Parent = a1
    end

    return v2
end

local function button(a1, a2, a3, a4) -- Line: 76; upvalues: u82 (val), u87 (val)
    local u10 = Instance.new("TextButton")

    for i, j in {BorderSizePixel = 0, FontFace = u82, Text = a2, ZIndex = a4 or 1} do
        u10[i] = j
    end

    if a1 then
        u10.Parent = a1
    end

    local plain = u87[a3] or u87.plain
    u10.BackgroundColor3 = plain.bg
    u10.TextColor3 = plain.text
    u10.AutoButtonColor = a3 ~= "off"

    u10:SetAttribute("style", a3)

    return u10,
        function(a1) -- Line: 83; upvalues: u87 (upval), u10 (val)
            local plain = u87[a1] or u87.plain
            u10.BackgroundColor3 = plain.bg
            u10.TextColor3 = plain.text
            u10.AutoButtonColor = a1 ~= "off"

            u10:SetAttribute("style", a1)
        end
end

local function line(a1, a2) -- Line: 94; upvalues: u43 (val)
    local v1 = Instance.new("Frame")

    for i, j in {BorderSizePixel = 0, BackgroundColor3 = u43, ZIndex = a2 or 1} do
        v1[i] = j
    end

    if a1 then
        v1.Parent = a1
    end

    return v1
end

local function tileLabel(a1) -- Line: 102
    local textshell = a1:FindFirstChild("textshell")

    if textshell and textshell:IsA("TextLabel") and textshell.Text ~= "" then
        return textshell.Text
    end

    return a1.Name
end

local function tileIcon(a1) -- Line: 110
    local img = a1:FindFirstChild("img")

    if img and img:IsA("ImageLabel") and img.Image ~= "" then
        return img.Image
    end

    return a1:IsA("ImageButton") and a1.Image or ""
end

function v1.mount(a1)
    -- Line: 118
    -- upvalues: Players (val), ReplicatedStorage (val), u38 (val), u43 (val), label (val), u86 (val), u68 (val)
    -- upvalues: button (val), u53 (val), u48 (val), u63 (val), u82 (val), MobileLayout (val), u73 (val), u28 (val)
    -- upvalues: u24 (val), u26 (val), u78 (val), u22 (val), UserInputService (val), u93 (val), u29 (val)
    if not a1 or a1:GetAttribute("LayoutEditorMounted") then
        return
    end

    a1:SetAttribute("LayoutEditorMounted", true)

    a1.IgnoreGuiInset = true
    a1.ScreenInsets = Enum.ScreenInsets.None
    a1.DisplayOrder = 1000
    a1.ResetOnSpawn = false
    a1.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    local LocalPlayer = Players.LocalPlayer
    local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
    local v1 = ReplicatedStorage:FindFirstChild("gui")
    local v2 = v1 and v1:FindFirstChild("bar")
    v1 = v2 and v2:FindFirstChild("link")

    if v1 then
        v1:Clone().Parent = a1
    end

    local v3 = {
        Name = "Backdrop",
        Text = "",
        AutoButtonColor = false,
        BackgroundTransparency = 0.55,
        BorderSizePixel = 0,
        ZIndex = 1,
        BackgroundColor3 = Color3.new(0, 0, 0),
        Size = UDim2.fromScale(1, 1),
    }
    v2 = Instance.new("TextButton")

    for i, j in v3 do
        v2[i] = j
    end

    if a1 then
        v2.Parent = a1
    end

    v3 = {Name = "EditArea", BackgroundTransparency = 1, ZIndex = 2, Size = UDim2.fromScale(1, 1)}
    local u78_2 = Instance.new("Frame")

    for k, n in v3 do
        u78_2[k] = n
    end

    if a1 then
        u78_2.Parent = a1
    end

    v3 = {
        PaddingTop = UDim.new(0, 10),
        PaddingBottom = UDim.new(0, 10),
        PaddingLeft = UDim.new(0, 10),
        PaddingRight = UDim.new(0, 10),
    }
    local v4 = Instance.new("UIPadding")

    for m, i5 in v3 do
        v4[m] = i5
    end

    if u78_2 then
        v4.Parent = u78_2
    end

    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "LayoutEditorChrome"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.IgnoreGuiInset = true
    ScreenGui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    ScreenGui.DisplayOrder = a1.DisplayOrder + 1
    ScreenGui.Enabled = a1.Enabled
    ScreenGui.Parent = PlayerGui

    a1.Destroying:Connect(function() -- Line: 175; upvalues: ScreenGui (val)
        ScreenGui:Destroy()
    end)

    local v5 = {
        Name = "Strip",
        BorderSizePixel = 0,
        ZIndex = 10,
        BackgroundColor3 = u38,
        Size = UDim2.new(1, 0, 0, 40),
    }
    local u154 = Instance.new("Frame")

    for i6, i7 in v5 do
        u154[i6] = i7
    end

    if ScreenGui then
        u154.Parent = ScreenGui
    end

    v5 = Instance.new("Frame")

    for i8, i9 in {BorderSizePixel = 0, ZIndex = 11, BackgroundColor3 = u43} do
        v5[i8] = i9
    end

    if u154 then
        v5.Parent = u154
    end

    v5.AnchorPoint = Vector2.new(0, 1)
    v5.Position = UDim2.fromScale(0, 1)
    v5.Size = UDim2.new(1, 0, 0, 1)
    local u204 = label(
        u154,
        {text = "BUTTON LAYOUT", z = 11}
    )
    local u210 = label(
        u154,
        {z = 11, font = u86, color = u68}
    )
    local v6 = {
        Name = "Actions",
        BackgroundTransparency = 1,
        ZIndex = 11,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.fromScale(1, 0),
        Size = UDim2.fromScale(0.7, 1),
    }
    local u227 = Instance.new("Frame")

    for i10, i11 in v6 do
        u227[i10] = i11
    end

    if u154 then
        u227.Parent = u154
    end

    local v7 = {
        FillDirection = Enum.FillDirection.Horizontal,
        HorizontalAlignment = Enum.HorizontalAlignment.Right,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        SortOrder = Enum.SortOrder.LayoutOrder,
    }
    local u248 = Instance.new("UIListLayout")

    for i12, i13 in v7 do
        u248[i12] = i13
    end

    if u227 then
        u248.Parent = u227
    end

    local u265 = Instance.new("UIPadding")

    for i14, i15 in {} do
        u265[i14] = i15
    end

    if u227 then
        u265.Parent = u227
    end

    local u284, u285 = button(u227, "CONTROLS", "secondary", 12)
    u284.Name = "Controls"
    u284.LayoutOrder = 1
    local u293 = button(u227, "RESET", "secondary", 12)
    u293.Name = "Reset"
    u293.LayoutOrder = 2
    local u301 = button(u227, "SAVE", "primary", 12)
    u301.Name = "Save"
    u301.LayoutOrder = 3
    local u309 = button(u227, "X", "plain", 12)
    u309.Name = "Close"
    u309.LayoutOrder = 4
    local u317 = Instance.new("Frame")

    for i16, i17 in {
        Name = "Drawer",
        BorderSizePixel = 0,
        Visible = false,
        ZIndex = 12,
        BackgroundColor3 = u38,
    } do
        u317[i16] = i17
    end

    if ScreenGui then
        u317.Parent = ScreenGui
    end

    local v8 = Instance.new("Frame")

    for i18, i19 in {BorderSizePixel = 0, ZIndex = 13, BackgroundColor3 = u43} do
        v8[i18] = i19
    end

    if u317 then
        v8.Parent = u317
    end

    v8.AnchorPoint = Vector2.new(1, 0)
    v8.Position = UDim2.fromScale(1, 0)
    v8.Size = UDim2.new(0, 1, 1, 0)
    local v9 = {
        Name = "List",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 3,
        ZIndex = 13,
        Size = UDim2.new(1, -1, 1, 0),
        CanvasSize = UDim2.new(),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollingDirection = Enum.ScrollingDirection.Y,
        ScrollBarImageColor3 = u53,
    }
    local u378 = Instance.new("ScrollingFrame")

    for i20, i21 in v9 do
        u378[i20] = i21
    end

    if u317 then
        u378.Parent = u317
    end

    v9 = {
        FillDirection = Enum.FillDirection.Vertical,
        SortOrder = Enum.SortOrder.LayoutOrder,
    }
    local v10 = Instance.new("UIListLayout")

    for i22, i23 in v9 do
        v10[i22] = i23
    end

    if u378 then
        v10.Parent = u378
    end

    local u413 = Instance.new("UIPadding")

    for i24, i25 in {} do
        u413[i24] = i25
    end

    if u378 then
        u413.Parent = u378
    end

    local v11 = {
        Name = "Inspector",
        BorderSizePixel = 0,
        Visible = false,
        ZIndex = 14,
        BackgroundColor3 = u38,
        AnchorPoint = Vector2.new(0.5, 0),
    }
    local u435 = Instance.new("Frame")

    for i26, i27 in v11 do
        u435[i26] = i27
    end

    if ScreenGui then
        u435.Parent = ScreenGui
    end

    local u452 = label(
        u435,
        {z = 15}
    )
    local u458 = label(
        u435,
        {text = "SIZE", z = 15, font = u86, color = u68}
    )
    local v12 = {
        Name = "Track",
        BorderSizePixel = 0,
        Active = true,
        ZIndex = 15,
        BackgroundColor3 = u43,
        AnchorPoint = Vector2.new(0, 0.5),
    }
    local u468 = Instance.new("Frame")

    for i28, i29 in v12 do
        u468[i28] = i29
    end

    if u435 then
        u468.Parent = u435
    end

    local v13 = {
        Name = "Hit",
        Text = "",
        AutoButtonColor = false,
        BackgroundTransparency = 1,
        ZIndex = 17,
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.fromScale(0, 0.5),
    }
    local u493 = Instance.new("TextButton")

    for i30, i31 in v13 do
        u493[i30] = i31
    end

    if u468 then
        u493.Parent = u468
    end

    local v14 = {
        Name = "Fill",
        BorderSizePixel = 0,
        ZIndex = 16,
        BackgroundColor3 = u48,
        Size = UDim2.fromScale(0, 1),
    }
    local u515 = Instance.new("Frame")

    for i32, i33 in v14 do
        u515[i32] = i33
    end

    if u468 then
        u515.Parent = u468
    end

    local v15 = {
        Name = "Knob",
        BorderSizePixel = 0,
        ZIndex = 16,
        BackgroundColor3 = u63,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0, 0.5),
    }
    local u541 = Instance.new("Frame")

    for i34, i35 in v15 do
        u541[i34] = i35
    end

    if u468 then
        u541.Parent = u468
    end

    local u560 = label(
        u435,
        {z = 15, align = Enum.TextXAlignment.Right}
    )
    local u566, u567 = button(u435, "REMOVE", "danger", 15)
    u566.Name = "Action"
    local v16 = {
        Name = "Toast",
        BorderSizePixel = 0,
        Text = "",
        Visible = false,
        ZIndex = 30,
        BackgroundColor3 = u38,
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.fromScale(0.5, 0.8),
        AutomaticSize = Enum.AutomaticSize.X,
        FontFace = u82,
        TextColor3 = u63,
    }
    local u585 = Instance.new("TextLabel")

    for i36, i37 in v16 do
        u585[i36] = i37
    end

    if ScreenGui then
        u585.Parent = ScreenGui
    end

    local u602 = Instance.new("UIPadding")

    for i38, i39 in {} do
        u602[i38] = i39
    end

    if u585 then
        u602.Parent = u585
    end

    local v17 = {
        Name = "Notice",
        BorderSizePixel = 0,
        Visible = false,
        ZIndex = 20,
        BackgroundColor3 = u38,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
    }
    local u628 = Instance.new("Frame")

    for i40, i41 in v17 do
        u628[i40] = i41
    end

    if ScreenGui then
        u628.Parent = ScreenGui
    end

    local u646 = label(
        u628,
        {text = "BUTTON LAYOUT", z = 21, color = u48}
    )
    local u652 = Instance.new("Frame")

    for i42, i43 in {BorderSizePixel = 0, ZIndex = 21, BackgroundColor3 = u43} do
        u652[i42] = i43
    end

    if u628 then
        u652.Parent = u628
    end

    local u669 = label(
        u628,
        {text = "Spawn into a vehicle to edit your button layout", z = 21}
    )
    u669.TextWrapped = true
    u669.TextTruncate = Enum.TextTruncate.None
    u669.TextYAlignment = Enum.TextYAlignment.Top
    local u678 = button(u628, "CLOSE", "secondary", 21)
    u678.Name = "Close"
    local u680 = 40
    local u683 = MobileLayout.defaultLayout()
    local u684 = {}
    local u685 = nil
    local u686 = nil
    local u687 = false
    local u688 = {}
    local u689 = {}
    local u690 = nil
    local u691 = {}
    local u692 = {}
    local u693 = {}
    local u694 = {}
    local u695 = false
    local u696 = false
    local u697 = false
    local u698 = 0

    local function round(a1) -- Line: 349
        return (math.floor(a1 + 0.5))
    end

    local function toast(a1, a2) -- Line: 353; upvalues: u698 (ref), u585 (val), u73 (upval), u63 (upval)
        u698 = u698 + 1
        local u4 = u698
        u585.Text = a1
        u585.TextColor3 = a2 and u73 or u63
        u585.Visible = true

        task.delay(
            2.4,
            function() -- Line: 359; upvalues: u698 (upval), u4 (val), u585 (upval)
                if u698 == u4 then
                    u585.Visible = false
                end
            end
        )
    end

    local function countFor(a1) -- Line: 366; upvalues: u683 (ref)
        local v1 = 0

        for i, j in u683.buttons do
            if j.action == a1 then
                v1 = v1 + 1
            end
        end

        return v1
    end

    local function detachedEntry(a1) -- Line: 376; upvalues: u683 (ref)
        for i, j in u683.detached do
            if j.tile == a1 then
                return j
            end
        end

        return nil
    end

    local function entryTitle(a1) -- Line: 385; upvalues: u693 (ref), MobileLayout (upval)
        local v1

        if a1.tile then
            v1 = u693[a1.tile]
            return v1 and v1.label or a1.tile
        end

        v1 = MobileLayout.ACTION_BY_ID[a1.action]

        return v1 and v1.label or a1.action
    end

    local function areaRect() -- Line: 394; upvalues: u78_2 (val)
        local AbsolutePosition = u78_2.AbsolutePosition
        local AbsoluteSize = u78_2.AbsoluteSize

        return AbsolutePosition.X + 10, AbsolutePosition.Y + 10, (math.max(1, AbsoluteSize.X - 20)),
            (math.max(1, AbsoluteSize.Y - 20))
    end

    local function clampEntry(a1) -- Line: 399; upvalues: u78_2 (val), u154 (val)
        local AbsolutePosition = u78_2.AbsolutePosition
        local AbsoluteSize = u78_2.AbsoluteSize
        local v1 = AbsolutePosition.X + 10
        local v2 = AbsolutePosition.Y + 10
        local v3 = math.max(1, AbsoluteSize.X - 20)
        local v4 = math.max(1, AbsoluteSize.Y - 20)
        v1 = (a1.size or 0.1) * v4 / 2
        local v5 = u154.AbsolutePosition.Y + u154.AbsoluteSize.Y + 4
        local v6 = v1 / v3
        local v7 = math.max(v6, 1 - v1 / v3)
        v3 = math.max(v1 / v4, (v5 - v2 + v1) / v4)
        v5 = math.max(v3, 1 - v1 / v4)
        a1.x = math.clamp(a1.x or 0.5, v6, v7)
        a1.y = math.clamp(a1.y or 0.5, v3, v5)
    end

    local function placePreview(a1) -- Line: 411; upvalues: u684 (ref)
        local v1 = u684[a1]

        if not v1 then
            return
        end

        local v2 = a1.size or 0.1
        v1.AnchorPoint = Vector2.new(a1.anchorX or 0.5, a1.anchorY or 0.5)
        v1.Position = UDim2.fromScale(a1.x or 0.5, a1.y or 0.5)
        v1.Size = UDim2.fromScale(v2, v2)
    end

    local function paintSelection() -- Line: 422; upvalues: u684 (ref), u685 (ref)
        local Selection
        local v1 = nil
        local v2 = nil

        for i, j in u684, v1, v2 do
            Selection = j:FindFirstChild("Selection")

            if Selection then
                Selection.Visible = i == u685
            end
        end
    end

    local function paintSlider()
        -- Line: 431
        -- upvalues: u685 (ref), u28 (upval), u24 (upval), u26 (upval), u515 (val), u541 (val), u560 (val)
        if not u685 then
            return
        end

        local v1 = math.clamp(((u685.size or u28) - u24) / (u26 - u24), 0, 1)
        u515.Size = UDim2.fromScale(v1, 1)
        u541.Position = UDim2.fromScale(v1, 0.5)
        u560.Text = string.format("%d%%", (math.floor((u685.size or u28) * 100 + 0.5)))
    end

    local function placeInspector() -- Line: 441; upvalues: ScreenGui (val), u317 (val), u435 (val), u680 (ref)
        local AbsoluteSize = ScreenGui.AbsoluteSize
        local X_2 = u317.Visible and u317.AbsoluteSize.X or 0
        u435.Position = UDim2.new(0, math.floor(X_2 + (AbsoluteSize.X - X_2) / 2 + 0.5), 0, u680 + 8)
    end

    local function updateInspector()
        -- Line: 447
        -- upvalues: u685 (ref), u435 (val), u452 (val), u693 (ref), MobileLayout (upval), u566 (val), u567 (val)
        -- upvalues: u683 (ref), paintSlider (val), ScreenGui (val), u317 (val), u680 (ref)
        local label, v1

        if not u685 then
            u435.Visible = false
            return
        end

        u435.Visible = true
        local upper = string.upper
        local v2 = u685

        if not v2.tile then
            v1 = MobileLayout.ACTION_BY_ID[v2.action]
            label = v1 and v1.label or v2.action
        else
            v1 = u693[v2.tile]
            label = v1 and v1.label or v2.tile
        end

        u452.Text = upper(label)

        if not u685.tile then
            u566.Text = "REMOVE"
            local v3 = 0

            for i, j in u683.buttons do
                if j.action == u685.action then
                    v3 = v3 + 1
                end
            end

            u567(if not (v3 > 1) then "off" else "danger")
        else
            u566.Text = "ATTACH"
            u567("secondary")
        end

        paintSlider()

        local AbsoluteSize = ScreenGui.AbsoluteSize
        local X = u317.Visible and u317.AbsoluteSize.X or 0
        u435.Position = UDim2.new(0, math.floor(X + (AbsoluteSize.X - X) / 2 + 0.5), 0, u680 + 8)
    end

    local function setSelected(a1) -- Line: 465; upvalues: u685 (ref), u684 (ref), updateInspector (val)
        local Selection
        local v1 = nil
        local v2 = nil

        for i, j in u684, v1, v2 do
            Selection = j:FindFirstChild("Selection")

            if Selection then
                Selection.Visible = i == a1
            end
        end

        updateInspector()
    end

    local function selectionFrame(a1, a2) -- Line: 471; upvalues: u48 (upval)
        local v1 = {
            Name = "Selection",
            BackgroundTransparency = 1,
            Visible = false,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.new(1, 8, 1, 8),
            ZIndex = a1.ZIndex + 4,
        }
        local v2 = Instance.new("Frame")

        for i, j in v1 do
            v2[i] = j
        end

        if a1 then
            v2.Parent = a1
        end

        v1 = {Thickness = 2, Color = u48, ApplyStrokeMode = Enum.ApplyStrokeMode.Border}
        local UIStroke = Instance.new("UIStroke")

        for k, n in v1 do
            UIStroke[k] = n
        end

        if v2 then
            UIStroke.Parent = v2
        end

        if a2 then
            v1 = {CornerRadius = UDim.new(1, 0)}
            local UICorner = Instance.new("UICorner")

            for m, i5 in v1 do
                UICorner[m] = i5
            end

            if v2 then
                UICorner.Parent = v2
            end
        end

        return v2
    end

    local function beginDrag(a1, a2, a3)
        -- Line: 492
        -- upvalues: u685 (ref), u684 (ref), updateInspector (val), u78_2 (val), u686 (ref)
        local Selection
        local v1 = u684
        local v2 = nil
        local v3 = nil
        local v4, v5 = a1, a3

        for i, j in v1, v2, v3 do
            Selection = j:FindFirstChild("Selection")

            if Selection then
                Selection.Visible = i == a1
            end
        end

        updateInspector()

        local AbsolutePosition = u78_2.AbsolutePosition
        local AbsoluteSize = u78_2.AbsoluteSize
        v1 = AbsolutePosition.X + 10
        v2 = AbsolutePosition.Y + 10
        v3 = math.max(1, AbsoluteSize.X - 20)
        local v6 = math.max(1, AbsoluteSize.Y - 20)
        local v7 = v1 + (v4.x or 0.5) * v3
        v3 = v2 + (v4.y or 0.5) * v6
        u686 = {
            entry = v4,
            input = v5,
            offset = Vector2.new(v5.Position.X - v7, v5.Position.Y - v3),
        }
    end

    local function wirePreview(a1, a2) -- Line: 504; upvalues: beginDrag (val)
        a2.InputBegan:Connect(function(a1_2) -- Line: 505; upvalues: beginDrag (upval), a1 (val), a2 (val)
            if a1_2.UserInputType == Enum.UserInputType.Touch
                or a1_2.UserInputType == Enum.UserInputType.MouseButton1 then
                beginDrag(a1, a2, a1_2)
            end
        end)
    end

    local function createActionPreview(a1)
        -- Line: 512
        -- upvalues: MobileLayout (upval), u78_2 (val), u78 (upval), label (upval), u48 (upval), selectionFrame (val)
        -- upvalues: u684 (ref), placePreview (val), beginDrag (val)
        local v1 = MobileLayout.ACTION_BY_ID[a1.action]
        local v2 = {
            AutoButtonColor = false,
            BackgroundTransparency = 0.6,
            BorderSizePixel = 0,
            ZIndex = 6,
            Name = "edit_" .. a1.action,
        }
        v2.Image = v1 and v1.image or ""
        v2.BackgroundColor3 = Color3.new(0, 0, 0)
        v2.SizeConstraint = Enum.SizeConstraint.RelativeYY
        local v3 = u78_2
        local u24 = Instance.new("ImageButton")

        for i, j in v2 do
            u24[i] = j
        end

        if v3 then
            u24.Parent = v3
        end

        v2 = {CornerRadius = UDim.new(1, 0)}
        v1 = Instance.new("UICorner")

        for k, n in v2 do
            v1[k] = n
        end

        if u24 then
            v1.Parent = u24
        end

        v2 = {Name = "Ring", Thickness = 1, Color = u78}
        local UIStroke = Instance.new("UIStroke")

        for m, i5 in v2 do
            UIStroke[m] = i5
        end

        if u24 then
            UIStroke.Parent = u24
        end

        if a1.kind == "extra" then
            v2 = label(
                u24,
                {
                    text = "+",
                    z = 8,
                    color = u48,
                    align = Enum.TextXAlignment.Center,
                    size = UDim2.fromScale(0.36, 0.36),
                    pos = UDim2.fromScale(0.86, 0.14),
                    anchor = Vector2.new(0.5, 0.5),
                }
            )
            v2.TextScaled = true
        end

        selectionFrame(u24, true)

        u684[a1] = u24
        placePreview(a1)

        u24.InputBegan:Connect(function(a1_2) -- Line: 505; upvalues: beginDrag (upval), a1 (val), u24 (val)
            if a1_2.UserInputType == Enum.UserInputType.Touch
                or a1_2.UserInputType == Enum.UserInputType.MouseButton1 then
                beginDrag(a1, u24, a1_2)
            end
        end)

        return u24
    end

    local function createTilePreview(a1)
        -- Line: 544
        -- upvalues: u693 (ref), u78_2 (val), selectionFrame (val), u684 (ref), placePreview (val), beginDrag (val)
        local u3 = u693[a1.tile]

        if u3 and u3.tile then
            local v1 = {
                Image = "",
                AutoButtonColor = false,
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ZIndex = 6,
                Name = "edit_" .. a1.tile,
                SizeConstraint = Enum.SizeConstraint.RelativeYY,
            }
            local v2 = u78_2
            local u14 = Instance.new("ImageButton")

            for i, j in v1 do
                u14[i] = j
            end

            if v2 then
                u14.Parent = v2
            end

            local success, err = pcall(function() -- Line: 558; upvalues: u3 (val)
                return u3.tile:Clone()
            end)

            if success and err then
                for k, n in err:GetDescendants() do
                    if n:IsA("LuaSourceContainer") then
                        n:Destroy()
                    end
                end

                err.Name = "Visual"
                err.Visible = true
                err.AnchorPoint = Vector2.zero
                err.Position = UDim2.new()
                err.SizeConstraint = Enum.SizeConstraint.RelativeXY
                err.Size = UDim2.fromScale(1, 1)
                err.LayoutOrder = 0
                err.Interactable = false
                err.ZIndex = 7
                err.Parent = u14

                if shared.roundBarTile then
                    pcall(shared.roundBarTile, err, true)
                end
            end

            selectionFrame(u14, true)

            u684[a1] = u14
            placePreview(a1)

            u14.InputBegan:Connect(function(a1_2) -- Line: 505; upvalues: beginDrag (upval), a1 (val), u14 (val)
                if a1_2.UserInputType == Enum.UserInputType.Touch
                    or a1_2.UserInputType == Enum.UserInputType.MouseButton1 then
                    beginDrag(a1, u14, a1_2)
                end
            end)

            return u14
        end

        return nil
    end

    local function createPreview(a1) -- Line: 588; upvalues: createTilePreview (val), createActionPreview (val)
        if a1.tile then
            return (createTilePreview(a1))
        end

        return (createActionPreview(a1))
    end

    local function clearPreviews() -- Line: 595; upvalues: u684 (ref)
        for i, j in u684 do
            j:Destroy()
        end

        u684 = {}
    end

    local function placeSnapshotShade() -- Line: 602; upvalues: u690 (ref)
        if not u690 then
            return
        end

        local FrameBox = u690:FindFirstChild("FrameBox")
        local FrameBoxShade = u690:FindFirstChild("FrameBoxShade")
        local UIListLayout = FrameBox and FrameBox:FindFirstChildOfClass("UIListLayout")

        if FrameBox and FrameBoxShade and UIListLayout then
            local AbsoluteContentSize = UIListLayout.AbsoluteContentSize
            local v1 = false

            if 1 < AbsoluteContentSize.X then
                v1 = 1 < AbsoluteContentSize.Y
            end

            FrameBoxShade.Visible = v1

            if not v1 then
                return
            end

            v1 = math.floor(AbsoluteContentSize.Y * ((FrameBox:GetAttribute("keyTab")) or 0.38) + 0.5)
            local AbsolutePosition = u690.AbsolutePosition
            local AbsolutePosition_2 = FrameBox.AbsolutePosition
            local AbsoluteSize = FrameBox.AbsoluteSize
            FrameBoxShade.Position = UDim2.fromOffset(math.floor(AbsolutePosition_2.X - AbsolutePosition.X + (AbsoluteSize.X - AbsoluteContentSize.X) / 2 + 0.5), math.floor(AbsolutePosition_2.Y - AbsolutePosition.Y + (AbsoluteSize.Y - AbsoluteContentSize.Y) / 2 + 0.5) - v1)
            FrameBoxShade.Size = UDim2.fromOffset(math.floor(AbsoluteContentSize.X + 0.5), math.floor(AbsoluteContentSize.Y + 0.5) + v1)
        end
    end

    local u744 = false

    local function orderedTiles(a1) -- Line: 627
        local v1 = {}

        for i, j in a1:GetChildren() do
            if j:IsA("GuiObject") then
                table.insert(
                    v1,
                    {c = j, i = i}
                )
            end
        end

        table.sort(
            v1,
            function(a1, a2) -- Line: 634
                if a1.c.LayoutOrder ~= a2.c.LayoutOrder then
                    return a1.c.LayoutOrder < a2.c.LayoutOrder
                end

                return a1.i < a2.i
            end
        )

        return v1
    end

    local function syncSnapshotBar()
        -- Line: 643
        -- upvalues: u690 (ref), u693 (ref), u683 (ref), orderedTiles (val), u744 (ref), placeSnapshotShade (val)
        local v1, visible

        if not u690 then
            return
        end

        local FrameBox = u690:FindFirstChild("FrameBox")

        if not FrameBox then
            return
        end

        for i, j in FrameBox:GetChildren() do
            if j:IsA("GuiButton") and u693[j.Name] then
                v1 = u693[j.Name]
                visible = false

                for k, n in u683.detached do
                    if n.tile == j.Name then
                        if n == nil then
                            visible = v1.visible
                        end

                        j.Visible = visible
                        break
                    end
                end

                if true then
                    visible = v1.visible
                end

                j.Visible = visible
            end
        end

        local ShellDivider = FrameBox:FindFirstChild("ShellDivider")

        if ShellDivider then
            local v2 = false
            local v3 = false

            for m, i5 in orderedTiles(FrameBox) do
                if i5.c == ShellDivider then
                    v2 = true
                elseif v2 and i5.c:IsA("GuiButton") and i5.c.Visible then
                    v3 = true
                    break
                end
            end

            ShellDivider.Visible = u744 and v3
        end

        task.defer(placeSnapshotShade)
    end

    local u747 = nil

    local function refresh()
        -- Line: 675
        -- upvalues: u684 (ref), u686 (ref), u683 (ref), createTilePreview (val), createActionPreview (val), u693 (ref)
        -- upvalues: u210 (val), MobileLayout (upval), u685 (ref), updateInspector (val), syncSnapshotBar (val)
        -- upvalues: u747 (ref)
        local Selection

        for i, j in u684 do
            j:Destroy()
        end

        u684 = {}
        u686 = nil

        for k, n in u683.buttons do
            if not n.tile then
                createActionPreview(n)
            else
                createTilePreview(n)
            end
        end

        for m, i5 in u683.detached do
            if u693[i5.tile] then
                if not i5.tile then
                    createActionPreview(i5)
                else
                    createTilePreview(i5)
                end
            end
        end

        u210.Text = MobileLayout.computeDeviceKey():gsub("x", " x ")

        if u685 and not u684[u685] then
            u685 = nil
        end

        local v1 = nil
        local v2 = nil

        for i6, i7 in u684, v1, v2 do
            Selection = i7:FindFirstChild("Selection")

            if Selection then
                Selection.Visible = i6 == u685
            end
        end

        updateInspector()
        syncSnapshotBar()

        if u747 then
            u747()
        end
    end

    local function freeSpot(a1) -- Line: 698; upvalues: u78_2 (val), u684 (ref)
        local v1, v2, v3
        local AbsolutePosition = u78_2.AbsolutePosition
        local AbsoluteSize = u78_2.AbsoluteSize
        local v4 = AbsolutePosition.X + 10
        local v5 = AbsolutePosition.Y + 10
        local v6 = math.max(1, AbsoluteSize.X - 20)
        local v7 = math.max(1, AbsoluteSize.Y - 20)
        v5 = {}
        local v8 = {0.42, 0.3, 0.54, 0.66}
        local v9 = nil
        local v10 = nil

        for i, j in v8, v9, v10 do
            for k, n in {0.5, 0.58, 0.42, 0.66, 0.34, 0.74, 0.26} do
                table.insert(
                    v5,
                    {x = n, y = j}
                )
            end
        end

        v9 = nil
        v10 = nil

        for m, i5 in v5, v9, v10 do
            v4 = true

            for i6 in u684 do
                v1 = (i5.x - (i6.x or 0.5)) * v6
                v2 = (i5.y - (i6.y or 0.5)) * v7
                v3 = ((i6.size or 0.1) + a1) * v7 * 0.55

                if v1 * v1 + v2 * v2 < v3 * v3 then
                    v4 = false
                    break
                end
            end

            if v4 then
                return i5.x, i5.y
            end
        end

        return 0.5, 0.42
    end

    local function addAction(a1)
        -- Line: 724
        -- upvalues: u683 (ref), u22 (upval), u698 (ref), u585 (val), u73 (upval), u63 (upval), MobileLayout (upval)
        -- upvalues: freeSpot (val), clampEntry (val), u696 (ref), createTilePreview (val), createActionPreview (val)
        -- upvalues: u685 (ref), u684 (ref), updateInspector (val), u747 (ref)
        local v1 = 0

        for i, j in u683.buttons do
            if j.action == a1 then
                v1 = v1 + 1
            end
        end

        if u22 <= v1 then
            v1 = "Max " .. u22 .. " of that button"
            u698 = u698 + 1
            local u21 = u698
            u585.Text = v1
            u585.TextColor3 = u73 or u63
            u585.Visible = true

            task.delay(
                2.4,
                function() -- Line: 359; upvalues: u698 (upval), u21 (val), u585 (upval)
                    if u698 == u21 then
                        u585.Visible = false
                    end
                end
            )

            return
        end

        v1 = MobileLayout.ACTION_BY_ID[a1]
        local defaultSize = v1 and v1.defaultSize or 0.1
        local v2, v3 = freeSpot(defaultSize)
        v1 = {
            kind = "extra",
            anchorX = 0.5,
            anchorY = 0.5,
            action = a1,
            x = v2,
            y = v3,
            size = defaultSize,
        }

        clampEntry(v1)
        table.insert(u683.buttons, v1)

        u696 = true

        if not v1.tile then
            createActionPreview(v1)
        else
            createTilePreview(v1)
        end

        local v4 = nil
        local v5 = nil

        for k, n in u684, v4, v5 do
            v3 = n:FindFirstChild("Selection")

            if v3 then
                v3.Visible = k == v1
            end
        end

        updateInspector()
        u747()

        u698 = u698 + 1
        local u82 = u698
        u585.Text = "Drag it into place"
        u585.TextColor3 = u63
        u585.Visible = true

        task.delay(
            2.4,
            function() -- Line: 359; upvalues: u698 (upval), u82 (val), u585 (upval)
                if u698 == u82 then
                    u585.Visible = false
                end
            end
        )
    end

    local function detachTile(a1)
        -- Line: 750
        -- upvalues: u683 (ref), MobileLayout (upval), u698 (ref), u585 (val), u73 (upval), u63 (upval), freeSpot (val)
        -- upvalues: u28 (upval), clampEntry (val), u696 (ref), createTilePreview (val), createActionPreview (val)
        -- upvalues: u685 (ref), u684 (ref), updateInspector (val), syncSnapshotBar (val), u747 (ref)
        local u25, u82, v1, v2, v3, v4
        local v5 = nil

        for i, j in u683.detached, v5 do
            if j.tile == a1 then
                if j then
                    return
                end

                v1 = #u683.detached

                if (MobileLayout.MAX_DETACHED or 24) <= v1 then
                    u698 = u698 + 1
                    u25 = u698
                    u585.Text = "Too many detached buttons"
                    u585.TextColor3 = u73 or u63
                    u585.Visible = true

                    task.delay(
                        2.4,
                        function() -- Line: 359; upvalues: u698 (upval), u25 (val), u585 (upval)
                            if u698 == u25 then
                                u585.Visible = false
                            end
                        end
                    )

                    return
                end

                v1, v2 = freeSpot(u28)
                v5 = {
                    anchorX = 0.5,
                    anchorY = 0.5,
                    tile = a1,
                    x = v1,
                    y = v2,
                    size = u28,
                }

                clampEntry(v5)
                table.insert(u683.detached, v5)

                u696 = true

                if not v5.tile then
                    createActionPreview(v5)
                else
                    createTilePreview(v5)
                end

                v3 = nil
                v4 = nil

                for k, n in u684, v3, v4 do
                    v2 = n:FindFirstChild("Selection")

                    if v2 then
                        v2.Visible = k == v5
                    end
                end

                updateInspector()
                syncSnapshotBar()
                u747()

                u698 = u698 + 1
                u82 = u698
                u585.Text = "Drag it into place"
                u585.TextColor3 = u63
                u585.Visible = true

                task.delay(
                    2.4,
                    function() -- Line: 359; upvalues: u698 (upval), u82 (val), u585 (upval)
                        if u698 == u82 then
                            u585.Visible = false
                        end
                    end
                )

                return
            end
        end

        if nil then
            return
        end

        v1 = #u683.detached

        if (MobileLayout.MAX_DETACHED or 24) <= v1 then
            u698 = u698 + 1
            u25 = u698
            u585.Text = "Too many detached buttons"
            u585.TextColor3 = u73 or u63
            u585.Visible = true

            task.delay(
                2.4,
                function() -- Line: 359; upvalues: u698 (upval), u25 (val), u585 (upval)
                    if u698 == u25 then
                        u585.Visible = false
                    end
                end
            )

            return
        end

        v1, v2 = freeSpot(u28)
        v5 = {
            anchorX = 0.5,
            anchorY = 0.5,
            tile = a1,
            x = v1,
            y = v2,
            size = u28,
        }

        clampEntry(v5)
        table.insert(u683.detached, v5)

        u696 = true

        if not v5.tile then
            createActionPreview(v5)
        else
            createTilePreview(v5)
        end

        v3 = nil
        v4 = nil

        for m, i5 in u684, v3, v4 do
            v2 = i5:FindFirstChild("Selection")

            if v2 then
                v2.Visible = m == v5
            end
        end

        updateInspector()
        syncSnapshotBar()
        u747()

        u698 = u698 + 1
        u82 = u698
        u585.Text = "Drag it into place"
        u585.TextColor3 = u63
        u585.Visible = true

        task.delay(
            2.4,
            function() -- Line: 359; upvalues: u698 (upval), u82 (val), u585 (upval)
                if u698 == u82 then
                    u585.Visible = false
                end
            end
        )
    end

    local function attachTile(a1)
        -- Line: 777
        -- upvalues: u683 (ref), u684 (ref), u685 (ref), updateInspector (val), u696 (ref), syncSnapshotBar (val)
        -- upvalues: u747 (ref), u698 (ref), u585 (val), u63 (upval)
        local u70, v1, v2, v3
        local v4 = nil

        for i, j in u683.detached, nil, v4 do
            if j.tile == a1 then
                if not j then
                    return
                end

                v2 = table.find(u683.detached, v1)

                if v2 then
                    table.remove(u683.detached, v2)
                end

                v2 = u684[v1]

                if v2 then
                    v2:Destroy()
                end

                u684[v1] = nil

                if u685 == v1 then
                    u685 = nil
                    v4 = nil
                    v3 = nil

                    for k, n in u684, v4, v3 do
                        v2 = n:FindFirstChild("Selection")

                        if v2 then
                            v2.Visible = k == u685
                        end
                    end

                    updateInspector()
                end

                u696 = true
                syncSnapshotBar()
                u747()

                u698 = u698 + 1
                u70 = u698
                u585.Text = "Back on the bar"
                u585.TextColor3 = u63
                u585.Visible = true

                task.delay(
                    2.4,
                    function() -- Line: 359; upvalues: u698 (upval), u70 (val), u585 (upval)
                        if u698 == u70 then
                            u585.Visible = false
                        end
                    end
                )

                return
            end
        end

        if true then
            return
        end

        v2 = table.find(u683.detached, v1)

        if v2 then
            table.remove(u683.detached, v2)
        end

        v2 = u684[v1]

        if v2 then
            v2:Destroy()
        end

        u684[v1] = nil

        if u685 == v1 then
            u685 = nil
            v4 = nil
            v3 = nil

            for m, i5 in u684, v4, v3 do
                v2 = i5:FindFirstChild("Selection")

                if v2 then
                    v2.Visible = m == u685
                end
            end

            updateInspector()
        end

        u696 = true
        syncSnapshotBar()
        u747()

        u698 = u698 + 1
        u70 = u698
        u585.Text = "Back on the bar"
        u585.TextColor3 = u63
        u585.Visible = true

        task.delay(
            2.4,
            function() -- Line: 359; upvalues: u698 (upval), u70 (val), u585 (upval)
                if u698 == u70 then
                    u585.Visible = false
                end
            end
        )
    end

    local function sectionHeader(a1, a2, a3)
        -- Line: 800
        -- upvalues: u680 (ref), u378 (val), label (upval), u48 (upval), u86 (upval), u68 (upval), u43 (upval)
        local v1 = {
            BackgroundTransparency = 1,
            ZIndex = 13,
            Name = "Header" .. a1,
            LayoutOrder = a1,
            Size = UDim2.new(1, 0, 0, (math.floor(u680 * 0.85 + 0.5))),
        }
        local v2 = u378
        local v3 = Instance.new("Frame")

        for i, j in v1 do
            v3[i] = j
        end

        if v2 then
            v3.Parent = v2
        end

        v1 = label(
            v3,
            {z = 14, text = a2, color = u48, size = UDim2.fromScale(0.55, 1)}
        )
        v1.TextSize = math.floor(u680 * 0.32 + 0.5)
        v1 = label(
            v3,
            {
                z = 14,
                text = a3,
                font = u86,
                color = u68,
                align = Enum.TextXAlignment.Right,
                size = UDim2.fromScale(0.45, 1),
                pos = UDim2.fromScale(0.55, 0),
            }
        )
        v1.TextSize = math.floor(u680 * 0.26 + 0.5)
        v1 = Instance.new("Frame")

        for k, n in {BorderSizePixel = 0, ZIndex = 14, BackgroundColor3 = u43} do
            v1[k] = n
        end

        if v3 then
            v1.Parent = v3
        end

        v1.AnchorPoint = Vector2.new(0, 1)
        v1.Position = UDim2.fromScale(0, 1)
        v1.Size = UDim2.new(1, 0, 0, 1)

        return v3
    end

    local function drawerRow(a1, a2, a3, a4)
        -- Line: 827
        -- upvalues: u680 (ref), u378 (val), label (upval), u86 (upval), u68 (upval), button (upval)
        local v1 = math.floor(u680 * 1.15 + 0.5)
        local v2 = {
            BackgroundTransparency = 1,
            ZIndex = 13,
            Name = a2,
            LayoutOrder = a1,
            Size = UDim2.new(1, 0, 0, v1),
        }
        local v3 = u378
        local v4 = Instance.new("Frame")

        for i, j in v2 do
            v4[i] = j
        end

        if v3 then
            v4.Parent = v3
        end

        v2 = v1 - math.floor(u680 * 0.4 + 0.5)
        v3 = {
            Name = "IconBox",
            BorderSizePixel = 0,
            ZIndex = 14,
            BackgroundColor3 = Color3.fromRGB(25, 25, 25),
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.fromScale(0, 0.5),
            Size = UDim2.fromOffset(v2, v2),
        }
        v1 = Instance.new("Frame")

        for k, n in v3 do
            v1[k] = n
        end

        if v4 then
            v1.Parent = v4
        end

        v3 = {
            Name = "Icon",
            BackgroundTransparency = 1,
            ZIndex = 15,
            Image = a3 or "",
            ScaleType = Enum.ScaleType.Fit,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(0.78, 0.78),
        }
        local ImageLabel = Instance.new("ImageLabel")

        for m, i5 in v3 do
            ImageLabel[m] = i5
        end

        if v1 then
            ImageLabel.Parent = v1
        end

        v1 = math.floor(u680 * 1.9 + 0.5)
        v3 = label(
            v4,
            {
                z = 14,
                text = a4,
                pos = UDim2.new(0, v2 + math.floor(u680 * 0.25 + 0.5), 0, 0),
                size = UDim2.new(1, -(v2 + math.floor(u680 * 0.25 + 0.5) + v1 + math.floor(u680 * 1.15 + 0.5)), 1, 0),
            }
        )
        v3.TextSize = math.floor(u680 * 0.31 + 0.5)
        v3 = label(
            v4,
            {
                z = 14,
                font = u86,
                color = u68,
                align = Enum.TextXAlignment.Right,
                anchor = Vector2.new(1, 0),
                pos = UDim2.new(1, -(v1 + math.floor(u680 * 0.2 + 0.5)), 0, 0),
                size = UDim2.new(0, math.floor(u680 * 0.85 + 0.5), 1, 0),
            }
        )
        v3.TextSize = math.floor(u680 * 0.27 + 0.5)
        local v5, v6 = button(v4, "", "primary", 14)
        v5.Name = "Toggle"
        v5.AnchorPoint = Vector2.new(1, 0.5)
        v5.Position = UDim2.fromScale(1, 0.5)
        v5.Size = UDim2.fromOffset(v1, (math.floor(u680 * 0.78 + 0.5)))
        v5.TextSize = math.floor(u680 * 0.29 + 0.5)

        return {row = v4, button = v5, paint = v6, count = v3}
    end

    local function buildDrawer()
        -- Line: 883
        -- upvalues: u378 (val), u694 (ref), sectionHeader (val), u22 (upval), MobileLayout (upval), drawerRow (val)
        -- upvalues: addAction (val), u692 (ref), label (upval), u86 (upval), u68 (upval), u680 (ref), u683 (ref)
        -- upvalues: attachTile (val), detachTile (val), u747 (ref)
        local v1

        for i, j in u378:GetChildren() do
            if j:IsA("GuiObject") then
                j:Destroy()
            end
        end

        u694 = {}
        local v2 = 1

        sectionHeader(v2, "FIRE BUTTONS", "up to " .. u22 .. " each")

        for k, n in MobileLayout.ACTIONS do
            v2 = v2 + 1
            v1 = drawerRow(v2, "action_" .. n.id, n.image, n.label)

            v1.button.MouseButton1Click:Connect(function() -- Line: 895; upvalues: addAction (upval), n (val)
                addAction(n.id)
            end)

            u694["action:" .. n.id] = v1
        end

        v2 = v2 + 1
        sectionHeader(v2, "BOTTOM BAR", "tap to detach")

        if #u692 == 0 then
            v2 = v2 + 1
            local v3 = label(
                u378,
                {text = "No bar controls on this vehicle", z = 14, font = u86, color = u68}
            )
            v3.LayoutOrder = v2
            v3.Size = UDim2.new(1, 0, 0, (math.floor(u680 * 1.15 + 0.5)))
            v3.TextSize = math.floor(u680 * 0.28 + 0.5)
        end

        for m, i5 in u692 do
            v2 = v2 + 1
            v1 = drawerRow(v2, "tile_" .. i5.name, i5.icon, i5.label)

            v1.button.MouseButton1Click:Connect(function()
                -- Line: 912
                -- upvalues: i5 (val), u683 (upval), attachTile (upval), detachTile (upval)
                for i, j in u683.detached do
                    if j.tile == i5.name then
                        if j then
                            attachTile(i5.name)
                            return
                        end

                        detachTile(i5.name)

                        return
                    end
                end

                if nil then
                    attachTile(i5.name)
                    return
                end

                detachTile(i5.name)
            end)

            u694["tile:" .. i5.name] = v1
        end

        u747()
    end

    function u747() -- Line: 924; upvalues: MobileLayout (upval), u694 (ref), u683 (ref), u22 (upval), u692 (ref)
        local v1, v2, v3
        local v4 = nil
        local v5 = nil

        for i, j in MobileLayout.ACTIONS, v4, v5 do
            v1 = u694["action:" .. j.id]

            if v1 then
                v2 = 0

                for k, n in u683.buttons do
                    if n.action == j.id then
                        v2 = v2 + 1
                    end
                end

                v1.count.Text = string.format("%d/%d", v2, u22)
                v1.button.Text = "ADD"

                v1.paint(if not (v2 < u22) then "off" else "secondary")
            end
        end

        v4 = nil
        v5 = nil

        for m, i5 in u692, v4, v5 do
            v1 = u694["tile:" .. i5.name]

            if v1 then
                for i6, i7 in u683.detached do
                    if i7.tile == i5.name then
                        v2 = i7 ~= nil
                        v1.count.Text = ""
                        v3 = if not v2 then "DETACH" else "ATTACH"
                        v1.button.Text = v3

                        v1.paint(if not v2 then "secondary" else "primary")
                        break
                    end
                end

                v2 = false
                v1.count.Text = ""
                v3 = if not v2 then "DETACH" else "ATTACH"
                v1.button.Text = v3

                v1.paint(if not v2 then "secondary" else "primary")
            end
        end
    end

    local function setDrawer(a1)
        -- Line: 945
        -- upvalues: u317 (val), u285 (val), ScreenGui (val), u435 (val), u680 (ref)
        u317.Visible = a1
        u285(if not a1 then "secondary" else "primary")

        local AbsoluteSize = ScreenGui.AbsoluteSize
        local X_2 = u317.Visible and u317.AbsoluteSize.X or 0
        u435.Position = UDim2.new(0, math.floor(X_2 + (AbsoluteSize.X - X_2) / 2 + 0.5), 0, u680 + 8)
    end

    local function relayout()
        -- Line: 951
        -- upvalues: ScreenGui (val), u680 (ref), u154 (val), u204 (val), u210 (val), u227 (val), u248 (val), u265 (val)
        -- upvalues: u284 (val), u293 (val), u301 (val), u309 (val), u317 (val), u413 (val), u435 (val), u452 (val)
        -- upvalues: u458 (val), u468 (val), u493 (val), u541 (val), u560 (val), u566 (val), u585 (val), u602 (val)
        -- upvalues: u628 (val), u646 (val), u652 (val), u669 (val), u678 (val)
        local AbsoluteSize = ScreenGui.AbsoluteSize

        if not (AbsoluteSize.X <= 0) and not (AbsoluteSize.Y <= 0) then
            local fromOffset_5, v1, v2
            u680 = math.clamp(math.floor(AbsoluteSize.Y * 0.1 + 0.5), 30, 46)
            local v3 = math.max(4, (math.floor(u680 * 0.14 + 0.5)))
            u154.Size = UDim2.new(1, 0, 0, u680)
            u204.Position = UDim2.new(0, v3 * 2, 0, 0)
            u204.Size = UDim2.new(0, math.floor(u680 * 4.4 + 0.5), 1, 0)
            u204.TextSize = math.floor(u680 * 0.4 + 0.5)
            u210.Position = UDim2.new(0, v3 * 2 + math.floor(u680 * 4.4 + 0.5), 0, 0)
            u210.Size = UDim2.new(0, math.floor(u680 * 2.6 + 0.5), 1, 0)
            u210.TextSize = math.floor(u680 * 0.28 + 0.5)
            u227.Size = UDim2.new(1, -(v3 * 2 + math.floor(u680 * 7 + 0.5)), 1, 0)
            u248.Padding = UDim.new(0, v3)
            u265.PaddingRight = UDim.new(0, v3)
            local v4 = u680 - v3 * 2

            for i, j in {[u284] = 3.1, [u293] = 2.2, [u301] = 2.2} do
                fromOffset_5 = UDim2.fromOffset
                v2 = u680 * j + 0.5
                i.Size = fromOffset_5(math.floor(v2), v4)
                v1 = u680 * 0.32 + 0.5
                i.TextSize = math.floor(v1)
            end

            u309.Size = UDim2.fromOffset(v4, v4)
            u309.TextSize = math.floor(u680 * 0.36 + 0.5)
            local v5 = math.clamp(math.floor(AbsoluteSize.X * 0.36 + 0.5), 250, 380)
            u317.Position = UDim2.fromOffset(0, u680)
            u317.Size = UDim2.new(0, v5, 1, -u680)
            u413.PaddingLeft = UDim.new(0, v3 * 2)
            u413.PaddingRight = UDim.new(0, v3 * 2 + 3)
            u413.PaddingTop = UDim.new(0, v3)
            u413.PaddingBottom = UDim.new(0, v3 * 2)
            v5 = math.clamp(math.floor(AbsoluteSize.X * 0.46 + 0.5), 320, 520)
            v4 = u680 + v3
            u435.Size = UDim2.fromOffset(v5, v4)
            local v6 = v5 - v3 * 4
            v5 = math.floor(v6 * 0.3 + 0.5)
            local v7 = math.floor(u680 * 2.2 + 0.5)
            local v8 = math.floor(u680 * 1.2 + 0.5)
            local v9 = math.floor(u680 * 0.95 + 0.5)
            local v10 = math.max(40, v6 - v5 - v7 - v8 - v9 - v3 * 4)
            u452.Position = UDim2.new(0, v3 * 2, 0, 0)
            u452.Size = UDim2.new(0, v5, 1, 0)
            u452.TextSize = math.floor(u680 * 0.31 + 0.5)
            u458.Position = UDim2.new(0, v3 * 3 + v5, 0, 0)
            u458.Size = UDim2.new(0, v9, 1, 0)
            u458.TextSize = math.floor(u680 * 0.26 + 0.5)
            u468.Position = UDim2.new(0, v3 * 3 + v5 + v9, 0.5, 0)
            u468.Size = UDim2.fromOffset(v10, (math.max(3, (math.floor(u680 * 0.1 + 0.5)))))
            u493.Size = UDim2.new(1, 0, 0, v4)
            u541.Size = UDim2.fromOffset(6, (math.max(14, (math.floor(u680 * 0.5 + 0.5)))))
            u560.Position = UDim2.new(0, v3 * 4 + v5 + v9 + v10, 0, 0)
            u560.Size = UDim2.new(0, v8, 1, 0)
            u560.TextSize = math.floor(u680 * 0.3 + 0.5)
            u566.AnchorPoint = Vector2.new(1, 0.5)
            u566.Position = UDim2.new(1, -v3 * 2 + v3, 0.5, 0)
            u566.Size = UDim2.fromOffset(v7, v4 - v3 * 2)
            u566.TextSize = math.floor(u680 * 0.29 + 0.5)
            u585.Size = UDim2.fromOffset(0, (math.floor(u680 * 0.8 + 0.5)))
            u585.TextSize = math.floor(u680 * 0.31 + 0.5)
            u602.PaddingLeft = UDim.new(0, v3 * 3)
            u602.PaddingRight = UDim.new(0, v3 * 3)
            u628.Size = UDim2.fromOffset(math.clamp(math.floor(AbsoluteSize.X * 0.44 + 0.5), 300, 480), (math.floor(u680 * 3.4 + 0.5)))
            u646.Position = UDim2.fromOffset(v3 * 3, v3 * 2)
            u646.Size = UDim2.new(1, -v3 * 6, 0, (math.floor(u680 * 0.6 + 0.5)))
            u646.TextSize = math.floor(u680 * 0.34 + 0.5)
            u652.Position = UDim2.new(0, v3 * 3, 0, v3 * 2 + math.floor(u680 * 0.6 + 0.5) + v3)
            u652.Size = UDim2.new(1, -v3 * 6, 0, 1)
            u669.Position = UDim2.new(0, v3 * 3, 0, v3 * 4 + math.floor(u680 * 0.6 + 0.5))
            u669.Size = UDim2.new(1, -v3 * 6, 0, (math.floor(u680 * 1.1 + 0.5)))
            u669.TextSize = math.floor(u680 * 0.31 + 0.5)
            u678.AnchorPoint = Vector2.new(1, 1)
            u678.Position = UDim2.new(1, -v3 * 3, 1, -v3 * 2)
            u678.Size = UDim2.fromOffset(math.floor(u680 * 2.4 + 0.5), (math.floor(u680 * 0.7 + 0.5)))
            u678.TextSize = math.floor(u680 * 0.3 + 0.5)
            local AbsoluteSize_2 = ScreenGui.AbsoluteSize
            local X_4 = u317.Visible and u317.AbsoluteSize.X or 0
            u435.Position = UDim2.new(0, math.floor(X_4 + (AbsoluteSize_2.X - X_4) / 2 + 0.5), 0, u680 + 8)
        end
    end

    ;(ScreenGui:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
        -- Line: 1037
        -- upvalues: relayout (val), u697 (ref), buildDrawer (val)
        relayout()

        if u697 then
            buildDrawer()
        end
    end)

    relayout()

    local function setSizeFromX(a1)
        -- Line: 1045
        -- upvalues: u685 (ref), u468 (val), u24 (upval), u26 (upval), clampEntry (val), placePreview (val)
        -- upvalues: paintSlider (val), u696 (ref)
        if not u685 then
            return
        end

        local AbsolutePosition = u468.AbsolutePosition
        local AbsoluteSize = u468.AbsoluteSize

        if AbsoluteSize.X <= 0 then
            return
        end

        local v1 = math.clamp((a1 - AbsolutePosition.X) / AbsoluteSize.X, 0, 1)
        u685.size = math.round((u24 + v1 * (u26 - u24)) * 200) / 200

        clampEntry(u685)
        placePreview(u685)
        paintSlider()

        u696 = true
    end

    u493.InputBegan:Connect(function(a1) -- Line: 1061; upvalues: u687 (ref), setSizeFromX (val)
        if a1.UserInputType == Enum.UserInputType.Touch
            or a1.UserInputType == Enum.UserInputType.MouseButton1 then
            u687 = a1
            setSizeFromX(a1.Position.X)
        end
    end)

    UserInputService.InputChanged:Connect(function(a1)
        -- Line: 1068
        -- upvalues: u687 (ref), setSizeFromX (val), u686 (ref), u78_2 (val), clampEntry (val), placePreview (val)
        -- upvalues: u696 (ref)
        if a1.UserInputType ~= Enum.UserInputType.Touch
            and a1.UserInputType ~= Enum.UserInputType.MouseMovement then
            return
        end

        if u687 then
            if a1.UserInputType == Enum.UserInputType.Touch
                and a1 ~= u687
                and u687.UserInputType == Enum.UserInputType.Touch then
                return
            end

            setSizeFromX(a1.Position.X)

            return
        end

        if not u686 then
            return
        end

        if a1.UserInputType == Enum.UserInputType.Touch and a1 ~= u686.input then
            return
        end

        local AbsolutePosition = u78_2.AbsolutePosition
        local AbsoluteSize = u78_2.AbsoluteSize
        local v1 = AbsolutePosition.X + 10
        local v2 = AbsolutePosition.Y + 10
        local v3 = math.max(1, AbsoluteSize.X - 20)
        local v4 = math.max(1, AbsoluteSize.Y - 20)
        local entry = u686.entry
        entry.x = (a1.Position.X - u686.offset.X - v1) / v3
        entry.y = (a1.Position.Y - u686.offset.Y - v2) / v4

        clampEntry(entry)
        placePreview(entry)

        u696 = true
    end)

    UserInputService.InputEnded:Connect(function(a1) -- Line: 1094; upvalues: u686 (ref), u687 (ref)
        if u686 then
            if u686.input == a1 or a1.UserInputType == Enum.UserInputType.MouseButton1 then
                u686 = nil
            end
        end

        if u687 then
            if u687 == a1 or a1.UserInputType == Enum.UserInputType.MouseButton1 then
                u687 = false
            end
        end
    end)

    local function actionOfName(a1) -- Line: 1103; upvalues: u93 (upval)
        local v1
        local v2 = nil
        local v3 = nil

        for i, j in u93, v2, v3 do
            for k, n in j do
                if v4 ~= n then
                    v1 = #n

                    if v4:sub(1, v1) ~= n then
                        continue
                    end
                end

                return i
            end
        end

        return nil
    end

    local function findRealButtons() -- Line: 1114; upvalues: PlayerGui (val), actionOfName (val)
        local v1
        local v2 = {fireMain = {}, zoom = {}, fireSecondary = {}, fireMissile = {}}
        local ViewPort = PlayerGui:FindFirstChild("ViewPort")

        if not ViewPort then
            return v2, nil
        end

        for i, j in ViewPort:GetChildren() do
            if j:IsA("ImageButton") then
                v1 = actionOfName(j.Name)

                if v1 and v2[v1] then
                    table.insert(v2[v1], j)
                end
            end
        end

        return v2, ViewPort
    end

    local function captureAndHideReals() -- Line: 1131; upvalues: u688 (ref), findRealButtons (val)
        local v1, v2
        u688 = {}
        local v3 = findRealButtons()
        local v4 = nil
        local v5 = nil

        for i, j in v3, v4, v5 do
            for k, n in j do
                v1 = u688
                v2 = {
                    Position = n.Position,
                    Size = n.Size,
                    AnchorPoint = n.AnchorPoint,
                    Visible = n.Visible,
                }
                v1[n] = v2
                n.Visible = false
            end
        end
    end

    local function restoreReals() -- Line: 1147; upvalues: u688 (ref)
        for i, j in u688 do
            if i and i.Parent then
                i.Position = j.Position
                i.Size = j.Size
                i.AnchorPoint = j.AnchorPoint
                i.Visible = j.Visible
            end
        end

        u688 = {}
    end

    local function createLiveButton(a1, a2, a3)
        -- Line: 1159
        -- upvalues: MobileLayout (upval), ReplicatedStorage (upval), LocalPlayer (val)
        if not MobileLayout.isSupported(a1) then
            return nil
        end

        local GuiCreator = require(ReplicatedStorage.VehicleModuleScripts.GuiCreator)
        MobileLayout.ensureContainer(LocalPlayer)

        local v1 = nil

        if a1 == "fireMain" then
            local v2 = GuiCreator.createFireButtons(LocalPlayer)
            v1 = v2 and v2[2]

            if v2 and v2[1] then
                v2[1]:Destroy()
            end
        elseif a1 == "fireSecondary" then
            v1 = GuiCreator.createMobileMGButton(LocalPlayer)
        elseif a1 == "fireMissile" then
            v1 = GuiCreator.createMobileRktButton(LocalPlayer)
        elseif a1 == "zoom" then
            v1 = GuiCreator.createAimButton(LocalPlayer)
        end

        if not v1 then
            return nil
        end

        MobileLayout.applyGeometry(v1, a2, a3)

        local mobileWire = shared.mobileWire and shared.mobileWire[a1]

        if mobileWire then
            pcall(mobileWire, v1)
        end

        return v1
    end

    local function applyToReals()
        -- Line: 1190
        -- upvalues: findRealButtons (val), u683 (ref), MobileLayout (upval), u688 (ref), createLiveButton (val)
        local err, success_2, v1, v2, v3, v4, v5
        local v6 = findRealButtons()
        local v7 = {fireMain = {}, zoom = {}, fireSecondary = {}, fireMissile = {}}

        for i, j in u683.buttons do
            v3 = v7[j.action]

            if v3 then
                table.insert(v3, j)
            end
        end

        local v8 = 0
        local v9 = nil
        local v10 = nil

        for k, n in v7, v9, v10 do
            v4 = v6[k] or {}

            for i2, v in ipairs(n) do
                v2 = v4[i2]

                if not v2 then
                    success_2, err = pcall(createLiveButton, k, v, i2)

                    if not success_2 or not err then
                        v8 = v8 + 1
                    else
                        err.Visible = true
                    end
                else
                    MobileLayout.applyGeometry(v2, v)

                    v2.Visible = true
                    u688[v2] = nil
                end
            end

            v1 = #n + 1
            v5 = #v4

            for m = v1, v5 do
                local u57 = v4[m]

                if u57 then
                    u688[u57] = nil
                    pcall(function() -- Line: 1221; upvalues: u57 (val)
                        u57:Destroy()
                    end)
                end
            end
        end

        return v8
    end

    local function buildCatalog() -- Line: 1230; upvalues: u692 (ref), u693 (ref), PlayerGui (val), u683 (ref)
        local Text, img, textshell, v1
        u692 = {}
        u693 = {}
        local SSG = PlayerGui:FindFirstChild("SSG")
        local FrameBox = SSG and SSG:FindFirstChild("FrameBox")

        if not FrameBox then
            return
        end

        local v2 = {}

        for i, j in FrameBox:GetChildren() do
            if j:IsA("GuiButton") and not u693[j.Name] then
                if j.Visible then
                    v1 = {name = j.Name}
                    textshell = j:FindFirstChild("textshell")
                    Text = if not textshell then
                        j.Name
                    else
                        if not textshell:IsA("TextLabel") then
                            j.Name
                        else
                            if textshell.Text == "" then j.Name else textshell.Text
                    v1.label = Text
                    img = j:FindFirstChild("img")
                    v1.icon = if not img then
                        j:IsA("ImageButton") and j.Image or ""
                    else
                        if not img:IsA("ImageLabel") then
                            j:IsA("ImageButton") and j.Image or ""
                        else
                            if img.Image == "" then
                                j:IsA("ImageButton") and j.Image or ""
                            else
                                img.Image
                    v1.tile = j
                    v1.visible = j.Visible
                    v1.order = j.LayoutOrder
                    v1.index = i
                    u693[j.Name] = v1

                    table.insert(v2, v1)
                else
                    for k, n in u683.detached do
                        if n.tile == j.Name then
                            v1 = n

                            if v1 then
                                v1 = {name = j.Name}
                                textshell = j:FindFirstChild("textshell")
                                Text = if not textshell then
                                    j.Name
                                else
                                    if not textshell:IsA("TextLabel") then
                                        j.Name
                                    else
                                        if textshell.Text == "" then j.Name else textshell.Text
                                v1.label = Text
                                img = j:FindFirstChild("img")
                                v1.icon = if not img then
                                    j:IsA("ImageButton") and j.Image or ""
                                else
                                    if not img:IsA("ImageLabel") then
                                        j:IsA("ImageButton") and j.Image or ""
                                    else
                                        if img.Image == "" then
                                            j:IsA("ImageButton") and j.Image or ""
                                        else
                                            img.Image
                                v1.tile = j
                                v1.visible = j.Visible
                                v1.order = j.LayoutOrder
                                v1.index = i
                                u693[j.Name] = v1

                                table.insert(v2, v1)
                            end

                            break
                        end
                    end

                    v1 = nil

                    if v1 then
                        v1 = {name = j.Name}
                        textshell = j:FindFirstChild("textshell")
                        Text = if not textshell then
                            j.Name
                        else
                            if not textshell:IsA("TextLabel") then
                                j.Name
                            else
                                if textshell.Text == "" then j.Name else textshell.Text
                        v1.label = Text
                        img = j:FindFirstChild("img")
                        v1.icon = if not img then
                            j:IsA("ImageButton") and j.Image or ""
                        else
                            if not img:IsA("ImageLabel") then
                                j:IsA("ImageButton") and j.Image or ""
                            else
                                if img.Image == "" then
                                    j:IsA("ImageButton") and j.Image or ""
                                else
                                    img.Image
                        v1.tile = j
                        v1.visible = j.Visible
                        v1.order = j.LayoutOrder
                        v1.index = i
                        u693[j.Name] = v1

                        table.insert(v2, v1)
                    end
                end
            end
        end

        table.sort(
            v2,
            function(a1, a2) -- Line: 1254
                if a1.order ~= a2.order then
                    return a1.order < a2.order
                end

                return a1.index < a2.index
            end
        )

        u692 = v2
    end

    local function takeSnapshot()
        -- Line: 1263
        -- upvalues: u690 (ref), u29 (upval), PlayerGui (val), actionOfName (val), u689 (ref), u691 (ref), u744 (ref)
        -- upvalues: placeSnapshotShade (val)
        local Detached, FrameBox, ShellDivider, UIListLayout, Visible, v1, v2
        u690 = nil
        local v3 = nil
        local v4 = nil

        for i, j in u29, v3, v4 do
            v1 = PlayerGui:FindFirstChild(j)

            if v1 and v1:IsA("ScreenGui") then
                v2 = v1:Clone()
                v2.Name = j .. "_LayoutSnapshot"
                v2.DisplayOrder = 999
                v2.Enabled = true

                for k, n in v2:GetTags() do
                    v2:RemoveTag(n)
                end

                for m, i5 in v2:GetDescendants() do
                    if i5:IsA("LuaSourceContainer")
                        or i5:IsA("ImageButton") and actionOfName(i5.Name) then
                        i5:Destroy()
                    end
                end

                Detached = v2:FindFirstChild("Detached")

                if Detached then
                    Detached:Destroy()
                end

                v2.Parent = PlayerGui
                table.insert(u689, v2)

                u691[v1] = v1.Enabled
                v1.Enabled = false

                if j == "SSG" then
                    u690 = v2
                    FrameBox = v2:FindFirstChild("FrameBox")
                    ShellDivider = FrameBox and FrameBox:FindFirstChild("ShellDivider")
                    Visible = false

                    if ShellDivider ~= nil then
                        Visible = ShellDivider.Visible
                    end

                    u744 = Visible
                    UIListLayout = FrameBox and FrameBox:FindFirstChildOfClass("UIListLayout")

                    if UIListLayout then
                        (UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize")):Connect(placeSnapshotShade)
                    end
                end
            end
        end
    end

    local function clearSnapshot() -- Line: 1302; upvalues: u689 (ref), u690 (ref), u691 (ref)
        for i, j in u689 do
            if j then
                j:Destroy()
            end
        end

        u689 = {}
        u690 = nil

        for k, n in u691 do
            if k.Parent then
                k.Enabled = n
            end
        end

        u691 = {}
    end

    local function inVehicle() -- Line: 1318; upvalues: LocalPlayer (val)
        local Vehicles = workspace:FindFirstChild("Vehicles")
        local v1 = Vehicles
            and Vehicles:FindFirstChild(LocalPlayer:GetAttribute("CrewChassis") or "Chassis" .. LocalPlayer.Name)
        local v2 = false

        if v1 ~= nil then
            v2 = v1:GetAttribute("Dead") ~= true
        end

        return v2
    end

    local function setEditing(a1)
        -- Line: 1324
        -- upvalues: u284 (val), u293 (val), u301 (val), u628 (val), u317 (val), u285 (val), ScreenGui (val), u435 (val)
        -- upvalues: u680 (ref), u684 (ref)
        u284.Visible = a1
        u293.Visible = a1
        u301.Visible = a1
        u628.Visible = not a1

        if not a1 then
            u317.Visible = false
            u285("secondary")

            local AbsoluteSize = ScreenGui.AbsoluteSize
            local X_2 = u317.Visible and u317.AbsoluteSize.X or 0
            u435.Position = UDim2.new(0, math.floor(X_2 + (AbsoluteSize.X - X_2) / 2 + 0.5), 0, u680 + 8)
            u435.Visible = false

            for i, j in u684 do
                j:Destroy()
            end

            u684 = {}
        end
    end

    local function loadWorking() -- Line: 1336; upvalues: u683 (ref), MobileLayout (upval)
        u683 = MobileLayout.getEditableLayoutSync()
        local v1 = u683
        local detached = u683.detached or {}
        v1.detached = detached
    end

    u284.MouseButton1Click:Connect(function()
        -- Line: 1341
        -- upvalues: u317 (val), u285 (val), ScreenGui (val), u435 (val), u680 (ref)
        local v1 = not u317.Visible
        u317.Visible = v1

        u285(if not v1 then "secondary" else "primary")

        local AbsoluteSize = ScreenGui.AbsoluteSize
        local X_2 = u317.Visible and u317.AbsoluteSize.X or 0
        u435.Position = UDim2.new(0, math.floor(X_2 + (AbsoluteSize.X - X_2) / 2 + 0.5), 0, u680 + 8)
    end)

    u293.MouseButton1Click:Connect(function()
        -- Line: 1345
        -- upvalues: u696 (ref), u683 (ref), MobileLayout (upval), u685 (ref), refresh (val), u698 (ref), u585 (val)
        -- upvalues: u63 (upval)
        u696 = true
        u683 = MobileLayout.defaultLayout()
        u685 = nil

        refresh()

        u698 = u698 + 1
        local u9 = u698
        u585.Text = "Layout reset"
        u585.TextColor3 = u63
        u585.Visible = true

        task.delay(
            2.4,
            function() -- Line: 359; upvalues: u698 (upval), u9 (val), u585 (upval)
                if u698 == u9 then
                    u585.Visible = false
                end
            end
        )
    end)

    u301.MouseButton1Click:Connect(function()
        -- Line: 1353
        -- upvalues: MobileLayout (upval), u683 (ref), u698 (ref), u585 (val), u73 (upval), u63 (upval), u695 (ref)
        -- upvalues: applyToReals (val)
        local v1, v2 = MobileLayout.save(u683)

        if not v1 then
            local v3 = "Save failed: " .. tostring(v2)
            u698 = u698 + 1
            local u12 = u698
            u585.Text = v3
            u585.TextColor3 = u73 or u63
            u585.Visible = true

            task.delay(
                2.4,
                function() -- Line: 359; upvalues: u698 (upval), u12 (val), u585 (upval)
                    if u698 == u12 then
                        u585.Visible = false
                    end
                end
            )

            return
        end

        u695 = true
        local success, err = pcall(applyToReals)

        if not success then
            u698 = u698 + 1
            local u33 = u698
            u585.Text = "Saved. Applies on next spawn"
            u585.TextColor3 = u63
            u585.Visible = true

            task.delay(
                2.4,
                function() -- Line: 359; upvalues: u698 (upval), u33 (val), u585 (upval)
                    if u698 == u33 then
                        u585.Visible = false
                    end
                end
            )

            return
        end

        if 0 < (err or 0) then
            u698 = u698 + 1
            local u48 = u698
            u585.Text = "Saved. Some buttons appear next spawn"
            u585.TextColor3 = u63
            u585.Visible = true

            task.delay(
                2.4,
                function() -- Line: 359; upvalues: u698 (upval), u48 (val), u585 (upval)
                    if u698 == u48 then
                        u585.Visible = false
                    end
                end
            )

            return
        end

        u698 = u698 + 1
        local u61 = u698
        u585.Text = "Saved"
        u585.TextColor3 = u63
        u585.Visible = true

        task.delay(
            2.4,
            function() -- Line: 359; upvalues: u698 (upval), u61 (val), u585 (upval)
                if u698 == u61 then
                    u585.Visible = false
                end
            end
        )
    end)

    local function v18() -- Line: 1370; upvalues: a1 (val)
        a1.Enabled = false
    end

    u309.MouseButton1Click:Connect(v18)
    u678.MouseButton1Click:Connect(v18)

    v2.MouseButton1Click:Connect(function() -- Line: 1376; upvalues: u685 (ref), u684 (ref), updateInspector (val)
        local Selection
        u685 = nil
        local v1 = nil
        local v2 = nil

        for i, j in u684, v1, v2 do
            Selection = j:FindFirstChild("Selection")

            if Selection then
                Selection.Visible = i == u685
            end
        end

        updateInspector()
    end)

    u566.MouseButton1Click:Connect(function()
        -- Line: 1380
        -- upvalues: u685 (ref), attachTile (val), u683 (ref), u698 (ref), u585 (val), u73 (upval), u63 (upval)
        -- upvalues: u684 (ref), u696 (ref), updateInspector (val), u747 (ref)
        local v1 = u685

        if not v1 then
            return
        end

        if v1.tile then
            attachTile(v1.tile)
            return
        end

        local v2 = 0

        for i, j in u683.buttons do
            if j.action == v1.action then
                v2 = v2 + 1
            end
        end

        if v2 <= 1 then
            u698 = u698 + 1
            local u22 = u698
            u585.Text = "Keep at least one of that button"
            u585.TextColor3 = u73 or u63
            u585.Visible = true

            task.delay(
                2.4,
                function() -- Line: 359; upvalues: u698 (upval), u22 (val), u585 (upval)
                    if u698 == u22 then
                        u585.Visible = false
                    end
                end
            )

            return
        end

        v2 = table.find(u683.buttons, v1)

        if v2 then
            table.remove(u683.buttons, v2)
        end

        v2 = u684[v1]

        if v2 then
            v2:Destroy()
        end

        u684[v1] = nil
        u696 = true
        u685 = nil
        local v3 = nil
        local v4 = nil

        for k, n in u684, v3, v4 do
            v2 = n:FindFirstChild("Selection")

            if v2 then
                v2.Visible = k == u685
            end
        end

        updateInspector()
        u747()

        u698 = u698 + 1
        local u75 = u698
        u585.Text = "Button removed"
        u585.TextColor3 = u63
        u585.Visible = true

        task.delay(
            2.4,
            function() -- Line: 359; upvalues: u698 (upval), u75 (val), u585 (upval)
                if u698 == u75 then
                    u585.Visible = false
                end
            end
        )
    end)

    local function open()
        -- Line: 1408
        -- upvalues: u697 (ref), u695 (ref), u696 (ref), u685 (ref), relayout (val), LocalPlayer (val), u284 (val)
        -- upvalues: u293 (val), u301 (val), u628 (val), u317 (val), u285 (val), ScreenGui (val), u435 (val), u680 (ref)
        -- upvalues: u684 (ref), buildCatalog (val), takeSnapshot (val), captureAndHideReals (val), u683 (ref)
        -- upvalues: MobileLayout (upval), buildDrawer (val), refresh (val), a1 (val)
        u697 = true
        u695 = false
        u696 = false
        u685 = nil

        relayout()

        local Vehicles = workspace:FindFirstChild("Vehicles")
        local v1 = Vehicles
            and Vehicles:FindFirstChild(LocalPlayer:GetAttribute("CrewChassis") or "Chassis" .. LocalPlayer.Name)
        local v2 = false

        if v1 ~= nil then
            v2 = v1:GetAttribute("Dead") ~= true
        end

        if not v2 then
            u284.Visible = false
            u293.Visible = false
            u301.Visible = false
            u628.Visible = true
            u317.Visible = false

            u285("secondary")

            local AbsoluteSize = ScreenGui.AbsoluteSize
            local X_2 = u317.Visible and u317.AbsoluteSize.X or 0
            u435.Position = UDim2.new(0, math.floor(X_2 + (AbsoluteSize.X - X_2) / 2 + 0.5), 0, u680 + 8)
            u435.Visible = false

            for i, j in u684 do
                j:Destroy()
            end

            u684 = {}

            return
        end

        u284.Visible = true
        u293.Visible = true
        u301.Visible = true
        u628.Visible = false

        if shared.setBarDetachSuspended then
            pcall(shared.setBarDetachSuspended, true)
        end

        buildCatalog()
        takeSnapshot()
        captureAndHideReals()

        u683 = MobileLayout.getEditableLayoutSync()
        v2 = u683
        local detached = u683.detached or {}
        v2.detached = detached

        buildDrawer()
        refresh()

        task.spawn(function()
            -- Line: 1428
            -- upvalues: MobileLayout (upval), a1 (upval), u697 (upval), u695 (upval), u696 (upval), u683 (upval)
            -- upvalues: refresh (upval)
            MobileLayout.ensureLoaded()

            if a1.Enabled and u697 and not u695 and not u696 then
                u683 = MobileLayout.getEditableLayoutSync()
                local v1 = u683
                local detached = u683.detached or {}
                v1.detached = detached

                refresh()
            end
        end)
    end

    local function close()
        -- Line: 1437
        -- upvalues: u697 (ref), clearSnapshot (val), restoreReals (val), u684 (ref), u686 (ref), u687 (ref), u685 (ref)
        -- upvalues: u317 (val), u285 (val), ScreenGui (val), u435 (val), u680 (ref), u628 (val), u585 (val)
        u697 = false
        clearSnapshot()
        restoreReals()

        for i, j in u684 do
            j:Destroy()
        end

        u684 = {}
        u686 = nil
        u687 = false
        u685 = nil
        u317.Visible = false

        u285("secondary")

        local AbsoluteSize = ScreenGui.AbsoluteSize
        local X_2 = u317.Visible and u317.AbsoluteSize.X or 0
        u435.Position = UDim2.new(0, math.floor(X_2 + (AbsoluteSize.X - X_2) / 2 + 0.5), 0, u680 + 8)
        u435.Visible = false
        u628.Visible = false
        u585.Visible = false

        if shared.setBarDetachSuspended then
            task.spawn(shared.setBarDetachSuspended, false)
        end
    end

    ;(a1:GetPropertyChangedSignal("Enabled")):Connect(function()
        -- Line: 1454
        -- upvalues: ScreenGui (val), a1 (val), open (val), close (val)
        ScreenGui.Enabled = a1.Enabled

        if a1.Enabled then
            open()
            return
        end

        close()
    end)

    if a1.Enabled then
        open()
    end
end

return v1