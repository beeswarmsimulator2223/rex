-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.testdriveclient.VehicleController
-- Decompile time: 54.31 ms

local v1
local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")
local u21 = workspace.Vehicles:WaitForChild("Chassis" .. (tostring(game.Players.LocalPlayer)))
UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter

;(function(a1) -- Line: 7
    local Value, Value_2, Value_3
    local HullStr = a1:WaitForChild("HullStr")
    local TurretStr = a1:WaitForChild("TurretStr")
    local GunStr = a1:WaitForChild("GunStr")
    local Hull = a1:WaitForChild("Hull")
    local Turret = a1:WaitForChild("Turret")
    local Gun = a1:WaitForChild("Gun")
    local v1 = os.clock() + 30

    while os.clock() < v1 do
        Value_2 = HullStr.Value
        Value_3 = TurretStr.Value
        Value = GunStr.Value

        if Value_2 ~= ""
            and Value_3 ~= ""
            and Value ~= ""
            and Hull:FindFirstChild(Value_2)
            and Turret:FindFirstChild(Value_3)
            and Gun:FindFirstChild(Value) then
            return
        end

        task.wait()
    end

    warn("[VehicleController] chassis not ready after 30s, proceeding anyway")
end)(u21)

local function thermal_func(a1) -- Line: 31
    if a1:GetAttribute("thermal_ignore") then
        return
    end

    if a1:IsA("ImageLabel")
        and a1.Name ~= "Binocs"
        and a1.Name ~= "ScopeImg"
        and a1.Name ~= "Static1" then
        if not a1:GetAttribute("OrigColor") then
            a1:SetAttribute("OrigColor", a1.ImageColor3)
        end

        local Attribute = shared.Thermals
            and shared.zoomed.Value and not shared.BToggle and Color3.fromRGB(0, 0, 0)
            or a1:GetAttribute("OrigColor")
        a1.ImageColor3 = Attribute
    end

    if a1:IsA("ParticleEmitter") or a1:IsA("Trail") or a1:IsA("Beam") then
        if not a1:GetAttribute("OrigColor") then
            a1:SetAttribute("OrigColor", a1.Color)
        end

        local Attribute_2 = shared.Thermals
            and shared.zoomed.Value
                and not shared.BToggle
                    and ColorSequence.new({
                        ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)),
                        (ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0))),
                    })
            or a1:GetAttribute("OrigColor")
        a1.Color = Attribute_2
    end
end

local _shared = shared
local _shared_2 = shared
local _shared_3 = shared
_shared.throttle = 0
_shared_2.steer = 0
_shared_3.BQToggle = false
shared.BToggle = false
local _shared_4 = shared
local _shared_5 = shared
_shared_4.xTh = 0
_shared_5.yTh = 0
shared.steerChange = Instance.new("NumberValue")
shared.BinoChange = Instance.new("BoolValue")
shared.BinoChange.Value = false
shared.zoomFollow = Instance.new("NumberValue")
shared.baseFov = 48
shared.fov = shared.baseFov
shared.zoom = 1728 / shared.baseFov
shared.zoomFollow.Value = shared.zoom
shared.fovFollow = Instance.new("NumberValue")
shared.fovFollow.Value = shared.fov
shared.recoilZoom = Instance.new("NumberValue")
shared.recoilZoom.Value = 0
shared.zoomed.Value = false
shared.lAltPressed = false
shared.cPressed = false
shared.cLatch = false
shared.xRayEnabled = false

local function dcConns(a1) -- Line: 65
    if type(a1) ~= "table" then
        return
    end

    for k, v in next, a1 do
        if typeof(v) == "RBXScriptConnection" then
            v:Disconnect()
        end
    end
end

dcConns(shared.putOutFireConns)

shared.putOutFireConns = {}
dcConns(shared.chassisConns)

shared.chassisConns = {}
dcConns(shared.turretConns)

shared.turretConns = {}
dcConns(shared.gunConns)

shared.gunConns = {}
dcConns(shared.repairConns)

