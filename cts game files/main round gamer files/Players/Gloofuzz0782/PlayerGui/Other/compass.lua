-- Script path: game:GetService("Players").Gloofuzz0782.PlayerGui.Other.compass.compass
-- Decompile time: 29.03 ms

local Frame, v1, v2, v3, v4, v5, v6
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local TextService = game:GetService("TextService")
local LocalPlayer = Players.LocalPlayer
local u402 = LocalPlayer:WaitForChild("PlayerGui")

repeat
    task.wait()
until game:IsLoaded()

local CurrentCamera = workspace.CurrentCamera
local Parent = script.Parent
local u430 = Parent:FindFirstAncestorWhichIsA("LayerCollector")
local CompassContainer = Parent:WaitForChild("CompassContainer")
local CenterMarker = Parent:FindFirstChild("CenterMarker")
local u282 = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold)
local v7 = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium)
local u418 = {minor = 0.18, major = 0.28, cardinal = 0.34}
local u388 = {}
u388.plate = Color3.new(0, 0, 0)
u388.label = Color3.fromRGB(200, 200, 200)
u388.cardinal = Color3.new(1, 1, 1)
u388.tick = Color3.fromRGB(170, 170, 170)
local u468 = {plate = 0.3, minor = 0.5, major = 0.2, cardinal = 0}
local u295 = {
    [0] = "N",
    [45] = "NE",
    [90] = "E",
    [135] = "SE",
    [180] = "S",
    [225] = "SW",
    [270] = "W",
    [315] = "NW",
}
local u97 = nil

local function lightMode() -- Line: 59; upvalues: u97 (ref), ReplicatedStorage (val)
    if u97 == nil then
        u97 = false
        local LightMode = ReplicatedStorage:FindFirstChild("LightMode")

        if LightMode and LightMode:IsA("ModuleScript") then
            local success, err = pcall(require, LightMode)

            if success
                and type(err) == "table"
                and type(err.tone) == "function"
                and type(err.enabled) == "function" then
                u97 = err
            end
        end
    end

    return u97 or nil
end

local function tone(a1, a2) -- Line: 73; upvalues: lightMode (val)
    local v1 = lightMode()

    if v1 and v1.enabled() then
        local success, err = pcall(v1.tone, a1, a2)

        if success and err ~= nil then
            return err
        end

        return a1
    end

    return a1
end

local function themeColor() -- Line: 85; upvalues: ReplicatedStorage (val)
    local THEME = ReplicatedStorage:FindFirstChild("THEME")
    return THEME and THEME.Value or Color3.fromRGB(189, 203, 255)
end

local function touchDevice() -- Line: 90; upvalues: UserInputService (val), RunService (val)
    if shared.isMobile then
        return true
    end

    return UserInputService.TouchEnabled
        and (not UserInputService.MouseEnabled or RunService:IsStudio())
end

local function opacity() -- Line: 97
    local GarageUIOpacity = shared.GarageUIOpacity

    if type(GarageUIOpacity) ~= "number" then
        return 0.5
    end

    return (math.clamp(GarageUIOpacity, 0.2, 1))
end

local function suppressed(a1) -- Line: 105; upvalues: u295 (val)
    if u295[a1] then
        return false
    end

    for i in u295 do
        if (math.abs((a1 - i + 180) % 360 - 180)) < 10 then
            return true
        end
    end

    return false
end

if CenterMarker then
    CenterMarker.Visible = false
end

Parent:SetAttribute("theme", false)

local v8 = lightMode()

if v8 and type(v8.retone) == "function" then
    pcall(v8.retone, Parent)
end

Parent.AnchorPoint = Vector2.zero
Parent.BorderSizePixel = 0
Parent.ClipsDescendants = true
CompassContainer.AnchorPoint = Vector2.zero
CompassContainer.Position = UDim2.new()
CompassContainer.Size = UDim2.fromScale(1, 1)
CompassContainer.BackgroundTransparency = 1
CompassContainer.ClipsDescendants = false
local u251 = {}

