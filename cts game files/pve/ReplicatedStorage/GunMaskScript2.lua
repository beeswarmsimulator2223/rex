-- Script path: game:GetService("ReplicatedStorage").GunMaskScript2
-- Decompile time: 2.60 ms

local RunService = game:GetService("RunService")
local Parent = script.Parent:FindFirstAncestor("Hull").Parent
local Value = Parent:WaitForChild("TurretStr").Value
local FollowVt = (((Parent:WaitForChild("Turret")):WaitForChild(Value)):WaitForChild("Mantlet")):WaitForChild("FollowVt")
local u50 = script.Parent:FindFirstChild("Gun Mask TD", true):WaitForChild("Bone"):WaitForChild("Bone.001")
local HullNode = Parent:WaitForChild("HullNode")

local function onHeartbeat() -- Line: 11; upvalues: HullNode (val), FollowVt (val), u50 (val)
    local v1, v2, v3 = HullNode.CFrame:ToObjectSpace(FollowVt.CFrame):ToEulerAnglesXYZ()
    u50.Orientation = Vector3.new(math.deg(v1), math.deg(v3), (math.deg(v2)))
end

local u56 = nil
u56 = (RunService.Heartbeat:Connect(function()
    -- Line: 17
    -- upvalues: u56 (ref), HullNode (val), FollowVt (val), u50 (val)
    if not script.Parent then
        u56:Disconnect()
        return
    end

    local v1, v2, v3 = HullNode.CFrame:ToObjectSpace(FollowVt.CFrame):ToEulerAnglesXYZ()
    u50.Orientation = Vector3.new(math.deg(v1), math.deg(v3), (math.deg(v2)))
end))