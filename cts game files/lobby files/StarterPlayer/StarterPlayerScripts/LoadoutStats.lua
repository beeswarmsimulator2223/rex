-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.LoadoutStats
-- Decompile time: 97.08 ms

local Frame, v1
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local LocalPlayer = Players.LocalPlayer
local u30 = LocalPlayer:WaitForChild("PlayerGui")
local THEME = ReplicatedStorage:WaitForChild("THEME")
local u38 = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold)
local u846 = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Italic)
local u850 = Color3.fromRGB(10, 10, 10)
local u854 = Color3.fromRGB(200, 200, 200)
local u58 = Color3.fromRGB(15, 15, 15)
local v2 = Color3.fromRGB(90, 90, 90)
local u858 = Color3.new(1, 1, 1)
local u862 = {Missile = true, Rocket = true, Gun = true, Bomb = true}
local u74 = {
    HE = 12,
    HESH = 12,
    HEAT = 12,
    ATGM = 12,
    APHE = 150,
}
local u866 = {"ParticleEmitter", "Trail", "Beam", "Fire", "Smoke", "Sparkles", "Light", "LayerCollector"}
local v3 = script.Parent:IsA("ScreenGui")
local u870 = {}

local function api() -- Line: 42
    local loadoutpresets = shared.loadoutpresets
    return type(loadoutpresets) == "table"
        and not (type((rawget(loadoutpresets, "focuspoint"))) ~= "function") and loadoutpresets
        or nil
end

if not v3 then
    local u136 = {"loadoutoptsnormal", "loadoutopts", "loadoutopts_mobile"}

    function u870.gui() -- Line: 80; upvalues: u30 (val)
        return u30:FindFirstChild("loadout")
    end

    function u870.picker() -- Line: 82; upvalues: u870 (val), u136 (val)
        local v1
        local v2 = u870.gui()

        if not v2 then
            return nil
        end

        for k, v in pairs(u136) do
            v1 = v2:FindFirstChild(v)

            if v1 and v1:IsA("GuiObject") and v1.Visible then
                return v1
            end
        end

        return nil
    end

    function u870.list() -- Line: 96; upvalues: u870 (val)
        local v1 = u870.picker()
        return v1 and v1:FindFirstChild("list")
    end

    function u870.open() -- Line: 102; upvalues: u870 (val)
        local v1 = u870.gui()
        local loadoutpresets = shared.loadoutpresets
        local v2 = type(loadoutpresets) == "table"
            and not (type((rawget(loadoutpresets, "focuspoint"))) ~= "function") and loadoutpresets
            or nil
        local Enabled = false

        if v1 ~= nil then
            Enabled = v1.Enabled

            if Enabled then
                Enabled = false

                if u870.picker() ~= nil then
                    Enabled = false

                    if v2 ~= nil then
                        Enabled = v2.editing() ~= nil
                    end
                end
            end
        end

        return Enabled
    end

    function u870.low() -- Line: 108; upvalues: u870 (val)
        local v1 = u870.gui()
        return v1 and v1.AbsolutePosition.Y + v1.AbsoluteSize.Y or 1080
    end

    function u870.vehicle() -- Line: 114; upvalues: LocalPlayer (val)
        local VehiclesGarage = workspace:FindFirstChild("VehiclesGarage")
        return VehiclesGarage and VehiclesGarage:FindFirstChild("Chassis" .. LocalPlayer.Name)
    end

    function u870.scale() -- Line: 121; upvalues: u870 (val)
        local v1 = u870.list()
        local _pairs = pairs

        for k, v in _pairs(
            v1 and v1:GetChildren() or {}
        ) do
            if v:IsA("GuiButton") and v.Visible and 0 < v.AbsoluteSize.Y then
                return v.AbsoluteSize.Y / 40
            end
        end

        return (workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize.Y or 1080)
            / 1080
    end

    function u870.fitted() -- Line: 133
        local loadoutpresets = shared.loadoutpresets
        local v1 = type(loadoutpresets) == "table"
            and not (type((rawget(loadoutpresets, "focuspoint"))) ~= "function") and loadoutpresets
            or nil
        local v2 = v1 and not (type((rawget(v1, "assigned"))) ~= "function") and v1.assigned()
            or nil

        return not (typeof(v2) ~= "string") and v2 or nil
    end

    u870.standroot = workspace
else
    local Parent = script.Parent
    local picker = Parent:WaitForChild("picker")
    local list = picker:WaitForChild("list")
    local bottom = Parent:WaitForChild("bottom")
    local spawnroom = shared.spawnroom or workspace:WaitForChild("spawn_room")
    local tankpreview = spawnroom:WaitForChild("tankpreview")

    function u870.gui() -- Line: 56; upvalues: Parent (val)
        return Parent
    end

    function u870.picker() -- Line: 57; upvalues: picker (val)
        return picker
    end

    function u870.list() -- Line: 58; upvalues: list (val)
        return list
    end

    function u870.open() -- Line: 59; upvalues: Parent (val), picker (val)
        return Parent.Enabled and picker.Visible
    end

    function u870.low() -- Line: 60; upvalues: bottom (val)
        return bottom.AbsolutePosition.Y
    end

    function u870.vehicle() -- Line: 61; upvalues: tankpreview (val)
        return tankpreview:FindFirstChild("loaded")
    end

    function u870.scale() -- Line: 62; upvalues: picker (val)
        return picker.AbsoluteSize.X / 204
    end

    u870.standroot = spawnroom

    function u870.fitted() -- Line: 66; upvalues: list (val)
        local Visible

        for k, v in pairs(list:GetChildren()) do
            Visible = v:IsA("GuiButton") and v.Visible and v:FindFirstChild("selected")

            if Visible and Visible.Enabled then
                return not (v.Name == "empty") and v.Name or nil
            end
        end

        return nil
    end
end

RunService:UnbindFromRenderStep("weaponcard")

local _pairs = pairs

for k, v in _pairs({
    u870.standroot:FindFirstChild("weaponstand"),
    u870.gui() and u870.gui():FindFirstChild("weaponstats"),
    u870.gui() and u870.gui():FindFirstChild("weaponlead"),
}) do
    if v then
        v:Destroy()
    end
end

shared.loadoutstand = nil

local function val(a1, a2) -- Line: 154
    local v1 = a1 and a1:FindFirstChild(a2)
    return v1 and v1:IsA("ValueBase") and v1.Value or nil
end

local function num(a1) -- Line: 160
    if a1 >= 100 then
        return (tostring((math.round(a1))))
    end

    return ((string.format("%.1f", a1)):gsub("%.0$", ""))
end

local function types() -- Line: 166; upvalues: ReplicatedStorage (val)
    local VehicleModuleScripts = ReplicatedStorage:FindFirstChild("VehicleModuleScripts")
    return VehicleModuleScripts and VehicleModuleScripts:FindFirstChild("ATGMTypes")
end

