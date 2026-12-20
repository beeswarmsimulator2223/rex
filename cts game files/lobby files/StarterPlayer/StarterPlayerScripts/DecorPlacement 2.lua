-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts["DecorPlacement 2"]
-- Decompile time: 54.94 ms

local v1
local CollectionService = game:GetService("CollectionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local u20 = {}
local u24 = UDim2.fromScale(0.67, 1.5)
local u28 = UDim2.fromScale(0.3, 0.5)
local u33 = Color3.fromRGB(40, 40, 40)
local u38 = Color3.fromRGB(50, 50, 50)
local u43 = Color3.fromRGB(143, 154, 193)
local u48 = Color3.fromRGB(41, 81, 40)
local u53 = Color3.fromRGB(130, 255, 116)
local u58 = Color3.fromRGB(45, 45, 45)
local u63 = Color3.fromRGB(150, 150, 150)
local u68 = Color3.new(1, 1, 1)
local u73 = Color3.fromRGB(10, 10, 10)
local u81 = ColorSequence.new(Color3.fromRGB(98, 130, 170), u68)
local u96 = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 0.36),
    NumberSequenceKeypoint.new(0.36, 0.71),
    (NumberSequenceKeypoint.new(1, 1)),
})
local u100 = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold)
local u101 = {}
local u102 = nil
local u103 = nil
local u104 = nil
local u105 = nil
local u106 = nil
local u107 = nil
local u108 = nil
local u109 = nil
local u110 = nil
local u111 = {}
local u112 = true
local u113 = nil
local u114 = false
local u115 = {}
local u116 = {}
local u117 = {}
local u118 = 0
local u119 = 0
local u120 = false
local u121 = nil

local function same(a1, a2) -- Line: 68
    return (math.abs(a1 - a2)) < 0.0001
end

local function scaleOf(a1) -- Line: 72
    local UIScale
    local v1 = 1
    local Parent = a1

    while Parent do
        UIScale = Parent:FindFirstChildOfClass("UIScale")

        if UIScale then
            v1 = v1 * UIScale.Scale
        end

        if Parent:IsA("LayerCollector") then
            break
        end

        Parent = Parent.Parent
    end

    return (math.max(v1, 0.01))
end

local function placing() -- Line: 88; upvalues: u102 (ref)
    local v1 = false

    if u102 ~= nil then
        v1 = u102.Value ~= ""
    end

    return v1
end

function u20.touching() -- Line: 92; upvalues: UserInputService (val)
    if shared.isMobile == true then
        return true
    end

    return (UserInputService:GetLastInputType()) == Enum.UserInputType.Touch
end

local function cast(a1, a2) -- Line: 99; upvalues: u108 (ref)
    local CurrentCamera = workspace.CurrentCamera

    if u108 and CurrentCamera then
        local v1 = CurrentCamera:ScreenPointToRay(a1, a2)
        local v2, v3, v4 = workspace:FindPartOnRayWithWhitelist(Ray.new(v1.Origin, v1.Direction * 500), u108)

        if not v2 then
            return nil
        end

        return v2, v3, v4
    end

    return nil
end

local function pinned() -- Line: 112; upvalues: u107 (ref)
    if not u107 then
        return nil
    end

    local part = u107.part

    if part.Parent and part:IsDescendantOf(workspace) then
        local CFrame = part.CFrame
        return part, (CFrame:PointToWorldSpace(u107.offset)), CFrame:VectorToWorldSpace(u107.normal)
    end

    u107 = nil

    return nil
end

function u20.aim(a1, a2, a3) -- Line: 125; upvalues: u108 (ref), u20 (val), pinned (val), u107 (ref), cast (val)
    u108 = a1

    if u20.touching() then
        return pinned()
    end

    u107 = nil

    return cast(a2, a3)
end

function u20.clickable() -- Line: 134; upvalues: u20 (val), u114 (ref)
    if u20.touching() then
        return false
    end

    return not u114
end

local function guiProps(a1) -- Line: 141
    if a1:IsA("UIStroke") then
        return {"Transparency"}
    end

    if not a1:IsA("GuiObject") then
        return nil
    end

    local v1 = {"BackgroundTransparency"}

    if not a1:IsA("ImageLabel") and not a1:IsA("ImageButton") then
        if a1:IsA("TextLabel") or a1:IsA("TextButton") or a1:IsA("TextBox") then
            table.insert(v1, "TextTransparency")
            table.insert(v1, "TextStrokeTransparency")
        end

        return v1
    end

    table.insert(v1, "ImageTransparency")

    return v1
