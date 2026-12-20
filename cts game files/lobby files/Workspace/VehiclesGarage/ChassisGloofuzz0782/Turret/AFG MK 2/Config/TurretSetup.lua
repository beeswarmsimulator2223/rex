-- Script path: game:GetService("Workspace").VehiclesGarage.ChassisGloofuzz0782.Turret["AFG MK 2"].Config.TurretSetup
-- Decompile time: 12.04 ms

game:GetService("PhysicsService")

local Parent = script.Parent.Parent.Parent.Parent
local Turret = Parent:WaitForChild("Turret")
local v1 = Parent.Turret[Parent.TurretStr.Value]

function Weld(a1, a2) -- Line: 7
    local Weld_2 = Instance.new("Weld")
    Weld_2.Part0 = a1
    Weld_2.Part1 = a2
    Weld_2.C0 = a1.CFrame:inverse()
    Weld_2.C1 = a2.CFrame:inverse()
    Weld_2.Parent = a1

    return Weld_2
end

if not workspace:FindFirstChild("VehiclesGarage") then
    local Config = (Parent.Gun:WaitForChild(Parent.GunStr.Value)):WaitForChild("Config")
    local Config_2 = (Parent.Hull:WaitForChild(Parent.HullStr.Value)):WaitForChild("Config")

    if not (Parent.Hull:WaitForChild(Parent.HullStr.Value)):GetAttribute("TD") then
        local _shared_3 = shared
        _shared_3.HzTraverse = script.Parent.HzTraverse.Value
            * math.clamp(3 * script.Parent.TurretWeight.Value / (10 * Config.GunWeight.Value), 0, 1)
                ^ 2
        local _shared_4 = shared
        _shared_4.VtTraverse = script.Parent.VtTraverse.Value
            * math.clamp(3 * script.Parent.TurretWeight.Value / (10 * Config.GunWeight.Value), 0, 1)
                ^ 2
    else
        local _shared = shared
        _shared.HzTraverse = script.Parent.HzTraverse.Value
            * math.clamp(Config_2.HullWeight.Value / 3 / (2 * Config.GunWeight.Value), 0, 1)
                ^ 2
        local _shared_2 = shared
        _shared_2.VtTraverse = script.Parent.VtTraverse.Value
            * math.clamp(Config_2.HullWeight.Value / 3 / (2 * Config.GunWeight.Value), 0, 1)
                ^ 2
    end
end

local _shared_5 = shared
_shared_5.HzPos = Parent.Hull:WaitForChild(Parent.HullStr.Value).Config.HzPos.Value
shared.VtPos = script.Parent.VtPos.Value
shared.HzLimits = script.Parent.HzLimits.Value
shared.VtLimits = script.Parent.VtLimits.Value
shared.TurretWeight = script.Parent.TurretWeight.Value
shared.Stabiliser = script.Parent.Stabiliser.Value
local v2 = Instance.new("Part", Turret)
v2.Name = "GyroPartHz"
local v3 = Instance.new("Part", Turret)
v3.Name = "GyroPartVt"
v2.CollisionGroup = "1IGNORED"
v3.CollisionGroup = "1IGNORED"
v2.CustomPhysicalProperties = PhysicalProperties.new(0.01, 0, 0, 0, 0)
v3.CustomPhysicalProperties = PhysicalProperties.new(0.01, 0, 0, 0, 0)
v2.Size = Vector3.new(1, 1, 1)
v3.Size = Vector3.new(1, 1, 1)
v2.Transparency = 1
v3.Transparency = 1
v2.Massless = true
v3.Massless = true
v2.Anchored = false
v3.Anchored = false
v2.CFrame = Parent.HullNode.CFrame
    * CFrame.new(Parent.Hull[Parent.HullStr.Value].Config.HzPos.Value)
v3.CFrame = v2.CFrame
    * CFrame.new(Parent.Turret[Parent.TurretStr.Value].Config.VtPos.Value)
local v4 = Instance.new("Part", Turret)
local v5 = Instance.new("Part", Turret)
local v6 = Instance.new("Attachment", Parent.HullNode)
local v7 = Instance.new("Attachment", v4)
local v8 = Instance.new("Attachment", v2)
local v9 = Instance.new("Attachment", v3)
v6.Position = shared.HzPos
v6.Orientation = Vector3.new(0, -90, 90 - Parent.Hull[Parent.HullStr.Value].Config.TurretInclination.Value)
v8.Orientation = Vector3.new(0, -90, 90)
v7.Position = shared.VtPos
v7.Orientation = Vector3.new(90, 0, 0)
v9.Orientation = Vector3.new(90, 0, 0)
local v10 = Instance.new("HingeConstraint", Parent.HullNode)
v10.Name = "GyroHinge"
local v11 = Instance.new("HingeConstraint", v2)
v10.ActuatorType = Enum.ActuatorType.Motor
v10.Attachment0 = v6
v10.Attachment1 = v8
v11.Attachment0 = v7
v11.Attachment1 = v9
v9 = Instance.new("BodyGyro", v2)
v9.MaxTorque = Vector3.new(0, 10000, 0)
v9.D = 100
v9.P = 3000
v9 = Instance.new("BodyGyro", v3)
v9.MaxTorque = Vector3.new(10000, 0, 0)
v9.D = 100
v9.P = 3000
v4.Name = "AlignPartHz"
v4.CollisionGroup = "1IGNORED"
v4.CustomPhysicalProperties = PhysicalProperties.new(1, 0, 0, 0, 0)
v4.Size = Vector3.new(1, 1, 1)
v4.Transparency = 1
v4.Massless = false
v4.Anchored = false
v4.CFrame = v2.CFrame
v9 = Instance.new("Attachment", Parent.HullNode)
v8 = Instance.new("Attachment", v4)
v9.Name = "heyo"
v9.Position = shared.HzPos
v9.Orientation = Vector3.new(0, -90, 90 - Parent.Hull[Parent.HullStr.Value].Config.TurretInclination.Value)
v8.Orientation = Vector3.new(0, -90, 90)
v7 = Instance.new("HingeConstraint", Parent.HullNode)
v7.Name = "TurretHinge"
v7.Attachment0 = v9
v7.Attachment1 = v8