local function readstats(a1) -- Line: 172; upvalues: u862 (val), ReplicatedStorage (val), u74 (val)
    local u106, v1, v2
    local u1009 = {}
    u1009.name = a1.Name:upper()
    u1009.title = a1.Name
    u1009.tier = tonumber((a1:GetAttribute("Tier")))
    u1009.mass = tonumber((a1:GetAttribute("Mass")))
    u1009.grid = {}
    local v3 = nil
    local v4 = (1 / 0)

    for k, v in pairs(a1:GetChildren()) do
        if u862[v.Name] and v:FindFirstChild("Config") then
            v2 = tonumber((v:GetAttribute("Order"))) or 0

            if v2 < v4 then
                v3 = v
                v4 = v2
            end
        end
    end

    local Config = v3 and v3.Config
    local Shells = Config and Config:FindFirstChild("Shells")
    local ATGM = Shells

    if ATGM then
        ATGM = Shells:FindFirstChild("ATGM")

        if not ATGM then
            ATGM = Shells:FindFirstChildWhichIsA("Folder")
        end
    end

    if not ATGM then
        return u1009
    end

    local ATGMType = ATGM and ATGM:FindFirstChild("ATGMType")
    local Value = ATGMType and ATGMType:IsA("ValueBase") and ATGMType.Value or nil

    if typeof(Value) ~= "string" then
        u106 = nil
    else
        local VehicleModuleScripts = ReplicatedStorage:FindFirstChild("VehicleModuleScripts")

        if not VehicleModuleScripts or not VehicleModuleScripts:FindFirstChild("ATGMTypes") then
            u106 = nil
        else
            local VehicleModuleScripts_2 = ReplicatedStorage:FindFirstChild("VehicleModuleScripts")
            u106 = (VehicleModuleScripts_2 and VehicleModuleScripts_2:FindFirstChild("ATGMTypes")):FindFirstChild(Value)

            if not u106 then
                u106 = nil
            end
        end
    end

    local function a(a1) -- Line: 196; upvalues: u106 (val), ATGM (val)
        local Attribute = u106 and u106:GetAttribute(a1)

        if Attribute == nil then
            Attribute = ATGM:GetAttribute(a1)
        end

        return Attribute
    end

    u1009.round = u106 and u106:IsA("BasePart") and u106 or nil
    local Attribute_3 = Value

    if not Attribute_3 then
        Attribute_3 = ATGM:GetAttribute("ShellName")

        if not Attribute_3 then
            local ShellName = ATGM and ATGM:FindFirstChild("ShellName")
            Attribute_3 = ShellName and ShellName:IsA("ValueBase") and ShellName.Value or nil
                or ATGM.Name
        end
    end

    u1009.sub = Attribute_3
    local v5 = ATGM and ATGM:FindFirstChild("ShellSpeed")
    u1009.speed = tonumber(v5 and v5:IsA("ValueBase") and v5.Value or nil)
    local LaunchVelocity = ATGM and ATGM:FindFirstChild("LaunchVelocity")
    local v6 = tonumber(LaunchVelocity and LaunchVelocity:IsA("ValueBase") and LaunchVelocity.Value or nil)

    if v6 and u1009.speed and v6 < u1009.speed then
        u1009.launch = v6
        local Attribute_4 = u106 and u106:GetAttribute("AccelTime")

        if Attribute_4 == nil then
            Attribute_4 = ATGM:GetAttribute("AccelTime")
        end

        u1009.burn = tonumber(Attribute_4) or 10
    end

    v6 = ATGM and ATGM:FindFirstChild("Penetration")
    u1009.pen = tonumber(v6 and v6:IsA("ValueBase") and v6.Value or nil)
    local GunCaliber = Config and Config:FindFirstChild("GunCaliber")
    v2 = tonumber(GunCaliber and GunCaliber:IsA("ValueBase") and GunCaliber.Value or nil)
    local ExplosiveMult = ATGM and ATGM:FindFirstChild("ExplosiveMult")
    local v7 = tonumber(ExplosiveMult and ExplosiveMult:IsA("ValueBase") and ExplosiveMult.Value or nil)

    if v2 and v7 and v7 > 0 and u74[ATGM.Name] and ATGM:GetAttribute("Kinetic") ~= true then
        u1009.kg = (v2 / 40) ^ 3 * v7 / u74[ATGM.Name]
    end

    local function cell(a1, a2) -- Line: 224; upvalues: u1009 (val)
        table.insert(
            u1009.grid,
            {a1, a2}
        )
    end

    if ATGM.Name == "ATGM" then
        local Attribute_5 = u106 and u106:GetAttribute("SeekerType")

        if not Attribute_5 and u106 and u106:GetAttribute("ir") == true then
            Attribute_5 = "IR"
        end

        local v8 = false

        if u106 ~= nil then
            v8 = u106:GetAttribute("LaserGuided") == true
        end

        local PID = ATGM and ATGM:FindFirstChild("PID")
        local Value_7 = PID and PID:IsA("ValueBase") and PID.Value or nil
        local v9 = true

        if Attribute_5 == nil then
            v9 = v8

            if not v9 then
                local v10 = false

                if typeof(Value_7) == "Vector3" then
                    v10 = Value_7.Magnitude < 1e-06
                end

                v9 = not v10
            end
        end

        u1009.guidance = if not Attribute_5 then
            if not v8 then if not v9 then "None" else "SACLOS" else "Laser"
        else
            v8 and ("%* Laser"):format(Attribute_5)
                or Attribute_5 or (if not v8 then if not v9 then "None" else "SACLOS" else "Laser")
        local v11 = {"GUIDANCE", u1009.guidance}

        table.insert(u1009.grid, v11)

        if v9 then
            local Attribute_6 = u106 and u106:GetAttribute("MaxG")

            if Attribute_6 == nil then
                Attribute_6 = ATGM:GetAttribute("MaxG")
            end

            v11 = tonumber(Attribute_6) or 4
            table.insert(
                u1009.grid,
                {
                    "MAX G",
                    (("%* G"):format(if not (v11 >= 100) then (string.format("%.1f", v11)):gsub("%.0$", "") else tostring((math.round(v11))))),
                }
            )
        end

        v8 = ATGM and ATGM:FindFirstChild("MaxRange")
        local v12 = tonumber(v8 and v8:IsA("ValueBase") and v8.Value or nil)

        if v12 then
            v11 = v12 > 100 and v12 / 1000 or v12
            table.insert(
                u1009.grid,
                {
                    "RANGE",
                    (("%* km"):format(if not (v11 >= 100) then (string.format("%.1f", v11)):gsub("%.0$", "") else tostring((math.round(v11))))),
                }
            )
        end

        if v9 then
            v12 = tonumber(u106 and u106:GetAttribute("LoftHeight"))
            table.insert(
                u1009.grid,
                {
                    "ATTACK",
                    if not v12 then "Direct" else if not (v12 > 0) then "Direct" else "Top",
                }
            )
        end
    end

    if not ATGM:GetAttribute("ArmDistance") then
        if ATGM.Name == "ATGM" then
            table.insert(
                u1009.grid,
                {"AIRBURST", "No"}
            )
        end
    elseif tonumber((ATGM:GetAttribute("FuseRadius"))) then
        local Attribute_9 = ATGM:GetAttribute("FuseRadius")
        table.insert(
            u1009.grid,
            {
                "AIRBURST",
                (("%* m"):format(if not (Attribute_9 >= 100) then (string.format("%.1f", Attribute_9)):gsub("%.0$", "") else tostring((math.round(Attribute_9))))),
            }
        )
    elseif ATGM.Name == "ATGM" then
        table.insert(
            u1009.grid,
            {"AIRBURST", "No"}
        )
    end

    local v13 = tonumber((v3:GetAttribute("MaxVehicleSpeed")))

    if v13 and v13 < 100 then
        table.insert(
            u1009.grid,
            {
                "FIRE UNDER",
                (("%* km/h"):format(if not (v13 >= 100) then (string.format("%.1f", v13)):gsub("%.0$", "") else tostring((math.round(v13))))),
            }
        )
    end

    v13 = 0

    for k2, i in pairs(a1:GetChildren()) do
        if i.Name == v3.Name then
            v1 = tonumber((i:GetAttribute("MaxAmmo"))) or tonumber((i:GetAttribute("Ammo"))) or 0
            v13 = v13 + v1
        end
    end

    if v13 > 0 then
        u1009.rounds = v13
        table.insert(
            u1009.grid,
            {"ROUNDS", (tostring(v13))}
        )
    end

    v3 = Config and Config:FindFirstChild("ReloadTime")
    v13 = tonumber(v3 and v3:IsA("ValueBase") and v3.Value or nil)

    if v13 then
        table.insert(
            u1009.grid,
            {
                "RELOAD",
                (("%* s"):format(if not (v13 >= 100) then (string.format("%.1f", v13)):gsub("%.0$", "") else tostring((math.round(v13))))),
            }
        )
    end

    if v2 then
        u1009.cal = v2
        table.insert(
            u1009.grid,
            {
                "CALIBRE",
                (("%* mm"):format(if not (v2 >= 100) then (string.format("%.1f", v2)):gsub("%.0$", "") else tostring((math.round(v2))))),
            }
        )
    end

    return u1009
