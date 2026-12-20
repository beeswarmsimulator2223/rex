-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.GuidanceHandler
-- Decompile time: 1.63 ms

local v1 = {}
game:GetService("ReplicatedStorage")

local LocalPlayer = game:GetService("Players").LocalPlayer
local RunService = game:GetService("RunService")

function v1.dothething(a1) -- Line: 8; upvalues: RunService (val)
    local v1 = RunService.RenderStepped:Connect(function(a1) -- Line: 9
    end)
    table.insert(shared.turretConns, v1)
end

return v1