end

local function faded(a1) -- Line: 158; upvalues: u118 (ref)
    if a1 >= 1 then
        return a1
    end

    return 1 - (1 - a1) * (1 - u118)
end

local function write(a1, a2) -- Line: 165; upvalues: u118 (ref)
    local orig, v1
    local v2 = nil
    local v3 = nil

    for i, j in a2.props, v2, v3 do
        orig = j.orig
        v1 = if not (orig >= 1) then 1 - (1 - orig) * (1 - u118) else orig
        j.written = v1

        if not ((math.abs(v4[i] - v1)) < 0.0001) then
            v4[i] = v1
        end
    end
end

local function track(a1) -- Line: 175; upvalues: u116 (val), guiProps (val), u118 (ref), write (val)
    if u116[a1] then
        return
    end

    local v1 = nil

    if a1:IsA("BasePart") or a1:IsA("Decal") then
        v1 = {"LocalTransparencyModifier"}
    elseif a1:FindFirstAncestorWhichIsA("LayerCollector") then
        v1 = guiProps(a1)
    end

    if not v1 then
        return
    end

    local v2 = {props = {}, conns = {}}

    for i, j in v1 do
        local u44 = {}
        u44.orig = a1[j]
        v2.props[j] = u44

        if j ~= "LocalTransparencyModifier" then
            table.insert(
                v2.conns,
                ((a1:GetPropertyChangedSignal(j)):Connect(function()
                    -- Line: 193
                    -- upvalues: a1 (val), j (val), u44 (val), u118 (upval)
                    local v1 = a1[j]

                    if u44.written ~= nil and not ((math.abs(v1 - u44.written)) < 0.0001) then
                        u44.orig = v1
                        u44.written = if not (v1 >= 1) then 1 - (1 - v1) * (1 - u118) else v1

                        if not ((math.abs(v1 - u44.written)) < 0.0001) then
                            a1[j] = u44.written
                        end
                    end
                end))
            )
        end
    end

    u116[a1] = v2
    write(a1, v2)
end

local function isPlaced(a1) -- Line: 209
    local VehiclesGarage = workspace:FindFirstChild("VehiclesGarage")
    local v1 = false

    if VehiclesGarage ~= nil then
        v1 = a1:IsA("Model") and a1:IsDescendantOf(VehiclesGarage)
    end

    return v1
end

local function adopt(a1) -- Line: 214; upvalues: u120 (ref), track (val), u117 (val)
    if u120 then
        local VehiclesGarage = workspace:FindFirstChild("VehiclesGarage")
        local v1 = false

        if VehiclesGarage ~= nil then
            v1 = a1:IsA("Model") and a1:IsDescendantOf(VehiclesGarage)
        end

        if v1 then
            for i, j in a1:GetDescendants() do
                track(j)
            end

            table.insert(
                u117,
                (a1.DescendantAdded:Connect(function(a1) -- Line: 221; upvalues: u120 (upval), track (upval)
                    if u120 then
                        track(a1)
                    end
                end))
            )
        end
    end
end

local function release() -- Line: 228; upvalues: u116 (val)
    local v1, v2
    local v3 = nil
    local v4 = nil

    for i, j in u116, v3, v4 do
        v1 = nil
        v2 = nil

        for k, n in j.conns, v1, v2 do
            n:Disconnect()
        end

        if i.Parent then
            v1 = nil
            v2 = nil

            for m, i5 in j.props, v1, v2 do
                if (math.abs(i[m] - i5.written)) < 0.0001 then
                    i[m] = i5.orig
                end
            end
        end
    end

    table.clear(u116)
end

local function refade(a1)
    -- Line: 244
    -- upvalues: u118 (ref), u119 (ref), u116 (val), write (val), u120 (ref), release (val)
    if u118 == u119 then
        return
    end

    local v1 = 5 * a1
    u118 = if not (u118 < u119) then
        math.max(u119, u118 - v1)
    else
        math.min(u119, u118 + v1)

    for i, j in u116 do
        if i.Parent then
            write(i, j)
        end
    end

    if u118 == 0 and not u120 then
        release()
    end
