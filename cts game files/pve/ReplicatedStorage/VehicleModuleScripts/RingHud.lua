-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.RingHud
-- Decompile time: 260.77 ms

local v1
local u0 = {}
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local u27 = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
local u32 = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.ExtraBold, Enum.FontStyle.Normal)
local u33 = {Driver = 1, Gunner = 2, Loader = 3, Commander = 4}
local u37 = Vector2.new(40, 128)
local u42 = Color3.fromRGB(126, 200, 150)
local u44 = {}
u44.band = Color3.new(0, 0, 0)
u44.fire = Color3.fromRGB(70, 24, 4)
u44.disc = Color3.fromRGB(22, 24, 28)
u44.ink = Color3.new(1, 1, 1)
u44.soft = Color3.fromRGB(196, 196, 196)
u44.dead = Color3.fromRGB(255, 92, 92)
u44.deadChip = Color3.fromRGB(58, 16, 16)
u44.flame = Color3.fromRGB(255, 138, 31)
u44.flameChip = Color3.fromRGB(61, 26, 6)
u44.down = Color3.fromRGB(255, 107, 107)
local u95 = {
    band = 0.3,
    fire = 0.12,
    disc = 0.45,
    strip = 0.86,
    track = 0.7,
}
local u96 = {}
u96.colors = table.clone(u44)
u96.alpha = table.clone(u95)
local u103 = {
    ink = true,
    soft = true,
    dead = true,
    flame = true,
    down = true,
}
local u104 = {band = true, fire = true, disc = true}
local u105 = nil
local u106 = 0
local u107 = nil
local u108 = {
    Engine = "rbxassetid://9452693245",
    Transmission = "rbxassetid://9452693110",
    ["Left Track"] = "rbxassetid://6667217566",
    ["Right Track"] = "rbxassetid://6667217711",
    Wheel = "rbxassetid://7830567361",
    Cannon = "rbxassetid://6666277861",
    Breech = "rbxassetid://6667163069",
    ["Horizontal Drive"] = "rbxassetid://9454348724",
    ["Vertical Drive"] = "rbxassetid://9454348331",
    Ammunition = "rbxassetid://76247478027630",
    APS = "rbxassetid://13921908171",
    Secondary = "rbxassetid://14211632428",
    Missile = "rbxassetid://13518375921",
    Sensor = "rbxassetid://13898605461",
}
local u123 = {["APS Radar"] = {key = "APS", id = "rbxassetid://13877276723"}}
local u125 = {WheelL = "Left Wheels", WheelR = "Right Wheels"}
local u126 = {
    both = "rbxassetid://13898626686",
    track = "rbxassetid://13898605303",
    search = "rbxassetid://13898605461",
}
local u127 = {"Ammunition", "Horizontal Drive", "Cannon", "Breech", "Vertical Drive"}
local u133 = {"Transmission", "Engine"}
local u136 = {"Secondary", "Missile", "APS", "Radar", "Sensor"}
local u160 = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 0),
    NumberSequenceKeypoint.new(0.4999, 0),
    NumberSequenceKeypoint.new(0.5001, 1),
    (NumberSequenceKeypoint.new(1, 1)),
})
local u161 = nil
local u162 = nil

local function barScale() -- Line: 116
    local v1 = tonumber(shared.BottomBarScale)

    if not v1 then
        return 1
    end

    return (math.clamp(v1, 0.5, 2))
end

local function themeColor() -- Line: 124; upvalues: ReplicatedStorage (val)
    local THEME = ReplicatedStorage:FindFirstChild("THEME")
    return THEME and THEME.Value or Color3.fromRGB(189, 203, 255)
end

local function lightMode() -- Line: 129; upvalues: u105 (ref), ReplicatedStorage (val)
    if u105 == nil then
        u105 = false
        local LightMode = ReplicatedStorage:FindFirstChild("LightMode")

        if LightMode and LightMode:IsA("ModuleScript") then
            local success, err = pcall(require, LightMode)

            if success
                and type(err) == "table"
                and type(err.tone) == "function"
                and type(err.enabled) == "function" then
                u105 = err
            end
        end
    end

    return u105 or nil
end

local function tone(a1, a2) -- Line: 143; upvalues: lightMode (val)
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

local function palette()
    -- Line: 155
    -- upvalues: u96 (val), u44 (val), u103 (val), lightMode (val), u95 (val), u104 (val)
    local err, err_2, success, success_2, v1, v2, v3

    for k, v in pairs(u96.colors) do
        v2 = if not u103[k] then "surface" else "ink"
        v3 = lightMode()

        if not v3 then
            v1 = v
        elseif v3.enabled() then
            success_2, err_2 = pcall(v3.tone, v, v2)
            v1 = if not success_2 then v else if err_2 == nil then v else err_2
        else
            v1 = v
        end

        u44[k] = v1
    end

    for k2, i in pairs(u96.alpha) do
        if not u104[k2] then
            v1 = i
        else
            v2 = lightMode()

            if not v2 then
                v1 = i
            elseif v2.enabled() then
                success, err = pcall(v2.tone, i, "solid")
                v1 = if not success then i else if err == nil then i else err
            else
                v1 = i
            end

            if not v1 then
                v1 = i
            end
        end

        u95[k2] = v1
    end
end

local function fillColor() -- Line: 164; upvalues: ReplicatedStorage (val), lightMode (val)
    local THEME = ReplicatedStorage:FindFirstChild("THEME")
    local Value = THEME and THEME.Value or Color3.fromRGB(189, 203, 255)
    local v1 = lightMode()

    if v1 and v1.enabled() then
        local success, err = pcall(v1.tone, Value, "ink")

        if success and err ~= nil then
            return err
        end

        return Value
    end

    return Value
end

local function rackColor() -- Line: 168; upvalues: LocalPlayer (val), u42 (val), lightMode (val)
    local Warnings = LocalPlayer.PlayerGui:FindFirstChild("Warnings")
    local Ammo = Warnings and Warnings:FindFirstChild("Ammo")
    local TextColor3 = Ammo and Ammo:IsA("TextLabel") and Ammo.TextColor3 or u42
    local v1 = lightMode()

    if v1 and v1.enabled() then
        local success, err = pcall(v1.tone, TextColor3, "ink")

        if success and err ~= nil then
            return err
        end

        return TextColor3
    end

    return TextColor3
end

local function compact() -- Line: 175; upvalues: LocalPlayer (val), UserInputService (val), RunService (val)
    local Attribute = LocalPlayer:GetAttribute("HideCommonFunctions")

    if Attribute == nil then
        Attribute = shared.HideCommonFunctions
    end

    if Attribute == true and not shared.isMobile then
        local err, success, v1

        if not UserInputService.TouchEnabled then
            v1 = rawget(_G, "keybindSystem")

            if v1 and v1.getCurrentPlatform then
                success, err = pcall(v1.getCurrentPlatform, v1)

                if success and err then
                    return err == "pc"
                end
            end

            return UserInputService.PreferredInput == Enum.PreferredInput.KeyboardAndMouse
        end

        if UserInputService.MouseEnabled and not RunService:IsStudio() then
            v1 = rawget(_G, "keybindSystem")

            if v1 and v1.getCurrentPlatform then
                success, err = pcall(v1.getCurrentPlatform, v1)

                if success and err then
                    return err == "pc"
                end
            end

            return UserInputService.PreferredInput == Enum.PreferredInput.KeyboardAndMouse
        end

        return false
    end

    return false
end

local function touchDevice() -- Line: 196; upvalues: UserInputService (val), RunService (val)
    if shared.isMobile then
        return true
    end

    return UserInputService.TouchEnabled
        and (not UserInputService.MouseEnabled or RunService:IsStudio())
end

local function healthColor(a1) -- Line: 203
    if a1 >= 0.5 then
        return Color3.new(math.clamp((1 - a1) * 2, 0, 1), 1, 0)
    end

    return Color3.new(1, math.clamp(a1 * 2, 0, 1), 0)
end

local function make(a1, a2, a3) -- Line: 210
    local v1 = Instance.new(a1)

    for k, v in pairs(a2) do
        v1[k] = v
    end

    v1.Parent = a3

    return v1
end

local function round(a1) -- Line: 219
    local v1 = {CornerRadius = UDim.new(1, 0)}
    local UICorner = Instance.new("UICorner")

    for k, v in pairs(v1) do
        UICorner[k] = v
    end

    UICorner.Parent = a1
end

local function label(a1, a2, a3, a4) -- Line: 223; upvalues: u27 (val), u44 (val)
    local v1 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        TextScaled = true,
        TextWrapped = true,
        Text = "",
        Name = a4 or "Label",
        FontFace = a3 or u27,
        TextColor3 = u44.ink,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        ZIndex = a2,
    }
    local v2 = Instance.new("TextLabel")

    for k, v in pairs(v1) do
        v2[k] = v
    end

    v2.Parent = a1
    local UITextSizeConstraint = Instance.new("UITextSizeConstraint")

    for k2, i in pairs({MinTextSize = 6, MaxTextSize = 14}) do
        UITextSizeConstraint[k2] = i
    end

    UITextSizeConstraint.Parent = v2

    return v2
end

local function fixed(a1, a2, a3, a4) -- Line: 241; upvalues: u27 (val), u44 (val)
    local v1 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Text = "",
        Name = a4 or "Label",
        FontFace = a3 or u27,
        TextColor3 = u44.ink,
        AutomaticSize = Enum.AutomaticSize.X,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Bottom,
        ZIndex = a2,
    }
    local v2 = Instance.new("TextLabel")

    for k, v in pairs(v1) do
        v2[k] = v
    end

    v2.Parent = a1

    return v2
end

local function setSize(a1, a2) -- Line: 256
    local UITextSizeConstraint = a1:FindFirstChildOfClass("UITextSizeConstraint")

    if UITextSizeConstraint and UITextSizeConstraint.MaxTextSize ~= a2 then
        UITextSizeConstraint.MaxTextSize = math.max(a2, 6)
    end
end

local function circle(a1, a2, a3, a4, a5, a6, a7) -- Line: 263
    local v1 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Name = a5,
        AnchorPoint = a7 or Vector2.zero,
        Size = a6 or UDim2.fromScale(1, 1),
        ZIndex = a2,
    }
    local v2 = Instance.new("Frame")

    for k, v in pairs(v1) do
        v2[k] = v
    end

    v2.Parent = a1
    v1 = {CornerRadius = UDim.new(1, 0)}
    local UICorner = Instance.new("UICorner")

    for k2, i in pairs(v1) do
        UICorner[k2] = i
    end

    UICorner.Parent = v2
    local v3 = {
        Thickness = 2,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        BorderStrokePosition = Enum.BorderStrokePosition.Inner,
        Color = a3,
        Transparency = a4,
    }
    v1 = Instance.new("UIStroke")

    for k3, j in pairs(v3) do
        v1[k3] = j
    end

    v1.Parent = v2

    return v1
end

local function arc(a1, a2, a3) -- Line: 282; upvalues: circle (val), u95 (val), u160 (val)
    local new, v1, v2, v3, v4, v5, v6
    local v7 = {
        Name = "Arc",
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(1, 1),
        ZIndex = a2,
    }
    local u190 = Instance.new("Frame")

    for k, v in pairs(v7) do
        u190[k] = v
    end

    u190.Parent = a1
    local u191 = {}
    u191[1] = (circle(u190, a2, a3, u95.track, "Track"))
    local u192 = {}
    local _ipairs = ipairs
    local v8 = a3

    for i, i2 in _ipairs({"Left", "Right"}) do
        v2 = {
            BackgroundTransparency = 1,
            ClipsDescendants = true,
            Name = i2,
            Size = UDim2.fromScale(0.5, 1),
            Position = UDim2.fromScale(if i2 ~= "Right" then 0 else 0.5, 0),
            ZIndex = v9,
        }
        v1 = Instance.new("Frame")

        for k2, j in pairs(v2) do
            v1[k2] = j
        end

        v1.Parent = u190
        v5 = UDim2.fromScale(2, 1)
        new = Vector2.new
        v6 = if i2 ~= "Right" then 0 else 0.5
        v2 = circle(v1, v9, v8, 0, "Ring", v5, new(v6, 0))

        table.insert(u191, v2)

        v4 = {Rotation = if i2 ~= "Left" then 0 else 180, Transparency = u160}
        v3 = Instance.new("UIGradient")

        for k3, k4 in pairs(v4) do
            v3[k3] = k4
        end

        v3.Parent = v2
        u192[i2] = v3
    end

    local u60 = {
        value = -1,
        px = 0,
        thick = 0,
        holder = u190,
        color = v8,
    }

    function u60.set(a1, a2) -- Line: 307; upvalues: u60 (val), u192 (val), u191 (val)
        local v1 = math.clamp(a1, 0, 1)
        local v2 = math.abs(v1 - u60.value)

        if v2 > 0.002 then
            u60.value = v1
            v2 = v1 * 360
            u192.Right.Rotation = math.clamp(v2, 0, 180)
            u192.Left.Rotation = math.clamp(v2, 180, 360)
        end

        if a2 and a2 ~= u60.color then
            u60.color = a2

            for i, v in ipairs(u191) do
                v.Color = a2
            end
        end
    end

    function u60.fit(a1, a2) -- Line: 322; upvalues: u60 (val), u190 (val), u191 (val)
        if u60.px ~= a1 then
            u60.px = a1
            u190.Size = UDim2.fromOffset(a1, a1)
        end

        if u60.thick ~= a2 then
            u60.thick = a2

            for i, v in ipairs(u191) do
                v.Thickness = a2
            end
        end
    end

    return u60
end

local function chipFrame(a1, a2) -- Line: 337; upvalues: u44 (val)
    local v1 = {
        Name = "Chip",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        BackgroundColor3 = u44.deadChip,
        ZIndex = a2,
    }
    local v2 = Instance.new("Frame")

    for k, v in pairs(v1) do
        v2[k] = v
    end

    v2.Parent = a1
    v1 = {CornerRadius = UDim.new(1, 0)}
    local UICorner = Instance.new("UICorner")

    for k2, i in pairs(v1) do
        UICorner[k2] = i
    end

    UICorner.Parent = v2
    local v3 = {
        Name = "Icon",
        BackgroundTransparency = 1,
        Visible = false,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        ScaleType = Enum.ScaleType.Fit,
        ImageColor3 = u44.ink,
        ZIndex = a2 + 1,
    }
    v1 = Instance.new("ImageLabel")

    for k3, j in pairs(v3) do
        v1[k3] = j
    end

    v1.Parent = v2

    return {look = "ok", frame = v2, icon = v1}
end