end

local u208 = {}

local function stats(a1) -- Line: 302; upvalues: ReplicatedStorage (val), u208 (val), readstats (val)
    if typeof(a1) ~= "string" then
        return nil
    end

    local Loadouts = ReplicatedStorage:FindFirstChild("Loadouts")
    local v1 = Loadouts and Loadouts:FindFirstChild(a1)

    if not v1 then
        return nil
    end

    local v2 = u208[v1]

    if not v2 then
        local v3
        local success, err = pcall(readstats, v1)

        if not success then
            v3 = {name = a1:upper(), title = a1}
            v3.grid = {}
        else
            v3 = err

            if not v3 then
                v3 = {name = a1:upper(), title = a1}
                v3.grid = {}
            end
        end

        u208[v1] = v3
    end

    return v2
end

local function new(a1, a2, a3) -- Line: 324
    local v1 = Instance.new(a1)

    for k, v in pairs(a2) do
        v1[k] = v
    end

    v1.Parent = a3

    return v1
end

local function text(a1, a2) -- Line: 336; upvalues: u38 (val), u858 (val)
    local v1 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        TextSize = 10,
        FontFace = u38,
        TextColor3 = u858,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
    }
    local v2 = Instance.new("TextLabel")

    for k, v in pairs(v1) do
        v2[k] = v
    end

    v2.Parent = a1

    for k2, i in pairs(a2) do
        v2[k2] = i
    end

    return v2
end

local function list_2(a1, a2) -- Line: 354
    local v1 = {
        FillDirection = Enum.FillDirection.Vertical,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, a2 or 0),
    }
    local v2 = Instance.new("UIListLayout")

    for k, v in pairs(v1) do
        v2[k] = v
    end

    v2.Parent = a1

    return v2
end

local function padding(a1, a2, a3, a4, a5) -- Line: 362
    local v1 = {
        PaddingLeft = UDim.new(0, a2),
        PaddingTop = UDim.new(0, a3),
        PaddingRight = UDim.new(0, a4),
        PaddingBottom = UDim.new(0, a5),
    }
    local v2 = Instance.new("UIPadding")

    for k, v in pairs(v1) do
        v2[k] = v
    end

    v2.Parent = a1

    return v2
end

local u886 = {}
local u890 = {}

local function fadeseq(a1) -- Line: 374; upvalues: u58 (val)
    return ColorSequence.new({
        ColorSequenceKeypoint.new(0, a1),
        ColorSequenceKeypoint.new(0.3, a1),
        ColorSequenceKeypoint.new(0.7, u58),
        (ColorSequenceKeypoint.new(1, u58)),
    })
end

local function paint(a1, a2) -- Line: 383; upvalues: u886 (val), THEME (val)
    u886[a1] = a2
    a1[a2] = THEME.Value

    return a1
end

local function panel(a1, a2)
    -- Line: 391
    -- upvalues: u58 (val), u858 (val), u890 (val), fadeseq (val), THEME (val), list_2 (val), u886 (val), padding (val)
    -- upvalues: text (val), u846 (val), u854 (val)
    local v1 = {
        BackgroundTransparency = 0.1,
        BorderSizePixel = 0,
        BackgroundColor3 = u58,
        Size = UDim2.fromOffset(a2, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
    }
    local v2 = Instance.new("Frame")

    for k, v in pairs(v1) do
        v2[k] = v
    end

    v2.Parent = a1
    local v3 = {Thickness = 3, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = u858}
    v1 = Instance.new("UIStroke")

    for k2, i in pairs(v3) do
        v1[k2] = i
    end

    v1.Parent = v2
    local v4 = {Rotation = -13, Color = fadeseq(THEME.Value)}
    local v5 = Instance.new("UIGradient")

    for k3, j in pairs(v4) do
        v5[k3] = j
    end

    v5.Parent = v1
    u890[v5] = true

    list_2(v2)

    v3 = {
        Name = "head",
        LayoutOrder = 1,
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
    }
    v1 = Instance.new("Frame")

    for k4, k5 in pairs(v3) do
        v1[k4] = k5
    end

    v1.Parent = v2
    u886[v1] = "BackgroundColor3"
    v1.BackgroundColor3 = THEME.Value
    v3 = {
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.72),
            NumberSequenceKeypoint.new(0.6, 1),
            (NumberSequenceKeypoint.new(1, 1)),
        }),
    }
    local UIGradient = Instance.new("UIGradient")

    for k6, n in pairs(v3) do
        UIGradient[k6] = n
    end

    UIGradient.Parent = v1
    padding(v1, 10, 7, 10, 7)
    list_2(v1, 1)

    v5 = {LayoutOrder = 1, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 17)}
    v3 = Instance.new("Frame")

    for k7, m in pairs(v5) do
        v3[k7] = m
    end

    v3.Parent = v1
    v4 = {LayoutOrder = 2, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 12)}
    v5 = Instance.new("Frame")

    for k8, i5 in pairs(v4) do
        v5[k8] = i5
    end

    v5.Parent = v1
    local v6 = {LayoutOrder = 3, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 12)}
    v4 = Instance.new("Frame")

    for k9, i6 in pairs(v6) do
        v4[k9] = i6
    end

    v4.Parent = v1
    v6 = {
        frame = v2,
        head = v1,
        r3 = v4,
        name = text(
            v3,
            {
                TextSize = 14,
                Size = UDim2.new(1, -20, 1, 0),
                TextTruncate = Enum.TextTruncate.AtEnd,
            }
        ),
    }

    text(
        v3,
        {
            TextSize = 13,
            Text = "//",
            Size = UDim2.fromScale(1, 1),
            TextXAlignment = Enum.TextXAlignment.Right,
        }
    )

    v6.sub = text(
        v5,
        {
            Size = UDim2.new(1, -50, 1, 0),
            FontFace = u846,
            TextColor3 = u854,
            TextTruncate = Enum.TextTruncate.AtEnd,
        }
    )
    v6.tier = text(
        v5,
        {
            Size = UDim2.fromScale(1, 1),
            TextColor3 = u854,
            TextXAlignment = Enum.TextXAlignment.Right,
        }
    )
    v6.mass = text(
        v4,
        {
            Size = UDim2.fromScale(1, 1),
            TextColor3 = u854,
            TextXAlignment = Enum.TextXAlignment.Right,
        }
    )
    local v7 = {
        Name = "body",
        LayoutOrder = 2,
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
    }
    local v8 = Instance.new("Frame")

    for k10, i7 in pairs(v7) do
        v8[k10] = i7
    end

    v8.Parent = v2
    v6.body = v8

    return v6