end

local function fadeIn()
    -- Line: 264
    -- upvalues: u120 (ref), u119 (ref), u112 (ref), CollectionService (val), adopt (val), u117 (val)
    if u120 then
        return
    end

    u120 = true
    u119 = if not u112 then 0 else 0.6

    for i, j in CollectionService:GetTagged("decor") do
        adopt(j)
    end

    table.insert(u117, ((CollectionService:GetInstanceAddedSignal("decor")):Connect(adopt)))
end

local function fadeOut() -- Line: 276; upvalues: u120 (ref), u119 (ref), u117 (val)
    if not u120 then
        return
    end

    u120 = false
    u119 = 0

    for i, j in u117 do
        j:Disconnect()
    end

    table.clear(u117)
end

local function ghostly(a1, a2) -- Line: 288; upvalues: u111 (val), guiProps (val)
    local v1, v2, v3, v4
    local v5 = a2

    for i, j in a1:GetDescendants() do
        if j:IsA("BasePart") or j:IsA("Decal") then
            j.LocalTransparencyModifier = if not v5 then 0 else 0.5
        elseif j:FindFirstAncestorWhichIsA("LayerCollector") then
            v3 = u111[j]

            if not v3 then
                v3 = {}

                for k, n in guiProps(j) or {} do
                    v3[n] = j[n]
                end

                u111[j] = v3
            end

            v4 = nil
            v1 = nil

            for m, i5 in v3, v4, v1 do
                v2 = v5 and i5 < 1 and 1 - (1 - i5) * 0.5 or i5
                j[m] = v2
            end
        end
    end
end

local function themeColor() -- Line: 308; upvalues: ReplicatedStorage (val), u43 (val)
    local THEME = ReplicatedStorage:FindFirstChild("THEME")
    return THEME and THEME:IsA("Color3Value") and THEME.Value or u43
end

local function inkFor(a1) -- Line: 313; upvalues: u73 (val), u68 (val)
    local function lin(a1) -- Line: 314
        return a1 <= 0.04045 and a1 / 12.92 or ((a1 + 0.055) / 1.055) ^ 2.4
    end

    local R = a1.R
    local v1 = R <= 0.04045 and R / 12.92 or ((R + 0.055) / 1.055) ^ 2.4
    local v2 = 0.2126 * v1
    local G = a1.G
    local v3 = G <= 0.04045 and G / 12.92 or ((G + 0.055) / 1.055) ^ 2.4
    local v4 = v2 + 0.7152 * v3
    local B = a1.B
    v1 = B <= 0.04045 and B / 12.92 or ((B + 0.055) / 1.055) ^ 2.4
    v4 = 0.18 < v4 + 0.0722 * v1 and u73 or u68

    return v4
end

local function paintToggle()
    -- Line: 321
    -- upvalues: u106 (ref), ReplicatedStorage (val), u43 (val), u112 (ref), u38 (val), inkFor (val), u68 (val)
    if not u106 then
        return
    end

    local THEME = ReplicatedStorage:FindFirstChild("THEME")
    local Value = THEME and THEME:IsA("Color3Value") and THEME.Value or u43
    local v1 = u112

    u106.button:SetAttribute("on", v1)

    local v2 = u112 and Value or u38
    u106.button.BackgroundColor3 = v2
    v2 = if not u112 then 0 else 1
    u106.edge.Transparency = v2
    u106.txt.TextColor3 = u112 and inkFor(Value) or u68
end

function u20.seeThrough() -- Line: 332; upvalues: u112 (ref)
    return u112
end

function u20.setSeeThrough(a1)
    -- Line: 336
    -- upvalues: u112 (ref), paintToggle (val), u120 (ref), u119 (ref), u110 (ref), ghostly (val)
    u112 = a1 == true
    paintToggle()

    if u120 then
        u119 = if not u112 then 0 else 0.6
    end

    if u110 and u110 == _G.tempModelClone and _G.doesntown ~= true then
        ghostly(u110, u112)
    end
end

local function turn(a1) -- Line: 347; upvalues: u101 (val)
    if u101.rotate then
        u101.rotate(a1)
    end
end

