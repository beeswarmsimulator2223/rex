-- Script path: game:GetService("Workspace").VehiclesGarage.ChassisGloofuzz0782.Hull["AFG MK 2"].Config.ChassisControls
-- Decompile time: 29.73 ms

local ParticleEmitter, Z_2
local u981 = {}
u981._r = game.ReplicatedStorage:WaitForChild("ReplicatorChassis", 5)
u981.UserInputService = game:GetService("UserInputService")
u981.Players = game:GetService("Players")
u981.debris = game:GetService("Debris")
u981.plr = u981.Players.LocalPlayer
u981.chassis = workspace.Vehicles:WaitForChild("Chassis" .. (tostring(game.Players.LocalPlayer)))
u981.hullNode = u981.chassis:WaitForChild("HullNode")
u981.runService = game:GetService("RunService")
u981.UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
u981.ForwardGears = script.Parent.ForwardGears.Value
u981.ReverseGears = script.Parent.ReverseGears.Value
u981.Stiffness = script.Parent.SpringStiffness.Value
u981.Damping = script.Parent.SpringDamping.Value
u981.SpringBias = script.Parent.SpringBias.Value
u981.SpringLength = script.Parent.SpringLength.Value
u981.SpringLengthOffset = script.Parent.SpringLengthOffset.Value
u981.frontTrackOffset = script.Parent.FrontWheelTrackOffsetStuds.Value
u981.rearTrackOffset = script.Parent.RearWheelTrackOffsetStuds.Value
u981.TurnSpeed = math.rad(script.Parent.TurnSpeed.Value)
u981.Friction = script.Parent.WheelFriction.Value
u981.WheelSize = u981.chassis.WheelsFolder.Left.Wheel.Size.Y
u981.wheelDist = math.abs((u981.hullNode.CFrame:ToObjectSpace(u981.chassis.WheelsFolder.Left.Wheel.CFrame)).Position.X)
u981.WheelRadius = u981.WheelSize / 2
u981.Acceleration = script.Parent.Acceleration.Value / u981.WheelRadius
u981.Torque = script.Parent.Torque.Value * u981.WheelRadius
u981.WheelCount = 0
u981.wheelTbl = {}
local _next = next
local Descendants, Descendants_2 = script.Parent.Parent.Wheels:GetDescendants()

for k, v in _next, Descendants, Descendants_2 do
    if v:IsA("Part") then
        table.insert(u981.wheelTbl, v)
    end
end

u981.hullModel = u981.chassis.Hull[u981.chassis.HullStr.Value]
u981.turretModel = u981.chassis.Turret[u981.chassis.TurretStr.Value]
u981.originalSpringLength = u981.hullModel.Config.SpringLength.Value
    + u981.hullModel.Config.SpringLengthOffset.Value
u981.gyroBrickVt = u981.chassis.Turret:WaitForChild("GyroPartVt")
u981.gyroBrickHz = u981.chassis.Turret:WaitForChild("GyroPartHz")
u981.guiCreatorMS = require(game.ReplicatedStorage.VehicleModuleScripts.GuiCreator)
u981.frameBox = game.Players.LocalPlayer.PlayerGui.SSG.FrameBox
u981._rModuleHandler = game.ReplicatedStorage:WaitForChild("ModuleHandler", 5)
u981.moduleAction = require(game.ReplicatedStorage.VehicleModuleScripts.ModuleHandlerMS)
u981.shakeModule = require(game.ReplicatedStorage.VehicleModuleScripts.CamShakeGun)
u981.targetSpd = Instance.new("NumberValue")
u981.gunModel = (u981.chassis:WaitForChild("Gun")):WaitForChild((u981.chassis:WaitForChild("GunStr")).Value)
u981.gunModelConfig = u981.gunModel:WaitForChild("Config")

if not shared.SelectedShell
    and u981.gunModelConfig
    and u981.gunModelConfig:FindFirstChild("Shells") then
    local _next_2 = next
    local Children, Children_2 = u981.gunModelConfig.Shells:GetChildren()

    for k2, i in _next_2, Children, Children_2 do
        shared.SelectedShell = i.Name
        break
    end
end

require(script:WaitForChild("Globals"))(u981)

local _next_3 = next
local Children_3, Children_4 = u981.chassis.WheelsFolder.Left:GetChildren()

for k3, j in _next_3, Children_3, Children_4 do
    if j.Name == "Wheel" then
        u981.WheelCount = u981.WheelCount + 1
    end
end

