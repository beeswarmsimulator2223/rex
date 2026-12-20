-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.Vehicle.VehicleModule
-- Decompile time: 1.88 ms

local RunService = game:GetService("RunService")
local WheelModule = require(script.Parent:WaitForChild("WheelModule"))
local u13 = {}
u13.__index = u13

function u13.new(a1) -- Line: 7; upvalues: u13 (val), RunService (val); types: a1: userdata
    local u4 = setmetatable(
        {},
        u13
    )
    u4.Model = a1
    u4.Wheels = {}

    u4:GetWheels()

    RunService.Heartbeat:Connect(function() -- Line: 15; upvalues: u4 (val)
        u4:Update()
    end)

    return u4
end

function u13:GetWheels() -- Line: 20; upvalues: WheelModule (val)
    for k, v in pairs(self.Model.Wheels:GetDescendants()) do
        if v:IsA("Part") then
            table.insert(self.Wheels, (WheelModule.new(self.Model, v)))
        end
    end
end

function u13:UpdateWheels() -- Line: 28
    for k, v in pairs(self.Wheels) do
        v:Update()
    end
end

function u13:Update() -- Line: 34
    self:UpdateWheels()
end

return u13