local function fitArc(a1) -- Line: 359
    local iconPx = a1.iconPx

    if a1.arc then
        local ring = a1.ring or a1.frame.AbsoluteSize.X
        local v1 = math.max(2, (math.round(ring * 0.09)))

        a1.arc.fit(ring, v1)

        if iconPx and a1.arc.holder.Visible then
            iconPx = math.min(iconPx, ring - v1 * 2 - 2)
        end
    end

    if iconPx then
        local v2 = UDim2.fromOffset(iconPx, iconPx)

        if a1.icon.Size ~= v2 then
            a1.icon.Size = v2
        end
    end
end

local function showArc(a1, a2) -- Line: 377; upvalues: arc (val), u44 (val), fitArc (val)
    if not a2 then
        if a1.arc and a1.arc.holder.Visible then
            a1.arc.holder.Visible = false
            fitArc(a1)
        end

        return
    end

    if not a1.arc then
        a1.arc = arc(a1.frame, a1.frame.ZIndex + 2, u44.ink)
    end

    if not a1.arc.holder.Visible or a1.arc.px == 0 then
        a1.arc.holder.Visible = true
        fitArc(a1)
    end

    a1.arc.set(a2)
end

local function readoutPanel(a1, a2)
    -- Line: 393
    -- upvalues: fixed (val), u32 (val), u27 (val), u44 (val), label (val), u95 (val), ReplicatedStorage (val)
    -- upvalues: lightMode (val)
    local v1
    local v2 = Instance.new("Frame")

    for k, v in pairs({
        Name = "RingReadout",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Visible = false,
        ZIndex = a2,
    }) do
        v2[k] = v
    end

    v2.Parent = a1
    local v3 = {Name = "SpeedRow", BackgroundTransparency = 1, ZIndex = a2 + 1}
    local v4 = Instance.new("Frame")

    for k2, i in pairs(v3) do
        v4[k2] = i
    end

    v4.Parent = v2
    local v5 = {
        FillDirection = Enum.FillDirection.Horizontal,
        HorizontalAlignment = Enum.HorizontalAlignment.Right,
        VerticalAlignment = Enum.VerticalAlignment.Bottom,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, 4),
    }
    v3 = Instance.new("UIListLayout")

    for k3, j in pairs(v5) do
        v3[k3] = j
    end

    v3.Parent = v4
    v5 = fixed(v4, a2 + 1, u32, "Speed")
    v5.TextXAlignment = Enum.TextXAlignment.Right
    v5.RichText = true
    v5.LayoutOrder = 1
    local v6 = fixed(v4, a2 + 1, u27, "Unit")
    v6.TextColor3 = u44.soft
    v6.LayoutOrder = 2
    local v7 = {
        Name = "CruiseBox",
        BackgroundTransparency = 1,
        LayoutOrder = 3,
        Visible = false,
        ZIndex = a2 + 1,
    }
    local v8 = Instance.new("Frame")

    for k4, k5 in pairs(v7) do
        v8[k4] = k5
    end

    v8.Parent = v4
    local v9 = {
        Name = "Cruise",
        BackgroundTransparency = 1,
        ScaleType = Enum.ScaleType.Fit,
        ImageColor3 = u44.soft,
        Size = UDim2.fromScale(1, 1),
        ZIndex = a2 + 1,
    }
    v7 = Instance.new("ImageLabel")

    for k6, n in pairs(v9) do
        v7[k6] = n
    end

    v7.Parent = v8
    v9 = label(v2, a2 + 1, u27, "Gear")
    v9.RichText = true
    local v10 = label(v2, a2 + 1, u32, "Ammo")

    for i2, m in ipairs({v9, v10}) do
        m.TextXAlignment = Enum.TextXAlignment.Right
    end

    local v11 = {
        Name = "Strip",
        BorderSizePixel = 0,
        ClipsDescendants = true,
        Visible = false,
        BackgroundColor3 = u44.ink,
        BackgroundTransparency = u95.strip,
        ZIndex = a2 + 1,
    }
    local v12 = Instance.new("Frame")

    for k7, i5 in pairs(v11) do
        v12[k7] = i5
    end

    v12.Parent = v2
    v11 = {CornerRadius = UDim.new(0, 2)}
    local UICorner = Instance.new("UICorner")

    for k8, i6 in pairs(v11) do
        UICorner[k8] = i6
    end

    UICorner.Parent = v12
    local v13 = {Name = "Fill", BorderSizePixel = 0}
    local THEME = ReplicatedStorage:FindFirstChild("THEME")
    local Value = THEME and THEME.Value or Color3.fromRGB(189, 203, 255)
    local v14 = lightMode()

    if not v14 then
        v1 = Value
    elseif v14.enabled() then
        local success, err = pcall(v14.tone, Value, "ink")
        v1 = if not success then Value else if err == nil then Value else err
    else
        v1 = Value
    end

    v13.BackgroundColor3 = v1
    v13.Size = UDim2.fromScale(1, 1)
    v13.ZIndex = a2 + 2
    v11 = Instance.new("Frame")

    for k9, i7 in pairs(v13) do
        v11[k9] = i7
    end

    v11.Parent = v12

    return {
        speedSize = 0,
        unitSize = 0,
        speedRow = 0,
        unitRow = 0,
        inner = 0,
        frame = v2,
        row = v4,
        list = v3,
        speed = v5,
        unit = v6,
        cruise = v7,
        cruiseBox = v8,
        gear = v9,
        ammo = v10,
        strip = v12,
        fill = v11,
    }
end

local function radarIcon(a1) -- Line: 474
    local v1 = a1:GetAttribute("Search") == true
    local v2 = a1:GetAttribute("Track") == true

    if v1 and v2 then
        return "rbxassetid://13898626686"
    end

    if v2 then
        return "rbxassetid://13898605303"
    end

    return "rbxassetid://13898605461"
end

local function ratioOf(a1) -- Line: 484
    local v1 = a1:GetAttribute("Health")
    local Attribute = a1:GetAttribute("TotalHealth")

    if type(v1) == "number" and type(Attribute) == "number" and not (Attribute <= 0) then
        return (math.clamp(v1 / Attribute, 0, 1))
    end

    return nil
end

local function sideOf(a1, a2) -- Line: 492
    local Name = a1.Name

    if Name:find("Left") then
        return "L"
    end

    if Name:find("Right") then
        return "R"
    end

    if a2 and a1:IsA("BasePart") then
        if a2.CFrame:PointToObjectSpace(a1.Position).X < 0 then
            return "L"
        end

        return "R"
    end

    return "L"
end

local function inTurret(a1, a2) -- Line: 505
    local Turret = a2 and a2:FindFirstChild("Turret")
    local Gun = a2 and a2:FindFirstChild("Gun")

    return Turret and a1:IsDescendantOf(Turret) or Gun and a1:IsDescendantOf(Gun) or false
end

local function buildGroups(a1)
    -- Line: 511
    -- upvalues: u123 (val), u108 (val), sideOf (val), u126 (val), u127 (val), u133 (val), u136 (val)
    local Attribute, Gun, Name, both, chassis, key, v1, v2, v3, v4, v5, v6
    local u382 = {}

    local function add(a1, a2, a3, a4) -- Line: 513; upvalues: u382 (val)
        local v1 = u382[a1]

        if not v1 then
            u382[a1] = {key = a1, parts = {}, icon = a3, ids = {}}
        end

        table.insert(v1.parts, a2)

        v1.ids[a4 or a3] = true
    end

    local hullNode = a1.hullNode
    local _ipairs = ipairs
    local modulesAttr = a1.modulesAttr or {}

    for i, v in _ipairs(modulesAttr) do
        v1 = v:GetAttribute("Health")
        Attribute = v:GetAttribute("TotalHealth")

        if if type(v1) ~= "number" or type(Attribute) ~= "number" then
            nil
        else
            if not (Attribute <= 0) then math.clamp(v1 / Attribute, 0, 1) else nil then
            Name = v.Name
            v1 = u123[Name]

            if v1 then
                key = v1.key
                v2 = u108[v1.key]

                add(key, v, v2, v1.id)
            elseif Name == "Left Track" or Name == "Right Track" then
                add(Name, v, u108[Name])
            elseif Name:find("Wheel") or v:GetAttribute("SteerType") ~= nil then
                add("Wheel" .. sideOf(v, hullNode), v, "rbxassetid://7830567361")
            elseif Name == "Radar" then
                v3 = v:GetAttribute("Search") == true
                v4 = v:GetAttribute("Track") == true
                both = if not v3 then
                    if not v4 then u126.search else u126.track
                else
                    if not v4 then
                        if not v4 then u126.search else u126.track
                    else
                        u126.both

                add(Name, v, both)
            elseif u108[Name] then
                add(Name, v, u108[Name])
            end
        end
    end

    local v7 = {}
    local v8 = {}

    for i2, i3 in ipairs(u127) do
        if u382[i3] then
            table.insert(v7, u382[i3])
        end
    end

    for i4, j in ipairs(u133) do
        if u382[j] then
            table.insert(v8, u382[j])
        end
    end

    for i5, k in ipairs(u136) do
        v6 = u382[k]

        if v6 then
            v2 = v6.parts[1]
            chassis = a1.chassis
            v5 = chassis and chassis:FindFirstChild("Turret")
            Gun = chassis and chassis:FindFirstChild("Gun")

            table.insert((v5 and v2:IsDescendantOf(v5) or Gun and v2:IsDescendantOf(Gun) or false) and v7 or v8, v6)
        end
    end

    local v9 = {}
    local WheelR = u382["Right Track"] or u382.WheelR
    local WheelL = u382["Left Track"] or u382.WheelL

    if WheelR then
        table.insert(v9, WheelR)
    end

    for n = #v7, 1, -1 do
        table.insert(v9, v7[n])
    end

    if WheelL then
        table.insert(v9, WheelL)
    end

    for m = #v8, 1, -1 do
        table.insert(v9, v8[m])
    end

    return v9
end

local function spinnerProgress() -- Line: 575
    local v1
    local v2 = {}
    local v3 = {}
    local repairSpinners = shared.repairSpinners

    if not repairSpinners then
        return v2, v3
    end

    for k, v in pairs(repairSpinners) do
        if k.Parent and v.right and v.left then
            v1 = math.clamp((v.right.Rotation + v.left.Rotation - 180) / 360, 0, 1)

            if v.id then
                if v2[v.id] == nil or v2[v.id] < v1 then
                    v2[v.id] = v1
                end
            end

            if v3[k.Name] == nil or v3[k.Name] < v1 then
                v3[k.Name] = v1
            end
        end
    end

    return v2, v3
end

local function speedParts(a1) -- Line: 595
    local v1 = a1:match("^%s*(%a+)%s*:")
    local v2 = a1:match(":%s*(%-?%d+)") or a1:match("(%-?%d+)") or "0"
    local v3 = a1:match("/%s*(%-?%d+)")

    if not v1 then
        v1 = if shared.metric ~= false then "KPH" else "MPH"
    end

    return v2, (v1:upper()), v3
end

local function afterColon(a1) -- Line: 605
    return a1:match(":%s*(.-)%s*$") or a1
end

local function place(a1, a2, a3, a4, a5, a6) -- Line: 610
    local v1 = UDim2.fromOffset(math.round(a3 - a2.x), (math.round(a4 - a2.y)))
    local v2 = UDim2.fromOffset(math.max(math.round(a5), 0), (math.max(math.round(a6), 0)))

    if a1.AnchorPoint ~= Vector2.zero then
        a1.AnchorPoint = Vector2.zero
    end

    if a1.Position ~= v1 then
        a1.Position = v1
    end

    if a1.Size ~= v2 then
        a1.Size = v2
    end
end

local function padOf(a1) -- Line: 624
    local UIPadding = a1 and a1:FindFirstChildOfClass("UIPadding")
    local v1 = {x = UIPadding and UIPadding.PaddingLeft.Offset or 0}
    v1.y = UIPadding and UIPadding.PaddingTop.Offset or 0

    return v1
end

local function alive() -- Line: 632; upvalues: u161 (ref)
    local v1 = false

    if u161 ~= nil then
        v1 = false

        if u161.gui ~= nil then
            v1 = false

            if u161.gui.Parent ~= nil then
                v1 = false

                if u161.ring ~= nil then
                    v1 = u161.ring.Parent ~= nil
                end
            end
        end
    end

    return v1
end

function u0.mounted() -- Line: 636; upvalues: u161 (ref)
    local v1 = false

    if u161 ~= nil then
        v1 = false

        if u161.gui ~= nil then
            v1 = false

            if u161.gui.Parent ~= nil then
                v1 = false

                if u161.ring ~= nil then
                    v1 = u161.ring.Parent ~= nil
                end
            end
        end
    end

    return v1
end

function u0.setBarBlocks(a1) -- Line: 640; upvalues: u162 (ref)
    u162 = a1
end

function u0.unmount() -- Line: 644; upvalues: u161 (ref)
    if u161 then
        for i, v in ipairs(u161.conns) do
            v:Disconnect()
        end

        table.clear(u161.conns)

        for i2, i3 in ipairs(u161.owned) do
            if i3.Parent then
                i3:Destroy()
            end
        end
    end

    u161 = nil
end

local function measure(a1, a2, a3, a4) -- Line: 659
    local measure = a1.measure
    measure.FontFace = a3
    measure.TextSize = a4
    measure.Text = a2

    return measure.TextBounds.X + 2
end

local function digitShape(a1) -- Line: 667
    return (string.gsub(a1, "%d", "8"))
end

local function ammoShape(a1) -- Line: 671
    return a1.ammoMax and a1.ammoMax .. "/" .. a1.ammoMax or "88/88"
end

local function ammoReserve(a1, a2) -- Line: 675; upvalues: u32 (val)
    local v1 = string.gsub(a1.ammoMax and a1.ammoMax .. "/" .. a1.ammoMax or "88/88", "%d", "8")
    local measure = a1.measure
    measure.FontFace = u32
    measure.TextSize = a2
    measure.Text = v1
    local v2 = measure.TextBounds.X + 2
    local measure_2 = a1.measure
    measure_2.FontFace = u32
    measure_2.TextSize = a2
    measure_2.Text = "888/888"

    return (math.min(v2, measure_2.TextBounds.X + 2))
end

local function rackInline(a1) -- Line: 679
    local v1 = true

    if a1.rackMode ~= "full" then
        v1 = a1.rackMode == "slim"
    end

    return v1
end

local function rackDims(a1, a2, a3) -- Line: 683; upvalues: u32 (val)
    local v1 = math.max(a3, 14)
    local v2 = math.max(2, (math.round(a2 * 0.15)))
    local v3 = string.gsub(tostring(a1.rackMax or 8), "%d", "8")
    local measure = a1.measure
    measure.FontFace = u32
    measure.TextSize = a2
    measure.Text = v3
    local v4 = measure.TextBounds.X + 2
    v3 = a1.rackMode == "full"
    local v5 = {ring = v1}
    v5.thick = math.max(2, (math.round(v1 * 0.09)))
    v5.pad = v2
    v5.count = v4
    v5.w = v3 and v1 + v2 + v4 or v1
    v5.gap = math.max(4, (math.round(a2 * 0.45)))

    return v5
