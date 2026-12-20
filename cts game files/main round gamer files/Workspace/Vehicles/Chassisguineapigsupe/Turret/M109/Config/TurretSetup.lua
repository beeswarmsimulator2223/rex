-- Script path: game:GetService("Workspace").Vehicles.Chassisguineapigsupe.Turret.M109.Config.TurretSetup
-- Decompile time: 9.29 ms

local v1, v2
game:GetService("PhysicsService")

local Parent = script.Parent.Parent.Parent.Parent
local v3 = Parent.Hull[Parent.HullStr.Value]
local Turret = Parent:WaitForChild("Turret")
local v4 = Parent.Turret[Parent.TurretStr.Value]
local v5 = v4:GetAttribute("ThreeAxis") or false
local Value_2 = Parent.Hull:WaitForChild(Parent.HullStr.Value).Config.HzPos.Value
local Value_3 = script.Parent.VtPos.Value
local Value_4 = script.Parent.HzLimits.Value
local Value_5 = script.Parent.VtLimits.Value
local Value_6 = script.Parent.TurretWeight.Value
local Value_7 = if not Parent:GetAttribute("Server") then
    script.Parent.Stabiliser.Value
else
    true
local v6 = string.split(Value_4, ",")
local v7 = string.split(Value_5, ",")
local Value_13 = nil
local Value_14 = nil

if not workspace:FindFirstChild("VehiclesGarage") or _G.testing then
    local v8 = (Parent.Gun:WaitForChild(Parent.GunStr.Value)):WaitForChild("Config")
    local Config = (Parent.Hull:WaitForChild(Parent.HullStr.Value)):WaitForChild("Config")
    local v9 = if not (Parent.Hull:WaitForChild(Parent.HullStr.Value)):GetAttribute("TD") then
        math.clamp(3 * script.Parent.TurretWeight.Value / (10 * v8.GunWeight.Value), 0, 1)
            ^ 2
    else
        math.clamp(Config.HullWeight.Value / 3 / (0.1 * v8.GunWeight.Value), 0, 1)
            ^ 2
    Value_13 = script.Parent.HzTraverse.Value * v9
    Value_14 = script.Parent.VtTraverse.Value * v9
end

if not Value_13 then
    Value_13 = script.Parent.HzTraverse.Value
    Value_14 = script.Parent.VtTraverse.Value
end

local Part = Instance.new("Part")
Part.Name = "GyroPartHz"
Part.CollisionGroup = "1IGNORED"
Part.CustomPhysicalProperties = PhysicalProperties.new(0.01, 0, 0, 0, 0)
Part.Size = Vector3.new(1, 1, 1)
Part.Transparency = 1
Part.Massless = true
Part.Anchored = false
Part.CFrame = Parent.HullNode.CFrame * CFrame.new(v3.Config.HzPos.Value)
Part.Parent = Turret
local Part_2 = Instance.new("Part")
Part_2.Name = "GyroPartVt"
Part_2.CollisionGroup = "1IGNORED"
Part_2.CustomPhysicalProperties = PhysicalProperties.new(0.01, 0, 0, 0, 0)
Part_2.Size = Vector3.new(1, 1, 1)
Part_2.Transparency = 1
Part_2.Massless = true
Part_2.Anchored = false
Part_2.CFrame = Part.CFrame * CFrame.new(v4.Config.VtPos.Value)
    * CFrame.Angles(math.rad((math.min(20, v7[2]))), 0, 0)
Part_2.Parent = Turret
local u253 = Instance.new("WeldConstraint", Turret)
u253.Part0 = Part
u253.Part1 = Part_2
local Part_3 = Instance.new("Part")
local v10 = nil

if v5 then
    v10 = Instance.new("Part")
end

