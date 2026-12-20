-- Script path: game:GetService("StarterGui").GameGui.modifiers.modifiers
-- Decompile time: 47.35 ms

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local Players = game:GetService("Players")

game:GetService("TextService")

local LocalPlayer = Players.LocalPlayer
local list = script.Parent:WaitForChild("list")
local u41 = list:WaitForChild("template")
u41.Visible = false

if not workspace:GetAttribute("game_ready") then
    repeat
        task.wait(1)
    until workspace:GetAttribute("game_ready")
end

local u56 = false
TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.In)

local u66 = TweenInfo.new(10, Enum.EasingStyle.Linear, Enum.EasingDirection.In)
local u71 = TweenInfo.new(5, Enum.EasingStyle.Linear, Enum.EasingDirection.In)
local u76 = TweenInfo.new(7, Enum.EasingStyle.Linear, Enum.EasingDirection.In)
local u78 = {}
local u79 = {}
local u80 = {Density = 0.4, Offset = 0.12, Glare = 0.14, Haze = 2.19}
u80.Color = Color3.fromRGB(255, 255, 255)
u80.Decay = Color3.fromRGB(81, 87, 97)
local u91 = {Density = 0.3, Offset = 0.05, Glare = 0.14, Haze = 2.19}
u91.Color = Color3.fromRGB(30, 30, 33)
u91.Decay = Color3.fromRGB(13, 14, 16)
local u102 = {ClockTime = 0}
local u103 = {Density = true, Offset = true}
local modifier_colors = require(ReplicatedStorage:WaitForChild("modifier_colors"))
local Atmosphere = Lighting:WaitForChild("Atmosphere")
local u124 = workspace:WaitForChild("lightingref")
local u125 = {"Density", "Offset", "Color", "Decay", "Glare", "Haze"}
local u132 = {
    "ClockTime",
    "Brightness",
    "Ambient",
    "OutdoorAmbient",
    "ColorShift_Top",
    "ColorShift_Bottom",
    "EnvironmentDiffuseScale",
    "EnvironmentSpecularScale",
    "ExposureCompensation",
    "ShadowSoftness",
}

local function zoomed_in() -- Line: 55
    local success, err = pcall(function() -- Line: 56
        return shared.zoomed
    end)

    if not success or err == nil then
        return false
    end

    if typeof(err) == "Instance" then
        return err.Value == true
    end

    return err == true
end

local function thermals_active() -- Line: 65
    local success, err = pcall(function() -- Line: 66
        return shared.Thermals
    end)

    if not success then
        return false
    end

    return err == true
end

local function nightvision_active() -- Line: 71
    local success, err = pcall(function() -- Line: 72
        return shared.NightVision
    end)

    if not success then
        return false
    end

    return err == true
end

local function optics_suppressing() -- Line: 77
    local success, err = pcall(function() -- Line: 56
        return shared.zoomed
    end)
    local v1 = if success then
        if err ~= nil then
            if typeof(err) ~= "Instance" then err == true else err.Value == true
        else
            false
    else
        false

    if v1 then
        local success_2, err_2 = pcall(function() -- Line: 66
            return shared.Thermals
        end)
        v1 = if success_2 then err_2 == true else false

        if not v1 then
            local success_3, err_3 = pcall(function() -- Line: 72
                return shared.NightVision
            end)

            if not success_3 then
                return false
            end

            v1 = err_3 == true
        end
    end

    return v1
end

local u147 = false
local u148 = {}
local u149 = {}

local function get_default_atmo() -- Line: 86; upvalues: u124 (val), u125 (val)
    local Atmosphere = u124:FindFirstChildOfClass("Atmosphere")
    local v1 = {}

    if Atmosphere then
        for i, v in ipairs(u125) do
            v1[v] = Atmosphere[v]
        end
    end

    return v1
end

local function get_default_lighting() -- Line: 97; upvalues: u132 (val), u124 (val)
    local Attribute
    local v1 = {}

    for i, v in ipairs(u132) do
        Attribute = u124:GetAttribute(v)

        if Attribute ~= nil then
            v1[v] = Attribute
        end
    end

    return v1
end

local function build_atmo_for_state(a1)
    -- Line: 108
    -- upvalues: get_default_atmo (val), u80 (val), u91 (val), u103 (val)
    local v1 = {}

    for k, v in pairs((get_default_atmo())) do
        v1[k] = v
    end

    if a1 == "fog" then
        for k6, n in pairs(u80) do
            v1[k6] = n
        end

        return v1
    end

    if a1 == "night" then
        for k4, k5 in pairs(u91) do
            v1[k4] = k5
        end

        return v1
    end

    if a1 == "fog_night" then
        for k2, i in pairs(u91) do
            v1[k2] = i
        end

        for k3, j in pairs(u80) do
            if u103[k3] then
                v1[k3] = j
            end
        end
    end

    return v1