end

local function header(a1, a2, a3) -- Line: 453
    a1.name.Text = a2.name
    a1.sub.Text = a3 or ""
    local tier = a1.tier
    local v1 = a2.tier and ("Tier %*"):format(a2.tier) or ""
    tier.Text = v1
    local mass_2 = a1.mass

    if not a2.mass then
        v1 = ""
    else
        local mass = a2.mass
        v1 = ("%* kg"):format(if not (mass >= 100) then (string.format("%.1f", mass)):gsub("%.0$", "") else tostring((math.round(mass))))
            or ""
    end

    mass_2.Text = v1
    a1.r3.Visible = a2.mass ~= nil
end

local u906 = panel(nil, 310)
local u898 = {}
u906.frame.Name = "weaponstats"
u906.frame.Visible = false
local frame = u906.frame
local u910 = Instance.new("UIScale")

for k2, i in pairs({}) do
    u910[k2] = i
end

u910.Parent = frame
padding(u906.body, 10, 8, 10, 10)
list_2(u906.body, 8)

local v4 = {Name = "speed", LayoutOrder = 1, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 44)}
local body = u906.body
local v5 = Instance.new("Frame")

for k3, j in pairs(v4) do
    v5[k3] = j
end

v5.Parent = body
text(
    v5,
    {TextSize = 9, Text = "SPEED", Size = UDim2.new(0.5, 0, 0, 11)}
)

text(
    v5,
    {
        TextSize = 9,
        Text = "m/s",
        Size = UDim2.new(1, 0, 0, 11),
        FontFace = u846,
        TextColor3 = u854,
        TextXAlignment = Enum.TextXAlignment.Right,
    }
)

local v6 = {
    BackgroundTransparency = 0.15,
    BorderSizePixel = 0,
    Position = UDim2.fromOffset(0, 15),
    Size = UDim2.new(1, 0, 0, 13),
    BackgroundColor3 = Color3.new(0, 0, 0),
}
v4 = Instance.new("Frame")

for k4, k5 in pairs(v6) do
    v4[k4] = k5
end

v4.Parent = v5
local v7 = {BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.fromScale(0, 1)}
v6 = Instance.new("CanvasGroup")

for k6, n in pairs(v7) do
    v6[k6] = n
end

v6.Parent = v4

for m = 0, 60 do
    v1 = {
        BorderSizePixel = 0,
        Rotation = 45,
        BackgroundColor3 = v2,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0, m * 7, 0.5, 0),
        Size = UDim2.fromOffset(3, 30),
    }
    Frame = Instance.new("Frame")

    for k7, i5 in pairs(v1) do
        Frame[k7] = i5
    end

    Frame.Parent = v6
end

v7 = Instance.new("Frame")

for k8, i6 in pairs({BorderSizePixel = 0}) do
    v7[k8] = i6
end

v7.Parent = v4
u886[v7] = "BackgroundColor3"
v7.BackgroundColor3 = THEME.Value
u898.burn = text(
    v7,
    {
        TextSize = 8,
        Size = UDim2.fromScale(1, 1),
        TextColor3 = u850,
        TextXAlignment = Enum.TextXAlignment.Center,
    }
)
u898.slats = v6
u898.lime = v7
local v8 = {BorderSizePixel = 0, BackgroundColor3 = u858, Size = UDim2.new(0, 2, 1, 4)}
local v9 = Instance.new("Frame")

for k9, i7 in pairs(v8) do
    v9[k9] = i7
end

v9.Parent = v4
u898.t1 = v9
v8 = {BorderSizePixel = 0, BackgroundColor3 = u858, Size = UDim2.new(0, 2, 1, 4)}
v9 = Instance.new("Frame")

for k10, i8 in pairs(v8) do
    v9[k10] = i8
end

v9.Parent = v4
u898.t2 = v9
u898.n1 = text(
    v4,
    {
        AnchorPoint = Vector2.new(0.5, 0),
        Size = UDim2.fromOffset(40, 12),
        FontFace = u846,
        TextColor3 = u854,
        TextXAlignment = Enum.TextXAlignment.Center,
    }
)
u898.n2 = text(
    v4,
    {
        AnchorPoint = Vector2.new(0.5, 0),
        Size = UDim2.fromOffset(40, 12),
        FontFace = u846,
        TextColor3 = u854,
        TextXAlignment = Enum.TextXAlignment.Center,
    }
)
u898.speed = v5
v9 = {
    Name = "bars",
    LayoutOrder = 2,
    BackgroundTransparency = 1,
    Size = UDim2.new(1, 0, 0, 0),
    AutomaticSize = Enum.AutomaticSize.Y,
}
local body_2 = u906.body
local u558 = Instance.new("Frame")

for k11, i9 in pairs(v9) do
    u558[k11] = i9
end

u558.Parent = body_2
list_2(u558, 5)

local function bar(a1, a2) -- Line: 515; upvalues: u558 (val), text (val), u886 (val), THEME (val), u850 (val)
    local v1 = {BackgroundTransparency = 1, LayoutOrder = a1, Size = UDim2.new(1, 0, 0, 16)}
    local v2 = Instance.new("Frame")

    for k, v in pairs(v1) do
        v2[k] = v
    end

    v2.Parent = u558
    text(
        v2,
        {TextSize = 9, Size = UDim2.new(0, 84, 1, 0), Text = a2}
    )

    local v3 = {
        BackgroundTransparency = 0.15,
        BorderSizePixel = 0,
        Position = UDim2.fromOffset(88, 0),
        Size = UDim2.new(1, -88, 1, 0),
        BackgroundColor3 = Color3.new(0, 0, 0),
    }
    v1 = Instance.new("Frame")

    for k2, i in pairs(v3) do
        v1[k2] = i
    end

    v1.Parent = v2
    local v4 = {BorderSizePixel = 0, Size = UDim2.fromScale(0, 1)}
    v3 = Instance.new("Frame")

    for k3, j in pairs(v4) do
        v3[k3] = j
    end

    v3.Parent = v1
    u886[v3] = "BackgroundColor3"
    v3.BackgroundColor3 = THEME.Value

    return {
        row = v2,
        fill = v3,
        inside = text(
            v3,
            {
                TextSize = 9,
                Size = UDim2.fromScale(1, 1),
                TextColor3 = u850,
                TextXAlignment = Enum.TextXAlignment.Center,
            }
        ),
        outside = text(
            v1,
            {TextSize = 9, Size = UDim2.new(0, 60, 1, 0)}
        ),
    }