local function corner(a1) -- Line: 353
    local UICorner = Instance.new("UICorner")
    UICorner.CornerRadius = UDim.new(1, 0)
    UICorner.Parent = a1

    return UICorner
end

local function stroke(a1, a2, a3) -- Line: 360
    local UIStroke = Instance.new("UIStroke")
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke.Color = a2
    UIStroke.Thickness = 2
    UIStroke.Transparency = a3
    UIStroke.Parent = a1

    return UIStroke
end

local function cap(a1) -- Line: 370
    local UITextSizeConstraint = Instance.new("UITextSizeConstraint")
    UITextSizeConstraint.MinTextSize = 1
    UITextSizeConstraint.MaxTextSize = 14
    UITextSizeConstraint.Parent = a1

    return UITextSizeConstraint
end

local function key(a1, a2, a3) -- Line: 378; upvalues: u38 (val), u68 (val), u100 (val), u43 (val)
    local TextButton = Instance.new("TextButton")
    TextButton.Name = a1
    TextButton.LayoutOrder = a3
    TextButton.Size = UDim2.fromScale(1, 1)
    TextButton.BackgroundColor3 = u38
    TextButton.BackgroundTransparency = 0
    TextButton.BorderSizePixel = 0
    TextButton.Text = a2
    TextButton.TextColor3 = u68
    TextButton.FontFace = u100
    TextButton.TextScaled = true
    TextButton.TextStrokeTransparency = 1
    TextButton.ZIndex = 32
    TextButton.Selectable = false

    TextButton:AddTag("clicksound")

    local UIAspectRatioConstraint = Instance.new("UIAspectRatioConstraint")
    UIAspectRatioConstraint.AspectRatio = 1
    UIAspectRatioConstraint.Parent = TextButton
    local UICorner = Instance.new("UICorner")
    UICorner.CornerRadius = UDim.new(1, 0)
    UICorner.Parent = TextButton
    local UIStroke = Instance.new("UIStroke")
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke.Color = u43
    UIStroke.Thickness = 2
    UIStroke.Transparency = 0
    UIStroke.Parent = TextButton
    local UITextSizeConstraint = Instance.new("UITextSizeConstraint")
    UITextSizeConstraint.MinTextSize = 1
    UITextSizeConstraint.MaxTextSize = 14
    UITextSizeConstraint.Parent = TextButton

    return TextButton, UITextSizeConstraint
end