u981.engineSound = nil
u981.whirSound = nil
u981.whineSound = nil
u981.whineOrigPitch = nil
u981.exhaustParticles = {}
local _next_4 = next
local Descendants_3, Descendants_4 = u981.chassis.Hull:WaitForChild(u981.chassis.HullStr.Value):GetDescendants()

for k4, k5 in _next_4, Descendants_3, Descendants_4 do
    if not k5:IsA("Sound") then
        if k5:IsA("Attachment") then
            if k5.Name == "Exhaust" then
                ParticleEmitter = k5:FindFirstChildWhichIsA("ParticleEmitter")

                if ParticleEmitter then
                    u981.exhaustParticles[ParticleEmitter] = {ParticleEmitter.Rate, ParticleEmitter.Lifetime}
                end
            elseif k5.Name ~= "DroneScript" then
                if k5.Name == "DroneClient" then
                    k5.Drone.Value = k5.Parent.Parent
                    k5.Parent = u981.plr.PlayerScripts
                    k5.Enabled = true
                end
            elseif k5:IsA("ModuleScript") then
                require(k5)
            elseif k5.Name == "DroneClient" then
                k5.Drone.Value = k5.Parent.Parent
                k5.Parent = u981.plr.PlayerScripts
                k5.Enabled = true
            end
        elseif not k5:IsA("BasePart") then
            if k5.Name ~= "DroneScript" then
                if k5.Name == "DroneClient" then
                    k5.Drone.Value = k5.Parent.Parent
                    k5.Parent = u981.plr.PlayerScripts
                    k5.Enabled = true
                end
            elseif k5:IsA("ModuleScript") then
                require(k5)
            elseif k5.Name == "DroneClient" then
                k5.Drone.Value = k5.Parent.Parent
                k5.Parent = u981.plr.PlayerScripts
                k5.Enabled = true
            end
        elseif k5.Name == "Exhaust" then
            ParticleEmitter = k5:FindFirstChildWhichIsA("ParticleEmitter")

            if ParticleEmitter then
                u981.exhaustParticles[ParticleEmitter] = {ParticleEmitter.Rate, ParticleEmitter.Lifetime}
            end
        elseif k5.Name ~= "DroneScript" then
            if k5.Name == "DroneClient" then
                k5.Drone.Value = k5.Parent.Parent
                k5.Parent = u981.plr.PlayerScripts
                k5.Enabled = true
            end
        elseif k5:IsA("ModuleScript") then
            require(k5)
        elseif k5.Name == "DroneClient" then
            k5.Drone.Value = k5.Parent.Parent
            k5.Parent = u981.plr.PlayerScripts
            k5.Enabled = true
        end
    elseif k5.Name == "Engine" then
        u981.engineSound = k5
        u981.engineSound.Playing = true
    elseif k5.Name == "Whir" then
        u981.whirSound = k5
        u981.whirSound.Playing = true
    elseif k5.Name == "Whine" then
        u981.whineSound = k5
        u981.whineOrigPitch = u981.whineSound.Pitch
        u981.whineSound.Playing = true
    end
end

u981.speedcontrolled = {}

for k6, n in pairs(u981.chassis:GetDescendants()) do
    if n.Name == "SpeedControlled" then
        table.insert(u981.speedcontrolled, n)
    end
end

u981.eq = u981.engineSound:WaitForChild("EqualizerSoundEffect")
u981.divFactor = u981.engineSound:WaitForChild("DivFactor").Value
u981.idlePitch = u981.engineSound:WaitForChild("IdlePitch").Value
u981.distortion = u981.engineSound:WaitForChild("DistortionSoundEffect")
u981.trackSoundSlow = u981.chassis.Hull:WaitForChild(u981.chassis.HullStr.Value).HullNode.TrackSoundSlow
u981.trackSoundFast = u981.chassis.Hull:WaitForChild(u981.chassis.HullStr.Value).HullNode.TrackSoundFast
u981.trackSoundSlow.Playing = true
u981.trackSoundFast.Playing = true

u981.guiCreatorMS.createRepairSG()

local v1, v2 = u981.guiCreatorMS.createDriveGui()
u981.textBoxSpeed = v1
u981.textBoxGear = v2
u981.wheelsLeft = {}
u981.wheelsRight = {}
u981.hingeLeftDrive = {}
u981.hingeRightDrive = {}
u981.hingeTbl = {u981.hingeLeftDrive, u981.hingeRightDrive}
u981.wheelsLeftFollow = {}
u981.wheelsRightFollow = {}
u981.rollerFollowLeft = {}
u981.rollerFollowRight = {}
u981.springTableLeft = {}
u981.springTableRight = {}
u981.partTableLeft = {}
u981.partTableRight = {}
u981.hasRoller = false
u981.rollerRadius = nil
local _next_5 = next
local Children_5, Children_6 = u981.hullNode:GetChildren()