shared.repairConns = {}
dcConns(shared.repairInputConns)

shared.repairInputConns = {}
dcConns(shared.thermalConns)

shared.thermalConns = {}
table.insert(
    shared.thermalConns,
    (workspace.Vehicles.DescendantAdded:Connect(function(a1) -- Line: 81; upvalues: thermal_func (val)
        thermal_func(a1)
    end))
)

table.insert(
    shared.thermalConns,
    (workspace.Terrain.DescendantAdded:Connect(function(a1) -- Line: 84; upvalues: thermal_func (val)
        thermal_func(a1)
    end))
)

table.insert(
    shared.thermalConns,
    (workspace.Projectiles.DescendantAdded:Connect(function(a1) -- Line: 87; upvalues: thermal_func (val)
        thermal_func(a1)

        if a1:IsA("BasePart") then
            if a1.Name == "APDSShell"
                or a1.Name == "APFSDSShell"
                or a1.Name == "APHEShell"
                or a1.Name == "APShell"
                or a1.Name == "ATGMShell"
                or a1.Name == "HEATShell"
                or a1.Name == "HESHShell"
                or a1.Name == "HEShell" then
                if not a1:GetAttribute("OrigColor") then
                    a1:SetAttribute("OrigColor", a1.Color)
                end

                local Attribute = shared.Thermals
                    and shared.zoomed.Value
                        and not shared.BToggle and Color3.fromRGB(0, 0, 0)
                    or a1:GetAttribute("OrigColor")
                a1.Color = Attribute
            end
        end
    end))
)

shared.Thermals = false
shared.NightVision = false

task.defer(function() -- Line: 99; upvalues: thermal_func (val)
    local _next = next
    local Descendants, Descendants_2 = workspace.Vehicles:GetDescendants()

    for k, v in _next, Descendants, Descendants_2 do
        thermal_func(v)

        if v:IsA("BasePart") and v:GetAttribute("OriginalColor") then
            v.Color = v:GetAttribute("OriginalColor")
        end
    end

    local _next_2 = next
    local Descendants_3, Descendants_4 = workspace.Projectiles:GetDescendants()

    for k2, i in _next_2, Descendants_3, Descendants_4 do
        thermal_func(i)
    end

    local _next_3 = next
    local Descendants_5, Descendants_6 = workspace.Terrain:GetDescendants()

    for k3, j in _next_3, Descendants_5, Descendants_6 do
        thermal_func(j)
    end
end)

shared.sightVal = Instance.new("IntValue")
shared.sightVal.Value = 0

if not shared.camRollSetting then
    shared.camRollSetting = Instance.new("NumberValue")
    shared.camRollSetting.Value = 1
end

local SoundService = game.SoundService
SoundService.Interior.Volume = 0.3
SoundService.Sounds.EqualizerSoundEffect.LowGain = 0
SoundService.Sounds.EqualizerSoundEffect.MidGain = 0
SoundService.Sounds.EqualizerSoundEffect.HighGain = 0