for i = 0, 355, 5 do
    v2 = u295[i]
    v3 = if not v2 then if i % 10 ~= 0 then "minor" else "major" else "cardinal"
    Frame = Instance.new("Frame")
    Frame.Name = "Tick_" .. i
    Frame.AnchorPoint = Vector2.new(0, 1)
    Frame.BorderSizePixel = 0
    Frame.ZIndex = 2
    Frame.Visible = false
    Frame.Parent = CompassContainer
    v4 = nil

    if v2 or v3 == "major" and not suppressed(i) then
        v4 = Instance.new("TextLabel")
        v4.Name = "Label_" .. i
        v4.AnchorPoint = Vector2.new(0.5, 0.5)
        v4.BackgroundTransparency = 1
        v4.Text = v2 or tostring(i)
        v4.FontFace = v2 and u282 or v7
        v4.TextXAlignment = Enum.TextXAlignment.Center
        v4.TextYAlignment = Enum.TextYAlignment.Center
        v4.ZIndex = 2
        v4.Visible = false
        v4.Parent = CompassContainer
    end

    v5 = {
        tw = 0,
        ta = -1,
        la = -1,
        deg = i,
        kind = v3,
        tick = Frame,
        label = v4,
    }
    v6 = false

    if v2 ~= nil then
        v6 = i % 90 == 0
    end

    v5.primary = v6
    table.insert(u251, v5)
end

local u308 = Instance.new("TextLabel")
u308.Name = "Heading"
u308.AnchorPoint = Vector2.new(0.5, 0.5)
u308.BackgroundTransparency = 1
u308.FontFace = u282
u308.TextSize = 14
u308.Text = "0"
u308.TextXAlignment = Enum.TextXAlignment.Center
u308.TextYAlignment = Enum.TextYAlignment.Center
u308.ZIndex = 4
u308.Parent = Parent
local u333 = Instance.new("Frame")
u333.Name = "Centre"
u333.AnchorPoint = Vector2.new(0, 1)
u333.BorderSizePixel = 0
u333.ZIndex = 4
u333.Parent = Parent
local u341 = {
    w = 0,
    h = 0,
    deg = 90,
    per = 4,
    labelY = 0,
    headW = 28,
    clear = 20,
}

task.spawn(function() -- Line: 203; upvalues: u282 (val), TextService (val), u341 (val)
    local success, err = pcall(function() -- Line: 204; upvalues: u282 (upval), TextService (upval)
        local GetTextBoundsParams = Instance.new("GetTextBoundsParams")
        GetTextBoundsParams.Text = "360"
        GetTextBoundsParams.Font = u282
        GetTextBoundsParams.Size = 14
        GetTextBoundsParams.Width = 1000

        return TextService:GetTextBoundsAsync(GetTextBoundsParams)
    end)

    if success and typeof(err) == "Vector2" and 0 < err.X then
        u341.headW = math.ceil(err.X)
        u341.clear = u341.headW * 0.5 + 6
        u341.h = 0
    end
end)