local function build(a1)
    -- Line: 402
    -- upvalues: u33 (val), u68 (val), u81 (val), u96 (val), key (val), u58 (val), u53 (val), u63 (val), u100 (val)
    -- upvalues: u24 (val), u28 (val), u38 (val), u43 (val)
    local Frame = Instance.new("Frame")
    Frame.Name = "placing"
    Frame.AnchorPoint = Vector2.zero
    Frame.Position = UDim2.new()
    Frame.Size = UDim2.fromScale(1, 1)
    Frame.BackgroundColor3 = u33
    Frame.BackgroundTransparency = 0
    Frame.BorderSizePixel = 0
    Frame.Active = true
    Frame.ZIndex = 31
    Frame.Visible = false
    local UICorner = Instance.new("UICorner")
    UICorner.CornerRadius = UDim.new(1, 0)
    UICorner.Parent = Frame
    local ImageLabel = Instance.new("ImageLabel")
    ImageLabel.Name = "ImageLabel"
    ImageLabel.Size = UDim2.fromScale(1, 1)
    ImageLabel.BackgroundColor3 = u68
    ImageLabel.BackgroundTransparency = 0.7
    ImageLabel.BorderSizePixel = 0
    ImageLabel.Image = "rbxassetid://78091330615237"
    ImageLabel.ImageTransparency = 0.68
    ImageLabel.ScaleType = Enum.ScaleType.Tile
    ImageLabel.TileSize = UDim2.fromOffset(200, 200)
    ImageLabel.ZIndex = 31
    local UIGradient = Instance.new("UIGradient")
    UIGradient.Color = u81
    UIGradient.Transparency = u96
    UIGradient.Rotation = -90
    UIGradient.Parent = ImageLabel
    local UICorner_2 = Instance.new("UICorner")
    UICorner_2.CornerRadius = UDim.new(1, 0)
    UICorner_2.Parent = ImageLabel
    ImageLabel.Parent = Frame
    local v1 = Instance.new("Frame")
    v1.Name = "keys"
    v1.Size = UDim2.fromScale(1, 1)
    v1.BackgroundTransparency = 1
    v1.BorderSizePixel = 0
    v1.ZIndex = 31
    v1.Parent = Frame
    local UIPadding = Instance.new("UIPadding")
    UIPadding.Parent = v1
    local UIListLayout = Instance.new("UIListLayout")
    UIListLayout.FillDirection = Enum.FillDirection.Horizontal
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
    UIListLayout.Parent = v1
    local v2, v3 = key("left", "◀", 1)
    v2.Parent = v1
    local v4, v5 = key("right", "▶", 2)
    v4.Parent = v1
    local TextButton = Instance.new("TextButton")
    TextButton.Name = "place"
    TextButton.LayoutOrder = 3
    TextButton.Size = UDim2.fromScale(0, 1)
    TextButton.BackgroundColor3 = u58
    TextButton.BackgroundTransparency = 0.2
    TextButton.BorderSizePixel = 0
    TextButton.Text = ""
    TextButton.ZIndex = 32
    TextButton.Selectable = false

    TextButton:SetAttribute("ready", false)
    TextButton:AddTag("clicksound")

    local UIFlexItem = Instance.new("UIFlexItem")
    UIFlexItem.FlexMode = Enum.UIFlexMode.Fill
    UIFlexItem.Parent = TextButton
    local UICorner_3 = Instance.new("UICorner")
    UICorner_3.CornerRadius = UDim.new(1, 0)
    UICorner_3.Parent = TextButton
    local v6 = Instance.new("UIStroke")
    v6.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    v6.Color = u53
    v6.Thickness = 2
    v6.Transparency = 1
    v6.Parent = TextButton
    local TextLabel = Instance.new("TextLabel")
    TextLabel.Name = "txt"
    TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    TextLabel.Position = UDim2.fromScale(0.5, 0.5)
    TextLabel.Size = UDim2.fromScale(0.9, 0.75)
    TextLabel.BackgroundTransparency = 1
    TextLabel.Text = "Place"
    TextLabel.TextColor3 = u63
    TextLabel.FontFace = u100
    TextLabel.TextScaled = true
    TextLabel.TextStrokeTransparency = 0.8
    TextLabel.ZIndex = 33
    local UITextSizeConstraint = Instance.new("UITextSizeConstraint")
    UITextSizeConstraint.MinTextSize = 1
    UITextSizeConstraint.MaxTextSize = 14
    UITextSizeConstraint.Parent = TextLabel
    TextLabel.Parent = TextButton
    TextButton.Parent = v1
    Frame.Parent = a1
    v1 = a1:FindFirstChild("stop")
    local ZIndex = v1 and v1:IsA("GuiObject") and v1.ZIndex or 1
    v1 = Instance.new("TextButton")
    v1.Name = "transparency"
    v1.AnchorPoint = Vector2.new(0, 0.5)
    v1.Position = u24
    v1.Size = u28
    v1.BackgroundColor3 = u38
    v1.BackgroundTransparency = 0.2
    v1.BorderSizePixel = 0
    v1.Text = ""
    v1.ZIndex = ZIndex
    v1.Visible = false

    v1:AddTag("clicksound")

    local UICorner_4 = Instance.new("UICorner")
    UICorner_4.CornerRadius = UDim.new(1, 0)
    UICorner_4.Parent = v1
    local v7 = Instance.new("UIStroke")
    v7.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    v7.Color = u43
    v7.Thickness = 2
    v7.Transparency = 0
    v7.Parent = v1
    local TextLabel_2 = Instance.new("TextLabel")
    TextLabel_2.Name = "txt"
    TextLabel_2.AnchorPoint = Vector2.new(0.5, 0.5)
    TextLabel_2.Position = UDim2.fromScale(0.5, 0.5)
    TextLabel_2.Size = UDim2.fromScale(0.9, 0.75)
    TextLabel_2.BackgroundTransparency = 1
    TextLabel_2.Text = "Transparency"
    TextLabel_2.TextColor3 = u68
    TextLabel_2.FontFace = u100
    TextLabel_2.TextScaled = true
    TextLabel_2.TextStrokeTransparency = 0.8
    TextLabel_2.ZIndex = ZIndex
    TextLabel_2.Parent = v1
    v1.Parent = a1

    return {
        row = Frame,
        pad = UIPadding,
        list = UIListLayout,
        left = v2,
        right = v4,
        place = TextButton,
        edge = v6,
        txt = TextLabel,
        caps = {v3, v5},
        txtCap = UITextSizeConstraint,
    }, {button = v1, edge = v7, txt = TextLabel_2}