end

local function build_lighting_for_state(a1) -- Line: 139; upvalues: get_default_lighting (val), u102 (val)
    local v1 = {}

    for k, v in pairs((get_default_lighting())) do
        v1[k] = v
    end

    if a1 == "night" then
        for k2, i in pairs(u102) do
            v1[k2] = i
        end
    elseif a1 == "fog_night" then
        for k3, j in pairs(u102) do
            v1[k3] = j
        end
    end

    return v1
end

local function stop_marquee(a1) -- Line: 156; upvalues: u79 (val)
    local v1 = u79[a1]

    if v1 then
        if v1.thread then
            task.cancel(v1.thread)
        end

        if v1.baseSize then
            a1.Size = v1.baseSize
        end

        if v1.basePosition then
            a1.Position = v1.basePosition
        end

        u79[a1] = nil
    end
end

local function destroy_frame(a1) -- Line: 172; upvalues: u78 (val), u79 (val)
    local v1 = u78[a1]

    if v1 then
        local container = v1:FindFirstChild("container")

        if container then
            local str = container:FindFirstChild("str")

            if str then
                local v2 = u79[str]

                if v2 then
                    if v2.thread then
                        task.cancel(v2.thread)
                    end

                    if v2.baseSize then
                        str.Size = v2.baseSize
                    end

                    if v2.basePosition then
                        str.Position = v2.basePosition
                    end

                    u79[str] = nil
                end
            end
        end

        v1:Destroy()

        u78[a1] = nil
    end
end

function clear() -- Line: 187; upvalues: u78 (val), u79 (val), list (val)
    local container, str, v1, v2

    for k in pairs(u78) do
        v1 = u78[k]

        if v1 then
            container = v1:FindFirstChild("container")

            if container then
                str = container:FindFirstChild("str")

                if str then
                    v2 = u79[str]

                    if v2 then
                        if v2.thread then
                            task.cancel(v2.thread)
                        end

                        if v2.baseSize then
                            str.Size = v2.baseSize
                        end

                        if v2.basePosition then
                            str.Position = v2.basePosition
                        end

                        u79[str] = nil
                    end
                end
            end

            v1:Destroy()

            u78[k] = nil
        end
    end

    table.clear(u78)
    table.clear(u79)

    for k2, v in pairs(list:GetChildren()) do
        if v:IsA("Frame") and v.Name ~= "template" then
            v:Destroy()
        end
    end
end

local u159 = {}

function r_s(a1) -- Line: 203; upvalues: u159 (val)
    if u159[a1] then
        for k, v in pairs(u159[a1]) do
            v:Disconnect()
        end

        u159[a1] = nil
    end
end

local function cancel_tweens_for(a1) -- Line: 214; upvalues: u149 (val)
    local v1 = u149[a1]

    if v1 then
        for i, v in ipairs(v1) do
            pcall(function() -- Line: 218; upvalues: v (val)
                v:Cancel()
            end)
        end

        u149[a1] = nil
    end
end

local function track_tween(a1, a2) -- Line: 224; upvalues: u149 (val)
    if not u149[a1] then
        u149[a1] = {}
    end

    table.insert(u149[a1], a2)

    a2.Completed:Connect(function() -- Line: 229; upvalues: u149 (upval), a1 (val), a2 (val)
        local v1 = u149[a1]

        if v1 then
            for i, v in ipairs(v1) do
                if v == a2 then
                    table.remove(v1, i)
                    break
                end
            end

            if #v1 == 0 then
                u149[a1] = nil
            end
        end
    end)
end

local function tweenAndPin(a1, a2, a3) -- Line: 245; upvalues: TweenService (val), track_tween (val)
    local v1 = TweenService:Create(a1, a2, a3)
    track_tween(a1, v1)
    v1:Play()
end

local function set_instant(a1, a2) -- Line: 251
    for k, v in pairs(a2) do
        pcall(function() -- Line: 253; upvalues: a1 (val), k (val), v (val)
            a1[k] = v
        end)
    end
end

local function pick_tween_info(a1) -- Line: 257; upvalues: u76 (val), u66 (val), u71 (val)
    if a1 == "fog_night" then
        return u76
    end

    if a1 == "fog" then
        return u66
    end

    if a1 == "night" then
        return u71
    end

    return u66