end

local function rackSpan(a1, a2, a3) -- Line: 698; upvalues: rackDims (val), u32 (val)
    local v1 = rackDims(a1, a2, a3)
    local v2 = string.gsub(a1.ammoMax and a1.ammoMax .. "/" .. a1.ammoMax or "88/88", "%d", "8")
    local measure = a1.measure
    measure.FontFace = u32
    measure.TextSize = a2
    measure.Text = v2
    local v3 = measure.TextBounds.X + 2
    local measure_2 = a1.measure
    measure_2.FontFace = u32
    measure_2.TextSize = a2
    measure_2.Text = "888/888"

    return (math.ceil((math.min(v3, measure_2.TextBounds.X + 2)) + v1.gap + v1.w))
end

local function placeRack(a1, a2, a3, a4, a5) -- Line: 703; upvalues: rackDims (val), u32 (val)
    local v1 = rackDims(a1, a5, a4)
    local v2 = string.gsub(a1.ammoMax and a1.ammoMax .. "/" .. a1.ammoMax or "88/88", "%d", "8")
    local measure = a1.measure
    measure.FontFace = u32
    measure.TextSize = a5
    measure.Text = v2
    local v3 = measure.TextBounds.X + 2
    local measure_2 = a1.measure
    measure_2.FontFace = u32
    measure_2.TextSize = a5
    measure_2.Text = "888/888"
    local v4 = math.max(0, a3 - math.min(v3, measure_2.TextBounds.X + 2) - v1.gap - v1.w)

    if a1.rack.Parent ~= a2 then
        a1.rack.Parent = a2
    end

    a1.rack.Position = UDim2.fromOffset(math.floor(v4), (math.round((a4 - v1.ring) / 2)))
    a1.rack.Size = UDim2.fromOffset(v1.w, v1.ring)
    a1.rackRing.Size = UDim2.fromOffset(v1.ring, v1.ring)

    a1.rackArc.fit(v1.ring, v1.thick)

    v4 = v1.ring - 2 * v1.thick - 2
    a1.rackIcon.Size = UDim2.fromOffset(v4, v4)
    a1.rackCount.Visible = a1.rackMode == "full"
    a1.rackCount.Position = UDim2.fromOffset(v1.ring + v1.pad, 0)
    a1.rackCount.Size = UDim2.fromOffset(math.ceil(v1.count), v1.ring)
    a1.rackCount.TextSize = a5

    return v1
end

local function rackClear(a1, a2, a3, a4, a5, a6) -- Line: 722; upvalues: u32 (val)
    local v1, v2
    local v3 = -a3 / 2
    local v4 = v3 + a2.ring / 2
    local u11 = a5 * 0.4

    local function far(a1, a2) -- Line: 726; upvalues: a4 (val), u11 (val)
        local v1 = math.max(math.abs(a1), (math.abs(a2)))
        local v2 = (math.abs(a4)) + u11

        return (math.sqrt(v1 * v1 + v2 * v2))
    end

    if a6 < (math.sqrt(v4 * v4 + a4 * a4)) + a2.ring / 2 then
        return false
    end

    if a1.rackMode == "full" then
        local v5 = v3 + a2.ring + a2.pad
        v1 = v3 + a2.w
        v4 = math.max(math.abs(v5), (math.abs(v1)))
        v2 = math.abs(a4) + u11

        if a6 < math.sqrt(v4 * v4 + v2 * v2) then
            return false
        end
    end

    v2 = a3 / 2
    local v6 = string.gsub(a1.ammoMax and a1.ammoMax .. "/" .. a1.ammoMax or "88/88", "%d", "8")
    local measure = a1.measure
    measure.FontFace = u32
    measure.TextSize = a5
    measure.Text = v6
    local v7 = measure.TextBounds.X + 2
    local measure_2 = a1.measure
    measure_2.FontFace = u32
    measure_2.TextSize = a5
    measure_2.Text = "888/888"
    v1 = v2 - math.min(v7, measure_2.TextBounds.X + 2)
    v2 = a3 / 2
    local v8 = math.max(math.abs(v1), (math.abs(v2)))
    v7 = math.abs(a4) + u11

    return math.sqrt(v8 * v8 + v7 * v7) <= a6
end

local function fitRackChip(a1) -- Line: 740
    if not a1.arc then
        return
    end

    local ring = a1.ring or a1.frame.AbsoluteSize.X
    local v1 = math.max(2, (math.round(ring * 0.09)))

    a1.arc.fit(ring, v1)

    local v2 = math.max(4, ring - v1 * 2 - 2)
    a1.icon.Size = UDim2.fromOffset(v2, v2)
end

local function speedWidth(a1, a2, a3) -- Line: 751; upvalues: u32 (val)
    local measure = a1.measure
    measure.FontFace = u32
    measure.TextSize = a3
    measure.Text = a2
    local v1 = measure.TextBounds.X + 2
    local measure_2 = a1.measure
    measure_2.FontFace = u32
    measure_2.TextSize = a3
    measure_2.Text = "88"

    return (math.max(v1, measure_2.TextBounds.X + 2))
end

local function targetWidth(a1, a2, a3) -- Line: 755; upvalues: u32 (val)
    if not a2 then
        return 0
    end

    local v1 = "/" .. a2
    local measure = a1.measure
    measure.FontFace = u32
    measure.TextSize = a3
    measure.Text = v1
    local v2 = measure.TextBounds.X + 2
    local measure_2 = a1.measure
    measure_2.FontFace = u32
    measure_2.TextSize = a3
    measure_2.Text = "/88"

    return math.max(v2, measure_2.TextBounds.X + 2) - 2
end

local function rowFit(a1, a2, a3) -- Line: 762; upvalues: u32 (val), u27 (val)
    local v1, v2, v3, v4, v5
    local Offset = a2.list.Padding.Offset
    local v6 = math.max(8, (math.round(a2.speedSize * 0.6)))

    local function width(a1_2)
        -- Line: 766
        -- upvalues: a1 (val), a2 (val), u32 (upval), a3 (val), Offset (val), u27 (upval)
        local v1
        local speedShape = a2.speedShape
        local main = a1_2.main
        local v2 = u32
        local measure = a1.measure
        measure.FontFace = v2
        measure.TextSize = main
        measure.Text = speedShape
        local v3 = measure.TextBounds.X + 2
        local v4 = u32
        local measure_2 = a1.measure
        measure_2.FontFace = v4
        measure_2.TextSize = main
        measure_2.Text = "88"
        local v5 = math.max(v3, measure_2.TextBounds.X + 2)
        local sub = a1_2.sub

        if a3 then
            v4 = "/" .. a3
            local v6 = u32
            local measure_3 = a1.measure
            measure_3.FontFace = v6
            measure_3.TextSize = sub
            measure_3.Text = v4
            v2 = measure_3.TextBounds.X + 2
            v6 = u32
            local measure_4 = a1.measure
            measure_4.FontFace = v6
            measure_4.TextSize = sub
            measure_4.Text = "/88"
            v1 = math.max(v2, measure_4.TextBounds.X + 2) - 2
        else
            v1 = 0
        end

        local v7 = v5 + v1

        if a1_2.unitOn then
            local Text = a2.unit.Text
            v3 = u27
            local unit_2 = a1_2.unit
            local measure_5 = a1.measure
            measure_5.FontFace = v3
            measure_5.TextSize = unit_2
            measure_5.Text = Text
            v7 = v7 + (Offset + (measure_5.TextBounds.X + 2))
        end

        if a1_2.arrow then
            v7 = v7 + (Offset + math.max(8, a1_2.unit))
        end

        return v7
    end

    local v7 = math.max(8, (math.round(v6 * 0.8)))

    for i, v in ipairs(
        a3 and {{true, true}, {false, true}, {false, false}} or {{true, false}}
    ) do
        v1 = v[1]
        v2 = v1 and a3 and v7 or 8
        v3 = {
            main = a2.speedSize,
            sub = v6,
            unit = a2.unitSize,
            unitOn = v1,
            arrow = v[2],
        }

        while true do
            if (width(v3)) <= a2.inner then
                break
            end

            if v3.sub <= v2 and v3.unit <= 8 then
                break
            end

            v4 = math.max(v2, v3.sub - 1)
            v5 = math.max(8, v3.unit - 1)
            v3.sub = v4
            v3.unit = v5
        end

        return v3
    end

    local v8 = {
        sub = 8,
        unit = 8,
        arrow = false,
        main = a2.speedSize,
        unitOn = a3 == nil,
    }

    while 11 < v8.main do
        if not (a2.inner < (width(v8))) then
            break
        end

        v8.main = v8.main - 1
    end

    return v8
end

local function fitSpeedRow(a1) -- Line: 799; upvalues: u32 (val), rowFit (val), u27 (val), u44 (val)
    local panel = a1.panel

    if not (panel.inner <= 0) and not (panel.speedSize <= 0) then
        local v1, v2
        local v3 = string.gsub(panel.value or "0", "%d", "8")

        if v3 == panel.speedShape then
            panel.shrinkAt = nil
        else
            if not panel.speedShape then
                v1 = 0
            else
                local speedShape = panel.speedShape
                local speedSize = panel.speedSize
                local measure = a1.measure
                measure.FontFace = u32
                measure.TextSize = speedSize
                measure.Text = speedShape
                v2 = measure.TextBounds.X + 2
                local measure_2 = a1.measure
                measure_2.FontFace = u32
                measure_2.TextSize = speedSize
                measure_2.Text = "88"
                v1 = math.max(v2, measure_2.TextBounds.X + 2) or 0
            end

            local speedSize_2 = panel.speedSize
            local measure_3 = a1.measure
            measure_3.FontFace = u32
            measure_3.TextSize = speedSize_2
            measure_3.Text = v3
            v2 = measure_3.TextBounds.X + 2
            local measure_4 = a1.measure
            measure_4.FontFace = u32
            measure_4.TextSize = speedSize_2
            measure_4.Text = "88"

            if v1 <= math.max(v2, measure_4.TextBounds.X + 2) then
                panel.speedShape = v3
                panel.shrinkAt = nil
            elseif not panel.shrinkAt then
                panel.shrinkAt = os.clock() + 1
            elseif panel.shrinkAt <= (os.clock()) then
                panel.speedShape = v3
                panel.shrinkAt = nil
            end
        end

        v3 = panel.target and string.gsub(panel.target, "%d", "8") or nil
        local concat = table.concat
        local v4 = {
            panel.speedShape,
            v3 or "",
            panel.unit.Text,
            panel.inner,
            panel.speedSize,
            panel.unitSize,
        }
        v1 = concat(v4, "|")

        if v1 ~= panel.fitKey then
            local v5
            panel.fitKey = v1
            v4 = rowFit(a1, panel, v3)
            panel.fit = v4
            local speedShape_2 = panel.speedShape
            local main = v4.main
            local measure_5 = a1.measure
            measure_5.FontFace = u32
            measure_5.TextSize = main
            measure_5.Text = speedShape_2
            local v6 = measure_5.TextBounds.X + 2
            local measure_6 = a1.measure
            measure_6.FontFace = u32
            measure_6.TextSize = main
            measure_6.Text = "88"
            v2 = math.max(v6, measure_6.TextBounds.X + 2)
            local sub = v4.sub

            if v3 then
                local v7 = "/" .. v3
                local measure_7 = a1.measure
                measure_7.FontFace = u32
                measure_7.TextSize = sub
                measure_7.Text = v7
                v6 = measure_7.TextBounds.X + 2
                local measure_8 = a1.measure
                measure_8.FontFace = u32
                measure_8.TextSize = sub
                measure_8.Text = "/88"
                v5 = math.max(v6, measure_8.TextBounds.X + 2) - 2
            else
                v5 = 0
            end

            panel.speedWide = math.ceil(v2 + v5)
            local Text = panel.unit.Text
            local unit_2 = v4.unit
            local measure_9 = a1.measure
            measure_9.FontFace = u27
            measure_9.TextSize = unit_2
            measure_9.Text = Text
            panel.unitWide = math.ceil(measure_9.TextBounds.X + 2)
            panel.icon = math.max(8, v4.unit)
        end

        local fit = panel.fit
        v3 = panel.value or ""

        if panel.target then
            v3 = v3
                .. "<font size=\""
                    .. fit.sub
                        .. "\" color=\"#"
                            .. (u44.soft:ToHex()) .. "\">/" .. panel.target .. "</font>"
        end

        if panel.speed.Text ~= v3 then
            panel.speed.Text = v3
        end

        if panel.speed.TextSize ~= fit.main then
            panel.speed.TextSize = fit.main
        end

        v3 = UDim2.fromOffset(panel.speedWide, panel.speedRow)

        if panel.speed.Size ~= v3 then
            panel.speed.Size = v3
        end

        if panel.unit.Visible ~= fit.unitOn then
            panel.unit.Visible = fit.unitOn
        end

        if panel.unit.TextSize ~= fit.unit then
            panel.unit.TextSize = fit.unit
        end

        v3 = UDim2.fromOffset(panel.unitWide, panel.unitRow)

        if panel.unit.Size ~= v3 then
            panel.unit.Size = v3
        end

        v3 = UDim2.fromOffset(panel.icon, panel.icon)

        if panel.cruiseBox.Size ~= v3 then
            panel.cruiseBox.Size = v3
        end

        local arrow = false

        if panel.target ~= nil then
            arrow = fit.arrow
        end

        if panel.cruiseBox.Visible ~= arrow then
            panel.cruiseBox.Visible = arrow
        end
    end
end