local Part_4 = Instance.new("Part")
local v11 = Instance.new("Attachment", Parent.HullNode)
v11.Position = Value_2
v11.Orientation = Vector3.new(0, -90, 90 - v3.Config.TurretInclination.Value)
local v12 = Instance.new("Attachment", Part)
v12.Orientation = Vector3.new(0, -90, 90)
local v13 = Instance.new("HingeConstraint", Parent.HullNode)
v13.Name = "GyroHinge"
v13.MotorMaxAcceleration = 10
v13.ActuatorType = Enum.ActuatorType.Motor
v13.Attachment0 = v11
v13.Attachment1 = v12
v12 = Instance.new("Attachment", Part_3)
v12.Position = Value_3
v12.Orientation = Vector3.new(90, 0, 0)
v11 = Instance.new("Attachment", Part_2)
v11.Orientation = Vector3.new(90, 0, 0)
local v14 = Instance.new("HingeConstraint", Part)
v14.ActuatorType = Enum.ActuatorType.Motor
v14.MotorMaxAcceleration = 10
v14.Attachment0 = v12
v14.Attachment1 = v11
v12 = Instance.new("BodyGyro", Part)

v12:AddTag("q")

v12.MaxTorque = Vector3.new(0, 10000, 0)
v12.D = 100
v12.P = 3000

if v5 then
    v1 = Instance.new("BodyGyro", v10)
    v1:AddTag("q")

    v1.MaxTorque = Vector3.new(0, 0, 10000)
    v1.D = 100
    v1.P = 3000
end

v1 = Instance.new("BodyGyro", Part_2)
v1:AddTag("q")

v1.MaxTorque = Vector3.new(10000, 0, 0)
v1.D = 100
v1.P = 3000
Part_3.Name = "AlignPartHz"
Part_3.CollisionGroup = "1IGNORED"
Part_3.CustomPhysicalProperties = PhysicalProperties.new(20, 0, 0, 0, 0)
Part_3.Size = Vector3.new(1, 1, 1)
Part_3.Transparency = 1
Part_3.Massless = false
Part_3.Anchored = false
Part_3.CFrame = Part.CFrame
Part_3.Parent = Turret
v1 = Instance.new("Attachment", Parent.HullNode)
v1.Name = "heyo"
v1.Position = Value_2
v1.Orientation = Vector3.new(0, -90, 90 - v3.Config.TurretInclination.Value)
v12 = Instance.new("Attachment", Part_3)
v12.Orientation = Vector3.new(0, -90, 90)
v11 = Instance.new("HingeConstraint", Parent.HullNode)
v11.Name = "TurretHinge"
v11.Attachment0 = v1
v11.Attachment1 = v12

if not Value_7 then
    v11.ServoMaxTorque = 100000
    v11.ActuatorType = Enum.ActuatorType.Servo
else
    v11.ServoMaxTorque = 0
    v11.ActuatorType = Enum.ActuatorType.None
end

v11.MotorMaxTorque = 100000
v11.AngularSpeed = Value_13

if v5 then
    v10.Name = "AlignPartRoll"
    v10.CollisionGroup = "1IGNORED"
    v10.CustomPhysicalProperties = PhysicalProperties.new(10, 0, 0, 0, 0)
    v10.Size = Vector3.new(1, 1, 1)
    v10.Transparency = 1
    v10.Anchored = false
    v10.CFrame = Part_2.CFrame
    v10.Parent = Turret
end

Part_4.Name = "AlignPartVt"
Part_4.CollisionGroup = "1IGNORED"
Part_4.CustomPhysicalProperties = PhysicalProperties.new(5, 0, 0, 0, 0)
Part_4.Size = Vector3.new(1, 1, 1)
Part_4.Transparency = 1
Part_4.Massless = false
Part_4.Anchored = false
Part_4.CFrame = Part_2.CFrame
Part_4.Parent = Turret
local u468 = Instance.new("WeldConstraint", Turret)
u468.Part0 = Part_3
u468.Part1 = Part_4
local u477 = nil

if v5 then
    u477 = Instance.new("WeldConstraint", Turret)
    u477.Part0 = Part_4
    u477.Part1 = v10
end