if not shared.Stabiliser then
    v7.ServoMaxTorque = (1 / 0)
    v7.ActuatorType = Enum.ActuatorType.Servo
else
    v7.ServoMaxTorque = 0
    v7.ActuatorType = Enum.ActuatorType.None
end

v7.MotorMaxTorque = (1 / 0)
v9 = Instance.new("Part", Turret)
v9.Name = "FollowPartHz"
v9.CollisionGroup = "1IGNORED"
v9.CustomPhysicalProperties = PhysicalProperties.new(0.01, 0, 0, 0, 0)
v9.Size = Vector3.new(1, 1, 1)
v9.Transparency = 1
v9.Massless = true
v9.Anchored = true
v9.CFrame = v2.CFrame
v8 = Instance.new("Attachment", v9)
v9 = Instance.new("AlignOrientation", v4)
v9.PrimaryAxisOnly = true
v9.Enabled = shared.Stabiliser
v9.Attachment0 = Instance.new("Attachment", v4)
v9.Attachment1 = v8
v8 = Instance.new("Part", Turret)
v8.Name = "FollowPartVt"
v8.CollisionGroup = "1IGNORED"
v8.CustomPhysicalProperties = PhysicalProperties.new(0.01, 0, 0, 0, 0)
v8.Size = Vector3.new(1, 1, 1)
v8.Transparency = 1
v8.Massless = true
v8.Anchored = true
v8.CFrame = v3.CFrame
v5.Name = "AlignPartVt"
v5.CollisionGroup = "1IGNORED"
v5.CustomPhysicalProperties = PhysicalProperties.new(5, 0, 0, 0, 0)
v5.Size = Vector3.new(1, 1, 1)
v5.Transparency = 1
v5.Massless = false
v5.Anchored = false
v5.CFrame = v3.CFrame
v6 = Instance.new("HingeConstraint", v5)
v3 = Instance.new("Attachment", v5)
v2 = Instance.new("Attachment", v4)
v2.Position = shared.VtPos
v6.Attachment0 = v3
v6.Attachment1 = v2

if not shared.Stabiliser then
    v6.ServoMaxTorque = (1 / 0)
    v6.ActuatorType = Enum.ActuatorType.Servo
else
    v6.ServoMaxTorque = 0
    v6.ActuatorType = Enum.ActuatorType.None
end

v4 = Instance.new("AlignOrientation", v5)
v4.Enabled = shared.Stabiliser
v4.Responsiveness = 200
v4.PrimaryAxisOnly = true
attachment00 = Instance.new("Attachment", v5)
attachment11 = Instance.new("Attachment", v8)
v4.Attachment0 = attachment00
v4.Attachment1 = attachment11
attachment00.Name = "attachment00"
attachment11.Name = "attachment11"
attachment00.Orientation = Vector3.new(90, 90, 0)
attachment11.Orientation = Vector3.new(90, 90, 0)
v9.MaxTorque = 1000
v4.MaxTorque = 500
v9.Responsiveness = 200
v4.Responsiveness = 200
v9 = string.split(shared.HzLimits, ",")
v8 = string.split(shared.VtLimits, ",")
v10.LimitsEnabled = true
v7.LimitsEnabled = true

if Parent.Hull[Parent.HullStr.Value]:GetAttribute("HullAim") == true then
    v10.LimitsEnabled = false
end

v10.LowerAngle = v9[1]
v10.UpperAngle = v9[2]
v7.LowerAngle = v9[1]
v7.UpperAngle = v9[2]
v11.LimitsEnabled = true
v6.LimitsEnabled = true

if not shared.Stabiliser then
    v11.LowerAngle = v8[1] + 1
    v11.UpperAngle = v8[2] - 1
    v6.UpperAngle = -v8[1] - 1
    v6.LowerAngle = -v8[2] + 1
else
    v11.LowerAngle = v8[1]
    v11.UpperAngle = v8[2]
    v6.UpperAngle = -v8[1]
    v6.LowerAngle = -v8[2]
end

v10.AngularResponsiveness = 200
v7.AngularResponsiveness = 20
v11.AngularResponsiveness = 200
v6.AngularResponsiveness = 20
local Part = Instance.new("Part")
Part.CFrame = Parent.HullNode.heyo.WorldCFrame
Part.Name = "alignturretweight"
Part.CollisionGroup = "1IGNORED"
Part.CustomPhysicalProperties = PhysicalProperties.new(v1.Config.TurretWeight.Value * 100 / 125, 0, 0)
Part.Size = Vector3.new(5, 5, 5)
Part.Transparency = 1

Weld(Part, Parent.HullNode)

Part.Parent = Parent.Turret

return {}