end

local function layout() -- Line: 538; upvalues: u105 (ref), scaleOf (val)
    if u105 and u105.row.Parent then
        local v1 = scaleOf(u105.row)
        local v2 = u105.row.AbsoluteSize.Y / v1

        if v2 <= 0 then
            return
        end

        v1 = math.floor(v2 * 0.12 + 0.5)

        for i, j in {"PaddingLeft", "PaddingRight", "PaddingTop", "PaddingBottom"} do
            u105.pad[j] = (UDim.new(0, v1))
        end

        u105.list.Padding = UDim.new(0, (math.floor((v2 - v1 * 2) * 0.2 + 0.5)))
    end
end

local function fitText() -- Line: 554; upvalues: u105 (ref)
    local v1

    if not u105 then
        return
    end

    for i, j in {u105.left, u105.right} do
        v1 = u105.caps[i]
        v1.MaxTextSize = math.max(8, (math.floor(j.AbsoluteSize.Y * 0.7 + 0.5)))
    end

    u105.txtCap.MaxTextSize = math.max(8, (math.floor(u105.place.AbsoluteSize.Y * 0.5 + 0.5)))
end

local function setReady(a1) -- Line: 564; upvalues: u105 (ref), u48 (val), u58 (val), u68 (val), u63 (val)
    if u105 and u105.place:GetAttribute("ready") ~= a1 then
        u105.place:SetAttribute("ready", a1)

        local v1 = a1 and u48 or u58
        u105.place.BackgroundColor3 = v1
        v1 = if not a1 then 1 else 0.3
        u105.edge.Transparency = v1
        v1 = a1 and u68 or u63
        u105.txt.TextColor3 = v1
    end
end

function u20.turn(a1) -- Line: 574; upvalues: u101 (val)
    local v1 = a1 * (if not shared.rotSmooth then 0.5235987755982988 else 0.10471975511965977)

    if u101.rotate then
        u101.rotate(v1)
    end
end

function u20.tap(a1, a2) -- Line: 578; upvalues: u102 (ref), u108 (ref), u107 (ref)
    local v1, v2
    local v3 = false

    if u102 ~= nil then
        v3 = u102.Value ~= ""
    end

    if not v3 then
        return false
    end

    local CurrentCamera = workspace.CurrentCamera

    if not u108 then
        v3 = nil
        v1 = nil
        v2 = nil
    elseif CurrentCamera then
        local v4 = CurrentCamera:ScreenPointToRay(a1, a2)
        local v5, v6, v7 = workspace:FindPartOnRayWithWhitelist(Ray.new(v4.Origin, v4.Direction * 500), u108)

        if v5 then
            v3 = v5
            v1 = v6
            v2 = v7
        else
            v3 = nil
            v1 = nil
            v2 = nil
        end
    else
        v3 = nil
        v1 = nil
        v2 = nil
    end

    if not v3 then
        return false
    end

    local CFrame = v3.CFrame
    u107 = {
        part = v3,
        offset = CFrame:PointToObjectSpace(v1),
        normal = CFrame:VectorToObjectSpace(v2),
    }

    return true
end

function u20.place() -- Line: 591; upvalues: u105 (ref), u101 (val), u107 (ref)
    if u105 and u105.place:GetAttribute("ready") then
        if u101.commit then
            u101.commit()
        end

        u107 = nil

        return true
    end

    return false
end

local function press(a1, a2) -- Line: 602; upvalues: u109 (ref), u101 (val)
    if a2.UserInputType ~= Enum.UserInputType.Touch
        and a2.UserInputType ~= Enum.UserInputType.MouseButton1 then
        return
    end

    local v1 = {dir = a1, input = a2, at = os.clock() + 0.35}
    u109 = v1

    if not shared.rotSmooth then
        v1 = a1 * 0.5235987755982988

        if u101.rotate then
            u101.rotate(v1)
        end
    end
end

