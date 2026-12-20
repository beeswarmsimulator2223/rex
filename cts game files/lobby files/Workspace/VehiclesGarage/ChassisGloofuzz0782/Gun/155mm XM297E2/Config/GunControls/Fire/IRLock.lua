-- Script path: game:GetService("Workspace").VehiclesGarage.ChassisGloofuzz0782.Gun["155mm XM297E2"].Config.GunControls.Fire.IRLock
-- Decompile time: 0.78 ms

local SeekerTrack = require(game.ReplicatedStorage.VehicleModuleScripts.SeekerTrack)
local v1 = {}
v1.__index = v1

function v1.new(a1, a2, a3) -- Line: 6; upvalues: SeekerTrack (val)
    return SeekerTrack.new({
        gm = a1,
        gb = a2,
        sf = a3,
        lockAssets = {
            LockIndicator = script:WaitForChild("LockIndicator"),
            Growl = script:WaitForChild("Growl"),
            TrueLock = script:WaitForChild("TrueLock"),
        },
    })
end

return v1