for k7, m in _next_5, Children_5, Children_6 do
    if m:IsA("CylindricalConstraint") and string.find(m.Name, "DriveHinge") then
        if not string.find(m.Name, "Left") then
            table.insert(u981.hingeRightDrive, m)
        else
            table.insert(u981.hingeLeftDrive, m)
        end
    end
end

u981.RoPID = require(game.ReplicatedStorage.RoPID)
u981.LFTbl = {}
u981.LFPID = {}
u981.SPTbl = {}
local _next_6 = next
local Children_7, Children_8 = u981.hullNode:GetChildren()

for k8, i5 in _next_6, Children_7, Children_8 do
    if i5.Name == "RollerFollowLeft" then
        u981.hasRoller = true
        table.insert(u981.rollerFollowLeft, i5)
    elseif i5.Name == "RollerFollowRight" then
        table.insert(u981.rollerFollowRight, i5)
    elseif string.find(i5.Name, "LeftSpring") then
        table.insert(u981.springTableLeft, i5)
    elseif string.find(i5.Name, "RightSpring") then
        table.insert(u981.springTableRight, i5)
    end

    if i5:IsA("LineForce") then
        table.insert(u981.LFTbl, i5)

        Z_2 = (u981.hullNode.CFrame:ToObjectSpace(i5.Attachment1.WorldCFrame)).Position.Z
        table.insert(u981.LFPID, (u981.RoPID.new(u981.Stiffness, 0, u981.Damping, 0, (math.clamp(u981.Stiffness + u981.SpringBias * u981.Stiffness * Z_2, 0, u981.Stiffness * 2)))))
    elseif i5:IsA("SpringConstraint") then
        table.insert(u981.SPTbl, i5)
    end
end

u981.hzLimitX = tonumber((string.split(u981.chassis.Turret[u981.chassis.TurretStr.Value].Config.HzLimits.Value, ","))[2])
v1 = false

if u981.chassis.Hull[u981.chassis.HullStr.Value]:GetAttribute("HullAim") == true then
    v1 = false

    if u981.chassis.Hull[u981.chassis.HullStr.Value]:GetAttribute("TD") == true then
        v1 = u981.hzLimitX < 70
    end
end

u981.trueHullAim = v1

if u981.trueHullAim then
    local _next_8 = next
    local Descendants_7, Descendants_8 = u981.chassis.Hull:GetDescendants()

    for k9, i6 in _next_8, Descendants_7, Descendants_8 do
        if i6:IsA("BasePart") and i6.CollisionGroup == "4BODY" then
            i6.CollisionGroup = "9MYBODY2"
        end
    end
else
    local _next_7 = next
    local Descendants_5, Descendants_6 = u981.chassis.Hull:GetDescendants()

    for k10, i7 in _next_7, Descendants_5, Descendants_6 do
        if i7:IsA("BasePart") and i7.CollisionGroup == "4BODY" then
            i7.CollisionGroup = "9MYBODY"
        end
    end
end

table.sort(
    u981.springTableLeft,
    function(a1, a2) -- Line: 180
        return a1.Name < a2.Name
    end
)

table.sort(
    u981.springTableRight,
    function(a1, a2) -- Line: 186
        return a1.Name < a2.Name
    end
)

table.sort(
    u981.partTableLeft,
    function(a1, a2) -- Line: 192; upvalues: u981 (val)
        return (u981.hullNode.CFrame:ToObjectSpace(a1.CFrame)).Position.Z
            < u981.hullNode.CFrame:ToObjectSpace(a2.CFrame).Position.Z
    end
)

table.sort(
    u981.partTableRight,
    function(a1, a2) -- Line: 198; upvalues: u981 (val)
        return (u981.hullNode.CFrame:ToObjectSpace(a1.CFrame)).Position.Z
            < u981.hullNode.CFrame:ToObjectSpace(a2.CFrame).Position.Z
    end
)