end

u898.pen = bar(1, "PENETRATION")
u898.exp = bar(2, "EXPLOSIVE")
u898.bars = u558
v8 = {
    Name = "grid",
    LayoutOrder = 3,
    BackgroundTransparency = 1,
    Size = UDim2.new(1, 0, 0, 0),
    AutomaticSize = Enum.AutomaticSize.Y,
}
local body_3 = u906.body
v9 = Instance.new("Frame")

for k12, i10 in pairs(v8) do
    v9[k12] = i10
end

v9.Parent = body_3
u898.grid = v9
v9 = {
    CellSize = UDim2.new(0.3333333333333333, -4, 0, 22),
    CellPadding = UDim2.fromOffset(6, 6),
    SortOrder = Enum.SortOrder.LayoutOrder,
}
local grid = u898.grid
v6 = Instance.new("UIGridLayout")

for k13, i11 in pairs(v9) do
    v6[k13] = i11
end

v6.Parent = grid
v5 = {
    Name = "weaponlead",
    BorderSizePixel = 0,
    Visible = false,
    AnchorPoint = Vector2.new(0.5, 0.5),
}
local u660 = Instance.new("Frame")

for k14, i12 in pairs(v5) do
    u660[k14] = i12
end

u660.Parent = nil
u886[u660] = "BackgroundColor3"
u660.BackgroundColor3 = THEME.Value

local function setbar(a1, a2, a3, a4) -- Line: 559
    a1.row.Visible = a2 ~= nil

    if not a2 then
        return
    end

    local v1 = math.clamp(a2 / a3, 0, 1)
    local v2 = 54 <= v1 * 202
    a1.fill.Size = UDim2.fromScale(v1, 1)
    local v3 = v2 and a4 or ""
    a1.inside.Text = v3
    v3 = if not v2 then a4 else ""
    a1.outside.Text = v3
    a1.outside.Position = UDim2.new(v1, 6, 0, 0)
end

local function fillcard(a1)
    -- Line: 573
    -- upvalues: header (val), u906 (val), u898 (val), setbar (val), text (val), u846 (val), u854 (val)
    local grid_2
    local v1 = u906
    local v2 = a1

    header(v1, v2, a1.guidance and a1.sub and ("%*  %*"):format(a1.sub, a1.guidance) or a1.sub)

    local v3 = false

    if a1.speed ~= nil then
        v3 = 0 < a1.speed
    end

    u898.speed.Visible = v3

    if v3 then
        local v4
        v1 = a1.speed * 1.1
        v2 = a1.launch and a1.launch / v1 or 0
        local v5 = a1.speed / v1
        u898.slats.Size = UDim2.fromScale(v2, 1)
        u898.lime.Position = UDim2.fromScale(v2, 0)
        u898.lime.Size = UDim2.fromScale(v5 - v2, 1)
        local burn = u898.burn

        if not a1.burn or not (80 <= (v5 - v2) * 290) then
            v4 = ""
        else
            local burn_2 = a1.burn
            v4 = ("BURN TIME %* S"):format(if not (burn_2 >= 100) then (string.format("%.1f", burn_2)):gsub("%.0$", "") else tostring((math.round(burn_2))))
                or ""
        end

        burn.Text = v4
        u898.t1.Visible = a1.launch ~= nil
        u898.n1.Visible = a1.launch ~= nil
        u898.t1.Position = UDim2.new(v2, -1, 0, 0)
        u898.n1.Position = UDim2.new(v2, 0, 1, 5)
        local n1_2 = u898.n1
        v4 = a1.launch and tostring((math.round(a1.launch))) or ""
        n1_2.Text = v4
        u898.t2.Position = UDim2.new(v5, -1, 0, 0)
        u898.n2.Position = UDim2.new(v5, 0, 1, 5)
        u898.n2.Text = tostring((math.round(a1.speed)))
    end

    local pen = u898.pen
    local pen_2 = a1.pen
    local pen_3 = a1.pen

    if pen_3 then
        local pen_4 = a1.pen
        pen_3 = ("%* MM"):format(if not (pen_4 >= 100) then (string.format("%.1f", pen_4)):gsub("%.0$", "") else tostring((math.round(pen_4))))
    end

    setbar(pen, pen_2, 1200, pen_3)

    local exp = u898.exp
    local kg = a1.kg
    local kg_2 = a1.kg

    if kg_2 then
        local kg_3 = a1.kg
        kg_2 = ("%* KG"):format(if not (kg_3 >= 100) then (string.format("%.1f", kg_3)):gsub("%.0$", "") else tostring((math.round(kg_3))))
    end

    setbar(exp, kg, 50, kg_2)

    local bars = u898.bars
    v2 = true

    if a1.pen == nil then
        v2 = a1.kg ~= nil
    end

    bars.Visible = v2

    for k, v in pairs(u898.grid:GetChildren()) do
        if v:IsA("Frame") then
            v:Destroy()
        end
    end

    for i, i2 in ipairs(a1.grid) do
        grid_2 = u898.grid
        v3 = Instance.new("Frame")

        for k2, j in pairs({BackgroundTransparency = 1, LayoutOrder = i}) do
            v3[k2] = j
        end

        v3.Parent = grid_2
        text(
            v3,
            {TextSize = 9, Size = UDim2.new(1, 0, 0, 10), Text = i2[1]}
        )

        text(
            v3,
            {
                Position = UDim2.fromOffset(0, 11),
                Size = UDim2.new(1, 0, 0, 11),
                FontFace = u846,
                TextColor3 = u854,
                Text = i2[2],
                TextTruncate = Enum.TextTruncate.AtEnd,
            }
        )
    end

    u898.grid.Visible = #a1.grid > 0
end

local function inside(a1, a2) -- Line: 619
    local AbsolutePosition = a1.AbsolutePosition
    local AbsoluteSize = a1.AbsoluteSize
    local v1 = false

    if AbsolutePosition.X <= a2.X then
        v1 = false

        if a2.X <= AbsolutePosition.X + AbsoluteSize.X then
            v1 = false

            if AbsolutePosition.Y <= a2.Y then
                v1 = a2.Y <= AbsolutePosition.Y + AbsoluteSize.Y
            end
        end
    end

    return v1
end

local function rowname(a1) -- Line: 625
    return not (a1.Name == "empty") and a1.Name or nil
end