end

local function start_marquee(a1, a2) -- Line: 264; upvalues: u79 (val), RunService (val)
    local v1 = u79[a1]
    local baseSize = v1 and v1.baseSize or a1.Size
    local basePosition = v1 and v1.basePosition or a1.Position
    v1 = u79[a1]

    if v1 then
        if v1.thread then
            task.cancel(v1.thread)
        end

        if v1.baseSize then
            a1.Size = v1.baseSize
        end

        if v1.basePosition then
            a1.Position = v1.basePosition
        end

        u79[a1] = nil
    end

    if not a1.Parent then
        return
    end

    RunService.Heartbeat:Wait()

    local v2 = math.clamp(math.floor(a2.AbsoluteSize.Y * 0.55), 10, 28)
    a1.Size = baseSize
    a1.Position = basePosition
    a1.TextScaled = false
    a1.TextWrapped = false
    a1.TextSize = v2
    a1.TextXAlignment = Enum.TextXAlignment.Right

    RunService.Heartbeat:Wait()

    local u80 = a1.TextBounds.X - a2.AbsoluteSize.X + 4

    if u80 <= 0 then
        return
    end

    a1.Size = UDim2.new(baseSize.X.Scale, baseSize.X.Offset + math.ceil(u80), baseSize.Y.Scale, baseSize.Y.Offset)
    local Scale = basePosition.X.Scale
    local Offset = basePosition.X.Offset
    local Scale_2 = basePosition.Y.Scale
    local Offset_2 = basePosition.Y.Offset
    local u104 = {scrollDistance = u80, baseSize = baseSize, basePosition = basePosition}
    u79[a1] = u104
    u104.thread = task.spawn(function()
        -- Line: 308
        -- upvalues: a1 (val), u79 (upval), u104 (val), Scale (val), Offset (val), u80 (val), Scale_2 (val)
        -- upvalues: Offset_2 (val), RunService (upval)
        local v1, v2

        while a1 do
            if not a1.Parent or u79[a1] ~= u104 then
                break
            end

            a1.Position = UDim2.new(Scale, Offset + math.ceil(u80), Scale_2, Offset_2)
            task.wait(2)

            if not a1 or not a1.Parent or u79[a1] ~= u104 then
                break
            end

            v1 = 0

            while v1 < u80 do
                v2 = RunService.Heartbeat:Wait()

                if a1 and a1.Parent and u79[a1] == u104 then
                    v1 = math.min(u80, v1 + 30 * v2)
                    a1.Position = UDim2.new(Scale, Offset + math.ceil(u80) - math.floor(v1), Scale_2, Offset_2)
                    continue
                end

                return
            end

            task.wait(1.5)
        end
    end)
end

local u171 = nil
local u172 = "default"

local function apply_lighting_for_state(a1, a2)
    -- Line: 331
    -- upvalues: cancel_tweens_for (val), Lighting (val), build_lighting_for_state (val), u76 (val), u66 (val)
    -- upvalues: u71 (val), set_instant (val), TweenService (val), track_tween (val)
    local v1
    cancel_tweens_for(Lighting)

    local v2 = build_lighting_for_state(a1)
    local v3 = if a1 ~= "fog_night" then
        if a1 ~= "fog" then if a1 ~= "night" then u66 else u71 else u66
    else
        u76

    if a2 then
        set_instant(Lighting, v2)
        return
    end

    for k, v in pairs(v2) do
        v1 = TweenService:Create(
            Lighting,
            v3,
            {[k] = v}
        )
        track_tween(Lighting, v1)
        v1:Play()
    end
end

local function apply_atmo_for_state(a1, a2)
    -- Line: 346
    -- upvalues: Atmosphere (ref), Lighting (val), cancel_tweens_for (val), build_atmo_for_state (val), u76 (val)
    -- upvalues: u66 (val), u71 (val), set_instant (val), TweenService (val), track_tween (val)
    local v1, v2

    if not Atmosphere or not Atmosphere.Parent then
        Atmosphere = Lighting:FindFirstChildOfClass("Atmosphere")
    end

    if not Atmosphere then
        return
    end

    cancel_tweens_for(Atmosphere)

    local v3 = build_atmo_for_state(a1)
    local v4 = if a1 ~= "fog_night" then
        if a1 ~= "fog" then if a1 ~= "night" then u66 else u71 else u66
    else
        u76

    if a2 then
        set_instant(Atmosphere, v3)
        return
    end

    for k, v in pairs(v3) do
        v2 = Atmosphere
        v1 = TweenService:Create(
            v2,
            v4,
            {[k] = v}
        )

        track_tween(v2, v1)
        v1:Play()
    end