u981.hullAimMode = false
task.delay(
    0,
    function() -- Line: 205; upvalues: u981 (val)
        local Inputs = require(game.ReplicatedStorage.VehicleModuleScripts.Inputs)
        Inputs.chassisInput()

        if shared.isHullAim then
            local v1 = (shared.barTile(u981.frameBox, "HullAim")).MouseButton1Click:Connect(function()
                -- Line: 209
                -- upvalues: Inputs (val)
                shared.BQToggle = not shared.BQToggle
                Inputs.toggleHullAimFX()
            end)
            table.insert(shared.chassisConns, v1)
        end

        return nil
    end
)

u981.Elevs = string.split(u981.turretModel.Config.VtLimits.Value, ",")
u981.turnPID = Vector3.new(0, 10, 0) / u981.WheelRadius
u981.controllerTurn = u981.RoPID.new(u981.turnPID.X, u981.turnPID.Y, u981.turnPID.Z, -3 * u981.TurnSpeed / u981.WheelRadius * u981.wheelDist, 3 * u981.TurnSpeed / u981.WheelRadius * u981.wheelDist)
u981.controllerFB = u981.RoPID.new(10, 10, 0, -3, 3)
u981.controllerElevation = nil
u981.controllerHullTurn = nil

if shared.isHullAim then
    v1 = math.max((u981.WheelCount / 4) ^ 3, 1)
    u981.controllerHullTurn = u981.RoPID.new(16, 0, 8, -1.5 * u981.TurnSpeed / u981.WheelRadius * u981.wheelDist, 1.5 * u981.TurnSpeed / u981.WheelRadius * u981.wheelDist)

    if not u981.trueHullAim then
        u981.Elevs[1] = -0.08726646259971647
        u981.Elevs[2] = 0.08726646259971647
        u981.controllerElevation = u981.RoPID.new(0, 5, 0, u981.Elevs[1], u981.Elevs[2])
    else
        u981.Elevs[1] = (math.rad(u981.Elevs[1]))
        u981.Elevs[2] = (math.rad(u981.Elevs[2]))
        u981.controllerElevation = u981.RoPID.new(v1 * 1, v1 * 5, 0, u981.Elevs[1], u981.Elevs[2])
    end

    u981.guiCreatorMS.createHullAimGui(u981.frameBox)
end

u981.forwardGears = string.split(u981.ForwardGears, ",")
u981.reverseGears = string.split(u981.ReverseGears, ",")

for k11, i8 in next, u981.forwardGears do
    u981.forwardGears[k11] = (tonumber(i8))
end

for k12, i9 in next, u981.reverseGears do
    u981.reverseGears[k12] = (tonumber(i9))
end

u981.gearDwellTime = script.Parent.NeutralTime.Value
u981.gearDwellTimeCtr = 0
u981.rotLeft = 0
u981.rotRight = 0
u981.rotCombined = 0
u981.rotCombinedAbs = 0
u981.speed = 0
u981.speedKeepSign = 0
u981.currentForwardGear = 1
u981.forwardGearTimeCounter = 0
u981.currentReverseGear = 1
u981.reverseGearTimeCounter = 0
u981.neutralGear = false
u981.gearFR = 1
u981.engineTargetPitch = 1
u981.distortionTarget = 0
local Value_8 = u981.hullModel.Config.TrackWidth.Value
local Value_9 = u981.hullModel.Config.TrackThickness.Value
u981.TrackWidth = Value_8
u981.TrackThickness = Value_9

u981.moduleAction.LeftTrackAction(u981.hullModel, u981.TrackWidth, u981.TrackThickness)
u981.moduleAction.RightTrackAction(u981.hullModel, u981.TrackWidth, u981.TrackThickness)

v1 = {u981.wheelsLeftFollow, u981.wheelsRightFollow}
u981.followTbl = v1
u981.DopplerEffect = require(game.StarterPlayer.StarterPlayerScripts.DopplerHandler.DopplerModule)
u981.outputLinear = 0
u981.outputTurn = 0
u981.spd = 0
u981.outputElevation = 0
u981.rawElevation = 0
u981.accelMult = 1
u981.revSteerLocked = false
u981.floaty = u981.hullModel:GetAttribute("FloatForce")
u981.waterActivated = false
u981.floatPartFollow = nil
u981.swimPIDL = nil
u981.swimPIDR = nil
u981.swimPIDRotation = nil

