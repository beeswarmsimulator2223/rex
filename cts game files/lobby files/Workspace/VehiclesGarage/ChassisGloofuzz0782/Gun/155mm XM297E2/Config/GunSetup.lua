-- Script path: game:GetService("Workspace").VehiclesGarage.ChassisGloofuzz0782.Gun["155mm XM297E2"].Config.GunSetup
-- Decompile time: 5.71 ms

game:GetService("PhysicsService")
script.Parent.Parent.Parent.Parent.Turret:FindFirstChildWhichIsA("Model")

local Parent = script.Parent.Parent

local function Weld(a1, a2) -- Line: 8
    local WeldConstraint = Instance.new("WeldConstraint")
    WeldConstraint.Part0 = a1
    WeldConstraint.Part1 = a2
    WeldConstraint.Parent = a1

    return WeldConstraint
end

local v1 = Parent:FindFirstChild("Cannon", true)
v1.CustomPhysicalProperties = PhysicalProperties.new(0.01, 0, 0, 1, 100)
v1.Massless = false
v1.CanCollide = true
local _next = next
local Descendants, Descendants_2 = Parent:GetDescendants()

for k, v in _next, Descendants, Descendants_2 do
    if v:IsA("BasePart") then
        if v.Name ~= "Cannon" then
            v.CanCollide = false
        else
            v.CanCollide = true
            v.CanTouch = true
        end
    end
end

v1 = Parent:FindFirstChild("Breech", true)
v1.CanCollide = false

return {}