local function startSoundReplication(a1, a2) -- Line: 125; upvalues: u21 (val), Players (val)
    local ReplicatorChassis = game.ReplicatedStorage:WaitForChild("ReplicatorChassis", 5)

    if not ReplicatorChassis then
        return
    end

    local u16 = u21.Turret:FindFirstChild(u21.TurretStr.Value)
    task.defer(function()
        -- Line: 129
        -- upvalues: Players (upval), ReplicatorChassis (val), a1 (val), a2 (val), u16 (val), u21 (upval)
        local Attribute, Attribute_2, Attribute_4, Gravity, HighGain, LowGain, MidGain, PlaybackSpeed,
            PlaybackSpeed_2, PlaybackSpeed_3, PlaybackSpeed_4, RollOffMinDistance, bo, engineSound, eq, trackFast,
            trackSlow, whirSound

        repeat
            task.wait(0.2)

            bo = Players.LocalPlayer.PlayerScripts:FindFirstChild("bo")

            if not bo or not bo:FindFirstChild("bo") or bo.bo.Enabled == false then
                ReplicatorChassis:FireServer(true, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil)
            end

            PlaybackSpeed = a1.engineSound.PlaybackSpeed
            PlaybackSpeed_2 = a1.whirSound and a1.whirSound.PlaybackSpeed or 0
            engineSound = a1.engineSound
            whirSound = a1.whirSound or a1.engineSound
            eq = a1.eq
            LowGain = a1.eq and a1.eq.LowGain or 0
            MidGain = a1.eq and a1.eq.MidGain or 0
            HighGain = a1.eq and a1.eq.HighGain or 0
            PlaybackSpeed_3 = a1.trackSlow and a1.trackSlow.PlaybackSpeed or 0
            PlaybackSpeed_4 = a1.trackFast and a1.trackFast.PlaybackSpeed or 0
            trackSlow = a1.trackSlow or a1.engineSound
            trackFast = a1.trackFast or a1.engineSound
            Gravity = workspace.Gravity
            RollOffMinDistance = a1.engineSound.RollOffMinDistance
            Attribute = a2:GetAttribute("HullAim")
            Attribute_2 = a2:GetAttribute("NeutralSteer")
            Attribute_4 = u16 and u16:GetAttribute("RangefinderType")

            ReplicatorChassis:FireServer(PlaybackSpeed, PlaybackSpeed_2, engineSound, whirSound, eq, LowGain, MidGain, HighGain, PlaybackSpeed_3, PlaybackSpeed_4, trackSlow, trackFast, Gravity, RollOffMinDistance, Attribute, Attribute_2, u16 and u16:GetAttribute("ReloadMultiplier"), Attribute_4)
        until not u21:FindFirstChild("HullNode") and not u21:IsDescendantOf(workspace)
    end)
end

local function startTrackDamage(a1) -- Line: 159
    local Hull = a1:FindFirstChild("Hull")

    if not Hull then
        return
    end

    local v1 = Hull:FindFirstChild("Left Track")
    local v2 = Hull:FindFirstChild("Right Track")

    if not v1 and not v2 then
        return
    end

    shared.counterL = 0
    shared.counterR = 0
    local v3 = require(game.ReplicatedStorage.VehicleModuleScripts.ModuleHandlerMS)
    local Config = a1:FindFirstChild("Config")
    local Value = Config and Config:FindFirstChild("TrackWidth") and Config.TrackWidth.Value
        or 1
    local Value_2 = Config
        and Config:FindFirstChild("TrackThickness") and Config.TrackThickness.Value
        or 1

    if v1 then
        v3.LeftTrackAction(a1, Value, Value_2)
    end

    if v2 then
        v3.RightTrackAction(a1, Value, Value_2)
    end
end

local GuiCreator = require(game.ReplicatedStorage.VehicleModuleScripts.GuiCreator)

GuiCreator.createBottomBar(u21)

local v2 = u21.Hull[u21.HullStr.Value]
local v3 = workspace:GetAttribute("UseQhassisV5") == true

local function applyLocalHullCollisionGroup(a1) -- Line: 185; upvalues: u21 (val); types: a1: boolean
    local v1 = if not a1 then "9MYBODY" else "9MYBODY2"

    for i, j in u21.Hull:GetDescendants() do
        if j:IsA("BasePart") and j.CollisionGroup == "4BODY" then
            j.CollisionGroup = v1
        end
    end
end

local SuspensionTuning = game.ReplicatedStorage:FindFirstChild("SuspensionTuning")
local u243 = SuspensionTuning and require(SuspensionTuning)
local SuspensionTunerGui = script.Parent:FindFirstChild("SuspensionTunerGui")
local u255 = SuspensionTunerGui and require(SuspensionTunerGui)
local SuspensionTune = game.ReplicatedStorage:FindFirstChild("SuspensionTune")

if u243 and u255 and SuspensionTune then
    table.insert(
        shared.chassisConns,
        (SuspensionTune.OnClientEvent:Connect(function(a1, a2, a3, a4, a5) -- Line: 202; upvalues: u255 (ref)
            u255.setStatus(string.format("Saved to %s (slot %s)", tostring(a4), (tostring(a5))))
        end))
    )
