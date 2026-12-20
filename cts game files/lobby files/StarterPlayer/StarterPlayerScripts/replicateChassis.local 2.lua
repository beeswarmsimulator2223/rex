-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts["replicateChassis.local 2"]
-- Decompile time: 6.51 ms

local LocalPlayer = game:GetService("Players").LocalPlayer
local ReplicatorChassis = game.ReplicatedStorage:WaitForChild("ReplicatorChassis", 5)
local CollectionService = game:GetService("CollectionService")
local RunService = game:GetService("RunService")
local u23 = Vector3.new(0, 0, 0)
local u24 = {}
local u25 = {}
local CurrentCamera = workspace.CurrentCamera

local function calculateDopplerFactor(a1, a2) -- Line: 18; upvalues: CurrentCamera (val), u23 (ref), u24 (val)
    local v1 = a2 or 0.016
    local Position = CurrentCamera.CFrame.Position
    local Position_2 = a1.Parent.Position
    local v2 = Vector3.new(0, 0, 0)
    local v3 = Vector3.new(0, 0, 0)

    if u23 then
        v2 = (Position - u23) / v1
    end

    if u24[a1] then
        v3 = (Position_2 - u24[a1]) / v1
    end

    u23 = Position
    u24[a1] = Position_2

    return (math.clamp(1 + ((v3 - v2):Dot((Position - Position_2).Unit)) / 1224.51 * 2, 0.7, 2))
end

ReplicatorChassis.OnClientEvent:Connect(function(...)
    -- Line: 44
    -- upvalues: u25 (val), u24 (val), CollectionService (val)
    local v1 = {...}
    local v2 = v1[1]

    if v2[1]
        and v2[2]
        and v2[3]
        and v2[4]
        and v2[5]
        and v2[6]
        and v2[7]
        and v2[8]
        and v2[9]
        and v2[10]
        and v2[11]
        and v2[12]
        and v2[14] then
        local v3, v4
        v2[3].Playing = true
        v2[4].Playing = true
        v2[11].Playing = true
        v2[12].Playing = true

        for i, v in ipairs({
            {sound = v2[3], basePitch = v2[1]},
            {sound = v2[4], basePitch = v2[1]},
            {sound = v2[11], basePitch = v2[9]},
            {sound = v2[12], basePitch = v2[10]},
        }) do
            if v.sound and v.sound.Parent then
                v3 = v.sound.Name .. tostring(v.sound)
                v4 = u25[v3]

                if v4 and v4.sound ~= v.sound then
                    u24[v4.sound] = nil
                end

                u25[v3] = {
                    part = v.sound.Parent,
                    basePitch = v.basePitch,
                    sound = v.sound,
                    lastPitch = v.sound.Pitch,
                }
                u24[v.sound] = v.sound.Parent.Position
            end
        end

        ;(game:GetService("TweenService")):Create(
            v2[5],
            TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false, 0),
            {LowGain = v2[6]}
        ):Play()

        ;(game:GetService("TweenService")):Create(
            v2[5],
            TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false, 0),
            {LowGain = v2[7]}
        ):Play()

        ;(game:GetService("TweenService")):Create(
            v2[5],
            TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false, 0),
            {LowGain = v2[8]}
        ):Play()

        ;(game:GetService("TweenService")):Create(
            v2[3],
            TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false, 0),
            {RollOffMinDistance = v2[14]}
        ):Play()

        local _next = next
        local Tagged, Tagged_2 = CollectionService:GetTagged("ScoutMarkers")

        for k, i2 in _next, Tagged, Tagged_2 do
            if not i2.ObjV.Value or not i2.ObjV.Value:IsDescendantOf(workspace) then
                i2:Destroy()
            end
        end
    end
end)

RunService.Heartbeat:Connect(function(a1) -- Line: 97; upvalues: u25 (val), calculateDopplerFactor (val), u24 (val)
    local v1, v2

    for k, v in pairs(u25) do
        if not v.sound or not v.sound.Parent or not v.part then
            u24[v.sound] = nil
            u25[k] = nil
        else
            v1 = calculateDopplerFactor(v.sound, a1)
            v2 = v.basePitch * v1
            v1 = if not (v.sound.Pitch < v2) then 0.1 else 0.3
            v.sound.Pitch = v.sound.Pitch + (v2 - v.sound.Pitch) * v1
        end
    end
end)