local function step(a1)
    -- Line: 612
    -- upvalues: refade (val), u102 (ref), u118 (ref), u120 (ref), u121 (ref), u20 (val), u107 (ref), u109 (ref)
    -- upvalues: u110 (ref), u111 (val), u112 (ref), ghostly (val), u105 (ref), setReady (val), u101 (val)
    refade(a1)

    local v1 = false

    if u102 ~= nil then
        v1 = u102.Value ~= ""
    end

    if not v1 then
        if u118 == 0 and not u120 and u121 then
            u121:Disconnect()

            u121 = nil
        end

        return
    end

    v1 = u20.touching()

    if not v1 then
        u107 = nil
        u109 = nil
    end

    local v2 = _G.doesntown == true
    local tempModelClone = _G.tempModelClone

    if tempModelClone ~= u110 then
        u110 = tempModelClone
        table.clear(u111)

        if tempModelClone and not v2 and u112 then
            ghostly(tempModelClone, true)
        end
    end

    if u105 then
        u105.row.Visible = v1
        u105.place.Visible = not v2
        local v3 = v1

        if v3 then
            v3 = not v2

            if v3 then
                v3 = false

                if _G.tempModelClone ~= nil then
                    local v4

                    if u107 then
                        local part = u107.part

                        if not part.Parent then
                            u107 = nil
                            v4 = nil
                        elseif part:IsDescendantOf(workspace) then
                            local CFrame = part.CFrame
                            v4 = part

                            CFrame:PointToWorldSpace(u107.offset)
                            CFrame:VectorToWorldSpace(u107.normal)
                        else
                            u107 = nil
                            v4 = nil
                        end
                    else
                        v4 = nil
                    end

                    v3 = v4 ~= nil
                end
            end
        end

        setReady(v3)
    end

    if u109 then
        local v5

        if not shared.rotSmooth then
            v5 = os.clock()

            if u109.at <= v5 then
                v5 = u109.dir * 0.5235987755982988

                if u101.rotate then
                    u101.rotate(v5)
                end

                u109.at = os.clock() + 0.2
            end
        else
            v5 = u109.dir * 1.0471975511965976 * a1

            if u101.rotate then
                u101.rotate(v5)
            end
        end
    end
end

local function watch() -- Line: 650; upvalues: u121 (ref), RunService (val), step (val)
    if not u121 then
        u121 = RunService.RenderStepped:Connect(step)
    end
end

local function onSelected()
    -- Line: 656
    -- upvalues: u102 (ref), fadeIn (val), u120 (ref), u119 (ref), u117 (val), u107 (ref), u109 (ref), u105 (ref)
    -- upvalues: u58 (val), u63 (val), u106 (ref), u121 (ref), RunService (val), step (val)
    local v1 = false

    if u102 ~= nil then
        v1 = u102.Value ~= ""
    end

    if not v1 then
        if u120 then
            u120 = false
            u119 = 0

            for i, j in u117 do
                j:Disconnect()
            end

            table.clear(u117)
        end

        u107 = nil
        u109 = nil

        if u105 then
            u105.row.Visible = false

            if u105 and u105.place:GetAttribute("ready") ~= false then
                u105.place:SetAttribute("ready", false)

                u105.place.BackgroundColor3 = u58
                u105.edge.Transparency = 1
                u105.txt.TextColor3 = u63
            end
        end
    else
        fadeIn()
    end

    if u106 then
        local button = u106.button
        local v2 = false

        if u102 ~= nil then
            v2 = u102.Value ~= ""
        end

        button.Visible = v2
    end

    if not u121 then
        u121 = RunService.RenderStepped:Connect(step)
    end
end

local function inThumbstick(a1) -- Line: 674
    local touchHostGui = shared.touchHostGui

    if touchHostGui and touchHostGui.Parent and touchHostGui.Enabled then
        local TouchControlFrame = touchHostGui:FindFirstChild("TouchControlFrame")
        local v1 = TouchControlFrame and TouchControlFrame:FindFirstChild("DynamicThumbstickFrame")

        if v1 and v1:IsA("GuiObject") and v1.Visible then
            local AbsolutePosition = v1.AbsolutePosition
            local AbsoluteSize = v1.AbsoluteSize
            local v2 = false

            if AbsolutePosition.X <= a1.X then
                v2 = false

                if AbsolutePosition.Y <= a1.Y then
                    v2 = false

                    if a1.X <= AbsolutePosition.X + AbsoluteSize.X then
                        v2 = a1.Y <= AbsolutePosition.Y + AbsoluteSize.Y
                    end
                end
            end

            return v2
        end

        return false
    end

    return false