end

local function startSuspensionTuner(a1)
    -- Line: 207
    -- upvalues: u243 (ref), u21 (val), u255 (ref), SuspensionTune (val)
    if not u243 then
        return
    end

    u243.applyChassisAttributes(a1, u21)

    if not u255 then
        return
    end

    u255.show({
        hullName = u21.HullStr.Value,
        stiffness = u243.clampMul(u21:GetAttribute(u243.ATTR_STIFFNESS)),
        damping = u243.clampMul(u21:GetAttribute(u243.ATTR_DAMPING)),
        rideheight = u243.clampRideHeight(u21:GetAttribute(u243.ATTR_RIDEHEIGHT)),
        onChanged = function(a1_2, a2, a3, a4) -- Line: 216; upvalues: u243 (upval), a1 (val), SuspensionTune (upval)
            u243.applyToPhysicsLive(a1, a1_2, a2, a3)

            if a4 and SuspensionTune then
                SuspensionTune:FireServer(a1_2, a2, a3)
            end
        end,
    })
end

if v2:GetAttribute("Hover") == true then
    local v4
    GuiCreator.createRepairSG()

    v4, v1 = GuiCreator.createDriveGui()
    local Inputs = require(game.ReplicatedStorage.VehicleModuleScripts.Inputs)

    task.delay(
        0,
        function() -- Line: 231; upvalues: Inputs (val)
            Inputs.chassisInput()
        end
    )

    local v5 = require(game.ReplicatedStorage.VehicleModuleScripts.HoverControls).new()
    v5:init(u21, v4, v1)
    applyLocalHullCollisionGroup(false)

    if v5.engineSound then
        startSoundReplication(v5.engineSound, v2)
    end
