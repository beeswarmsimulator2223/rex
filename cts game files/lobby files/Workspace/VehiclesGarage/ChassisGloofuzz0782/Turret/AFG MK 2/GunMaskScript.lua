-- Script path: game:GetService("Workspace").VehiclesGarage.ChassisGloofuzz0782.Turret["AFG MK 2"].GunMaskScript
-- Decompile time: 1.62 ms

local RunService = game:GetService("RunService")
local FollowVt = (script.Parent:WaitForChild("Mantlet")):WaitForChild("FollowVt")
local FollowHz = (script.Parent:WaitForChild("Turret")):WaitForChild("FollowHz")
local u39 = ((script.Parent:FindFirstChild("Gun Mask", true)):WaitForChild("Bone")):WaitForChild("Bone.001")

local function onHeartbeat() -- Line: 6; upvalues: u39 (val), FollowHz (val), FollowVt (val)
    u39.Orientation = Vector3.new((FollowHz.CFrame:ToObjectSpace(FollowVt.CFrame):ToEulerAnglesXYZ()))
        * 57.29577951308232
end

local u41 = nil
u41 = (RunService.Heartbeat:Connect(function()
    -- Line: 11
    -- upvalues: u41 (ref), u39 (val), FollowHz (val), FollowVt (val)
    if not script.Parent then
        u41:Disconnect()
        return
    end

    u39.Orientation = Vector3.new((FollowHz.CFrame:ToObjectSpace(FollowVt.CFrame):ToEulerAnglesXYZ()))
        * 57.29577951308232
end))