local function hovered(a1) -- Line: 629; upvalues: GuiService (val), UserInputService (val)
    local AbsolutePosition_2, AbsoluteSize_2, v1
    local SelectedObject = GuiService.SelectedObject

    if SelectedObject and SelectedObject.Parent == a1 and SelectedObject:IsA("GuiButton") then
        return true, not (SelectedObject.Name == "empty") and SelectedObject.Name or nil
    end

    if (UserInputService:GetLastInputType()) == Enum.UserInputType.Touch then
        return false, nil
    end

    local v2 = (UserInputService:GetMouseLocation()) - GuiService:GetGuiInset()
    local AbsolutePosition = a1.AbsolutePosition
    local AbsoluteSize = a1.AbsoluteSize
    local v3 = false

    if AbsolutePosition.X <= v2.X then
        v3 = false

        if v2.X <= AbsolutePosition.X + AbsoluteSize.X then
            v3 = false

            if AbsolutePosition.Y <= v2.Y then
                v3 = v2.Y <= AbsolutePosition.Y + AbsoluteSize.Y
            end
        end
    end

    if not v3 then
        return false, nil
    end

    for k, v in pairs(a1:GetChildren()) do
        if v:IsA("GuiButton") and v.Visible and v.Name ~= "template" then
            AbsolutePosition_2 = v.AbsolutePosition
            AbsoluteSize_2 = v.AbsoluteSize
            v1 = false

            if AbsolutePosition_2.X <= v2.X then
                v1 = false

                if v2.X <= AbsolutePosition_2.X + AbsoluteSize_2.X then
                    v1 = false

                    if AbsolutePosition_2.Y <= v2.Y then
                        v1 = v2.Y <= AbsolutePosition_2.Y + AbsoluteSize_2.Y
                    end
                end
            end

            if v1 then
                return true, not (v.Name == "empty") and v.Name or nil
            end
        end
    end

    return false, nil
end

local function current() -- Line: 653; upvalues: u870 (val), hovered (val)
    local v1 = u870.list()

    if v1 then
        local v2, v3 = hovered(v1)

        if v2 then
            return v3
        end
    end

    return u870.fitted()
end

local u694 = nil

local function within(a1, a2) -- Line: 669
    local v1 = a1.CFrame:PointToObjectSpace(a2)
    local v2 = a1.Size * 0.5
    local v3 = false

    if (math.abs(v1.X)) <= v2.X then
        v3 = false

        if (math.abs(v1.Y)) <= v2.Y then
            v3 = (math.abs(v1.Z)) <= v2.Z
        end
    end

    return v3
end

local function buried(a1) -- Line: 679; upvalues: u870 (val), u862 (val)
    local Size, v1, v2, v3, v4, v5, v6
    local v7 = u870.vehicle()

    if not v7 then
        return false
    end

    local v8 = {}
    local _pairs = pairs

    for k, v in _pairs(
        a1 or {}
    ) do
        for k2, i in pairs(v:GetDescendants()) do
            if i:IsA("BasePart")
                and u862[i.Name]
                and 1 <= (math.max(i.Size.X, i.Size.Y, i.Size.Z)) then
                table.insert(v8, i)
            end
        end
    end

    if #v8 == 0 then
        return false
    end

    local v9 = {}

    for k3, j in pairs(v7:GetDescendants()) do
        if j:IsA("BasePart") and not u862[j.Name] and j.Transparency < 0.9 then
            table.insert(v9, j)
        end
    end

    v7 = 0

    for k4, k5 in pairs(v8) do
        Size = k5.Size
        v1 = Size.X * Size.Y * Size.Z
        v2 = not (not (Size.Y <= Size.X) or not (Size.Z <= Size.X))
            and k5.CFrame.RightVector * Size.X
            or Size.Z <= Size.Y and k5.CFrame.UpVector * Size.Y
                or k5.CFrame.LookVector * Size.Z
        v6 = {k5.Position, k5.Position + v2 * 0.45, k5.Position - v2 * 0.45}

        for k6, n in pairs(v9) do
            if v1 < n.Size.X * n.Size.Y * n.Size.Z then
                v2 = true

                for k7, m in pairs(v6) do
                    v4 = n.CFrame:PointToObjectSpace(m)
                    v5 = n.Size * 0.5
                    v3 = false

                    if (math.abs(v4.X)) <= v5.X then
                        v3 = false

                        if (math.abs(v4.Y)) <= v5.Y then
                            v3 = (math.abs(v4.Z)) <= v5.Z
                        end
                    end

                    if not v3 then
                        v2 = false
                        break
                    end
                end

                if v2 then
                    v7 = v7 + 1
                    break
                end
            end
        end
    end

    local v10 = v7 * 2

    return #v8 <= v10
end

local function dropstand() -- Line: 736; upvalues: u694 (ref)
    if u694 then
        u694.model:Destroy()

        u694 = nil
    end

    shared.loadoutstand = nil
end

local function quiet(a1) -- Line: 745; upvalues: u866 (val)
    local v1 = a1

    for k, v in pairs(a1:GetDescendants()) do
        if v:IsA("LuaSourceContainer") then
            v:Destroy()
        elseif not v:IsA("Sound") then
            for k2, i in pairs(u866) do
                if v:IsA(i) then
                    v.Enabled = false
                end
            end
        else
            v:Destroy()
        end
    end

    local _pairs = pairs
    local v2 = {}
    local Descendants = v1:GetDescendants()
    v2[1] = v1
    v2[2] = unpack(Descendants)

    for k3, j in _pairs(v2) do
        if j:IsA("BasePart") then
            j.Anchored = true
            j.CanCollide = false
            j.CanQuery = false
            j.CanTouch = false
        end
    end
end

local function beam(a1, a2, a3, a4, a5) -- Line: 768
    local v1 = {
        LightEmission = 0,
        LightInfluence = 0,
        FaceCamera = true,
        Segments = 1,
        Attachment0 = a2,
        Attachment1 = a3,
        Color = ColorSequence.new(a4),
        Transparency = NumberSequence.new(0),
        Width0 = a5,
        Width1 = a5,
    }
    local v2 = Instance.new("Beam")

    for k, v in pairs(v1) do
        v2[k] = v
    end

    v2.Parent = a1

    return v2
end

local function att(a1, a2) -- Line: 783
    local v1 = Instance.new("Attachment")

    for k, v in pairs({}) do
        v1[k] = v
    end

    v1.Parent = a1
    v1.WorldPosition = a2

    return v1
end