else
    local v6, v7

    if v2:GetAttribute("Wheeled") ~= true then
        if v2:GetAttribute("Plane") == true then
            require((v2:WaitForChild("Config")):WaitForChild("PlaneControls"))
        elseif not v3 then
            local Config_3 = (u21.Hull:WaitForChild(u21.HullStr.Value)):WaitForChild("Config")
            v1 = require(game.ReplicatedStorage.VehicleModuleScripts:WaitForChild("ChassisSetupLOCAL"))

            v1.InitValues(u21, Config_3.SpringDamping.Value, Config_3.SpringLength.Value, Config_3.SpringLengthOffset.Value, Config_3.SpringStiffness.Value, Config_3.TrackThickness.Value, Config_3.TrackWidth.Value, Config_3.WheelFriction.Value, Config_3.HullWeight.Value, Config_3.Torque.Value, Config_3.SpringBias.Value)
            v1.Folders()
            v1.Mounts()
            require((v2:WaitForChild("Config")):WaitForChild("ChassisControls"))
        else
            GuiCreator.createRepairSG()

            local u503, u504 = GuiCreator.createDriveGui()
            local Physics_2 = require(game.ReplicatedStorage.VehicleModuleScripts.QhassisV5.Physics)
            local Controls_2 = require(game.ReplicatedStorage.VehicleModuleScripts.QhassisV5.Controls)
            local Debug_2 = require(game.ReplicatedStorage.VehicleModuleScripts.QhassisV5.Debug)
            local EngineSound_2 = require(game.ReplicatedStorage.VehicleModuleScripts.QhassisV5.EngineSound)
            local Inputs_3 = require(game.ReplicatedStorage.VehicleModuleScripts.Inputs)

            task.delay(
                0,
                function() -- Line: 346; upvalues: Inputs_3 (val)
                    Inputs_3.chassisInput()
                end
            )

            local u544 = Physics_2.new()
            local u547 = Controls_2.new()
            local u550 = Debug_2.new()
            local u553 = EngineSound_2.new()

            u547:setup(u21, (u544:init(u21)))
            u547:initCruise(u544)
            u547:initHullAim()
            applyLocalHullCollisionGroup(u547.trueHullAim)
            u550:setPhysics(u544)
            u553:init(u21)
            startSoundReplication(u553, v2)
            startTrackDamage(v2)

            v6 = game:GetService("RunService")
            v7 = v6.Stepped:Connect(function(a1, a2)
                -- Line: 366
                -- upvalues: u547 (val), u544 (val), u550 (val), u553 (val), u503 (val), u504 (val)
                if a2 == 0 then
                    return
                end

                u547:stepHullAim(a2)

                local v1, v2 = u547:getInput()
                u544:step(a2, v1, v2)

                shared.GroundedRatio = u544.groundedRatio
                u547:stepSpeedControlled()
                u550:step()
                u553:step(u544.engineRPM, u544.currentGear, u544.body and u544.body.AssemblyLinearVelocity.Magnitude or 0, v1, v2, u544.IDLE_RPM, u544.REDLINE_RPM, u544.maxCombinedSlip, u544.groundedRatio)

                v2 = u544.body
                    and u544.body.AssemblyLinearVelocity:Dot(u544.body.CFrame.LookVector)
                    or 0
                v1 = u544.currentGear or 0
                v2 = (if not shared.metric then "MPH: " else "KPH: ")
                    .. tostring((math.floor(v2 / (if not shared.metric then 1.61 else 1) + 0.5)))

                if u547.targetSpd ~= 0 then
                    local v3
                    local v4 = math.floor((math.abs(u547.targetSpd)) / v3 + 0.5)
                    v2 = v2 .. " / " .. tostring(if not (0 < u547.targetSpd) then v4 else -v4)
                end

                if u547.inWater then
                    v2 = v2 .. " 💧"
                end

                u503.Text = v2

                if v1 == 0 then
                    u504.Text = "Gear: N"
                    return
                end

                if v1 < 0 then
                    u504.Text = "Gear: R" .. tostring((math.abs(v1)))
                    return
                end

                u504.Text = "Gear: " .. tostring(v1)
            end)

            table.insert(shared.chassisConns, v7)

            v7 = v6.Heartbeat:Connect(function() -- Line: 405; upvalues: u544 (val), u550 (val)
                u544.suspension:poseAnchoredWheels()
                u550:refreshArrows()
            end)
            table.insert(shared.chassisConns, v7)

            shared._qhassisV5Physics = u544
            shared._qhassisV5Debug = u550

            table.insert(
                shared.chassisConns,
                (u21.Destroying:Connect(function() -- Line: 415; upvalues: u544 (val), u550 (val)
                    if shared._qhassisV5Physics == u544 then
                        shared._qhassisV5Physics = nil
                    end

                    if shared._qhassisV5Debug == u550 then
                        shared._qhassisV5Debug = nil
                    end
                end))
            )

            startSuspensionTuner(u544)
        end
    elseif not v3 then
        require((v2:WaitForChild("Config")):WaitForChild("WheeledControls"))
    else
        GuiCreator.createRepairSG()

        local u346, u347 = GuiCreator.createDriveGui()
        local Physics = require(game.ReplicatedStorage.VehicleModuleScripts.QhassisV5.Physics)
        local Controls = require(game.ReplicatedStorage.VehicleModuleScripts.QhassisV5.Controls)
        local Debug = require(game.ReplicatedStorage.VehicleModuleScripts.QhassisV5.Debug)
        local EngineSound = require(game.ReplicatedStorage.VehicleModuleScripts.QhassisV5.EngineSound)
        local Inputs_2 = require(game.ReplicatedStorage.VehicleModuleScripts.Inputs)

        task.delay(
            0,
            function() -- Line: 254; upvalues: Inputs_2 (val)
                Inputs_2.chassisInput()
            end
        )

        local u387 = Physics.new()
        local u390 = Controls.new()
        local u393 = Debug.new()
        local u396 = EngineSound.new()

        u390:setup(u21, (u387:init(u21)))
        u390:initCruise(u387)
        u390:initHullAim()
        applyLocalHullCollisionGroup(false)
        u393:setPhysics(u387)
        u396:init(u21)
        startSoundReplication(u396, v2)
        startTrackDamage(v2)

        v6 = game:GetService("RunService")
        v7 = v6.Stepped:Connect(function(a1, a2)
            -- Line: 274
            -- upvalues: u390 (val), u387 (val), u393 (val), u396 (val), u346 (val), u347 (val)
            if a2 == 0 then
                return
            end

            u390:stepHullAim(a2)

            local v1, v2 = u390:getInput()
            u387:step(a2, v1, v2)

            shared.GroundedRatio = u387.groundedRatio
            u390:stepSpeedControlled()
            u393:step()
            u396:step(u387.engineRPM, u387.currentGear, u387.body and u387.body.AssemblyLinearVelocity.Magnitude or 0, v1, v2, u387.IDLE_RPM, u387.REDLINE_RPM, u387.maxCombinedSlip, u387.groundedRatio)

            v2 = u387.body
                and u387.body.AssemblyLinearVelocity:Dot(u387.body.CFrame.LookVector)
                or 0
            v1 = u387.currentGear or 0
            v2 = (if not shared.metric then "MPH: " else "KPH: ")
                .. tostring((math.floor(v2 / (if not shared.metric then 1.61 else 1) + 0.5)))

            if u390.targetSpd ~= 0 then
                local v3
                local v4 = math.floor((math.abs(u390.targetSpd)) / v3 + 0.5)
                v2 = v2 .. " / " .. tostring(if not (0 < u390.targetSpd) then v4 else -v4)
            end

            if u390.inWater then
                v2 = v2 .. " 💧"
            end

            u346.Text = v2

            if v1 == 0 then
                u347.Text = "Gear: N"
                return
            end

            if v1 < 0 then
                u347.Text = "Gear: R" .. tostring((math.abs(v1)))
                return
            end

            u347.Text = "Gear: " .. tostring(v1)
        end)

        table.insert(shared.chassisConns, v7)

        v7 = v6.Heartbeat:Connect(function() -- Line: 313; upvalues: u387 (val), u393 (val)
            u387.suspension:poseAnchoredWheels()
            u393:refreshArrows()
        end)
        table.insert(shared.chassisConns, v7)

        shared._qhassisV5Physics = u387
        shared._qhassisV5Debug = u393

        table.insert(
            shared.chassisConns,
            (u21.Destroying:Connect(function() -- Line: 323; upvalues: u387 (val), u393 (val)
                if shared._qhassisV5Physics == u387 then
                    shared._qhassisV5Physics = nil
                end

                if shared._qhassisV5Debug == u393 then
                    shared._qhassisV5Debug = nil
                end
            end))
        )

        startSuspensionTuner(u387)
    end
