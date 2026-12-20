-- Script path: game:GetService("Players").Gloofuzz0782.PlayerScripts.ReplicateSmokeGrenade
-- Decompile time: 0.55 ms

local SmokeRemote = game.ReplicatedStorage:WaitForChild("SmokeRemote")
local Smoke = require(game.ReplicatedStorage.VehicleModuleScripts.Smoke)

SmokeRemote.OnClientEvent:Connect(function(a1, a2, a3, a4, a5, a6) -- Line: 4; upvalues: Smoke (val)
    if a2 == "PlayOnce" then
        Smoke.EmitFire(a1, a2, a3, shared.DeathLight.Value, shared.DeathShadow.Value)
        return
    end

    Smoke.launchSmoke(a1, a2, a3, a4)
end)