local function paint()
    -- Line: 219
    -- upvalues: ReplicatedStorage (val), lightMode (val), Parent (val), u388 (val), u308 (val), u333 (val), u251 (val)
    -- upvalues: u341 (val)
    local cardinal, cardinal_2, err_4, err_5, err_6, err_7, label, label_2, success_4, success_5, success_6,
        success_7, tick, tick_2, v1, v2, v3, v4
    local GarageUIOpacity = shared.GarageUIOpacity
    local v5 = if type(GarageUIOpacity) == "number" then
        math.clamp(GarageUIOpacity, 0.2, 1)
    else
        0.5
    local THEME = ReplicatedStorage:FindFirstChild("THEME")
    local Value = THEME and THEME.Value or Color3.fromRGB(189, 203, 255)
    local v6 = lightMode()

    if not v6 then
        v1 = Value
    elseif v6.enabled() then
        local success, err = pcall(v6.tone, Value, "ink")
        v1 = if not success then Value else if err == nil then Value else err
    else
        v1 = Value
    end

    local plate = u388.plate
    local v7 = lightMode()

    if not v7 then
        v6 = plate
    elseif v7.enabled() then
        local success_2, err_2 = pcall(v7.tone, plate, "surface")
        v6 = if not success_2 then plate else if err_2 == nil then plate else err_2
    else
        v6 = plate
    end

    Parent.BackgroundColor3 = v6
    local v8 = lightMode()

    if not v8 then
        v3 = 0.3
    elseif v8.enabled() then
        local success_3, err_3 = pcall(v8.tone, 0.3, "solid")
        v3 = if not success_3 then 0.3 else if err_3 == nil then 0.3 else err_3
    else
        v3 = 0.3
    end

    Parent.BackgroundTransparency = 1 - (1 - v3) * v5
    u308.TextColor3 = v1
    u333.BackgroundColor3 = v1
    v6 = nil
    local v9 = nil

    for i, j in u251, v6, v9 do
        tick = j.tick

        if j.kind ~= "cardinal" then
            tick_2 = u388.tick
            v2 = lightMode()

            if not v2 then
                v4 = tick_2
            elseif v2.enabled() then
                success_5, err_5 = pcall(v2.tone, tick_2, "ink")
                v4 = if not success_5 then tick_2 else if err_5 == nil then tick_2 else err_5
            else
                v4 = tick_2
            end
        else
            cardinal = u388.cardinal
            v1 = lightMode()

            if not v1 then
                v4 = cardinal
            elseif v1.enabled() then
                success_4, err_4 = pcall(v1.tone, cardinal, "ink")
                v4 = if not success_4 then cardinal else if err_4 == nil then cardinal else err_4
            else
                v4 = cardinal
            end

            if not v4 then
                tick_2 = u388.tick
                v2 = lightMode()

                if not v2 then
                    v4 = tick_2
                elseif v2.enabled() then
                    success_5, err_5 = pcall(v2.tone, tick_2, "ink")
                    v4 = if not success_5 then tick_2 else if err_5 == nil then tick_2 else err_5
                else
                    v4 = tick_2
                end
            end
        end

        tick.BackgroundColor3 = v4

        if j.label then
            label = j.label

            if j.kind ~= "cardinal" then
                label_2 = u388.label
                v2 = lightMode()

                if not v2 then
                    v4 = label_2
                elseif v2.enabled() then
                    success_7, err_7 = pcall(v2.tone, label_2, "ink")
                    v4 = if not success_7 then label_2 else if err_7 == nil then label_2 else err_7
                else
                    v4 = label_2
                end
            else
                cardinal_2 = u388.cardinal
                v2 = lightMode()

                if not v2 then
                    v4 = cardinal_2
                elseif v2.enabled() then
                    success_6, err_6 = pcall(v2.tone, cardinal_2, "ink")
                    v4 = if not success_6 then
                        cardinal_2
                    else
                        if err_6 == nil then cardinal_2 else err_6
                else
                    v4 = cardinal_2
                end

                if not v4 then
                    label_2 = u388.label
                    v2 = lightMode()

                    if not v2 then
                        v4 = label_2
                    elseif v2.enabled() then
                        success_7, err_7 = pcall(v2.tone, label_2, "ink")
                        v4 = if not success_7 then label_2 else if err_7 == nil then label_2 else err_7
                    else
                        v4 = label_2
                    end
                end
            end

            label.TextColor3 = v4
        end
    end

    u341.lvl = v5
end

local function hudTop() -- Line: 235; upvalues: u402 (val)
    local gameplay = u402:FindFirstChild("gameplay")
    local Enabled = gameplay
        and gameplay:IsA("ScreenGui") and gameplay.Enabled and gameplay:FindFirstChild("top")

    if Enabled
        and Enabled:IsA("GuiObject")
        and Enabled.Visible
        and 0 < Enabled.AbsoluteSize.X then
        return Enabled
    end

    return nil
end

local function buttonTop(a1) -- Line: 244
    local v1
    local v2 = nil
    local v3 = {"left", "right"}
    local v4 = nil
    local v5 = nil

    for i, j in v3, v4, v5 do
        v1 = a1:FindFirstChild(j)

        if v1 then
            for k, n in v1:GetChildren() do
                if n:IsA("GuiButton") and n.Visible and 0 < n.AbsoluteSize.Y then
                    v2 = math.min(v2 or (1 / 0), n.AbsolutePosition.Y)
                end
            end
        end
    end

    return v2