end

if v3 then
    table.insert(
        shared.chassisConns,
        (UserInputService.InputBegan:Connect(function(a1, a2) -- Line: 435
            if a2 then
                return
            end

            if a1.KeyCode == Enum.KeyCode.F3 then
                if not game.Players.LocalPlayer:GetAttribute("zonky") then
                    return
                end

                local _qhassisV5Debug = shared._qhassisV5Debug

                if _qhassisV5Debug then
                    _qhassisV5Debug:setEnabled(not (_qhassisV5Debug:isEnabled()))
                end
            end
        end))
    )
end

if v3 then
    shared.DestroTorque = 1
    shared.transMult = 1
    shared.engineMult = 1
    shared.driverMult = 1
    shared.radioMult = 1
    shared.hzMult = 1
    shared.vtMult = 1
    shared.breechMult = 1
    shared.multCannon = 1
    shared.canCannonFire = true
    shared.leftTrackDestroyedMult = 1
    shared.rightTrackDestroyedMult = 1
    shared.isHullAim = v2:GetAttribute("HullAim")
end

require(((u21.Turret:WaitForChild(u21.TurretStr.Value)):WaitForChild("Config")):WaitForChild("TurretControls"))
require(((u21.Gun:WaitForChild(u21.GunStr.Value)):WaitForChild("Config")):WaitForChild("GunControls"))