function u0.mount(a1)
    -- Line: 863
    -- upvalues: u0 (val), palette (val), u44 (val), u95 (val), label (val), u27 (val), u32 (val)
    -- upvalues: ReplicatedStorage (val), lightMode (val), readoutPanel (val), u37 (val), arc (val), LocalPlayer (val)
    -- upvalues: u42 (val), chipFrame (val), u161 (ref), fitSpeedRow (val), u107 (ref)
    local v1, v2
    u0.unmount()
    palette()

    local u1031 = nil
    local v3 = nil
    local v4 = {}
    local v5 = {}

    for i, v in ipairs(a1) do
        if typeof(v) == "Instance" then
            v1 = v:FindFirstAncestorWhichIsA("LayerCollector")

            if v1 then
                if not u1031 then
                    u1031 = v1
                elseif v1 ~= u1031 and not v3 then
                    v3 = v1
                end
            end

            if not v:IsA("ViewportFrame") then
                table.insert(v5, v)
            else
                table.insert(v4, v)
            end
        end
    end

    if not u1031 then
        return
    end

    local v6 = v3 or u1031
    local u25 = {
        on = true,
        scale = 1,
        textScale = 1,
        clock = 0,
        gui = u1031,
        gui2 = v6,
        viewports = v4,
        hide = v5,
    }
    u25.conns = {}
    u25.owned = {}
    u25.chips = {}
    u25.items = {}
    u25.shown = {}
    local v7 = {
        Name = "RingBand",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Image = "rbxassetid://75446755951102",
        ZIndex = -20,
        ImageColor3 = u44.band,
        ImageTransparency = u95.band,
    }
    local v8 = Instance.new("ImageLabel")

    for k, i2 in pairs(v7) do
        v8[k] = i2
    end

    v8.Parent = v6
    u25.bg = v8
    v7 = {
        Name = "RingDisc",
        BorderSizePixel = 0,
        ZIndex = -15,
        BackgroundColor3 = u44.disc,
        BackgroundTransparency = u95.disc,
    }
    v8 = Instance.new("Frame")

    for k2, j in pairs(v7) do
        v8[k2] = j
    end

    v8.Parent = v6
    u25.disc = v8
    local disc = u25.disc
    v7 = {CornerRadius = UDim.new(1, 0)}
    v6 = Instance.new("UICorner")

    for k3, k4 in pairs(v7) do
        v6[k3] = k4
    end

    v6.Parent = disc
    local v9 = u1031
    v8 = Instance.new("Frame")

    for k5, n in pairs({Name = "RingBlock", BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = -30}) do
        v8[k5] = n
    end

    v8.Parent = v9
    u25.block = v8
    v9 = u1031
    v8 = Instance.new("Frame")

    for k6, m in pairs({Name = "RingChips", BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 2}) do
        v8[k6] = m
    end

    v8.Parent = v9
    u25.ring = v8
    v9 = u1031
    v8 = Instance.new("Frame")

    for k7, i5 in pairs({
        Name = "RingCore",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Visible = false,
        ZIndex = 3,
    }) do
        v8[k7] = i5
    end

    v8.Parent = v9
    u25.core = v8
    v7 = {
        Name = "Stack",
        BackgroundTransparency = 1,
        ZIndex = 4,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(1, 1),
    }
    local core = u25.core
    v8 = Instance.new("Frame")

    for k8, i6 in pairs(v7) do
        v8[k8] = i6
    end

    v8.Parent = core
    u25.stack = v8
    v7 = {
        FillDirection = Enum.FillDirection.Vertical,
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        SortOrder = Enum.SortOrder.LayoutOrder,
    }
    local stack = u25.stack
    v8 = Instance.new("UIListLayout")

    for k9, i7 in pairs(v7) do
        v8[k9] = i7
    end

    v8.Parent = stack
    u25.stackList = v8
    u25.cGear = label(u25.stack, 4, u27, "Gear")
    u25.cGear.RichText = true
    u25.cGear.LayoutOrder = 1
    u25.cSpeed = label(u25.stack, 4, u32, "Speed")
    u25.cSpeed.RichText = true
    u25.cSpeed.LayoutOrder = 2
    u25.cUnit = label(u25.stack, 4, u27, "Unit")
    u25.cUnit.TextColor3 = u44.soft
    u25.cUnit.LayoutOrder = 3
    u25.cAmmo = label(u25.stack, 4, u32, "Ammo")
    u25.cAmmo.LayoutOrder = 4
    v7 = {
        Name = "Strip",
        BorderSizePixel = 0,
        ClipsDescendants = true,
        LayoutOrder = 5,
        Visible = false,
        ZIndex = 4,
        BackgroundColor3 = u44.ink,
        BackgroundTransparency = u95.strip,
    }
    local stack_2 = u25.stack
    v8 = Instance.new("Frame")

    for k10, i8 in pairs(v7) do
        v8[k10] = i8
    end

    v8.Parent = stack_2
    u25.cStrip = v8
    v8 = {CornerRadius = UDim.new(0, 2)}
    local cStrip = u25.cStrip
    v5 = Instance.new("UICorner")

    for k11, i9 in pairs(v8) do
        v5[k11] = i9
    end

    v5.Parent = cStrip
    v7 = {Name = "Fill", BorderSizePixel = 0, ZIndex = 5}
    v4 = ReplicatedStorage:FindFirstChild("THEME")
    local Value = v4 and v4.Value or Color3.fromRGB(189, 203, 255)
    v1 = lightMode()

    if not v1 then
        v9 = Value
    elseif v1.enabled() then
        local success, err = pcall(v1.tone, Value, "ink")
        v9 = if not success then Value else if err == nil then Value else err
    else
        v9 = Value
    end

    v7.BackgroundColor3 = v9
    v7.Size = UDim2.fromScale(1, 1)
    local cStrip_2 = u25.cStrip
    v8 = Instance.new("Frame")

    for k12, i10 in pairs(v7) do
        v8[k12] = i10
    end

    v8.Parent = cStrip_2
    u25.cFill = v8

    for i3, i11 in ipairs({u25.cGear, u25.cSpeed, u25.cUnit, u25.cAmmo}) do
        i11.TextXAlignment = Enum.TextXAlignment.Center
    end

    u25.panel = readoutPanel(u1031, 3)
    local ammo = u25.panel.ammo
    v8 = Instance.new("Frame")

    for k13, i12 in pairs({
        Name = "ReadyRack",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Visible = false,
        ZIndex = 5,
    }) do
        v8[k13] = i12
    end

    v8.Parent = ammo
    u25.rack = v8
    local rack = u25.rack
    v8 = Instance.new("Frame")

    for k14, i13 in pairs({Name = "Shell", BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 5}) do
        v8[k14] = i13
    end

    v8.Parent = rack
    u25.rackRing = v8
    v7 = {
        Name = "Icon",
        BackgroundTransparency = 1,
        Image = "rbxassetid://76247478027630",
        Rotation = 45,
        ZIndex = 5,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        ImageRectSize = u37,
        ImageColor3 = u44.ink,
        ScaleType = Enum.ScaleType.Fit,
    }
    local rackRing = u25.rackRing
    v8 = Instance.new("ImageLabel")

    for k15, i14 in pairs(v7) do
        v8[k15] = i14
    end

    v8.Parent = rackRing
    u25.rackIcon = v8
    local rackRing_2 = u25.rackRing
    local Warnings = LocalPlayer.PlayerGui:FindFirstChild("Warnings")
    local Ammo = Warnings and Warnings:FindFirstChild("Ammo")
    local TextColor3 = Ammo and Ammo:IsA("TextLabel") and Ammo.TextColor3 or u42
    local v10 = lightMode()

    if not v10 then
        v2 = TextColor3
    elseif v10.enabled() then
        local success_2, err_2 = pcall(v10.tone, TextColor3, "ink")
        v2 = if not success_2 then TextColor3 else if err_2 == nil then TextColor3 else err_2
    else
        v2 = TextColor3
    end

    u25.rackArc = arc(rackRing_2, 6, v2)
    u25.rackArc.holder.Visible = false
    v7 = {
        Name = "Count",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Text = "",
        ZIndex = 5,
        FontFace = u32,
        TextColor3 = u44.ink,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
    }
    local rack_2 = u25.rack
    v8 = Instance.new("TextLabel")

    for k16, i15 in pairs(v7) do
        v8[k16] = i15
    end

    v8.Parent = rack_2
    u25.rackCount = v8
    v7 = {
        Name = "RingMeasure",
        BackgroundTransparency = 1,
        TextTransparency = 1,
        TextStrokeTransparency = 1,
        TextWrapped = false,
        Text = "",
        Position = UDim2.fromOffset(-4000, -4000),
        Size = UDim2.fromOffset(2000, 200),
    }
    v9 = u1031
    v8 = Instance.new("TextLabel")

    for k17, i16 in pairs(v7) do
        v8[k17] = i16
    end

    v8.Parent = v9
    u25.measure = v8
    u25.fire = chipFrame(u25.ring, 3)
    u25.fire.frame.Name = "Fire"
    u25.fire.icon.Image = "rbxassetid://9444520689"
    u25.crewChip = chipFrame(u25.ring, 3)
    u25.crewChip.frame.Name = "CrewDown"
    u25.rackChip = chipFrame(u25.ring, 3)
    u25.rackChip.frame.Name = "RackChip"
    u25.rackChip.frame.Visible = false
    u25.rackChip.icon.Image = "rbxassetid://76247478027630"
    u25.rackChip.icon.ImageRectSize = u37
    u25.rackChip.icon.Rotation = 45
    u25.rackChip.icon.Visible = true
    local rackChip = u25.rackChip
    local frame = u25.rackChip.frame
    local Warnings_2 = LocalPlayer.PlayerGui:FindFirstChild("Warnings")
    local Ammo_2 = Warnings_2 and Warnings_2:FindFirstChild("Ammo")
    local TextColor3_2 = Ammo_2 and Ammo_2:IsA("TextLabel") and Ammo_2.TextColor3 or u42
    local v11 = lightMode()

    if not v11 then
        v1 = TextColor3_2
    elseif v11.enabled() then
        local success_3, err_3 = pcall(v11.tone, TextColor3_2, "ink")
        v1 = if not success_3 then TextColor3_2 else if err_3 == nil then TextColor3_2 else err_3
    else
        v1 = TextColor3_2
    end

    rackChip.arc = arc(frame, 5, v1)
    u25.rackChip.arc.holder.Visible = false
    u25.slots = {u25.crewChip, u25.fire}
    u25.slotsOn = {u25.fire, u25.crewChip}
    v9 = u1031
    v8 = Instance.new("Frame")

    for k18, i17 in pairs({
        Name = "RingCrew",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Visible = false,
        ZIndex = 3,
    }) do
        v8[k18] = i17
    end

    v8.Parent = v9
    u25.crew = v8
    v7 = {
        Name = "Icon",
        BackgroundTransparency = 1,
        Image = "rbxassetid://80995494634573",
        ZIndex = 3,
        ImageColor3 = u44.ink,
        ScaleType = Enum.ScaleType.Fit,
    }
    local crew = u25.crew
    v8 = Instance.new("ImageLabel")

    for k19, i18 in pairs(v7) do
        v8[k19] = i18
    end

    v8.Parent = crew
    u25.crewIcon = v8
    v7 = {
        Name = "Count",
        BackgroundTransparency = 1,
        Text = "",
        ZIndex = 3,
        FontFace = u32,
        TextColor3 = u44.ink,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
    }
    local crew_2 = u25.crew
    v8 = Instance.new("TextLabel")

    for k20, i19 in pairs(v7) do
        v8[k20] = i19
    end

    v8.Parent = crew_2
    u25.crewCount = v8
    u25.crewTotal = 0
    v9 = u1031
    v8 = Instance.new("Frame")

    for k21, i20 in pairs({
        Name = "RingNames",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Visible = false,
        ZIndex = 3,
    }) do
        v8[k21] = i20
    end

    v8.Parent = v9
    u25.names = v8
    u25.nameRows = {}
    u25.nameSize = 10
    u25.nameRow = 10
    u25.nameGap = 6
    u25.nameFit = 0
    u25.nameFull = 0
    u25.nameFirst = 0
    u25.namePanelX = 0

    for i4, i21 in ipairs({
        u25.bg,
        u25.disc,
        u25.block,
        u25.ring,
        u25.core,
        u25.panel.frame,
        u25.names,
        u25.measure,
        u25.crew,
    }) do
        i21:SetAttribute("theme", false)
        table.insert(u25.owned, i21)
    end

    u161 = u25

    local function relayout() -- Line: 1098; upvalues: u161 (upval), u0 (upval)
        local v1 = false

        if u161 ~= nil then
            v1 = false

            if u161.gui ~= nil then
                v1 = false

                if u161.gui.Parent ~= nil then
                    v1 = false

                    if u161.ring ~= nil then
                        v1 = u161.ring.Parent ~= nil
                    end
                end
            end
        end

        if v1 then
            u0.layout()
        end
    end

    table.insert(u25.conns, ((u1031:GetPropertyChangedSignal("AbsoluteSize")):Connect(relayout)))

    local SafeAreaProbe = LocalPlayer.PlayerGui:FindFirstChild("SafeAreaProbe")

    if SafeAreaProbe then
        table.insert(u25.conns, ((SafeAreaProbe:GetPropertyChangedSignal("AbsolutePosition")):Connect(relayout)))
        table.insert(u25.conns, ((SafeAreaProbe:GetPropertyChangedSignal("AbsoluteSize")):Connect(relayout)))
    end

    local SSG = LocalPlayer.PlayerGui:FindFirstChild("SSG")
    local FrameBox = SSG and SSG:FindFirstChild("FrameBox")

    if FrameBox then
        table.insert(u25.conns, ((FrameBox:GetPropertyChangedSignal("AbsoluteSize")):Connect(relayout)))
    end

    table.insert(
        u25.conns,
        ((u25.panel.list:GetPropertyChangedSignal("AbsoluteContentSize")):Connect(function()
            -- Line: 1114
            -- upvalues: u161 (upval), u25 (val), fitSpeedRow (upval)
            local v1 = false

            if u161 ~= nil then
                v1 = false

                if u161.gui ~= nil then
                    v1 = false

                    if u161.gui.Parent ~= nil then
                        v1 = false

                        if u161.ring ~= nil then
                            v1 = u161.ring.Parent ~= nil
                        end
                    end
                end
            end

            if v1 then
                u25.panel.fitKey = nil
                fitSpeedRow(u25)
            end
        end))
    )

    local THEME = ReplicatedStorage:FindFirstChild("THEME")

    if THEME then
        table.insert(
            u25.conns,
            (THEME.Changed:Connect(function()
                -- Line: 1122
                -- upvalues: ReplicatedStorage (upval), lightMode (upval), u25 (val)
                local v1
                local THEME = ReplicatedStorage:FindFirstChild("THEME")
                local Value = THEME and THEME.Value or Color3.fromRGB(189, 203, 255)
                local v2 = lightMode()

                if not v2 then
                    v1 = Value
                elseif v2.enabled() then
                    local success, err = pcall(v2.tone, Value, "ink")
                    v1 = if not success then Value else if err == nil then Value else err
                else
                    v1 = Value
                end

                u25.panel.fill.BackgroundColor3 = v1
                u25.cFill.BackgroundColor3 = v1
            end))
        )
    end

    v9 = lightMode()

    if v9 and typeof(v9.changed) == "RBXScriptSignal" then
        table.insert(
            u25.conns,
            (v9.changed:Connect(function() -- Line: 1130; upvalues: u161 (upval), u25 (val), u107 (upval)
                local v1 = false

                if u161 ~= nil then
                    v1 = false

                    if u161.gui ~= nil then
                        v1 = false

                        if u161.gui.Parent ~= nil then
                            v1 = false

                            if u161.ring ~= nil then
                                v1 = u161.ring.Parent ~= nil
                            end
                        end
                    end
                end

                if v1 and u161 == u25 then
                    u107(u25)
                end
            end))
        )
    end

    table.insert(
        u25.conns,
        (u1031.AncestryChanged:Connect(function() -- Line: 1136; upvalues: u1031 (ref), u0 (upval)
            if not u1031.Parent then
                u0.unmount()
            end
        end))
    )

    table.insert(
        u25.conns,
        (u1031.Destroying:Connect(function() -- Line: 1141; upvalues: u161 (upval), u25 (val), u0 (upval)
            if u161 == u25 then
                u0.unmount()
            end
        end))
    )

    u0.layout()