end

local u405 = nil

local function dock(a1, a2, a3, a4) -- Line: 270; upvalues: u405 (ref)
    local points = a1:FindFirstChild("points")

    if points and points:IsA("GuiObject") then
        if u405 and u405.inst ~= points then
            if u405 and u405.inst.Parent then
                u405.inst.AnchorPoint = u405.anchor
                u405.inst.Position = u405.pos
                u405.inst.Size = u405.size
            end

            u405 = nil
        end

        if not u405 then
            u405 = {
                inst = points,
                anchor = points.AnchorPoint,
                pos = points.Position,
                size = points.Size,
            }
        end

        local AbsolutePosition = a1.AbsolutePosition
        local v1 = Vector2.new(0.5, 0)
        local v2 = UDim2.fromOffset(math.round(a2 - AbsolutePosition.X), (math.round(a3 - AbsolutePosition.Y)))
        local v3 = UDim2.new(0, a4, u405.size.Y.Scale, u405.size.Y.Offset)

        if points.AnchorPoint ~= v1 then
            points.AnchorPoint = v1
        end

        if points.Position ~= v2 then
            points.Position = v2
        end

        if points.Size ~= v3 then
            points.Size = v3
        end

        return
    end

    if u405 and u405.inst.Parent then
        u405.inst.AnchorPoint = u405.anchor
        u405.inst.Position = u405.pos
        u405.inst.Size = u405.size
    end

    u405 = nil
end

local function resize(a1, a2) -- Line: 297; upvalues: u341 (val), u251 (val), u418 (val), u308 (val), u333 (val)
    local v1, v2
    u341.w = a1
    u341.h = a2
    u341.deg = math.clamp(a1 / 4, 60, 90)
    u341.per = a1 / u341.deg
    u341.labelY = math.floor(a2 * 0.72 * 0.5 + 0.5)
    local v3 = nil
    local v4 = nil
    local v5, v6 = a2, a1

    for i, j in u251, v3, v4 do
        v2 = (if j.kind ~= "minor" then 2 else 1) * 0.5
        j.tw = math.floor(v2)
        j.tick.Size = UDim2.fromOffset(v1, (math.max(3, (math.round(v5 * u418[j.kind])))))

        if j.label then
            v1 = if not j.primary then 12 else 13
            j.label.TextSize = v1
            j.label.Size = UDim2.fromOffset(40, v1 + 4)
        end
    end

    u308.Size = UDim2.fromOffset(u341.headW + 4, 18)
    u308.Position = UDim2.new(0.5, 0, 0, u341.labelY)
    u333.Size = UDim2.fromOffset(2, (math.max(3, (math.round(v5 * 0.34)))))
    u333.Position = UDim2.new(0, math.floor(v6 * 0.5) - 1, 1, 0)

    for k, n in u251 do
        n.ta = -1
        n.la = -1
    end

    u341.dirty = true
end

local function layout()
    -- Line: 322
    -- upvalues: u430 (val), hudTop (val), UserInputService (val), RunService (val), buttonTop (val), Parent (val)
    -- upvalues: u341 (val), resize (val), dock (val), u405 (ref), paint (val)
    local AbsolutePosition = u430.AbsolutePosition
    local AbsoluteSize = u430.AbsoluteSize

    if not (AbsoluteSize.X <= 0) and not (AbsoluteSize.Y <= 0) then
        local v1 = hudTop()
        local v2 = if not (if not shared.isMobile then
            UserInputService.TouchEnabled
                and (not UserInputService.MouseEnabled or RunService:IsStudio())
        else
            true) then
            26
        else
            24
        local X = v1 and v1.AbsoluteSize.X or AbsoluteSize.X
        local v3 = v1 and v1.AbsolutePosition.X + v1.AbsoluteSize.X * 0.5
            or AbsolutePosition.X + AbsoluteSize.X * 0.5
        local v4 = math.min(360, (math.floor(X * 0.3)))
        v4 = v4 - v4 % 2
        local v5 = math.max(v1 and buttonTop(v1) or nil or AbsolutePosition.Y + 12, AbsolutePosition.Y + 4)
        local v6 = UDim2.fromOffset(math.round(v3 - v4 * 0.5 - AbsolutePosition.X), (math.round(v5 - AbsolutePosition.Y)))

        if Parent.Position ~= v6 then
            Parent.Position = v6
        end

        if Parent.Size ~= UDim2.fromOffset(v4, v2) then
            Parent.Size = UDim2.fromOffset(v4, v2)
        end

        if v4 ~= u341.w or v2 ~= u341.h then
            resize(v4, v2)
        end

        if not v1 or not Parent.Visible then
            if u405 and u405.inst.Parent then
                u405.inst.AnchorPoint = u405.anchor
                u405.inst.Position = u405.pos
                u405.inst.Size = u405.size
            end

            u405 = nil
        else
            dock(v1, v3, math.round(v5) + v2, v4)
        end

        local GarageUIOpacity = shared.GarageUIOpacity

        if (if type(GarageUIOpacity) == "number" then math.clamp(GarageUIOpacity, 0.2, 1) else 0.5)
            ~= u341.lvl then
            paint()
        end
    end
