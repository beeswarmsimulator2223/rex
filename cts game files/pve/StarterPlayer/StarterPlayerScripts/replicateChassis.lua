-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.replicateChassis
-- Decompile time: 10.07 ms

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

local TweenService = game:GetService("TweenService")
local u41 = TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false, 0)
local u45 = setmetatable(
    {},
    {__mode = "k"}
)
local u49 = setmetatable(
    {},
    {__mode = "k"}
)

local function trackSound(a1, a2) -- Line: 51; upvalues: u25 (val), u24 (val)
    if a1 and a1.Parent then
        local v1 = a1.Name .. tostring(a1)
        local v2 = u25[v1]

        if v2 and v2.sound == a1 then
            v2.basePitch = a2
            return
        end

        if v2 then
            u24[v2.sound] = nil
        end

        u25[v1] = {part = a1.Parent, basePitch = a2, sound = a1, lastPitch = a1.Pitch}
        u24[a1] = a1.Parent.Position
    end
end

ReplicatorChassis.OnClientEvent:Connect(function(a1)
    -- Line: 72
    -- upvalues: trackSound (val), u45 (val), TweenService (val), u41 (val), u49 (val)
    if a1[1]
        and a1[2]
        and a1[3]
        and a1[4]
        and a1[5]
        and a1[6]
        and a1[7]
        and a1[8]
        and a1[9]
        and a1[10]
        and a1[11]
        and a1[12]
        and a1[14] then
        a1[3].Playing = true
        a1[4].Playing = true
        a1[11].Playing = true
        a1[12].Playing = true

        trackSound(a1[3], a1[1])
        trackSound(a1[4], a1[1])
        trackSound(a1[11], a1[9])
        trackSound(a1[12], a1[10])

        local v1 = a1[5]

        if u45[v1] ~= a1[8] then
            u45[v1] = a1[8]
            TweenService:Create(
                v1,
                u41,
                {LowGain = a1[8]}
            ):Play()
        end

        v1 = a1[3]

        if u49[v1] ~= a1[14] then
            u49[v1] = a1[14]
            TweenService:Create(
                v1,
                u41,
                {RollOffMinDistance = a1[14]}
            ):Play()
        end
    end
end)

task.spawn(function() -- Line: 102; upvalues: CollectionService (val)
    local ObjV, Tagged, Tagged_2, _next

    while task.wait(1) do
        _next = next
        Tagged, Tagged_2 = CollectionService:GetTagged("ScoutMarkers")

        for k, v in _next, Tagged, Tagged_2 do
            ObjV = v:FindFirstChild("ObjV")

            if ObjV then
                if not ObjV.Value or not ObjV.Value:IsDescendantOf(workspace) then
                    v:Destroy()
                end
            end
        end
    end
end)

RunService.Heartbeat:Connect(function(a1) -- Line: 113; upvalues: u25 (val), calculateDopplerFactor (val), u24 (val)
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