end

function u0.anchor() -- Line: 1149; upvalues: u161 (ref)
    local v1 = false

    if u161 ~= nil then
        v1 = false

        if u161.gui ~= nil then
            v1 = false

            if u161.gui.Parent ~= nil then
                v1 = false

                if u161.ring ~= nil then
                    v1 = u161.ring.Parent ~= nil
                end
            end
        end
    end

    if v1 then
        return u161.block
    end

    return nil
end

local _shared = shared

function _shared.ringHudTop() -- Line: 1156; upvalues: u161 (ref)
    local v1 = false

    if u161 ~= nil then
        v1 = false

        if u161.gui ~= nil then
            v1 = false

            if u161.gui.Parent ~= nil then
                v1 = false

                if u161.ring ~= nil then
                    v1 = u161.ring.Parent ~= nil
                end
            end
        end
    end

    if v1 and u161.block.Visible then
        return u161.block.AbsolutePosition.Y
    end

    return nil
end

local function buildChips(a1) -- Line: 1163; upvalues: chipFrame (val)
    local v1

    for i, v in ipairs(a1.chips) do
        v.frame:Destroy()
    end

    table.clear(a1.chips)

    for i2, i3 in ipairs(a1.items) do
        v1 = chipFrame(a1.ring, 3)
        v1.grp = i3
        v1.icon.Image = i3.icon
        v1.frame.Name = i3.key

        table.insert(a1.chips, v1)
    end

    a1.slots = table.clone(a1.chips)
    table.insert(a1.slots, a1.crewChip)
    table.insert(a1.slots, a1.fire)

    a1.slotsOn = {}

    for j = #a1.slots, 1, -1 do
        table.insert(a1.slotsOn, a1.slots[j])
    end
end

local function cornerFit(a1, a2, a3, a4, a5, a6, a7) -- Line: 1184; upvalues: u27 (val), u32 (val), rackDims (val)
    local ammo_2, ammo_3, ammo_4, gear_2, measure, measure_2, measure_3, measure_4, measure_5, measure_6, measure_7,
        speed_2, unit, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17
    local panel = a1.panel
    local u689 = math.max(4, (math.round(0.13 * a2)))
    local v18 = math.max(3, (math.round(0.1 * a2)))
    local v19 = math.max(3, (math.round(0.06 * a2)))
    local u710 = a3 + v19
    local u717 = a4 / 2 + v19
    local v20 = string.match(panel.unit.Text, "^(%a+)")
        or (if shared.metric ~= false then "KPH" else "MPH")
    local v21 = a1.ammoMax and a1.ammoMax .. "/" .. a1.ammoMax or "88/88"
    local scale = a7 or a1.scale
    local v22 = nil
    local v23, v24 = a2, a1

    for i = 1, if not a7 then 8 else 1 do
        v1 = {gear = math.max(10, (math.round(0.2 * v23 * scale)))}
        v1.speed = math.max(11, (math.round(0.36 * v23 * scale)))
        v1.unit = math.max(10, (math.round(0.16 * v23 * scale)))
        v1.ammo = math.max(11, (math.round(0.25 * v23 * scale)))
        v1.strip = math.max(2, (math.round(0.045 * v23 * scale)))
        v1.gap = math.max(1, (math.round(0.02 * v23 * scale)))
        v1.gearRow = math.ceil(v1.gear * 1.25)
        v1.speedRow = math.round(v1.speed * 1.08)
        v1.ammoRow = math.ceil(v1.ammo * 1.25)
        gear_2 = v1.gear
        measure = v24.measure
        measure.FontFace = u27
        measure.TextSize = gear_2
        measure.Text = "Gear 8"
        v3 = measure.TextBounds.X + 2
        speed_2 = v1.speed
        measure_2 = v24.measure
        measure_2.FontFace = u32
        measure_2.TextSize = speed_2
        measure_2.Text = "88"
        v5 = measure_2.TextBounds.X + 2 + 4
        unit = v1.unit
        measure_3 = v24.measure
        measure_3.FontFace = u27
        measure_3.TextSize = unit
        measure_3.Text = v20
        v4 = v5 + (measure_3.TextBounds.X + 2)
        ammo_2 = v1.ammo
        measure_4 = v24.measure
        measure_4.FontFace = u32
        measure_4.TextSize = ammo_2
        measure_4.Text = v21
        v6 = measure_4.TextBounds.X + 2
        ammo_3 = v1.ammo
        measure_5 = v24.measure
        measure_5.FontFace = u32
        measure_5.TextSize = ammo_3
        measure_5.Text = "888/888"
        v5 = math.min(v6, measure_5.TextBounds.X + 2)
        v6 = true

        if v24.rackMode ~= "full" then
            v6 = v24.rackMode == "slim"
        end

        if v6 then
            ammo_4 = v1.ammo
            v7 = rackDims(v24, ammo_4, v1.ammoRow)
            v10 = string.gsub(v24.ammoMax and v24.ammoMax .. "/" .. v24.ammoMax or "88/88", "%d", "8")
            measure_6 = v24.measure
            measure_6.FontFace = u32
            measure_6.TextSize = ammo_4
            measure_6.Text = v10
            v9 = measure_6.TextBounds.X + 2
            measure_7 = v24.measure
            measure_7.FontFace = u32
            measure_7.TextSize = ammo_4
            measure_7.Text = "888/888"
            v5 = math.ceil((math.min(v9, measure_7.TextBounds.X + 2)) + v7.gap + v7.w)
        end

        v6 = math.ceil(v16)

        for j = v6, (math.max(v6, (math.floor(v17)))) do
            local u249 = (v2 + j) / 2
            v8 = j - u689
            v9 = j - v18 - v1.strip
            v10 = v9 - v1.gap - v1.ammoRow
            v11 = v10 - v1.gap - v1.speedRow
            v12 = v11 - v1.gap - v1.gearRow
            v13 = {R = j, mid = u249, z = v1, right = v8}
            v14 = {v12, v11, v10, v9}
            v13.y = v14

            function v13.limit(a1, a2) -- Line: 1216; upvalues: u689 (val), u710 (val), u249 (val), u717 (val)
                local v1 = u689

                if a1 < u710 then
                    v1 = math.max(v1, (math.sqrt(u710 * u710 - (math.max(a1, 0)) ^ 2)))
                end

                if u249 - u717 < a2 and a1 < u249 + u717 then
                    v1 = math.max(v1, u717)
                end

                return v1
            end

            v13.mg = v19
            v13.k = scale
            v22 = v13

            if v12 >= 0 then
                v15 = v12 + v1.gearRow
                v14 = u689

                if v12 < u710 then
                    v14 = math.max(v14, (math.sqrt(u710 * u710 - (math.max(v12, 0)) ^ 2)))
                end

                if u249 - u717 < v15 and v12 < u249 + u717 then
                    v14 = math.max(v14, u717)
                end

                if v3 <= v8 - v14 then
                    v15 = v11 + v1.speedRow
                    v14 = u689

                    if v11 < u710 then
                        v14 = math.max(v14, (math.sqrt(u710 * u710 - (math.max(v11, 0)) ^ 2)))
                    end

                    if u249 - u717 < v15 and v11 < u249 + u717 then
                        v14 = math.max(v14, u717)
                    end

                    if v4 <= v8 - v14 then
                        v15 = v10 + v1.ammoRow
                        v14 = u689

                        if v10 < u710 then
                            v14 = math.max(v14, (math.sqrt(u710 * u710 - (math.max(v10, 0)) ^ 2)))
                        end

                        if u249 - u717 < v15 and v10 < u249 + u717 then
                            v14 = math.max(v14, u717)
                        end

                        if v5 <= v8 - v14 then
                            v22.ok = true
                            return v22
                        end
                    end
                end
            end
        end

        if v1.gear == 10 and v1.unit == 10 and v1.speed == 11 and v1.ammo == 11 then
            break
        end

        scale = scale * 0.9
    end

    return v22
end

local function placeCorner(a1, a2, a3, a4, a5)
    -- Line: 1250
    -- upvalues: place (val), placeRack (val), fitSpeedRow (val)
    local panel = a1.panel
    local z = a3.z
    local v1 = a3.y[1]
    local v2 = a3.y[2]
    local v3 = a3.y[3]
    local v4 = a3.y[4]
    local v5 = math.floor(a4 + a3.right)
    local v6 = math.ceil(a4 + (a3.limit(v1, v1 + z.gearRow)))
    local v7 = math.ceil(a4 + (a3.limit(v2, v2 + z.speedRow)))
    local v8 = math.ceil(a4 + (a3.limit(v3, v3 + z.ammoRow)))
    local v9 = math.ceil(a4 + (a3.limit(v4, v4 + z.strip)))
    local v10 = math.min(v6, v7, v8, v9)

    place(panel.frame, a2, v10, a5 + v1, v5 - v10, v4 + z.strip - v1)

    panel.gear.Position = UDim2.fromOffset(v6 - v10, 0)
    panel.gear.Size = UDim2.fromOffset(v5 - v6, z.gearRow)
    local gear = panel.gear
    local gear_2 = z.gear
    v6 = gear:FindFirstChildOfClass("UITextSizeConstraint")

    if v6 and v6.MaxTextSize ~= gear_2 then
        v6.MaxTextSize = math.max(gear_2, 6)
    end

    panel.row.Position = UDim2.fromOffset(v7 - v10, (math.round(v2 - v1)))
    panel.row.Size = UDim2.fromOffset(v5 - v7, z.speedRow)
    local speed = z.speed
    local unit = z.unit
    local v11 = v5 - v7
    panel.speedSize = speed
    panel.unitSize = unit
    panel.inner = v11
    local speedRow_2 = z.speedRow
    local v12 = math.round(z.speedRow * 0.86)
    panel.speedRow = speedRow_2
    panel.unitRow = v12
    panel.ammo.Position = UDim2.fromOffset(v8 - v10, (math.round(v3 - v1)))
    panel.ammo.Size = UDim2.fromOffset(v5 - v8, z.ammoRow)
    local ammo_2 = panel.ammo
    local ammo_3 = z.ammo
    v7 = ammo_2:FindFirstChildOfClass("UITextSizeConstraint")

    if v7 and v7.MaxTextSize ~= ammo_3 then
        v7.MaxTextSize = math.max(ammo_3, 6)
    end

    local v13 = true

    if a1.rackMode ~= "full" then
        v13 = a1.rackMode == "slim"
    end

    if v13 then
        placeRack(a1, panel.ammo, v5 - v8, z.ammoRow, z.ammo)
    end

    panel.strip.Position = UDim2.fromOffset(v9 - v10, (math.round(v4 - v1)))
    panel.strip.Size = UDim2.fromOffset(v5 - v9, z.strip)

    fitSpeedRow(a1)
end

local function crewFit(a1, a2, a3, a4) -- Line: 1278; upvalues: u32 (val)
    local measure, v1, v2, v3, v4, v5, v6, v7, v8, v9
    local v10 = math.max(1, a1.scale)
    local v11 = math.max(3, (math.round(0.1 * a2)))
    local v12 = nil

    for i = 1, 8 do
        v1 = math.max(12, (math.round(0.36 * a2 * v10)))
        v2 = math.max(11, (math.round(0.3 * a2 * v10)))
        v5 = v1 + 2
        v7 = tostring(a1.crewTotal)
        measure = a1.measure
        measure.FontFace = u32
        measure.TextSize = v2
        measure.Text = v7
        v3 = math.ceil(v5 + (measure.TextBounds.X + 2))
        v4 = v11 - a3
        v5 = v11 - a3
        v6 = v4 + v3
        v7 = v5 + v1
        v12 = {
            x0 = v4,
            y0 = v5,
            x1 = v6,
            y1 = v7,
            icon = v1,
            size = v2,
            w = v3,
        }
        v8 = math.clamp(0, v4, v6)
        v9 = math.clamp(0, v5, v7)

        if v1 == 12 or a4 <= math.sqrt(v8 * v8 + v9 * v9) then
            break
        end

        v10 = v10 * 0.9
    end

    return v12
end

