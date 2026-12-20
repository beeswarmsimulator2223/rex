-- Script path: game:GetService("ReplicatedStorage").customize_room.SUN.upd
-- Decompile time: 4.30 ms

local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local Parent = script.Parent
local CurrentCamera = workspace.CurrentCamera

RunService.Heartbeat:Connect(function() -- Line: 12; upvalues: Lighting (val), CurrentCamera (val), Parent (val)
    local SunDirection = Lighting:GetSunDirection()
    Parent.CFrame = CFrame.lookAt(CurrentCamera.CFrame.Position + SunDirection * 5000, CurrentCamera.CFrame.Position, if not (0.99 < (math.abs((SunDirection:Dot((Vector3.new(0, 1, 0))))))) then Vector3.new(0, 1, 0) else Vector3.new(1, 0, 0))
    Parent.Size = Vector3.new(524.0778198242188, 524.0778198242188, 1)
end)