end

local u454 = {}

local function makeDiamond() -- Line: 357; upvalues: CompassContainer (val)
    local Frame = Instance.new("Frame")
    Frame.Name = "EnemyDiamond"
    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.Rotation = 45
    Frame.BorderSizePixel = 0
    Frame.ZIndex = 3
    Frame.Visible = false
    Frame.Parent = CompassContainer

    return Frame
end

local u457 = nil

local function drawMarks(a1, a2) -- Line: 371; upvalues: u341 (val), u251 (val), u468 (val)
    local v1, v2, v3, v4, v5, v6, v7
    local v8 = a2 * 0.5
    local v9 = math.max(1, a2 * 0.16)
    local v10 = u341.deg * 0.5 + 5
    local v11 = nil
    local v12 = nil

    for i, j in u251, v11, v12 do
        v1 = (j.deg - a1 + 540) % 360 - 180
        v2 = math.abs(v1) <= v10

        if j.shown ~= v2 then
            j.shown = v2
            j.tick.Visible = v2

            if j.label then
                j.label.Visible = v2
            end
        end

        if v2 then
            v3 = v8 + v1 * u341.per
            v4 = math.round(v3)
            v5 = math.clamp(math.min(v3, v13 - v3) / v9, 0, 1)
            j.tick.Position = UDim2.new(0, v4 - j.tw, 1, 0)
            v6 = 1 - (1 - u468[j.kind]) * v5

            if 0.01 < (math.abs(v6 - j.ta)) then
                j.ta = v6
                j.tick.BackgroundTransparency = v6
            end

            if j.label then
                v7 = 1
                    - v5 * math.clamp(((math.abs(v3 - v8)) - u341.clear) / 10, 0, 1)
                j.label.Position = UDim2.fromOffset(v4, u341.labelY)

                if 0.01 < (math.abs(v7 - j.la)) then
                    j.la = v7
                    j.label.TextTransparency = v7
                end
            end
        end
    end
end