end

local function fit_chips() -- Line: 367; upvalues: list (val), u78 (val)
    local str_2, v1
    local Y = list.AbsoluteSize.Y
    local X = list.AbsoluteSize.X

    if Y <= 0 then
        return
    end

    local v2 = math.max(math.floor(Y * 0.52), 8)
    local v3 = {}
    local v4 = 0
    local v5 = 0

    for k, v in pairs(u78) do
        str_2 = v.container.str
        v1 = ((game:GetService("TextService")):GetTextSize(str_2.Text, v2, Enum.Font.GothamBlack, (Vector2.new(10000, 10000)))).X
            + math.floor(Y * 0.7)
        v3[v] = v1
        v4 = v4 + v1
        v5 = v5 + 1
    end

    if v5 == 0 then
        return
    end

    local v6 = math.min(1, (X - list.UIListLayout.Padding.Offset * (v5 - 1)) / v4)

    for k2, i in pairs(v3) do
        v5 = UDim2.new(0, math.floor(i * v6), 1, 0)

        if k2.Size ~= v5 then
            k2.Size = v5
        end

        k2.container.str.TextSize = math.max(math.floor(v2 * v6), 7)
    end
end

function showmodifers()
    -- Line: 397
    -- upvalues: Atmosphere (ref), Lighting (val), u78 (val), u79 (val), u41 (val), modifier_colors (val), list (val)
    -- upvalues: fit_chips (val), u172 (ref), u148 (val), u171 (ref), u56 (ref), apply_atmo_for_state (val)
    -- upvalues: apply_lighting_for_state (val)
    local container, str, v1, v2, v3, v4, v5, v6, v7, v8, v9
    local Attribute = workspace:GetAttribute("wave")
    local v10 = workspace:GetAttribute("wave_abs") or 0
    local v11 = {}
    local v12 = {}

    for i, v in ipairs(workspace.modifiers:GetChildren()) do
        if v.Value then
            table.insert(v11, v.Name)

            v9 = v.Name:lower():gsub(" ", "")
            v12[v9] = v.Name
        end
    end

    if not Atmosphere or not Atmosphere.Parent then
        Atmosphere = Lighting:FindFirstChildOfClass("Atmosphere")
    end

    local Attribute_2 = workspace:GetAttribute("free_wave")
    local v13 = #v11

    for k in pairs(u78) do
        if not v12[k] then
            v1 = u78[k]

            if v1 then
                container = v1:FindFirstChild("container")

                if container then
                    str = container:FindFirstChild("str")

                    if str then
                        v4 = u79[str]

                        if v4 then
                            if v4.thread then
                                task.cancel(v4.thread)
                            end

                            if v4.baseSize then
                                str.Size = v4.baseSize
                            end

                            if v4.basePosition then
                                str.Position = v4.basePosition
                            end

                            u79[str] = nil
                        end
                    end
                end

                v1:Destroy()

                u78[k] = nil
            end
        end
    end

    for i2, i3 in ipairs(v11) do
        v12 = i3:lower()
        v1 = v12:gsub(" ", "")
        v2 = ""

        if v1 == "freewave" and Attribute_2 and v10 < Attribute_2 then
            v2 = (" (→ %*)"):format(Attribute_2 - v10)
        end

        if v1 == "reinforcements" then
            v3 = 3 - Attribute

            if v3 > 0 then
                v2 = (" (→ %*)"):format(v3)
            end
        end

        v3 = (v12:upper()) .. v2
        v2 = u78[v1]

        if not v2 then
            v2 = u41:Clone()
            v2.LayoutOrder = i2
            v2.ZIndex = v13 + 1 - i2
            v6 = modifier_colors[v1] or Color3.fromRGB(75, 95, 116)
            v2.BackgroundColor3 = v6
            v2.Name = v1
            v2:WaitForChild("container"):WaitForChild("str").Text = v3
            u78[v1] = v2
            v2.Parent = list
            v2.Visible = true
        else
            v5 = v2:WaitForChild("container"):WaitForChild("str")

            if v2.LayoutOrder ~= i2 then
                v2.LayoutOrder = i2
            end

            v12 = v13 + 1 - i2

            if v2.ZIndex ~= v12 then
                v2.ZIndex = v12
            end

            if v5.Text ~= v3 then
                v5.Text = v3
            end
        end
    end

    fit_chips()

    v13 = table.find(v11, "FOG")
    local v14 = table.find(v11, "NIGHT")
    v11 = u172
    u172 = if not v13 then
        if not v13 then if not v14 then "default" else "night" else "fog"
    else
        if not v14 then
            if not v13 then if not v14 then "default" else "night" else "fog"
        else
            "fog_night"

    if v11 ~= v7 and v11 ~= nil then
        u148[v11] = nil
    end

    v11 = (if not v13 then "" else "F") .. (if not v14 then "" else "N")

    if v11 == u171 then
        return
    end

    u171 = v11

    if u56 then
        v8 = u148[v7] == true
    else
        v8 = true
        u56 = true
    end

    local success, err = pcall(function() -- Line: 56
        return shared.zoomed
    end)
    local v15 = if success then
        if err ~= nil then
            if typeof(err) ~= "Instance" then err == true else err.Value == true
        else
            false
    else
        false

    if v15 then
        local success_2, err_2 = pcall(function() -- Line: 66
            return shared.Thermals
        end)
        v15 = if success_2 then err_2 == true else false

        if not v15 then
            local success_3, err_3 = pcall(function() -- Line: 72
                return shared.NightVision
            end)
            v15 = if success_3 then err_3 == true else false
        end
    end

    if not v15 then
        apply_atmo_for_state(v7, v8)
        apply_lighting_for_state(v7, v8)
    end

    u148[v7] = true