local function makestand(a1, a2, a3) -- Line: 794; upvalues: u870 (val), u694 (ref)
    local v1 = u870.vehicle()

    if not v1 then
        return
    end

    local Pivot = v1:GetPivot()
    local v2 = Vector3.new(Pivot.RightVector.X, 0, Pivot.RightVector.Z)
    local v3 = Vector3.new(Pivot.LookVector.X, 0, Pivot.LookVector.Z)

    if not (v2.Magnitude < 0.001) and not (v3.Magnitude < 0.001) then
        local Y, v4, v5
        local Unit = v2.Unit
        local Unit_2 = v3.Unit
        local v6 = nil
        local v7 = nil
        local v8, v9, v10 = a1, a2, a3

        for k, v in pairs(v1:GetDescendants()) do
            if v:IsA("BasePart") and v.Transparency < 1 then
                v5 = v.Size * 0.5

                for k2, i in pairs({
                    v.CFrame * Vector3.new(v5.X, v5.Y, v5.Z),
                    v.CFrame * Vector3.new(-v5.X, -v5.Y, -v5.Z),
                    v.CFrame * Vector3.new(v5.X, -v5.Y, -v5.Z),
                    v.CFrame * Vector3.new(-v5.X, v5.Y, v5.Z),
                }) do
                    v6 = v6 and v6:Min(i) or i
                    v7 = v7 and v7:Max(i) or i
                end
            end
        end

        if not v6 then
            return
        end

        v1 = (v6 + v7) * 0.5
        local v11 = 0

        for k3, j in pairs({v6.X, v7.X}) do
            for k4, k5 in pairs({v6.Z, v7.Z}) do
                Y = v1.Y
                v11 = math.max(v11, (math.abs(((Vector3.new(j, Y, k5) - v1):Dot(Unit)))))
            end
        end

        v7 = (v9 - v1):Dot(Unit)
        local v12 = math.abs(v7)

        if not (math.max((v10 or 0) * 0.5, 0.5) < v12) then
            local CurrentCamera = workspace.CurrentCamera
            v4 = if not (0
                <= (CurrentCamera and (CurrentCamera.CFrame.Position - v1):Dot(Unit) or 1)) then
                -1
            else
                1
        else
            v4 = if not (v7 > 0) then -1 else 1
        end

        v7 = (v9 - v1):Dot(Unit_2)
        v12 = Unit * v4
        v4 = v1 + Unit_2 * v7 + v12 * (v11 + 5.3549999999999995)
        v4 = Vector3.new(v4.X, v6.Y, v4.Z)
        v11 = Instance.new("Model")

        for k6, n in pairs({Name = "weaponstand"}) do
            v11[k6] = n
        end

        v11.Parent = nil
        local v13 = {
            Name = "frame",
            Anchored = true,
            CanCollide = false,
            CanQuery = false,
            CanTouch = false,
            CastShadow = false,
            Transparency = 1,
            Size = Vector3.new(1, 10.710000038146973, 1),
            CFrame = CFrame.new(v4 + Vector3.new(0, 5.355000019073486, 0)),
        }
        v7 = Instance.new("Part")

        for k7, m in pairs(v13) do
            v7[k7] = m
        end

        v7.Parent = v11
        v11.PrimaryPart = v7
        v11.Parent = u870.standroot
        u694 = {
            key = v8,
            model = v11,
            env = v7,
            base = v4,
            out = v12,
        }
        local _shared = shared
        _shared.loadoutstand = {key = v8, model = v11}
    end
end

local function clearround() -- Line: 868; upvalues: u694 (ref)
    if not u694 then
        return
    end

    for k, v in pairs(u694.model:GetChildren()) do
        if v ~= u694.env then
            v:Destroy()
        end
    end

    for k2, i in pairs(u694.env:GetChildren()) do
        i:Destroy()
    end

    u694.nose = nil
end

local function fillstand(a1)
    -- Line: 882
    -- upvalues: clearround (val), u694 (ref), quiet (val), beam (val), text (val), u846 (val), u854 (val)
    clearround()

    if u694 and a1 and a1.round then
        local base = u694.base
        local v1 = a1.round:Clone()
        local Size = v1.Size
        local v2 = math.max(Size.X, Size.Y, Size.Z)
        local v3 = math.min(Size.X, Size.Y, Size.Z)
        local identity = not (v2 ~= Size.Z) and CFrame.Angles(1.5707963267948966, 0, 0)
            or not (v2 ~= Size.X) and CFrame.Angles(0, 0, 1.5707963267948966)
                or CFrame.identity

        quiet(v1)

        v1.CFrame = CFrame.new(base + Vector3.new(0, 1, 0) * v2 * 0.5) * identity
        v1.Parent = u694.model
        local v4 = base + Vector3.new(0, 1, 0) * v2
        local CurrentCamera = workspace.CurrentCamera
        local out = CurrentCamera
            and Vector3.new(CurrentCamera.CFrame.Position.X - base.X, 0, CurrentCamera.CFrame.Position.Z - base.Z)
            or u694.out
        local v5 = (0.001 < out.Magnitude and out.Unit or u694.out):Cross((Vector3.new(0, 1, 0)))
        v1 = v5 * (v3 * 0.5 + 0.6)
        local v6 = Color3.fromRGB(150, 150, 150)
        local env = u694.env
        local env_2 = u694.env
        local v7 = base + v1
        local v8 = Instance.new("Attachment")

        for k, v in pairs({}) do
            v8[k] = v
        end

        v8.Parent = env_2
        v8.WorldPosition = v7
        local env_3 = u694.env
        local v9 = v4 + v1
        local v10 = Instance.new("Attachment")

        for k2, i in pairs({}) do
            v10[k2] = i
        end

        v10.Parent = env_3
        v10.WorldPosition = v9

        beam(env, v8, v10, v6, 0.04)

        local env_4 = u694.env
        local env_5 = u694.env
        v7 = base + v1 - v5 * 0.3
        v8 = Instance.new("Attachment")

        for k3, j in pairs({}) do
            v8[k3] = j
        end

        v8.Parent = env_5
        v8.WorldPosition = v7
        local env_6 = u694.env
        v9 = base + v1 + v5 * 0.3
        v10 = Instance.new("Attachment")

        for k4, k5 in pairs({}) do
            v10[k4] = k5
        end

        v10.Parent = env_6
        v10.WorldPosition = v9

        beam(env_4, v8, v10, v6, 0.04)

        local env_7 = u694.env
        local env_8 = u694.env
        v7 = v4 + v1 - v5 * 0.3
        v8 = Instance.new("Attachment")

        for k6, n in pairs({}) do
            v8[k6] = n
        end

        v8.Parent = env_8
        v8.WorldPosition = v7
        local env_9 = u694.env
        v9 = v4 + v1 + v5 * 0.3
        v10 = Instance.new("Attachment")

        for k7, m in pairs({}) do
            v10[k7] = m
        end

        v10.Parent = env_9
        v10.WorldPosition = v9

        beam(env_7, v8, v10, v6, 0.04)

        local v11 = {
            StudsOffset = Vector3.new(0, 0.4000000059604645, 0),
            LightInfluence = 0,
            ResetOnSpawn = false,
        }
        local env_10 = u694.env
        v10 = v4 + v1
        local v12 = Instance.new("Attachment")

        for k8, i5 in pairs({}) do
            v12[k8] = i5
        end

        v12.Parent = env_10
        v12.WorldPosition = v10
        v11.Adornee = v12
        v11.Size = UDim2.fromScale(1.4, 0.32)
        local env_11 = u694.env
        v6 = Instance.new("BillboardGui")

        for k9, i6 in pairs(v11) do
            v6[k9] = i6
        end

        v6.Parent = env_11
        v8 = {
            TextScaled = true,
            Size = UDim2.fromScale(1, 1),
            FontFace = u846,
            TextColor3 = u854,
        }
        local v13 = v2 / 3.57
        v8.Text = ("%* m"):format(if not (v13 >= 100) then (string.format("%.1f", v13)):gsub("%.0$", "") else tostring((math.round(v13))))
        v8.TextXAlignment = Enum.TextXAlignment.Center

        text(v6, v8)

        v12 = u694
        v8 = u694
        u694.nose = v4
        v12.long = v2
        v8.wide = v3
    end
end

local function onscreen(a1) -- Line: 929
    local v1 = workspace.CurrentCamera:WorldToScreenPoint(a1)
    return (Vector2.new(v1.X, v1.Y)), 0 < v1.Z
end