local function render()
    -- Line: 409
    -- upvalues: u341 (val), CurrentCamera (val), drawMarks (val), u457 (ref), u308 (val), LocalPlayer (val), u454 (val)
    -- upvalues: CompassContainer (val)
    local w = u341.w

    if w <= 0 then
        return
    end

    local LookVector = CurrentCamera.CFrame.LookVector
    local v1 = math.deg((math.atan2(LookVector.X, -LookVector.Z))) % 360
    local v2 = w * 0.5

    if u341.dirty or v1 ~= u341.yaw then
        u341.yaw = v1
        u341.dirty = false

        drawMarks(v1, w)
    end

    local v3 = math.floor(v1 + 0.5) % 360

    if v3 ~= u457 then
        u457 = v3
        u308.Text = tostring(v3)
    end

    local scoutedTanks = shared.scoutedTanks
    local v4 = {}

    if scoutedTanks and workspace:GetAttribute("wave_abs") then
        local Frame, PrimaryPart, v5, v6
        local enemycolor = _G.enemycolor or Color3.fromRGB(255, 0, 0)
        local Vehicles = workspace:FindFirstChild("Vehicles")
        local v7 = Vehicles and Vehicles:FindFirstChild((("Chassis%*"):format(LocalPlayer.Name)))
        local Position = v7 and v7:GetPivot().Position or CurrentCamera.CFrame.Position
        v7 = math.max(6, (math.round(u341.h * 0.3)))

        for k, v in pairs(scoutedTanks) do
            v5 = nil

            if typeof(v) ~= "Instance" then
                if typeof(k) == "Instance" and k:IsA("Model") then
                    v5 = k
                end
            elseif v:IsA("Model") then
                v5 = v
            elseif typeof(k) == "Instance" and k:IsA("Model") then
                v5 = k
            end

            PrimaryPart = v5 and v5.PrimaryPart

            if PrimaryPart then
                v4[v5] = true
                Frame = u454[v5]

                if not Frame then
                    Frame = Instance.new("Frame")
                    Frame.Name = "EnemyDiamond"
                    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
                    Frame.Rotation = 45
                    Frame.BorderSizePixel = 0
                    Frame.ZIndex = 3
                    Frame.Visible = false
                    Frame.Parent = CompassContainer
                    u454[v5] = Frame
                end

                Frame.BackgroundColor3 = enemycolor
                Frame.Size = UDim2.fromOffset(v7, v7)
                v6 = PrimaryPart.Position - Position
                v6 = (math.deg((math.atan2(v6.X, -v6.Z))) % 360 - v1 + 540)
                    % 360
                    - 180

                if not ((math.abs(v6)) <= u341.deg * 0.5) then
                    Frame.Visible = false
                else
                    Frame.Position = UDim2.fromOffset(math.round(v2 + v6 * u341.per), u341.labelY)
                    Frame.Visible = true
                end
            end
        end
    end

    for k2, i in pairs(u454) do
        if not v4[k2] then
            i:Destroy()

            u454[k2] = nil
        end
    end
end

local function inVehicle() -- Line: 483; upvalues: LocalPlayer (val)
    local Vehicles = workspace:FindFirstChild("Vehicles")
    local v1 = false

    if Vehicles ~= nil then
        v1 = Vehicles:FindFirstChild((("Chassis%*"):format(LocalPlayer.Name))) ~= nil
    end

    return v1
end

local THEME = ReplicatedStorage:FindFirstChild("THEME")

if THEME then
    THEME.Changed:Connect(paint)
end

local v9 = lightMode()

if v9 and v9.changed then
    v9.changed:Connect(function() -- Line: 495; upvalues: paint (val)
        task.defer(paint)
    end)
end

;(u430:GetPropertyChangedSignal("AbsoluteSize")):Connect(layout)
paint()

v9 = workspace:FindFirstChild("Vehicles")
local v10 = false

if v9 ~= nil then
    v10 = v9:FindFirstChild((("Chassis%*"):format(LocalPlayer.Name))) ~= nil
end

Parent.Visible = v10
layout()

local u555 = 0.25
RunService.Heartbeat:Connect(function(a1)
    -- Line: 508
    -- upvalues: u555 (ref), LocalPlayer (val), Parent (val), layout (val)
    u555 = u555 + a1

    if u555 < 0.25 then
        return
    end

    u555 = 0
    local Vehicles = workspace:FindFirstChild("Vehicles")
    local v1 = false

    if Vehicles ~= nil then
        v1 = Vehicles:FindFirstChild((("Chassis%*"):format(LocalPlayer.Name))) ~= nil
    end

    if Parent.Visible ~= v1 then
        Parent.Visible = v1
    end

    layout()
end)

RunService.RenderStepped:Connect(function() -- Line: 521; upvalues: Parent (val), render (val)
    if Parent.Visible then
        render()
    end
end)

script.Destroying:Connect(function() -- Line: 261; upvalues: u405 (ref)
    if u405 and u405.inst.Parent then
        u405.inst.AnchorPoint = u405.anchor
        u405.inst.Position = u405.pos
        u405.inst.Size = u405.size
    end

    u405 = nil
end)