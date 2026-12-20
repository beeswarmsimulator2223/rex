-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.SoundRep
-- Decompile time: 11.41 ms

game:GetService("Players")

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local SoundReplication = ReplicatedStorage:WaitForChild("SoundReplication")
local u29 = TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.In)
local u30 = {}
local u34 = setmetatable(
    {},
    {__mode = "k"}
)

local function calculateDoppler(a1, a2) -- Line: 21; upvalues: u30 (val)
    if a2 and a2:IsA("BasePart") then
        local CurrentCamera = workspace.CurrentCamera

        if not CurrentCamera then
            return 1, nil
        end

        if not u30[a1] then
            u30[a1] = {dopplerShift = 1, lastDopplerTime = tick()}
        end

        local v1 = u30[a1]
        local v2 = tick()
        local v3 = v2 - v1.lastDopplerTime
        local Position = CurrentCamera.CFrame.Position

        if v1.lastCameraPos and v3 > 0 then
            local v4 = (Position - v1.lastCameraPos) / v3
        end

        local Position_2 = a2.Position

        if not a2:GetAttribute("SyncVel") then
            local AssemblyLinearVelocity = a2.AssemblyLinearVelocity
        end

        local Magnitude = (Position_2 - Position).Magnitude

        if not (Magnitude > 0.01) then
            v1.dopplerShift = 1
        else
            local v5 = 0

            if v1.lastDistance and v3 > 0 then
                v5 = (v1.lastDistance - Magnitude) / v3
            end

            v1.lastDistance = Magnitude
            v1.dopplerShift = v1.dopplerShift
                + ((math.clamp((v5 + 1224.51) / 1224.51, 0.6, 1.5)) - v1.dopplerShift) * 0.15
        end

        v1.lastCameraPos = Position
        v1.lastDopplerTime = v2

        return v1.dopplerShift, Magnitude
    end

    return 1, nil
end

local function updateDistanceMuffling(a1, a2) -- Line: 76; upvalues: u34 (val)
    if not a2 then
        return
    end

    local EqualizerSoundEffect = a1:FindFirstChildOfClass("EqualizerSoundEffect")

    if not EqualizerSoundEffect then
        return
    end

    if not u34[a1] then
        u34[a1] = {
            baseHigh = EqualizerSoundEffect.HighGain,
            baseMid = EqualizerSoundEffect.MidGain,
            baseLow = EqualizerSoundEffect.LowGain,
        }
    end

    local v1 = u34[a1]
    local v2 = math.clamp((a2 - 400) / 3600, 0, 1)
    EqualizerSoundEffect.HighGain = v1.baseHigh + v2 * -80
    EqualizerSoundEffect.MidGain = v1.baseMid + v2 * -50
    EqualizerSoundEffect.LowGain = v1.baseLow + v2 * 2
end

local function getExhaustConeVolume(a1, a2) -- Line: 98
    if not a2 then
        return a1
    end

    local CurrentCamera = workspace.CurrentCamera

    if not CurrentCamera then
        return a1
    end

    local LookVector = a2.CFrame.LookVector
    local v1 = CurrentCamera.CFrame.Position - a2.Position

    if v1.Magnitude < 0.01 then
        return a1
    end

    return a1
        * (1
            - math.clamp((math.deg((math.acos((math.clamp(LookVector:Dot(v1.Unit), -1, 1))))) - 108) / 72, 0, 1))
end

local u38 = {}
local u39 = {}
local u40 = {}

local function setupVehicle(a1)
    -- Line: 127
    -- upvalues: u39 (val), u38 (val), u40 (val), RunService (val), u30 (val), calculateDoppler (val)
    -- upvalues: updateDistanceMuffling (val), getExhaustConeVolume (val)
    if u39[a1] then
        return
    end

    local SoundNode = a1:FindFirstChild("SoundNode", true)

    if not SoundNode then
        return
    end

    u38[a1] = (a1:FindFirstChild("ExhaustNozzle", true))
    u40[a1] = {}
    local v1 = RunService.Heartbeat:Connect(function()
        -- Line: 136
        -- upvalues: a1 (val), u39 (upval), u30 (upval), u38 (upval), u40 (upval), calculateDoppler (upval)
        -- upvalues: SoundNode (val), updateDistanceMuffling (upval), getExhaustConeVolume (upval)
        local Attribute, Attribute_2, v1

        if not a1.Parent then
            if u39[a1] then
                u39[a1]:Disconnect()

                u39[a1] = nil
            end

            u30[a1] = nil
            u38[a1] = nil
            u40[a1] = nil

            return
        end

        local v2, v3 = calculateDoppler(a1, SoundNode)
        local v4 = u38[a1]

        for k in pairs(u40[a1]) do
            if not k or not k.Parent then
                v1 = u40[a1]
                v1[k] = nil
            else
                updateDistanceMuffling(k, v3)

                Attribute = k:GetAttribute("BaseVolume")

                if Attribute then
                    if k.Name ~= "ExhaustSound" or not v4 then
                        k.Volume = Attribute * v2
                    else
                        k.Volume = getExhaustConeVolume(Attribute, v4) * v2
                    end
                end

                Attribute_2 = k:GetAttribute("BasePlaybackSpeed")

                if Attribute_2 then
                    k.PlaybackSpeed = Attribute_2 * v2
                end
            end
        end
    end)
    u39[a1] = v1
end

SoundReplication.OnClientEvent:Connect(function(a1)
    -- Line: 178
    -- upvalues: setupVehicle (val), u40 (val), TweenService (val), u29 (val)
    local v1, v2

    for k, v in pairs(a1) do
        v1 = v.item:FindFirstAncestorWhichIsA("Model")

        if v1 then
            setupVehicle(v1)

            if not u40[v1] then
                u40[v1] = {}
            end

            v2 = u40[v1]
            v2[v.item] = true
        end

        for k2, i in pairs(v.data) do
            if k2 ~= "Playing" then
                if k2 == "Volume" then
                    v.item:SetAttribute("BaseVolume", i)
                elseif k2 ~= "PlaybackSpeed" then
                    TweenService:Create(
                        v.item,
                        u29,
                        {[k2] = i}
                    ):Play()
                else
                    v.item:SetAttribute("BasePlaybackSpeed", i)
                end
            elseif not i then
                if not i and v.item.Playing then
                    v.item:Stop()
                end
            elseif not v.item.Playing then
                v.item:Play()
            elseif not i and v.item.Playing then
                v.item:Stop()
            end
        end
    end
end)

for k, v in pairs(workspace.Vehicles:GetChildren()) do
    setupVehicle(v)
end

workspace.Vehicles.ChildAdded:Connect(function(a1) -- Line: 217; upvalues: setupVehicle (val)
    setupVehicle(a1)
end)

workspace.Vehicles.ChildRemoved:Connect(function(a1)
    -- Line: 221
    -- upvalues: u39 (val), u30 (val), u38 (val), u40 (val)
    if u39[a1] then
        u39[a1]:Disconnect()

        u39[a1] = nil
    end

    u30[a1] = nil
    u38[a1] = nil
    u40[a1] = nil
end)