end

function processmodifier(a1) -- Line: 520; upvalues: u159 (val)
    r_s(a1.Name)

    u159[a1.Name] = {}
    showmodifers()

    local v1 = (a1:GetPropertyChangedSignal("Value")):Connect(function() -- Line: 527
        showmodifers()
    end)
    table.insert(u159[a1.Name], v1)
end

RunService.Heartbeat:Connect(function()
    -- Line: 534
    -- upvalues: u147 (ref), cancel_tweens_for (val), Lighting (val), Atmosphere (ref), u172 (ref)
    -- upvalues: build_lighting_for_state (val), u76 (val), u66 (val), u71 (val), set_instant (val)
    -- upvalues: build_atmo_for_state (val), u171 (ref)
    local success, err = pcall(function() -- Line: 56
        return shared.zoomed
    end)
    local v1 = if success then
        if err ~= nil then
            if typeof(err) ~= "Instance" then err == true else err.Value == true
        else
            false
    else
        false

    if v1 then
        local success_2, err_2 = pcall(function() -- Line: 66
            return shared.Thermals
        end)
        v1 = if success_2 then err_2 == true else false

        if not v1 then
            local success_3, err_3 = pcall(function() -- Line: 72
                return shared.NightVision
            end)
            v1 = if success_3 then err_3 == true else false
        end
    end

    if v1 and not u147 then
        cancel_tweens_for(Lighting)

        if Atmosphere and Atmosphere.Parent then
            cancel_tweens_for(Atmosphere)
        end
    end

    if u147 and not v1 then
        local v2 = u172
        cancel_tweens_for(Lighting)

        local v3 = build_lighting_for_state(v2)

        if v2 ~= "fog_night" and v2 ~= "fog" and v2 ~= "night" then end

        set_instant(Lighting, v3)

        v2 = u172

        if not Atmosphere or not Atmosphere.Parent then
            Atmosphere = Lighting:FindFirstChildOfClass("Atmosphere")
        end

        if Atmosphere then
            cancel_tweens_for(Atmosphere)

            v3 = build_atmo_for_state(v2)

            if v2 ~= "fog_night" and v2 ~= "fog" and v2 ~= "night" then end

            set_instant(Atmosphere, v3)
        end

        u171 = nil
    end

    u147 = v1
end)

local function force_reapply() -- Line: 550; upvalues: u171 (ref), u148 (val), u56 (ref)
    u171 = nil
    table.clear(u148)

    u56 = false
    showmodifers()
end

task.spawn(function() -- Line: 557; upvalues: LocalPlayer (val), u171 (ref), u148 (val), u56 (ref)
    local Vehicles = workspace:WaitForChild("Vehicles")
    local u8 = "Chassis" .. LocalPlayer.Name

    if Vehicles:FindFirstChild(u8) then
        u171 = nil
        table.clear(u148)

        u56 = false
        showmodifers()
    end

    Vehicles.ChildAdded:Connect(function(a1) -- Line: 565; upvalues: u8 (val), u171 (upval), u148 (upval), u56 (upval)
        if a1.Name == u8 then
            task.wait()

            u171 = nil
            table.clear(u148)

            u56 = false
            showmodifers()
        end
    end)
end)

while task.wait(1) do
    showmodifers()
end