end

UserInputService.InputBegan:Connect(function(a1, a2)
    -- Line: 688
    -- upvalues: u114 (ref), u115 (val), u102 (ref), inThumbstick (val)
    if a1.UserInputType == Enum.UserInputType.MouseButton1 then
        u114 = a2
        return
    end

    if a1.UserInputType ~= Enum.UserInputType.Touch then
        return
    end

    local v1 = nil
    local v2 = nil
    local v3, v4 = a1, a2

    for i in u115, v1, v2 do
        if i.UserInputState == Enum.UserInputState.End
            or i.UserInputState == Enum.UserInputState.Cancel then
            u115[i] = nil
        end
    end

    local v5 = next(u115) ~= nil

    for j, k in u115 do
        k.tap = false
    end

    v2 = {
        at = os.clock(),
        start = Vector2.new(v3.Position.X, v3.Position.Y),
    }
    local v6 = not v4

    if v6 then
        v6 = not v5

        if v6 then
            v6 = false

            if u102 ~= nil then
                v6 = u102.Value ~= ""
            end

            if v6 then
                v6 = not inThumbstick(v3.Position)
            end
        end
    end

    v2.tap = v6
    u115[v3] = v2
end)

UserInputService.InputChanged:Connect(function(a1) -- Line: 712; upvalues: u115 (val)
    local v1 = u115[a1]

    if v1
        and v1.tap
        and 12
            < ((Vector2.new(a1.Position.X, a1.Position.Y)) - v1.start).Magnitude then
        v1.tap = false
    end
end)

UserInputService.InputEnded:Connect(function(a1) -- Line: 719; upvalues: u109 (ref), u115 (val), u20 (val)
    if u109 and u109.input == a1 then
        u109 = nil
    end

    local v1 = u115[a1]
    u115[a1] = nil

    if v1 and v1.tap and not (0.5 < os.clock() - v1.at) then
        u20.tap(a1.Position.X, a1.Position.Y)
    end
end)

function u20.bind(a1)
    -- Line: 731
    -- upvalues: u101 (val), u102 (ref), u103 (ref), onSelected (val), u104 (ref), u105 (ref), u106 (ref), build (val)
    -- upvalues: u20 (val), u112 (ref), ReplicatedStorage (val), u113 (ref), paintToggle (val), layout (val)
    -- upvalues: fitText (val), press (val)
    u101.rotate = a1.rotate
    u101.commit = a1.commit

    if a1.selected and a1.selected ~= u102 then
        if u103 then
            u103:Disconnect()
        end

        u102 = a1.selected
        u103 = u102.Changed:Connect(onSelected)
    end

    if a1.bar and a1.bar ~= u104 then
        local v1
        u104 = a1.bar

        for i, j in {"placing", "transparency"} do
            v1 = u104:FindFirstChild(j)

            if v1 then
                v1:Destroy()
            end
        end

        local v2, v3 = build(u104)
        u105 = v2

        v3.button.Activated:Connect(function() -- Line: 750; upvalues: u20 (upval), u112 (upval)
            u20.setSeeThrough(not u112)
        end)

        local THEME = ReplicatedStorage:FindFirstChild("THEME")

        if THEME and THEME:IsA("Color3Value") and not u113 then
            u113 = THEME.Changed:Connect(paintToggle)
        end

        paintToggle()
        ;(u105.row:GetPropertyChangedSignal("AbsoluteSize")):Connect(layout)

        for k, n in {u105.left, u105.right, u105.place} do
            (n:GetPropertyChangedSignal("AbsoluteSize")):Connect(fitText)
        end

        u105.left.InputBegan:Connect(function(a1) -- Line: 762; upvalues: press (upval)
            press(-1, a1)
        end)

        u105.right.InputBegan:Connect(function(a1) -- Line: 765; upvalues: press (upval)
            press(1, a1)
        end)

        u105.place.Activated:Connect(u20.place)
        layout()
        fitText()
    end

    onSelected()
end

return u20