task.delay(
    2,
    function() -- Line: 186; upvalues: u253 (val), u468 (val), u477 (ref)
        u253:Destroy()
        u468:Destroy()

        if u477 then
            u477:Destroy()
        end
    end
)

v12 = Instance.new("Attachment", Part_4)
local new = Instance.new
local v15 = "Attachment"
local v16 = v5 and v10 or Part_3
local v17 = new(v15, v16)
v17.Position = if not v5 then Value_3 else Vector3.new(0, 0, 0)

if v5 then
    v2 = Instance.new("Attachment", v10)
    v15 = Instance.new("Attachment", Part_3)
    v15.Position = Value_3
    v2.Orientation = Vector3.new(-0, -90, -0)
    v15.Orientation = Vector3.new(-0, -90, -0)
    v16 = Instance.new("HingeConstraint", v10)
    v16.LimitsEnabled = true
    v16.LowerAngle = v5.X
    v16.UpperAngle = v5.Y
    v16.Attachment0 = v2
    v16.Attachment1 = v15
end

v16 = Instance.new("HingeConstraint", Part_4)
v16.Attachment0 = v12
v16.Attachment1 = v17

if not Value_7 then
    v16.ServoMaxTorque = 10000
    v16.ActuatorType = Enum.ActuatorType.Servo
else
    v16.ServoMaxTorque = 0
    v16.ActuatorType = Enum.ActuatorType.None
end

v16.AngularSpeed = Value_14
v13.LimitsEnabled = true

if v3:GetAttribute("HullAim") == true then
    v13.LimitsEnabled = false
end

if v6[1] ~= "-180" or v6[2] ~= "180" then
    v11.LimitsEnabled = true
else
    v11.LimitsEnabled = false
end

v13.LowerAngle = v6[1]
v13.UpperAngle = v6[2]
v11.LowerAngle = v6[1]
v11.UpperAngle = v6[2]
v14.LimitsEnabled = true
v16.LimitsEnabled = true

if not Value_7 then
    v14.LowerAngle = v7[1] - 4
    v14.UpperAngle = v7[2] + 4
    v16.LowerAngle = -v7[2] + 1
    v16.UpperAngle = -v7[1] - 1
else
    v14.LowerAngle = v7[1] - 5
    v14.UpperAngle = v7[2] + 5
    v16.LowerAngle = -v7[2]
    v16.UpperAngle = -v7[1]
end

v13.AngularResponsiveness = 200
v11.AngularResponsiveness = v4.Config.Responsiveness.Value
v14.AngularResponsiveness = 200
v16.AngularResponsiveness = v4.Config.Responsiveness.Value

local function rigidWeld(a1, a2, a3) -- Line: 260
    local WeldConstraint = Instance.new("WeldConstraint")
    WeldConstraint.Name = a3
    WeldConstraint.Part0 = a1
    WeldConstraint.Part1 = a2
    WeldConstraint.Parent = a1

    return WeldConstraint
end

v2 = false

if v3:GetAttribute("HullAim") == true then
    v2 = false

    if v3:GetAttribute("TD") == true then
        v2 = (tonumber(v6[2])) < 70
    end
end

v14 = v2 or (tonumber(v6[1])) == tonumber(v6[2])
v2 = (tonumber(v7[1])) == tonumber(v7[2])

if v14 then
    local HullNode = Parent.HullNode
    v13 = Instance.new("WeldConstraint")
    v13.Name = "FixedHzWeld"
    v13.Part0 = Part_3
    v13.Part1 = HullNode
    v13.Parent = Part_3
    v11.ActuatorType = Enum.ActuatorType.None
    v11.ServoMaxTorque = 0
    v11.MotorMaxTorque = 0
end

if v2 then
    v14 = Instance.new("WeldConstraint")
    v14.Name = "FixedVtWeld"
    v14.Part0 = Part_4
    v14.Part1 = v5 and v10 or Part_3
    v14.Parent = Part_4
    v16.ActuatorType = Enum.ActuatorType.None
    v16.ServoMaxTorque = 0
end

return {}