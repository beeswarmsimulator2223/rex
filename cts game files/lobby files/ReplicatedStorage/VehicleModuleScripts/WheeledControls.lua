-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.WheeledControls
-- Decompile time: 41.54 ms

local Children_10, Children_9, ParticleEmitter, Z_2, _next_13
local u834 = {}
u834._r = game.ReplicatedStorage:WaitForChild("ReplicatorChassis", 5)
u834.ts = game:GetService("TweenService")
u834.debris = game:GetService("Debris")
u834.UserInputService = game:GetService("UserInputService")
u834.Players = game:GetService("Players")
u834.plr = u834.Players.LocalPlayer
u834.chassis = workspace.Vehicles:WaitForChild("Chassis" .. (tostring(game.Players.LocalPlayer)))
u834.hullNode = u834.chassis.HullNode
u834.UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
u834.ForwardGears = script.Parent.ForwardGears.Value
u834.ReverseGears = script.Parent.ReverseGears.Value
u834.Stiffness = script.Parent.SpringStiffness.Value
u834.Damping = script.Parent.SpringDamping.Value
u834.SpringBias = script.Parent.SpringBias.Value
u834.SpringLength = script.Parent.SpringLength.Value
u834.hullModel = u834.chassis.Hull[u834.chassis.HullStr.Value]
u834.turretModel = u834.chassis.Turret[u834.chassis.TurretStr.Value]
u834.SpringLengthOffset = script.Parent.SpringLengthOffset.Value
u834.Friction = script.Parent.WheelFriction.Value
u834.countW = 0
u834.runService = game:GetService("RunService")
u834.targetSpd = Instance.new("NumberValue")
u834.shakeModule = require(game.ReplicatedStorage.VehicleModuleScripts.CamShakeGun)
u834.gunModel = (u834.chassis:WaitForChild("Gun")):WaitForChild((u834.chassis:WaitForChild("GunStr")).Value)
u834.gunModelConfig = u834.gunModel:WaitForChild("Config")

if not shared.SelectedShell
    and u834.gunModelConfig
    and u834.gunModelConfig:FindFirstChild("Shells") then
    local _next = next
    local Children, Children_2 = u834.gunModelConfig.Shells:GetChildren()

    for k, v in _next, Children, Children_2 do
        shared.SelectedShell = v.Name
        break
    end
end

require(script:WaitForChild("Globals"))(u834)

local _next_2 = next
local Children_3, Children_4 = script.Parent.Parent.Wheels.Left:GetChildren()

for k2, i in _next_2, Children_3, Children_4 do
    if string.find(i.Name, "Wheel") then
        u834.countW = u834.countW + 1
    end
end

u834.moduleAction = require(game.ReplicatedStorage.VehicleModuleScripts.ModuleHandlerMS)
u834.RoPID = require(game.ReplicatedStorage.RoPID)
u834.LFTbl = {}
u834.LFPID = {}
u834.SPTbl = {}
local _next_3 = next
local Children_5, Children_6 = u834.chassis.HullNode:GetChildren()

for k3, j in _next_3, Children_5, Children_6 do
    if j:IsA("LineForce") then
        table.insert(u834.LFTbl, j)

        Z_2 = (u834.chassis.HullNode.CFrame:ToObjectSpace(j.Attachment1.WorldCFrame)).Position.Z
        table.insert(u834.LFPID, (u834.RoPID.new(u834.Stiffness, 0, u834.Damping, 0, (math.clamp(u834.Stiffness + u834.SpringBias * u834.Stiffness * Z_2, 0, u834.Stiffness)))))
    elseif j:IsA("SpringConstraint") then
        table.insert(u834.SPTbl, j)
    end
end

u834.WheelCount = u834.countW
u834.WheelSize = script.Parent.Parent.Wheels.Left.LeftWheel1.Wheel.Size.Y
u834.lWheelRef = script.Parent.Parent.Wheels.Left.LeftWheel1.Wheel
u834.rWheelRef = script.Parent.Parent.Wheels.Right.RightWheel1.Wheel
u834.wheelTbl = {}
local _next_4 = next
local Descendants, Descendants_2 = script.Parent.Parent.Wheels:GetDescendants()

for k4, k5 in _next_4, Descendants, Descendants_2 do
    if k5:IsA("Part") then
        table.insert(u834.wheelTbl, k5)
    end
end

u834.WheelRadius = u834.WheelSize / 2
u834.Torque = script.Parent.Torque.Value * u834.WheelRadius
u834.Acceleration = script.Parent.Acceleration.Value / u834.WheelRadius
u834.ForwardGears = script.Parent.ForwardGears.Value
u834._rModuleHandler = game.ReplicatedStorage:WaitForChild("ModuleHandler", 5)
u834.guiCreatorMS = require(game.ReplicatedStorage.VehicleModuleScripts.GuiCreator)
local v1, v2 = u834.guiCreatorMS.createDriveGui()
u834.textBoxSpeed = v1
u834.textBoxGear = v2
u834.frameBox = game.Players.LocalPlayer.PlayerGui.SSG.FrameBox

