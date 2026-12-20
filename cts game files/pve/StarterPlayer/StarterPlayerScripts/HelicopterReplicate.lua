-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.HelicopterReplicate
-- Decompile time: 6.53 ms

local Sound = require(game.ReplicatedStorage:WaitForChild("VehicleModuleScripts").HeliHi.Sound)
local u10 = {}

local function setupHelicopterSounds(a1) -- Line: 4; upvalues: Sound (val), u10 (val)
    local v1 = Sound.new(
        a1,
        require(a1.Configuration),
        {}
    )
    local LocalPlayer = game.Players.LocalPlayer
    local v2 = false

    if a1:FindFirstChild("Owner") then
        v2 = a1.Owner.Value == LocalPlayer
    end

    v1:SetLocalPlayer(v2)

    u10[a1] = v1

    return v1
end

for i, j in workspace.Helicopters:GetChildren() do
    setupHelicopterSounds(j)
end

workspace.Helicopters.ChildAdded:Connect(function(a1) -- Line: 25; upvalues: setupHelicopterSounds (val)
    task.wait()
    setupHelicopterSounds(a1)
end)

workspace.Helicopters.ChildRemoved:Connect(function(a1) -- Line: 30; upvalues: u10 (val)
    if u10[a1] then
        u10[a1]:Cleanup()

        u10[a1] = nil
    end
end)

;(game:GetService("RunService")).Heartbeat:Connect(function(a1) -- Line: 37; upvalues: u10 (val)
    for k, v in pairs(u10) do
        if not v.isLocalPlayer then
            v:CalculateDoppler()
            v:_updateDistanceMuffling()

            if v.rotorSound then
                v.rotorSound.PlaybackSpeed = v.rotorSound.PlaybackSpeed * v.dopplerShift
                v.rotorSound.Volume = v.rotorSound.Volume * v.dopplerShift
            end

            if v.transmissionSound then
                v.transmissionSound.PlaybackSpeed = v.transmissionSound.PlaybackSpeed
                    * v.dopplerShift
                v.transmissionSound.Volume = v.transmissionSound.Volume * v.dopplerShift
            end

            if v.tailRotorSound then
                v.tailRotorSound.PlaybackSpeed = v.tailRotorSound.PlaybackSpeed * v.dopplerShift
                v.tailRotorSound.Volume = v.tailRotorSound.Volume * v.dopplerShift
            end

            if v.turbineSound then
                v.turbineSound.PlaybackSpeed = v.turbineSound.PlaybackSpeed * v.dopplerShift
                v.turbineSound.Volume = v.turbineSound.Volume * v.dopplerShift
            end

            if v.exhaustSound then
                v.exhaustSound.PlaybackSpeed = v.exhaustSound.PlaybackSpeed * v.dopplerShift
                v.exhaustSound.Volume = v.exhaustSound.Volume * v.dopplerShift
            end

            if v.bladeVortexSound then
                v.bladeVortexSound.Volume = v.bladeVortexSound.Volume * v.dopplerShift
            end
        end
    end
end)