-- Script path: game:GetService("Workspace").VehiclesGarage.ChassisGloofuzz0782.Turret["AFG MK 2"].Config.TurretControls.Sensor
-- Decompile time: 0.84 ms

local v1 = {}
local u1 = {}
u1.RWR = require(script:WaitForChild("RWR"))
u1.IRST = require(script:WaitForChild("IRST"))
u1.ESM = require(script:WaitForChild("ESM"))

function v1.init(a1, a2) -- Line: 9; upvalues: u1 (val)
    local v1 = u1[(a2:GetAttribute("SensorType"))]

    if not v1 then
        warn("this returned here")
        return
    end

    v1.init(a1, a2)
    warn("sensor module working")
end

return v1