task.delay(
    0,
    function() -- Line: 77
        require(game.ReplicatedStorage.VehicleModuleScripts.Inputs).chassisInput()
        return nil
    end
)

u834.wheelsLeft = {}
u834.wheelsRight = {}
u834.hingeLeftDrive = {}
u834.hingeRightDrive = {}
u834.exhaustParticles = {}
u834.engineSound = nil
u834.whirSound = nil
local _next_5 = next
local Descendants_3, Descendants_4 = u834.chassis.Hull:WaitForChild(u834.chassis.HullStr.Value):GetDescendants()

for k6, n in _next_5, Descendants_3, Descendants_4 do
    if not n:IsA("Sound") then
        if n:IsA("Attachment") then
            if n.Name == "Exhaust" then
                ParticleEmitter = n:FindFirstChildWhichIsA("ParticleEmitter")
                u834.exhaustParticles[ParticleEmitter] = {ParticleEmitter.Rate, ParticleEmitter.Lifetime}
            end
        elseif n:IsA("BasePart") and n.Name == "Exhaust" then
            ParticleEmitter = n:FindFirstChildWhichIsA("ParticleEmitter")
            u834.exhaustParticles[ParticleEmitter] = {ParticleEmitter.Rate, ParticleEmitter.Lifetime}
        end
    elseif n.Name == "Engine" then
        u834.engineSound = n
    elseif n.Name == "Whir" then
        u834.whirSound = n
    end
end

u834.speedcontrolled = {}

for k7, m in pairs(u834.chassis:GetDescendants()) do
    if m.Name == "SpeedControlled" then
        table.insert(u834.speedcontrolled, m)
    end
end

u834.distortion = u834.engineSound.DistortionSoundEffect
u834.eq = u834.engineSound.EqualizerSoundEffect
u834.divFactor = u834.engineSound.DivFactor.Value
u834.idlePitch = u834.engineSound.IdlePitch.Value
u834.trackSoundSlow = u834.chassis.Hull:WaitForChild(u834.chassis.HullStr.Value).HullNode.TrackSoundSlow
u834.trackSoundFast = u834.chassis.Hull:WaitForChild(u834.chassis.HullStr.Value).HullNode.TrackSoundFast
u834.trackSoundSlow.Playing = true
u834.trackSoundFast.Playing = true
u834.engineSound.Playing = true
u834.whirSound.Playing = true
u834.skidSound = u834.hullNode:FindFirstChild("SkidSound")

if not u834.skidSound then
    u834.skidSound = Instance.new("Sound")
    u834.skidSound.Name = "SkidSound"
    u834.skidSound.SoundId = "rbxassetid://112851268328371"
    u834.skidSound.Volume = 0
    u834.skidSound.Looped = true
    u834.skidSound.RollOffMinDistance = 10
    u834.skidSound.RollOffMaxDistance = 500
    u834.skidSound.SoundGroup = game.SoundService.Sounds
    u834.skidSound.Parent = u834.hullNode
end

u834.skidSound.Playing = true
local _next_6 = next
local Descendants_5, Descendants_6 = u834.chassis.Hull[u834.chassis.HullStr.Value].Wheels.Left:GetDescendants()

for k8, i5 in _next_6, Descendants_5, Descendants_6 do
    if i5:IsA("CylindricalConstraint") and string.find(i5.Name, "DriveHinge") then
        u834.hingeLeftDrive[k8] = i5
    end

    if i5:IsA("BasePart")
        and i5.CollisionGroup == "5WHEELS"
        and i5.Name ~= "FrontLeft"
        and i5.Name ~= "FrontRight"
        and i5.Name ~= "RearLeft"
        and i5.Name ~= "RearRight" then
        u834.wheelsLeft[k8] = i5
    end
end

local _next_7 = next
local Descendants_7, Descendants_8 = u834.chassis.Hull[u834.chassis.HullStr.Value].Wheels.Right:GetDescendants()

for k9, i6 in _next_7, Descendants_7, Descendants_8 do
    if i6:IsA("CylindricalConstraint") and string.find(i6.Name, "DriveHinge") then
        u834.hingeRightDrive[k9] = i6
    end

    if i6:IsA("BasePart")
        and i6.CollisionGroup == "5WHEELS"
        and i6.Name ~= "FrontLeft"
        and i6.Name ~= "FrontRight"
        and i6.Name ~= "RearLeft"
        and i6.Name ~= "RearRight" then
        u834.wheelsRight[k9] = i6
    end
end