if u981.floaty then
    u981.floatPartFollow = Instance.new("Part", u981.chassis)
    u981.floatPartFollow.CollisionGroup = "1IGNORED"
    u981.floatPartFollow.CanCollide = false
    u981.floatPartFollow.CanQuery = false
    u981.floatPartFollow.CanTouch = false
    u981.floatPartFollow.Anchored = true
    v1 = Instance.new("Attachment", u981.floatPartFollow)
    u981.hullNode.zoox.Attachment1 = v1
    u981.hullNode.zooy.Attachment1 = v1
    u981.swimPIDL = u981.RoPID.new(u981.floaty / 25, u981.floaty / 25, 0)
    u981.swimPIDR = u981.RoPID.new(u981.floaty / 25, u981.floaty / 25, 0)
    u981.swimPIDRotation = u981.RoPID.new(u981.floaty, u981.floaty, 0)
end

u981.prevSteer = nil
local DroneScript = u981.hullModel:FindFirstChild("DroneScript", true)
    or u981.hullModel:FindFirstChild("Flight", true)
u981.disableAO = DroneScript
u981.alignO = nil
u981.AOTorque = nil

if not u981.disableAO then
    u981.alignO = Instance.new("AlignOrientation")
    u981.alignO.Name = "SteerAO"
    u981.AOTorque = u981.hullModel.Config.HullWeight.Value * 40000
    u981.alignO.MaxTorque = u981.AOTorque
    u981.alignO.MaxAngularVelocity = 30
    u981.alignO.Responsiveness = 5
    u981.alignO.Mode = Enum.OrientationAlignmentMode.OneAttachment
    u981.alignO.AlignType = Enum.AlignType.PrimaryAxisPerpendicular
    u981.alignO.PrimaryAxis = Vector3.new(1, 0, 0)
    u981.alignO.CFrame = u981.hullNode.CFrame * CFrame.Angles(0, 1.5707963267948966, 0)
    u981.alignO.Attachment0 = u981.hullNode.VectorForceRecoil
    u981.alignO.Parent = u981.chassis
end

u981.neutralSteer = u981.hullModel:GetAttribute("NeutralSteer")
u981.turnStartTime = 0

require(script:WaitForChild("Drive")).init(u981)

u981.accelMultMult = 0
u981.storeSpeed = 0
u981.gunWeight = u981.chassis.Gun[u981.chassis.GunStr.Value].Config.GunWeight.Value
u981.frameRate = 60
u981.frameRateSmoothing = 0.9
u981.processedforcebailevent = false

require(script:WaitForChild("Extra")).init(u981)

u981.resetN = true
u981.resetW = true
u981.resetS = true
v1 = u981.forwardGears[#u981.forwardGears]
v2 = -u981.reverseGears[#u981.reverseGears]
u981.maxSpd = v1
u981.minSpd = v2
u981.prevTarget = 0
u981.ccImg = u981.textBoxSpeed.ImageLabel
u981.isQHeld = false
u981.isEHeld = false
u981.isQHeld2 = false
u981.isEHeld2 = false

function u981.roundToNearest50(a1) -- Line: 341
    return math.floor((a1 + 25) / 50) * 50
end

require(script:WaitForChild("Control")).init(u981)

u981.ctrOL = 0
u981.ctrAO = 0
u981.prev = Vector3.new()
u981.bumpSoundCooldown = 0
u981.bumpSoundFolder = game.ReplicatedStorage.VehicleModuleScripts.BumpSounds
u981.prevSteer = 0
local CollectionService = game:GetService("CollectionService")
u981.lastcheck = nil
u981.cs = CollectionService

task.defer(function() -- Line: 356; upvalues: u981 (val)
    repeat
        task.wait(0.2)

        if not u981.plr.PlayerScripts:FindFirstChild("bo")
            or not u981.plr.PlayerScripts.bo:FindFirstChild("bo")
            or u981.plr.PlayerScripts.bo.bo.Enabled == false then
            u981._r:FireServer(true, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil)
        end

        u981._r:FireServer(u981.engineSound.Pitch, u981.whirSound.Pitch, u981.engineSound, u981.whirSound, u981.eq, u981.eq.LowGain, u981.eq.MidGain, u981.eq.HighGain, u981.trackSoundSlow.Pitch, u981.trackSoundFast.Pitch, u981.trackSoundSlow, u981.trackSoundFast, workspace.Gravity, u981.engineSound.RollOffMinDistance, u981.hullModel:GetAttribute("HullAim"), u981.hullModel:GetAttribute("NeutralSteer"), u981.turretModel:GetAttribute("ReloadMultiplier"), (u981.turretModel:GetAttribute("RangefinderType")))

        if not u981.chassis then
            break
        end
    until not u981.chassis:FindFirstChild("HullNode") and not u981.chassis:IsDescendantOf(workspace)
end)

return u981