local function layoutPass(a1, a2, a3)
    -- Line: 1298
    -- upvalues: LocalPlayer (val), UserInputService (val), RunService (val), cornerFit (val), crewFit (val)
    -- upvalues: fitRackChip (val), fitArc (val), place (val), placeCorner (val), rackDims (val), u32 (val)
    -- upvalues: placeRack (val), rackClear (val)
    local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19
    local gui = a1.gui
    local UIPadding = gui and gui:FindFirstChildOfClass("UIPadding")
    local v20 = {x = UIPadding and UIPadding.PaddingLeft.Offset or 0}
    v20.y = UIPadding and UIPadding.PaddingTop.Offset or 0
    local gui2 = a1.gui2
    local UIPadding_2 = gui2 and gui2:FindFirstChildOfClass("UIPadding")
    local v21 = {x = UIPadding_2 and UIPadding_2.PaddingLeft.Offset or 0}
    v21.y = UIPadding_2 and UIPadding_2.PaddingTop.Offset or 0
    local v22 = 0
    local SafeAreaProbe = LocalPlayer.PlayerGui:FindFirstChild("SafeAreaProbe")

    if SafeAreaProbe and SafeAreaProbe:IsA("LayerCollector") and 0 < SafeAreaProbe.AbsoluteSize.X then
        v22 = math.max(0, SafeAreaProbe.AbsolutePosition.X - gui.AbsolutePosition.X)
    end

    local on = a1.on
    local textScale = a1.textScale
    local slotsOn = on and a1.slotsOn or a1.slots

    if a1.rackMode == "chip" then
        slotsOn = table.clone(slotsOn)
        table.insert(slotsOn, if not on then #slotsOn + 1 else 1, a1.rackChip)
    end

    local v23 = #slotsOn
    local v24 = if not on then 6.283185307179586 else 4.014257279586958
    local v25 = on and math.max(v23 - 1, 1) or math.max(v23, 1)
    local v26 = math.max(40, 0.9 * (0.025 * a3 + 40))
    local v27 = tonumber(shared.BottomBarScale)
    local v28 = a3 - 0.05 * (if v27 then math.clamp(v27, 0.5, 2) else 1) * (0.025 * a3 + 40)
    local v29 = math.max(4, (math.round(v26 * 0.08)))
    local v30 = math.round((if not on then v26 * 2.2 + v29 else v26 * 3 + v29 * 2) * a1.scale)
    local v31 = math.max(math.round(v30 * 0.16), 22)
    local v32 = math.ceil(2 * (v25 * 20 / v24 + v31 / 2))
    v27 = math.round(0.45 * a3)

    if on then
        if v22 > 0
            or (if not shared.isMobile then
                UserInputService.TouchEnabled
                    and (not UserInputService.MouseEnabled or RunService:IsStudio())
            else
                true) then
            v27 = math.min(v27, (math.floor((v28 - 0.65 * a3 - 2) * (math.max(a1.scale, 0.85)))))
        end
    end

    v30 = math.min(math.max(v30, v32), v27)
    v32 = math.round(v26 * 2.2 + v29)
    local v33 = true

    if a1.rackMode ~= "full" then
        v33 = a1.rackMode == "slim"
    end

    local rackBase = v33 and a1.rackBase or nil

    if rackBase then
        v32 = math.max(v32, rackBase.D)
    end

    local mid = nil
    local v34 = nil
    local v35 = nil
    local v36 = nil
    local v37 = nil
    local v38 = math.max(3, (math.round(v26 * 0.06)))

    for i = 1, 24 do
        v31 = math.max(math.round(v30 * 0.16), 22)
        v35 = v31 - math.max(4, (math.round(v31 * 0.18)))
        v34 = math.max(12, (math.min(v35, (math.floor(2 * (v30 / 2 - v31 / 2) * (math.sin(v24 / v25 / 2)))) - 2)))
        v36 = v30 - v31 * 2
        v5 = math.min(v27 / 2, v30 * 1.4 / 2)

        if rackBase then
            v5 = math.max(v30 / 2, (math.min(v5, rackBase.R * 1.1)))
        end

        if not on then
            v6 = nil
        else
            v9 = v36 / 2
            v11 = v30 / 2
            v6 = cornerFit(v1, v26, v9, v35, v11, v5, rackBase and rackBase.k) or nil
        end

        v37 = v6

        if not v37 or v37.ok or v30 <= v32 then
            break
        end

        v30 = math.max(v32, (math.floor(v30 * 0.97)))
    end

    local R_2 = v37 and v37.R or v30 / 2

    if v1.rackMode == nil then
        v1.rackBase = {D = v30, R = R_2, k = v37 and v37.k}
    end

    v27 = v37 and 0 < v1.crewTotal and crewFit(v1, v26, R_2, v36 / 2 + v38) or nil
    local v39 = nil

    if v37 then
        mid = v37.mid
        v31 = math.clamp(math.deg((math.asin((math.clamp((v37.y[1] - v35 / 2 - v38) / mid, -1, 1))))), -30, 24)
            + 360
        v3 = {{90, v31}}
        v39 = v3

        if v27 then
            v3 = nil
            v4 = nil
            v5 = v31 - 1

            for j = 91, v5 do
                v32 = math.rad(j)
                v8 = mid * math.cos(v32)
                v9 = mid * math.sin(v32)
                v10 = math.clamp(v8, v27.x0, v27.x1)
                v11 = math.clamp(v9, v27.y0, v27.y1)

                if (math.sqrt((v8 - v10) ^ 2 + (v9 - v11) ^ 2)) < v35 / 2 + v38 then
                    v3 = v3 or j
                    v4 = j
                end
            end

            if v3 then
                v30 = (math.deg((math.asin((math.min(1, (v35 + 2) / (2 * mid))))))) * 2
                v24 = math.max(v4 - v3 + 2, v30)
                v30 = (v3 + v4) / 2
                v39 = {{90, v30 - v24 / 2}, {v30 + v24 / 2, v31}}
            end
        end

        v31 = 0

        for i2, v in ipairs(v39) do
            v31 = v31 + math.max(0, v[2] - v[1])
        end

        v34 = math.max(12, (math.min(v35, (math.floor(2 * mid * (math.sin((math.rad(v31 / v25)) / 2)))) - 2)))
        v39.total = v31
    end

    v38 = math.max(math.min(14, v34 - 2), (math.round(v34 * 0.8)))
    v35 = math.round(2 * R_2)
    v25 = math.round(v28 - v35)
    v28 = 10

    if v22 > 0 then
        local v40
        v3 = v28 + R_2
        v4 = v25 + R_2
        v5 = v22 * 0.75
        v6 = 0.65 * v40
        v7 = v3 - math.min(v3, v5)
        v8 = v4 - math.min(v4, v6)

        if (math.sqrt(v7 * v7 + v8 * v8)) < R_2 + 2
            or v27 and v28 < v5 and v25 < v6 then
            v28 = math.round(v22 + 6)
        end
    end

    v3 = v28 + R_2
    v4 = v25 + R_2
    v6 = v4 - v36 / 2
    v22 = {}

    for i3, k2 in ipairs(slotsOn) do
        if not v39 then
            v12 = -(i3 - 1) * 360 / v23
        else
            v14 = v39.total
            v13 = v14 * (v23 > 1 and (i3 - 1) / (v23 - 1) or 0.5)
            v14 = math.max(0, v39[1][2] - v39[1][1])
            v12 = if v13 <= v14 then
                v39[1][1] + v13
            else
                if v39[2] then v39[2][1] + v13 - v14 else v39[1][1] + v13
        end

        v13 = math.rad(v12)
        v14 = v3 + mid * math.cos(v13)
        v15 = v4 + mid * math.sin(v13)
        v22[i3] = (Vector2.new(v14 - v3, v15 - v4))
        k2.frame.Position = UDim2.fromOffset(math.round(v14 - v28 - v34 / 2), (math.round(v15 - v25 - v34 / 2)))
        k2.frame.Size = UDim2.fromOffset(v34, v34)
    end

    v39 = {}

    if v27 then
        table.insert(
            v39,
            {v27.x0, v27.y0, v27.x1, v27.y1}
        )
    end

    if v37 then
        local z = v37.z
        local y = v37.y
        v10 = v37.limit(y[1], y[1] + z.gearRow)

        v37.limit(y[2], y[2] + z.speedRow)

        v11 = {}
        v11[1] = (math.min(v10, v11, v37.limit(y[3], y[3] + z.ammoRow), (v37.limit(y[4], y[4] + z.strip))))
        v11[2] = y[1]
        v11[3] = v37.right
        v11[4] = y[4] + z.strip

        table.insert(v39, v11)
    end

    v7 = math.min(mid - v36 / 2, R_2 - mid) - 1
    v33 = math.floor(v34 * 1.5 / 2) * 2

    for i4, n in ipairs(slotsOn) do
        v13 = v22[i4]
        v14 = v7

        for i5, m in ipairs(v22) do
            if i5 ~= i4 then
                v14 = math.min(v14, (m - v13).Magnitude / 2 - 1)
            end
        end

        for i6, i52 in ipairs(v39) do
            v18 = math.clamp(v13.X, i52[1], i52[3])
            v19 = math.clamp(v13.Y, i52[2], i52[4])
            v14 = math.min(v14, (math.sqrt((v13.X - v18) ^ 2 + (v13.Y - v19) ^ 2)) - 1)
        end

        v17 = math.min(math.floor(v14) * 2, v33)
        n.ring = math.max(v34, v17)
        n.iconPx = v38

        if n ~= v1.rackChip then
            fitArc(n)
        else
            fitRackChip(n)
        end
    end

    v7 = R_2 / 300
    v39 = if not v27 then
        if not v37 then "rbxassetid://75446755951102" else "rbxassetid://94066902691936"
    else
        "rbxassetid://137943974862441"

    if v1.bg.Image ~= v39 then
        v1.bg.Image = v39
    end

    v1.bg.ScaleType = Enum.ScaleType.Stretch
    place(v1.bg, v21, v3 - 380 * v7, v4 - 380 * v7, 760 * v7, 760 * v7)

    v1.panel.frame.Visible = on
    local rack = v1.rack
    v9 = true

    if v1.rackMode ~= "full" then
        v9 = v1.rackMode == "slim"
    end

    rack.Visible = v9
    v1.rackChip.frame.Visible = v1.rackMode == "chip"
    v8 = true

    if v1.rackMode ~= "full" then
        v8 = v1.rackMode == "slim"
    end

    v7 = not v8

    if not v7 then
        v7 = false

        if v37 ~= nil then
            v7 = v37.ok == true
        end
    end

    if v37 then
        placeCorner(v1, v20, v37, v3, v4)
    end

    v1.crew.Visible = v27 ~= nil

    if v27 then
        place(v1.crew, v20, v3 + v27.x0, v4 + v27.y0, v27.w, v27.icon)

        v1.crewIcon.Size = UDim2.fromOffset(v27.icon, v27.icon)
        v1.crewCount.Position = UDim2.fromOffset(v27.icon + 2, 0)
        v1.crewCount.Size = UDim2.fromOffset(v27.w - v27.icon - 2, v27.icon)
        v1.crewCount.TextSize = v27.size
    end

    v8 = {}
    v8.discCX = v3
    v8.discCY = v4
    v8.apsD = on and v36 or v35
    v9 = on and v36 or math.round(v36 * 0.86)
    v8.labelD = v9
    v8.apsLabel = math.max(11, (math.round(v36 * 0.085)))
    v1.lay = v8

    place(v1.disc, v21, v3 - v36 / 2, v6, v36, v36)
    place(v1.block, v20, v28, v25, v35, v35)
    place(v1.ring, v20, v28, v25, v35, v35)
    place(v1.core, v20, v5, v6, v36, v36)

    v4 = math.max(4, v29)
    v3 = v28 + v35 + v4
    v1.nameSize = math.max(10, (math.round(v26 * 0.24 * (math.max(1, v1.scale)))))
    v1.nameRow = math.round(v1.nameSize * 1.2)
    v1.nameGap = math.max(6, (math.round(v1.nameSize * 0.8)))
    v1.nameFull = math.round(v35 - v4)
    v1.nameFirst = v1.nameFull
    v1.namePanelX = 0
    v1.nameFit = math.max(0, (math.floor(v1.nameFull / v1.nameRow)))

    place(v1.names, v20, v3, v25, math.max(1, v2 - v3 - 10), v35)

    for i7, i62 in ipairs(v1.nameRows) do
        i62.TextSize = v1.nameSize
        i62.Size = UDim2.fromOffset(0, v1.nameRow)
    end

    for i8, i72 in ipairs(v1.viewports) do
        if i72.Parent then
            v16 = i72:FindFirstAncestorWhichIsA("LayerCollector")
            v4 = v16 and v16:FindFirstChildOfClass("UIPadding")
            v15 = {x = v4 and v4.PaddingLeft.Offset or 0}
            v15.y = v4 and v4.PaddingTop.Offset or 0

            place(i72, v15, v5, v6, v36, v36)
        end
    end

    v1.core.Visible = not on

    if not on then
        v6 = math.max(10, (math.round(0.13 * v36 * textScale)))
        v5 = math.max(11, (math.round(0.3 * v36 * textScale)))
        v3 = math.max(10, (math.round(0.1 * v36)))
        v39 = math.max(11, (math.round(0.15 * v36 * textScale)))
        v38 = math.max(2, (math.round(0.025 * v36)))
        v37 = math.max(2, (math.round(0.035 * v36)))
        v35 = v6 + v5 + v3 + v39 + v37 + v38 * 4

        if 0.78 * v36 < v35 then
            v34 = 0.78 * v36 / v35
            v6 = math.max(10, (math.floor(v6 * v34)))
            v5 = math.max(11, (math.floor(v5 * v34)))
            v3 = math.max(10, (math.floor(v3 * v34)))
            v39 = math.max(11, (math.floor(v39 * v34)))
        end

        v35 = math.round(0.78 * v36)
        v33 = true

        if v1.rackMode ~= "full" then
            v33 = v1.rackMode == "slim"
        end

        v8 = v35
        v9 = 0

        if v33 then
            local measure, measure_2, v41, v42

            while true do
                v41 = rackDims(v1, v39, (math.max(math.round(v39 * 1.12), 14)))
                v42 = string.gsub(v1.ammoMax and v1.ammoMax .. "/" .. v1.ammoMax or "88/88", "%d", "8")
                measure = v1.measure
                measure.FontFace = u32
                measure.TextSize = v39
                measure.Text = v42
                v16 = measure.TextBounds.X + 2
                measure_2 = v1.measure
                measure_2.FontFace = u32
                measure_2.TextSize = v39
                measure_2.Text = "888/888"

                if (math.ceil((math.min(v16, measure_2.TextBounds.X + 2)) + v41.gap + v41.w))
                        <= v35
                    or v39 <= 11 then
                    break
                end

                v39 = v39 - 1
            end
        end

        v1.stackList.Padding = UDim.new(0, v38)

        for i9, i82 in ipairs({
            {v1.cGear, v6},
            {v1.cSpeed, v5},
            {v1.cUnit, v3},
            {v1.cAmmo, v39},
        }) do
            i82[1].Size = UDim2.fromOffset(v35, (math.round(i82[2] * 1.12)))
            v15 = i82[1]
            v16 = i82[2]
            v28 = v15:FindFirstChildOfClass("UITextSizeConstraint")

            if v28 and v28.MaxTextSize ~= v16 then
                v28.MaxTextSize = math.max(v16, 6)
            end
        end

        v1.cAmmo.TextXAlignment = v33 and Enum.TextXAlignment.Right
            or Enum.TextXAlignment.Center

        if v33 then
            v1.cAmmo.Size = UDim2.fromOffset(v8, v9)
            v7 = rackClear(v1, placeRack(v1, v1.cAmmo, v8, v9, v39), v8, ((math.round(v6 * 1.12)) + math.round(v5 * 1.12) + math.round(v3 * 1.12) + v9 + v38 * 3) / 2 - v9 / 2, v39, v36 / 2 - 1)
        end

        v1.cStrip.Size = UDim2.fromOffset(math.round(0.5 * v36), v37)
    end

    for i10, i92 in ipairs(v1.hide) do
        if i92.Parent and i92.Visible then
            i92.Visible = false
        end
    end

    for i11, i102 in ipairs(v1.viewports) do
        if i102.Parent then
            i102.Visible = on
        end
    end

    return v7
end

local u221 = {"full", "slim", "chip"}

function u0.layout() -- Line: 1568; upvalues: u161 (ref), layoutPass (val), u221 (val), u0 (val)
    local v1 = u161
    local v2 = false

    if u161 ~= nil then
        v2 = false

        if u161.gui ~= nil then
            v2 = false

            if u161.gui.Parent ~= nil then
                v2 = false

                if u161.ring ~= nil then
                    v2 = u161.ring.Parent ~= nil
                end
            end
        end
    end

    if not v2 then
        return
    end

    local X = v1.gui.AbsoluteSize.X
    local Y = v1.gui.AbsoluteSize.Y

    if not (X < 2) and not (Y < 2) then
        if not v1.rackMax then
            v1.rackMode = nil
            layoutPass(v1, X, Y)
        else
            v1.rackMode = nil
            layoutPass(v1, X, Y)

            for i, v in ipairs(u221) do
                v1.rackMode = v

                if layoutPass(v1, X, Y) then
                    if v1.aps then
                        u0.layoutAPS(v1.aps)
                    end

                    if shared.repinRadar then
                        task.defer(shared.repinRadar)
                    end

                    return
                end
            end
        end

        if v1.aps then
            u0.layoutAPS(v1.aps)
        end

        if shared.repinRadar then
            task.defer(shared.repinRadar)
        end
    end
end

function u0.apply(a1, a2, a3) -- Line: 1598; upvalues: u161 (ref), u0 (val)
    local v1 = false

    if u161 ~= nil then
        v1 = false

        if u161.gui ~= nil then
            v1 = false

            if u161.gui.Parent ~= nil then
                v1 = false

                if u161.ring ~= nil then
                    v1 = u161.ring.Parent ~= nil
                end
            end
        end
    end

    if not v1 then
        return
    end

    u161.on = a1 ~= false
    u161.scale = a2 or 1
    u161.textScale = a3 or 1

    u0.layout()
end

local function chipLook(a1, a2, a3, a4, a5) -- Line: 1608; upvalues: u106 (ref), lightMode (val)
    local v1, v2

    if a1.look == a2 and a1.paint == u106 then
        return
    end

    a1.look = a2
    a1.paint = u106
    a1.raw = a3
    a1.icon.Visible = a3 ~= nil

    if a3 then
        local icon_2 = a1.icon
        v2 = lightMode()

        if not v2 then
            v1 = a3
        elseif v2.enabled() then
            local success, err = pcall(v2.tone, a3, "ink")
            v1 = if not success then a3 else if err == nil then a3 else err
        else
            v1 = a3
        end

        icon_2.ImageColor3 = v1
    end

    if a4 then
        local frame = a1.frame
        v2 = lightMode()

        if not v2 then
            v1 = a4
        elseif v2.enabled() then
            local success_2, err_2 = pcall(v2.tone, a4, "surface")
            v1 = if not success_2 then a4 else if err_2 == nil then a4 else err_2
        else
            v1 = a4
        end

        frame.BackgroundColor3 = v1
    end

    v1 = if not a4 then 1 else a5 or 0
    a1.frame.BackgroundTransparency = v1
end

local function updateChips(a1, a2)
    -- Line: 1625
    -- upvalues: chipLook (val), u96 (val), healthColor (val), u106 (ref), showArc (val)
    local Attribute, v1, v2, v3, v4, v5, v6, v7
    local v8 = a2

    for i, v in ipairs(a1.chips) do
        v5 = 1
        v6 = true

        for i2, i3 in ipairs(v.grp.parts) do
            if not i3.Parent then
                v3 = 0
            else
                v4 = i3:GetAttribute("Health")
                Attribute = i3:GetAttribute("TotalHealth")
                v3 = (if type(v4) ~= "number" or type(Attribute) ~= "number" then
                    nil
                else
                    if not (Attribute <= 0) then math.clamp(v4 / Attribute, 0, 1) else nil)
                    or 0
            end

            if v3 > 0 then
                v6 = false
            end

            if v3 < v5 then
                v5 = v3
            end
        end

        v.worst = if not v6 then v5 else 0

        if v6 then
            chipLook(v, "dead", u96.colors.dead, u96.colors.deadChip, 0)
        elseif v5 < 1 then
            v1 = string.format("hp%.2f", v5)
            chipLook(v, v1, healthColor(v5))
        elseif v.look ~= "ok" or v.paint ~= u106 then
            v.look = "ok"
            v.paint = u106
            v.raw = nil
            v.icon.Visible = false
            v.frame.BackgroundTransparency = 1
        end

        v7 = nil

        for k in pairs(v.grp.ids) do
            if v8[k] then
                if not v7 or v7 < v8[k] then
                    v7 = v8[k]
                end
            end
        end

        v2 = if v6 then v7 or nil else v5 < 1 and v7 or nil
        showArc(v, v2)
    end
end

local function updateCrew(a1, a2)
    -- Line: 1655
    -- upvalues: u0 (val), u44 (val), u33 (val), u106 (ref), fitArc (val), chipLook (val), u96 (val), healthColor (val)
    -- upvalues: showArc (val)
    local Attribute, Attribute_2, Name, v1, v2, v3, v4, v5, v6
    local module = a1.module
    local crewAttr = module and module.crewAttr or {}
    local iconMap = module and module.iconMap or {}
    local handoffPending = module and module.crew and module.crew.handoffPending or {}
    local v7 = 0

    for i, v in ipairs(crewAttr) do
        v2 = v:GetAttribute("Health")
        Attribute_2 = v:GetAttribute("TotalHealth")
        v1 = if type(v2) ~= "number" or type(Attribute_2) ~= "number" then
            nil
        else
            if not (Attribute_2 <= 0) then math.clamp(v2 / Attribute_2, 0, 1) else nil

        if not v1 or v1 > 0 then
            v7 = v7 + 1
        end
    end

    if #crewAttr ~= a1.crewTotal then
        a1.crewTotal = #crewAttr
        u0.layout()
    end

    local v8 = tostring(v7)

    if a1.crewCount.Text ~= v8 then
        a1.crewCount.Text = v8
        a1.shown.crewDown = v7 < #crewAttr
        local crewCount = a1.crewCount
        local down = a1.shown.crewDown and u44.down or u44.ink
        crewCount.TextColor3 = down
    end

    local v9 = nil

    for i2, i3 in ipairs(crewAttr) do
        v3 = i3:GetAttribute("Health")
        Attribute = i3:GetAttribute("TotalHealth")
        v8 = if type(v3) ~= "number" or type(Attribute) ~= "number" then
            nil
        else
            if not (Attribute <= 0) then math.clamp(v3 / Attribute, 0, 1) else nil
        v7 = iconMap[i3.Name] or "rbxassetid://80995494634573"

        if v8 and v8 < 1 then
            v4 = v8 <= 0 and a2[i3.Name] or nil
            v5 = nil

            if not v3 then
                v5 = 1
            elseif v4 then
                v5 = 3
            elseif not handoffPending[i3.Name] then
                v5 = 2
            end

            Name = i3.Name:match("^%a+") or i3.Name
            v6 = u33[Name] or 5

            if v5 then
                if not v9 or v9.rank < v5 then
                    v9 = {
                        r = v8,
                        rank = v5,
                        icon = v7,
                        p = v4,
                        dead = v3,
                        order = v6,
                    }
                elseif v5 == v9.rank then
                    if v8 < v9.r or v8 == v9.r and v6 < v9.order then
                        v9 = {
                            r = v8,
                            rank = v5,
                            icon = v7,
                            p = v4,
                            dead = v3,
                            order = v6,
                        }
                    end
                end
            end
        end
    end

    local crewChip = a1.crewChip

    if v9 then
        if crewChip.icon.Image ~= v9.icon then
            crewChip.icon.Image = v9.icon
        end

        if not v9.dead then
            chipLook(crewChip, string.format("hp%.2f", v9.r), healthColor(v9.r))
        else
            chipLook(crewChip, "dead", u96.colors.down, u96.colors.deadChip, 0)
        end

        showArc(crewChip, v9.p)

        return
    end

    if crewChip.look ~= "ok" or crewChip.paint ~= u106 then
        crewChip.look = "ok"
        crewChip.paint = u106
        crewChip.raw = nil
        crewChip.icon.Visible = false
        crewChip.frame.BackgroundTransparency = 1
    end

    if crewChip.arc and crewChip.arc.holder.Visible then
        crewChip.arc.holder.Visible = false
        fitArc(crewChip)
    end
end

local function updateFire(a1) -- Line: 1715; upvalues: chipLook (val), u96 (val), u106 (ref), u44 (val), u95 (val)
    local v1 = shared.onFire == true

    if a1.shown.fire ~= v1 then
        a1.shown.fire = v1

        if not v1 then
            local fire = a1.fire

            if fire.look ~= "ok" or fire.paint ~= u106 then
                fire.look = "ok"
                fire.paint = u106
                fire.raw = nil
                fire.icon.Visible = false
                fire.frame.BackgroundTransparency = 1
            end
        else
            chipLook(a1.fire, "fire", u96.colors.flame, u96.colors.flameChip, 0)
        end

        local bg = a1.bg
        local fire_2 = v1 and u44.fire or u44.band
        bg.ImageColor3 = fire_2
        local bg_2 = a1.bg
        local fire_3 = v1 and u95.fire or u95.band
        bg_2.ImageTransparency = fire_3
    end
end

local function updateNames(a1)
    -- Line: 1729
    -- upvalues: compact (val), u125 (val), u96 (val), u162 (ref), LocalPlayer (val), u27 (val)
    if not (a1.nameFit <= 0) and not compact() then
        local Attribute, nameFirst, u51, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12
        local u546 = {}

        local function add(a1, a2, a3) -- Line: 1737; upvalues: u546 (val)
            table.insert(
                u546,
                {text = a1, color = a2, rank = a3, order = #u546}
            )
        end

        local v13 = a1

        for i, v in ipairs(a1.chips) do
            if v.look ~= "ok" then
                table.insert(
                    u546,
                    {
                        text = u125[v.grp.key] or v.grp.key,
                        color = v.raw or v.icon.ImageColor3,
                        rank = v.worst or 1,
                        order = #u546,
                    }
                )
            end
        end

        local module = v13.module
        local _ipairs = ipairs

        for i2, i3 in _ipairs(
            module and module.crewAttr or {}
        ) do
            v1 = i3:GetAttribute("Health")
            Attribute = i3:GetAttribute("TotalHealth")
            v12 = if type(v1) ~= "number" or type(Attribute) ~= "number" then
                nil
            else
                if not (Attribute <= 0) then math.clamp(v1 / Attribute, 0, 1) else nil

            if v12 and v12 < 1 then
                table.insert(
                    u546,
                    {
                        text = i3.Name,
                        color = v12 <= 0 and u96.colors.down
                            or (if not (v12 >= 0.5) then
                                Color3.new(1, math.clamp(v12 * 2, 0, 1), 0)
                            else
                                Color3.new(math.clamp((1 - v12) * 2, 0, 1), 1, 0)),
                        rank = v12,
                        order = #u546,
                    }
                )
            end
        end

        table.sort(
            u546,
            function(a1, a2) -- Line: 1752
                if a1.rank ~= a2.rank then
                    return a1.rank < a2.rank
                end

                return a1.order < a2.order
            end
        )

        local names = v13.names

        if #u546 == 0 then
            if names.Visible then
                names.Visible = false
            end

            return
        end

        local AbsolutePosition = names.AbsolutePosition

        if not u162 then
            u51 = {}
        else
            u51 = u162()

            if not u51 then
                u51 = {}
            end
        end

        local GameGui = LocalPlayer.PlayerGui:FindFirstChild("GameGui")
        local Enabled = GameGui and GameGui.Enabled and GameGui:FindFirstChild("MapBG")

        if Enabled and Enabled:IsA("GuiObject") and Enabled.Visible then
            local AbsolutePosition_2 = Enabled.AbsolutePosition
            local AbsoluteSize = Enabled.AbsoluteSize

            table.insert(
                u51,
                {
                    AbsolutePosition_2.X,
                    AbsolutePosition_2.Y,
                    AbsolutePosition_2.X + AbsoluteSize.X,
                    AbsolutePosition_2.Y + AbsoluteSize.Y,
                }
            )
        end

        local function clearBottom(a1, a2, a3) -- Line: 1773; upvalues: u51 (val), AbsolutePosition (val)
            local v1, v2
            local v3 = #u51

            for i = 0, v3 do
                v2 = false

                for i2, v in ipairs(u51) do
                    if v[1] < AbsolutePosition.X + v4 + 4 then
                        v1 = v[3]

                        if AbsolutePosition.X + v5 - 4 < v1
                            and v[2] < AbsolutePosition.Y + a3 + 4 then
                            v1 = v[4]

                            if AbsolutePosition.Y - 4 < v1 then
                                a3 = v[2] - AbsolutePosition.Y - 4
                                v2 = true
                            end
                        end
                    end
                end

                if not v2 then
                    break
                end
            end

            return a3
        end

        local v14 = {}

        for i4, j in ipairs(u546) do
            v2 = v13.nameRows[i4]

            if not v2 then
                v3 = {
                    Name = "Name",
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    TextStrokeTransparency = 0.45,
                    Visible = false,
                    ZIndex = 3,
                    FontFace = u27,
                    TextStrokeColor3 = Color3.new(0, 0, 0),
                    TextXAlignment = Enum.TextXAlignment.Left,
                    AutomaticSize = Enum.AutomaticSize.X,
                }
                v2 = Instance.new("TextLabel")

                for k, k2 in pairs(v3) do
                    v2[k] = k2
                end

                v2.Parent = names
                v13.nameRows[i4] = v2
            end

            if v2.Text ~= j.text then
                v2.Text = j.text
            end

            if v2.TextColor3 ~= j.color then
                v2.TextColor3 = j.color
            end

            v2.TextSize = v13.nameSize
            v2.Size = UDim2.fromOffset(0, v13.nameRow)
            v14[i4] = v2.TextBounds.X
        end

        local v15 = v13.gui.AbsolutePosition.X + v13.gui.AbsoluteSize.X - 10
            - AbsolutePosition.X
        local v16 = {}
        v12 = 1
        v1 = 0

        for n = 1, 2 do
            if #u546 < v12 then
                break
            end

            v4 = v1
            nameFirst = v13.nameFirst

            if n > 1 then
                v4 = math.max(v1, v13.namePanelX)
                nameFirst = v13.nameFull
            end

            v6 = math.max(1, (math.floor(nameFirst / v13.nameRow)))
            v7 = 0

            for m = v12, (math.min(#u546, v12 + v6 - 1)) do
                v7 = math.max(v7, v14[m])
            end

            if n > 1 and v15 < v4 + v7 then
                break
            end

            v6 = clearBottom(v4, v4 + v7, nameFirst)
            v7 = math.floor(v6 / v13.nameRow)

            if v7 < 1 then
                break
            end

            v8 = 0
            v9 = 0
            v10 = v7 - 1

            for i5 = 0, v10 do
                v5 = v12 + i5

                if #u546 < v5 then
                    break
                end

                v11 = v13.nameRows[v5]
                v11.Position = UDim2.fromOffset(v4, v6 - (i5 + 1) * v13.nameRow)
                v11.Visible = true
                v16[v5] = true
                v9 = math.max(v9, v14[v5])
                v8 = v8 + 1
            end

            v12 = v12 + v8
            v1 = v4 + v9 + v13.nameGap
        end

        for i6, i62 in ipairs(v13.nameRows) do
            if not v16[i6] and i62.Visible then
                i62.Visible = false
            end
        end

        names.Visible = next(v16) ~= nil

        return
    end

    if a1.names.Visible then
        a1.names.Visible = false
    end
end

local function updateReadouts(a1)
    -- Line: 1864
    -- upvalues: speedParts (val), u44 (val), fitSpeedRow (val), u106 (ref), lightMode (val), u0 (val)
    local v1, v2
    local panel = a1.panel
    local ui3 = shared.ui3
    local spdlbl = shared.spdlbl
    local gearlbl = shared.gearlbl or ui3 and ui3:FindFirstChild("gear_ind")
    local ammoTextLbl = ui3 and ui3:FindFirstChild("ammoTextLbl")

    if typeof(spdlbl) == "Instance" then
        local v3, v4
        local Text = spdlbl.Text
        local ImageLabel = spdlbl:FindFirstChild("ImageLabel")

        if a1.shown.speedSrc ~= Text then
            a1.shown.speedSrc = Text
            v2, v3, v4 = speedParts(Text)
            panel.value = v2
            panel.target = v4

            if panel.unit.Text ~= v3 then
                panel.unit.Text = v3
            end

            local cSpeed = a1.cSpeed
            local v5 = v4
                and v2 .. "<font color=\"#" .. (u44.soft:ToHex()) .. "\">/" .. v4 .. "</font>"
                or v2
            cSpeed.Text = v5
            a1.cUnit.Text = v3
            panel.cruise.Rotation = if not v4 then
                180
            else
                if string.sub(v4, 1, 1) ~= "-" then 180 else 0

            fitSpeedRow(a1)
        elseif panel.shrinkAt and panel.shrinkAt <= (os.clock()) then
            fitSpeedRow(a1)
        end

        if panel.target and ImageLabel then
            if panel.cruise.Image ~= ImageLabel.Image then
                panel.cruise.Image = ImageLabel.Image
            end

            local ImageColor3 = ImageLabel.ImageColor3

            if panel.cruiseSrc ~= ImageColor3 or panel.cruisePaint ~= u106 then
                v2 = u106
                panel.cruiseSrc = ImageColor3
                panel.cruisePaint = v2
                local cruise_2 = panel.cruise
                v4 = lightMode()

                if not v4 then
                    v3 = ImageColor3
                elseif v4.enabled() then
                    local success, err = pcall(v4.tone, ImageColor3, "ink")
                    v3 = if not success then ImageColor3 else if err == nil then ImageColor3 else err
                else
                    v3 = ImageColor3
                end

                cruise_2.ImageColor3 = v3
            end
        end
    end

    if typeof(gearlbl) == "Instance" then
        local Text_2 = gearlbl.Text

        if a1.shown.gearSrc ~= Text_2 then
            a1.shown.gearSrc = Text_2
            v1 = "<font color=\"#"
                .. (u44.soft:ToHex()) .. "\">Gear</font> " .. (Text_2:match(":%s*(.-)%s*$") or Text_2)
            panel.gear.Text = v1
            a1.cGear.Text = v1
        end
    end

    if ammoTextLbl and ammoTextLbl.Parent then
        local Text_3 = ammoTextLbl.Text

        if a1.shown.ammoSrc ~= Text_3 then
            a1.shown.ammoSrc = Text_3
            v1 = Text_3:match(":%s*(.-)%s*$") or Text_3
            panel.ammo.Text = v1
            a1.cAmmo.Text = v1
            v2 = tonumber((string.match(v1, "%d+%s*/%s*(%d+)")))

            if v2 and a1.ammoMax ~= v2 then
                a1.ammoMax = v2
                u0.layout()
            end
        end
    end

    local Parent = ammoTextLbl and ammoTextLbl.Parent and ammoTextLbl:FindFirstChild("Frame")
    local v6 = Parent
        and Parent:IsA("GuiObject") and math.clamp(Parent.Size.X.Scale, 0, 1)
        or 0
    v1 = v6 > 0.001

    if a1.shown.refilling ~= v1 then
        a1.shown.refilling = v1
        panel.strip.Visible = v1
        a1.cStrip.Visible = v1
    end

    if v1 and a1.shown.refill ~= v6 then
        a1.shown.refill = v6
        panel.fill.Size = UDim2.fromScale(v6, 1)
        a1.cFill.Size = UDim2.fromScale(v6, 1)
    end
end

local function readyRacks(a1) -- Line: 1937
    local v1 = {}
    local v2 = 0
    local _ipairs = ipairs
    local modulesAttr = a1.modulesAttr or {}

    for i, v in _ipairs(modulesAttr) do
        if v.Name == "Ammunition" and v:GetAttribute("Readyrack") then
            table.insert(v1, v)

            v2 = v2 + (tonumber((v:GetAttribute("MaxAmmo"))) or 0)
        end
    end

    if #v1 == 0 then
        return nil, nil
    end

    return v1, v2
end

local function updateRack(a1) -- Line: 1951
    local Attribute_2

    if not a1.rackParts then
        return
    end

    local v1 = 0
    local v2 = a1

    for i, v in ipairs(a1.rackParts) do
        Attribute_2 = v:GetAttribute("Health")

        if v.Parent then
            if type(Attribute_2) ~= "number" or Attribute_2 > 0 then
                v1 = v1 + (tonumber((v:GetAttribute("Ammo"))) or 0)
            end
        end
    end

    local v3 = tostring(v1)

    if v2.rackCount.Text ~= v3 then
        v2.rackCount.Text = v3
    end

    local module = v2.module and v2.module.chassis
    v1 = module and module:GetAttribute("ReadyRackFrom")
    local Attribute = module and module:GetAttribute("ReadyRackDue")
    v3 = false

    if type(v1) == "number" then
        v3 = false

        if type(Attribute) == "number" then
            v3 = v1 < Attribute
        end
    end

    local v4 = v3 and (workspace:GetServerTimeNow() - v1) / (Attribute - v1) or 0

    for i2, i3 in ipairs({v2.rackArc, v2.rackChip.arc}) do
        if i3.holder.Visible ~= v3 then
            i3.holder.Visible = v3
        end

        if v3 then
            i3.set(v4)
        end
    end
end

function u107(a1)
    -- Line: 1981
    -- upvalues: palette (val), u106 (ref), u44 (val), u95 (val), ReplicatedStorage (val), lightMode (val)
    -- upvalues: LocalPlayer (val), u42 (val), chipLook (val), u96 (val), spinnerProgress (val), updateChips (val)
    -- upvalues: updateCrew (val)
    local TextColor3, err_2, set_2, success_2, v1, v2, v3, v4
    palette()

    u106 = u106 + 1
    local v5 = a1.shown.fire == true
    local bg = a1.bg
    local fire = v5 and u44.fire or u44.band
    bg.ImageColor3 = fire
    local bg_2 = a1.bg
    local fire_2 = v5 and u95.fire or u95.band
    bg_2.ImageTransparency = fire_2
    a1.disc.BackgroundColor3 = u44.disc
    a1.disc.BackgroundTransparency = u95.disc
    local panel = a1.panel

    for i, v in ipairs({
        a1.cGear,
        a1.cSpeed,
        a1.cAmmo,
        panel.speed,
        panel.gear,
        panel.ammo,
    }) do
        v.TextColor3 = u44.ink
    end

    a1.cUnit.TextColor3 = u44.soft
    panel.unit.TextColor3 = u44.soft
    panel.cruise.ImageColor3 = u44.soft
    local _ipairs_2 = ipairs
    local v6 = {panel.strip, a1.cStrip}

    for i2, i3 in _ipairs_2(v6) do
        i3.BackgroundColor3 = u44.ink
        i3.BackgroundTransparency = u95.strip
    end

    local THEME = ReplicatedStorage:FindFirstChild("THEME")
    local Value = THEME and THEME.Value or Color3.fromRGB(189, 203, 255)
    local v7 = lightMode()

    if not v7 then
        v4 = Value
    elseif v7.enabled() then
        local success, err = pcall(v7.tone, Value, "ink")
        v4 = if not success then Value else if err == nil then Value else err
    else
        v4 = Value
    end

    panel.fill.BackgroundColor3 = v4
    a1.cFill.BackgroundColor3 = v4
    a1.crewIcon.ImageColor3 = u44.ink
    local crewCount = a1.crewCount
    local down = a1.shown.crewDown and u44.down or u44.ink
    crewCount.TextColor3 = down
    a1.rackIcon.ImageColor3 = u44.ink
    a1.rackChip.icon.ImageColor3 = u44.ink
    a1.rackCount.TextColor3 = u44.ink
    local _ipairs_3 = ipairs
    v7 = {a1.rackArc, a1.rackChip.arc}
    local v8 = a1

    for i4, j in _ipairs_3(v7) do
        set_2 = j.set
        v1 = math.max(j.value, 0)
        v4 = LocalPlayer.PlayerGui:FindFirstChild("Warnings")
        v3 = v4 and v4:FindFirstChild("Ammo")
        TextColor3 = v3 and v3:IsA("TextLabel") and v3.TextColor3 or u42
        v3 = lightMode()

        if not v3 then
            v2 = TextColor3
        elseif v3.enabled() then
            success_2, err_2 = pcall(v3.tone, TextColor3, "ink")
            v2 = if not success_2 then TextColor3 else if err_2 == nil then TextColor3 else err_2
        else
            v2 = TextColor3
        end

        set_2(v1, v2)
    end

    v8.shown.gearSrc = nil
    v8.shown.speedSrc = nil

    if v5 then
        chipLook(v8.fire, "fire", u96.colors.flame, u96.colors.flameChip, 0)
    end

    v5 = table.clone(v8.chips)
    table.insert(v5, v8.fire)
    table.insert(v5, v8.crewChip)

    for i5, k in ipairs(v5) do
        if k.arc then
            k.arc.set(math.max(k.arc.value, 0), u44.ink)
        end
    end

    if v8.module then
        v6, v7 = spinnerProgress()
        updateChips(v8, v6)
        updateCrew(v8, v7)
    end
end

function u0.bind(a1)
    -- Line: 2031
    -- upvalues: u161 (ref), buildGroups (val), readyRacks (val), LocalPlayer (val), u42 (val), lightMode (val)
    -- upvalues: buildChips (val), u0 (val), RunService (val), updateReadouts (val), updateRack (val)
    -- upvalues: spinnerProgress (val), updateChips (val), updateCrew (val), updateFire (val), updateNames (val)
    local u120 = u161
    local v1 = false

    if u161 ~= nil then
        v1 = false

        if u161.gui ~= nil then
            v1 = false

            if u161.gui.Parent ~= nil then
                v1 = false

                if u161.ring ~= nil then
                    v1 = u161.ring.Parent ~= nil
                end
            end
        end
    end

    if v1 and a1 then
        local Ammo, TextColor3, Warnings, err, set, success, v2, v3, v4
        u120.module = a1
        u120.items = buildGroups(a1)
        local crewAttr = a1.crewAttr or {}
        u120.crewTotal = #crewAttr
        v1, v3 = readyRacks(a1)
        u120.rackParts = v1
        u120.rackMax = v3

        for i, v in ipairs({u120.rackArc, u120.rackChip.arc}) do
            set = v.set
            Warnings = LocalPlayer.PlayerGui:FindFirstChild("Warnings")
            Ammo = Warnings and Warnings:FindFirstChild("Ammo")
            TextColor3 = Ammo and Ammo:IsA("TextLabel") and Ammo.TextColor3 or u42
            v2 = lightMode()

            if not v2 then
                v4 = TextColor3
            elseif v2.enabled() then
                success, err = pcall(v2.tone, TextColor3, "ink")
                v4 = if not success then TextColor3 else if err == nil then TextColor3 else err
            else
                v4 = TextColor3
            end

            set(0, v4)
        end

        buildChips(u120)
        u0.layout()

        table.insert(
            u120.conns,
            (RunService.Heartbeat:Connect(function(a1)
                -- Line: 2045
                -- upvalues: u161 (upval), updateReadouts (upval), u120 (val), updateRack (upval)
                -- upvalues: spinnerProgress (upval), updateChips (upval), updateCrew (upval), updateFire (upval)
                -- upvalues: updateNames (upval)
                local v1
                local v2 = false

                if u161 ~= nil then
                    v2 = false

                    if u161.gui ~= nil then
                        v2 = false

                        if u161.gui.Parent ~= nil then
                            v2 = false

                            if u161.ring ~= nil then
                                v2 = u161.ring.Parent ~= nil
                            end
                        end
                    end
                end

                if not v2 then
                    return
                end

                updateReadouts(u120)
                updateRack(u120)

                u120.clock = u120.clock + a1

                if u120.clock < 0.1 then
                    return
                end

                u120.clock = 0
                v2, v1 = spinnerProgress()

                updateChips(u120, v2)
                updateCrew(u120, v1)
                updateFire(u120)
                updateNames(u120)
            end))
        )
    end
end

function u0.layoutAPS(a1) -- Line: 2064; upvalues: u161 (ref), u27 (val)
    local UIPadding, apsLabel, inst, inst_2, v1, v2, v3
    local v4 = u161
    local v5 = false

    if u161 ~= nil then
        v5 = false

        if u161.gui ~= nil then
            v5 = false

            if u161.gui.Parent ~= nil then
                v5 = false

                if u161.ring ~= nil then
                    v5 = u161.ring.Parent ~= nil
                end
            end
        end
    end

    if not v5 then
        return
    end

    v4.aps = a1

    if not v4.lay then
        return
    end

    local lay = v4.lay
    v4 = lay.apsD / 2

    for i, v in ipairs(a1) do
        inst = v.inst

        if inst.Parent then
            v1 = inst:FindFirstAncestorWhichIsA("LayerCollector")
            UIPadding = v1 and v1:FindFirstChildOfClass("UIPadding")
            v3 = {x = UIPadding and UIPadding.PaddingLeft.Offset or 0}
            v3.y = UIPadding and UIPadding.PaddingTop.Offset or 0
            v1 = math.round(lay.discCX - v4 - v3.x)
            v2 = math.round(lay.discCY - v4 - v3.y)
            inst.AnchorPoint = Vector2.new(0.5, 0.5)
            inst.Position = UDim2.fromOffset(v1 + v4, v2 + v4)
            inst.Size = UDim2.fromOffset(lay.apsD, lay.apsD)

            for i2, i3 in ipairs(v.labels) do
                inst_2 = i3.inst

                if inst_2.Parent then
                    apsLabel = lay.apsLabel
                    inst_2.Size = UDim2.fromOffset(apsLabel * i3.wide, apsLabel)
                    v3 = 0

                    if i3.drop then
                        v3 = 0.6 < i3.pos.Y.Scale and -apsLabel * 2 or apsLabel
                    end

                    v1 = lay.labelD / lay.apsD
                    inst_2.Position = UDim2.new(0.5 + (i3.pos.X.Scale - 0.5) * v1, i3.pos.X.Offset, 0.5 + (i3.pos.Y.Scale - 0.5) * v1, i3.pos.Y.Offset + v3)
                    inst_2.FontFace = u27
                    inst_2.ZIndex = 1001
                end
            end
        end
    end
end

return u0