u834.forwardGears = string.split(u834.ForwardGears, ",")
u834.reverseGears = string.split(u834.ReverseGears, ",")
u834.gearDwellTime = script.Parent.NeutralTime.Value
u834.gearDwellTimeCtr = 0

for k10, i7 in next, u834.forwardGears do
    u834.forwardGears[k10] = i7 / u834.WheelRadius
end

for k11, i8 in next, u834.reverseGears do
    u834.reverseGears[k11] = i8 / u834.WheelRadius
end

u834.rotLeft = 0
u834.rotRight = 0
u834.rotCombined = 0
u834.rotCombinedAbs = 0
u834.speed = 0
u834.speedKeepSign = 0
u834.currentForwardGear = 1
u834.forwardGearTimeCounter = 0
u834.currentReverseGear = 1
u834.reverseGearTimeCounter = 0
u834.neutralGear = false
u834.gearFR = 1
u834.engineTargetPitch = 1
u834.distortionTarget = 0

u834.guiCreatorMS.createRepairSG()

u834.leftSteerHinge = {}
u834.rightSteerHinge = {}
local _next_10 = next
local Children_7, Children_8 = u834.chassis.Hull[u834.chassis.HullStr.Value].Wheels:GetChildren()

for k12, i9 in _next_10, Children_7, Children_8 do
    _next_13 = next
    Children_9, Children_10 = i9:GetChildren()

    for k13, i10 in _next_13, Children_9, Children_10 do
        if string.find(i10.Name, "DriveHinge") then
            if i9.Name ~= "Left" then
                table.insert(u834.rightSteerHinge, i10)
            else
                table.insert(u834.leftSteerHinge, i10)
            end
        end
    end
end

local _next_11 = next
local Descendants_9, Descendants_10 = u834.chassis.Hull:GetDescendants()

for k14, i11 in _next_11, Descendants_9, Descendants_10 do
    if i11:IsA("BasePart") and i11.CollisionGroup == "4BODY" then
        i11.CollisionGroup = "9MYBODY"
    end
end

table.sort(
    u834.leftSteerHinge,
    function(a1, a2) -- Line: 207
        return a1.Attachment0.Position.Z < a2.Attachment0.Position.Z
    end
)

table.sort(
    u834.rightSteerHinge,
    function(a1, a2) -- Line: 212
        return a1.Attachment0.Position.Z < a2.Attachment0.Position.Z
    end
)

u834.turnRadius = script.Parent.TurnRadius.Value
u834.turnBias = script.Parent.TurnBias.Value
u834.yoom = false
u834.ct = 0

for k15, i12 in next, u834.leftSteerHinge do
    u834.ct = u834.ct + 1
end

if (math.abs(u834.chassis.Hull[u834.chassis.HullStr.Value].Wheels.Left["DriveHinge" .. u834.ct].Attachment0.Position.Z + u834.turnBias))
    < 0.01 then
    u834.turnBias = -u834.chassis.Hull[u834.chassis.HullStr.Value].Wheels.Left["DriveHinge" .. u834.ct].Attachment0.Position.Z
    u834.yoom = true
end

u834.accelMult = 1
u834.floaty = u834.hullModel:GetAttribute("FloatForce")
u834.waterActivated = false
u834.floatPartFollow = nil

if u834.floaty then
    u834.floatPartFollow = Instance.new("Part", u834.chassis)
    u834.floatPartFollow.CollisionGroup = "1IGNORED"
    u834.floatPartFollow.CanCollide = false
    u834.floatPartFollow.CanQuery = false
    u834.floatPartFollow.CanTouch = false
    u834.floatPartFollow.Anchored = true
    v1 = Instance.new("Attachment", u834.floatPartFollow)
    u834.hullNode.zoox.Attachment1 = v1
    u834.hullNode.zooy.Attachment1 = v1
    u834.swimPIDL = u834.RoPID.new(u834.floaty / 25, u834.floaty / 25, 0)
    u834.swimPIDR = u834.RoPID.new(u834.floaty / 25, u834.floaty / 25, 0)
    u834.swimPIDRotation = u834.RoPID.new(u834.floaty, u834.floaty, 0)
end

local DroneScript = u834.hullModel:FindFirstChild("DroneScript", true)
    or u834.hullModel:FindFirstChild("Flight", true)
u834.disableAO = DroneScript
u834.alignO = nil
u834.AOTorque = nil

if not u834.disableAO then
    u834.alignO = Instance.new("AlignOrientation")
    u834.alignO.Name = "SteerAO"
    u834.AOTorque = u834.hullModel.Config.HullWeight.Value * 40000
    u834.alignO.MaxTorque = u834.AOTorque
    u834.alignO.MaxAngularVelocity = 30
    u834.alignO.Responsiveness = 5
    u834.alignO.Mode = Enum.OrientationAlignmentMode.OneAttachment
    u834.alignO.AlignType = Enum.AlignType.PrimaryAxisPerpendicular
    u834.alignO.PrimaryAxis = Vector3.new(1, 0, 0)
    u834.alignO.CFrame = u834.hullNode.CFrame * CFrame.Angles(0, 1.5707963267948966, 0)
    u834.alignO.Attachment0 = u834.hullNode.VectorForceRecoil
    u834.alignO.Parent = u834.chassis