local function placecard(a1, a2) -- Line: 935; upvalues: u870 (val), u910 (val), u906 (val), u660 (val), u694 (ref)
    local v1
    local v2 = math.max(u870.scale(), 0.5)

    if u910.Scale ~= v2 then
        u910.Scale = v2
    end

    local AbsolutePosition = a1.AbsolutePosition
    local X = a1.AbsoluteSize.X
    local v3 = v2 * 8
    local X_2 = u906.frame.AbsoluteSize.X
    local Y = u906.frame.AbsoluteSize.Y
    local v4 = AbsolutePosition.Y + v3
    local v5 = u870.low() - v3 - Y
    local v6 = nil
    local v7 = nil
    u660.Visible = false

    if u694 and u694.nose then
        local nose = u694.nose
        local v8 = workspace.CurrentCamera:WorldToScreenPoint(nose)
        local v9 = Vector2.new(v8.X, v8.Y)
        local v10 = 0 < v8.Z
        local base = u694.base
        local v11 = workspace.CurrentCamera:WorldToScreenPoint(base)
        v1 = Vector2.new(v11.X, v11.Y)
        v8 = 0 < v11.Z

        if v10 and v8 then
            local v12
            local v13 = (v9 - v1).Magnitude / u694.long * u694.wide * 0.5
            v11 = v3 * 4
            v6 = math.max(v9.X, v1.X) + v13 + v11
            local v14 = v6 + X_2

            if not (AbsolutePosition.X + X - v3 < v14) then
                v12 = v6
            else
                v6 = math.min(v9.X, v1.X) - v13 - v11 - X_2
                v12 = v6 + X_2
            end

            v14 = v9
            local v15 = Vector2.new(v12, (math.clamp(v9.Y - Y * 0.12, v4, (math.max(v5, v4)))) + v2 * 14)
            v12 = v15 - v14
            u660.Position = UDim2.fromOffset(math.round((v14.X + v15.X) * 0.5 - AbsolutePosition.X), (math.round((v14.Y + v15.Y) * 0.5 - AbsolutePosition.Y)))
            u660.Size = UDim2.fromOffset(math.round(v12.Magnitude), (math.max(math.round(v2 * 2), 1)))
            u660.Rotation = math.deg((math.atan2(v12.Y, v12.X)))
            u660.Visible = true
        end
    end

    if not v6 then
        local X_9 = a2.AbsolutePosition.X
        local Y_4 = a2.AbsolutePosition.Y
        v6 = X_9 + a2.AbsoluteSize.X + v3
        v1 = v6 + X_2

        if AbsolutePosition.X + X - v3 < v1 then
            v6 = X_9 - v3 - X_2
        end

        v7 = math.max(math.min(Y_4, v5), v4)
    end

    v5 = UDim2.fromOffset(math.round(v6 - AbsolutePosition.X), (math.round(v7 - AbsolutePosition.Y)))

    if u906.frame.Position ~= v5 then
        u906.frame.Position = v5
    end
end

local u709 = false
local u710 = false
local u711 = {at = 0, hidden = false}

THEME.Changed:Connect(function(a1) -- Line: 1004; upvalues: u890 (val), fadeseq (val), u886 (val)
    for k in pairs(u890) do
        if not k.Parent then
            u890[k] = nil
        else
            k.Color = fadeseq(a1)
        end
    end

    for k2, v in pairs(u886) do
        if not k2.Parent then
            u886[k2] = nil
        else
            k2[v] = a1
        end
    end
end)

local function updatestand(a1, a2, a3)
    -- Line: 1023
    -- upvalues: u711 (val), u710 (ref), u694 (ref), buried (val), u870 (val), stats (val), makestand (val)
    -- upvalues: fillstand (val)
    local v1, v2

    if not a1 then
        v2 = nil
    else
        local loadoutpresets = shared.loadoutpresets
        v2 = type(loadoutpresets) == "table"
            and not (type((rawget(loadoutpresets, "focuspoint"))) ~= "function") and loadoutpresets
            or nil
            or nil
    end

    local v3 = nil
    local v4 = nil
    local v5 = nil
    local v6 = nil

    if v2 then
        local err, success, v7, v8
        success, err, v1, v7, v8 = pcall(v2.focuspoint, true)

        if success and typeof(err) == "Vector3" then
            v3 = err
            v4 = tonumber(v1)
            v5 = not (type(v7) ~= "table") and v7 or {}
            v6 = v8
        end
    end

    if not v6 then
        u711.key = nil
        u711.sig = nil
        u711.first = nil
        u710 = false

        if u694 then
            u694.model:Destroy()

            u694 = nil
        end

        shared.loadoutstand = nil

        return
    end

    v2 = v5[1]
    local v9 = ("%*|%*"):format(v6, #v5)
    local v10 = os.clock()

    if u711.sig ~= v9 then
        u711.key = v6
        u711.sig = v9
        u711.first = v2
        u711.at = v10
        u711.hidden = buried(v5)
        u710 = false

        if u694 then
            u694.model:Destroy()

            u694 = nil
        end

        shared.loadoutstand = nil
    elseif u711.first == v2 then
        v1 = v10 - u711.at

        if v1 > 2 then
            u711.at = v10
            v1 = buried(v5)

            if v1 ~= u711.hidden then
                u711.hidden = v1
                u710 = false

                if u694 then
                    u694.model:Destroy()

                    u694 = nil
                end

                shared.loadoutstand = nil
            end
        end
    else
        u711.key = v6
        u711.sig = v9
        u711.first = v2
        u711.at = v10
        u711.hidden = buried(v5)
        u710 = false

        if u694 then
            u694.model:Destroy()

            u694 = nil
        end

        shared.loadoutstand = nil
    end

    v10 = u870.fitted()
    v9 = v10 and stats(v10)

    if u711.hidden and v9 and v9.round then
        if not u694 then
            makestand(v6, v3, v4)

            u710 = false
        end

        if u694 and a2 ~= u710 then
            u710 = a2
            fillstand(a3)
        end

        return
    end

    if u694 then
        u710 = false

        if u694 then
            u694.model:Destroy()

            u694 = nil
        end

        shared.loadoutstand = nil
    end
end

RunService:BindToRenderStep(
    "weaponcard",
    3002,
    function()
        -- Line: 1089
        -- upvalues: u870 (val), hovered (val), stats (val), u906 (val), u660 (val), u709 (ref), fillcard (val)
        -- upvalues: updatestand (val), placecard (val)
        local v1, v2
        local v3 = u870.gui()
        local v4 = u870.picker()
        local v5 = false

        if v3 ~= nil then
            v5 = false

            if v4 ~= nil then
                v5 = u870.open()
            end
        end

        if not v5 then
            v1 = nil
        else
            v2 = u870.list()

            if not v2 then
                v1 = u870.fitted()
            else
                local v6, v7 = hovered(v2)
                v1 = if not v6 then u870.fitted() else v7
            end

            if not v1 then
                v1 = nil
            end
        end

        v2 = v1 and stats(v1) or nil

        if v3 and u906.frame.Parent ~= v3 then
            u906.frame.Parent = v3
            u660.Parent = v3
        end

        if v1 ~= u709 then
            u709 = v1

            if v2 then
                fillcard(v2)
            end
        end

        updatestand(v5, v1, v2)

        u906.frame.Visible = v2 ~= nil

        if v2 and v3 then
            u906.frame.ZIndex = v4.ZIndex
            u660.ZIndex = v4.ZIndex

            placecard(v3, v4)

            return
        end

        u660.Visible = false
    end
)