end

u834.prevSteer = nil
u834.hingeTbl = {u834.hingeLeftDrive, u834.hingeRightDrive}
u834.outputLinear = 0
u834.spd = 0
u834.accelMultMult = 0

require(script:WaitForChild("Drive")).init(u834)

u834.frameRate = 60
u834.frameRateSmoothing = 0.9
u834.processedforcebailevent = false

require(script:WaitForChild("Extra")).init(u834)

u834.resetN = true
u834.resetW = true
u834.resetS = true
v1 = u834.forwardGears[#u834.forwardGears] * u834.WheelRadius
v2 = -u834.reverseGears[#u834.reverseGears] * u834.WheelRadius
u834.maxSpd = v1
u834.minSpd = v2
u834.prevTarget = 0
u834.ccImg = u834.textBoxSpeed.ImageLabel
u834.isQHeld = false
u834.isEHeld = false
u834.isQHeld2 = false
u834.isEHeld2 = false

function u834.roundToNearest50(a1) -- Line: 288
    return math.floor((a1 + 25) / 50) * 50
end

require(script:WaitForChild("Control")).init(u834)

v1 = u834.UserInputService.InputBegan:Connect(u834.onKeyDown)
table.insert(shared.chassisConns, v1)

v1 = u834.UserInputService.InputEnded:Connect(u834.onKeyUp)
table.insert(shared.chassisConns, v1)

function u834.calculateGoal(a1, a2, a3) -- Line: 299; upvalues: u834 (val)
    local v1 = if not (a1 >= 0) then -1 else 1
    local Z = u834.chassis.HullNode["Left" .. a2].Position.Z
    local v2 = math.clamp(u834.turnBias - math.sqrt(u834.speed / 10), -u834.chassis.HullNode["Left" .. #u834.leftSteerHinge].Position.Z, 0)
    local v3 = u834.turnRadius + math.clamp((u834.speed - 12) * 1, 0, 200)

    if a3 == "Right" then
        v3 = v3 + u834.chassis.HullNode["Right" .. a2].Position.X * 2
    end

    return v1 * math.deg((math.atan((Z + v2) / v3)))
end

function u834.tweenOrientation(a1, a2) -- Line: 312; upvalues: u834 (val)
    local v1 = if (math.sign(a1.Attachment0.Orientation.Y)) == math.sign(a2) then
        0.6
    else
        0.2
    u834.ts:Create(
        a1.Attachment0,
        TweenInfo.new(v1, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false, 0),
        {Orientation = Vector3.new(0, a2, -90)}
    ):Play()
end

function u834.steerZero(a1) -- Line: 317; upvalues: u834 (val)
    u834.ts:Create(
        a1.Attachment0,
        TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
        {Orientation = Vector3.new(0, 0, -90)}
    ):Play()
end

u834.prev = Vector3.new()
u834.bumpSoundCooldown = 0
u834.bumpSoundFolder = game.ReplicatedStorage.VehicleModuleScripts.BumpSounds
local CollectionService = game:GetService("CollectionService")
u834.lastcheck = nil
u834.cs = CollectionService
u834.ctrAO = 0

task.defer(function() -- Line: 328; upvalues: u834 (val)
    repeat
        task.wait(0.2)

        if not u834.plr.PlayerScripts:FindFirstChild("bo")
            or not u834.plr.PlayerScripts.bo:FindFirstChild("bo")
            or u834.plr.PlayerScripts.bo.bo.Enabled == false then
            u834._r:FireServer(true, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil)
        end

        u834._r:FireServer(u834.engineSound.Pitch, u834.whirSound.Pitch, u834.engineSound, u834.whirSound, u834.eq, u834.eq.LowGain, u834.eq.MidGain, u834.eq.HighGain, u834.trackSoundSlow.Pitch, u834.trackSoundFast.Pitch, u834.trackSoundSlow, u834.trackSoundFast, workspace.Gravity, u834.engineSound.RollOffMinDistance, u834.hullModel:GetAttribute("HullAim"), u834.hullModel:GetAttribute("NeutralSteer"), u834.turretModel:GetAttribute("ReloadMultiplier"), (u834.turretModel:GetAttribute("RangefinderType")))

        if not u834.chassis then
            break
        end
    until not u834.chassis:FindFirstChild("HullNode") and not u834.chassis:IsDescendantOf(workspace)
end)

return u834