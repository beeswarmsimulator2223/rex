-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.VehicleController
-- Decompile time: 53.98 ms

local Lighting, err, success, thermalsenabled, v1, v2, v3, v4, v5
local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")
local CrewRole = require((game.ReplicatedStorage:WaitForChild("VehicleModuleScripts")):WaitForChild("CrewRole"))
shared.crewRole = CrewRole.role()
local u998 = workspace.Vehicles:WaitForChild((CrewRole.chassisName()))
UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter

;(function(a1) -- Line: 9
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
end)(u998)

if shared.crewRole then
    local v6 = os.clock() + 10

    while not u998:GetAttribute("CrewRig") do
        if not (os.clock() < v6) then
            break
        end

        task.wait()
    end

    v6 = u998:FindFirstChild("HullNode")

    for i, v in ipairs({"SteerAO", "ParkLV"}) do
        v5 = v6 and v6:FindFirstChild(v)

        if v5 then
            v5:Destroy()
        end
    end
end

local function thermal_func(a1) -- Line: 46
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
shared.sightReady = false
shared.lAltPressed = false
shared.cPressed = false
shared.cLatch = false
shared.xRayEnabled = false

local function dcConns(a1) -- Line: 82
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

local function thermalsActive() -- Line: 99
    return shared.Thermals and shared.zoomed.Value and not shared.BToggle
end

dcConns(shared.thermalConns)

shared.thermalConns = {}
table.insert(
    shared.thermalConns,
    (workspace.Vehicles.DescendantAdded:Connect(function(a1) -- Line: 104; upvalues: thermal_func (val)
        local Thermals = shared.Thermals and shared.zoomed.Value and not shared.BToggle

        if not Thermals then
            return
        end

        thermal_func(a1)
    end))
)

table.insert(
    shared.thermalConns,
    (workspace.Terrain.DescendantAdded:Connect(function(a1) -- Line: 108; upvalues: thermal_func (val)
        local Thermals = shared.Thermals and shared.zoomed.Value and not shared.BToggle

        if not Thermals then
            return
        end

        thermal_func(a1)
    end))
)

table.insert(
    shared.thermalConns,
    (workspace.Projectiles.DescendantAdded:Connect(function(a1) -- Line: 112; upvalues: thermal_func (val)
        local Thermals = shared.Thermals and shared.zoomed.Value and not shared.BToggle

        if not Thermals then
            return
        end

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
local _next = next
local v7 = {"TurretControls", "HeliControls"}
v5 = nil

for k, i2 in _next, v7, v5 do
    v4 = game.ReplicatedStorage:FindFirstChild("VehicleModuleScripts")
    v4 = v4 and v4:FindFirstChild(i2)
    Lighting = v4 and v4:FindFirstChild("Lighting")
    v1 = false
    v2 = nil

    if Lighting then
        success, err = pcall(require, Lighting)
        v1 = success
        v2 = err
    end

    if v1 and type(v2) == "table" then
        thermalsenabled = v2.thermalsenabled or v2.nvdenabled or v2.nvdApplied

        if type(v2.disarmSpawnWatch) == "function" then
            pcall(v2.disarmSpawnWatch)
        end

        v2.thermalsenabled = false
        v2.nvdenabled = false
        v2.nvdApplied = false

        if thermalsenabled then
            if type(v2.restoreWorld) == "function" then
                pcall(v2.restoreWorld)
            end

            v4 = game.Lighting:FindFirstChild("ThermalBlur")

            if v4 then
                v4:Destroy()
            end

            v4 = game.Lighting:FindFirstChildWhichIsA("SunRaysEffect")

            if v4 then
                v4.Enabled = true
            end

            local atmosphere = v2.atmosphere

            if atmosphere and atmosphere.Parent then
                pcall(function() -- Line: 148; upvalues: atmosphere (val)
                    if atmosphere:GetAttribute("Density") then
                        atmosphere.Density = atmosphere:GetAttribute("Density")
                    end

                    if atmosphere:GetAttribute("Color") then
                        atmosphere.Color = atmosphere:GetAttribute("Color")
                    end

                    if atmosphere:GetAttribute("Decay") then
                        atmosphere.Decay = atmosphere:GetAttribute("Decay")
                    end

                    if atmosphere:GetAttribute("Offset") ~= nil then
                        atmosphere.Offset = atmosphere:GetAttribute("Offset")
                    end
                end)
            end
        end
    end
end

task.defer(function() -- Line: 158; upvalues: thermal_func (val)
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

local function startSoundReplication(a1, a2) -- Line: 184; upvalues: u998 (val), Players (val)
    local ReplicatorChassis = game.ReplicatedStorage:WaitForChild("ReplicatorChassis", 5)

    if not ReplicatorChassis then
        return
    end

    local u16 = u998.Turret:FindFirstChild(u998.TurretStr.Value)
    local u17 = nil
    local u18 = 0

    local function same(a1, a2) -- Line: 195
        if a1 == a2 then
            return true
        end

        if type(a1) == "number" and type(a2) == "number" then
            return (math.abs(a1 - a2)) <= math.max(math.abs(a2) * 0.02, 0.005)
        end

        return false
    end

    task.defer(function()
        -- Line: 202
        -- upvalues: Players (upval), ReplicatorChassis (val), a1 (val), a2 (val), u16 (val), u17 (ref), u18 (ref)
        -- upvalues: u998 (upval)
        local bo, v1, v2, v3, v4, v5

        repeat
            task.wait(0.2)

            bo = Players.LocalPlayer.PlayerScripts:FindFirstChild("bo")

            if not bo or not bo:FindFirstChild("bo") or bo.bo.Enabled == false then
                ReplicatorChassis:FireServer(true, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil)
            end

            v1 = {
                a1.engineSound.PlaybackSpeed,
                a1.whirSound and a1.whirSound.PlaybackSpeed or 0,
                a1.engineSound,
                a1.whirSound or a1.engineSound,
                a1.eq,
                a1.eq and a1.eq.LowGain or 0,
                a1.eq and a1.eq.MidGain or 0,
                a1.eq and a1.eq.HighGain or 0,
                a1.trackSlow and a1.trackSlow.PlaybackSpeed or 0,
                a1.trackFast and a1.trackFast.PlaybackSpeed or 0,
                a1.trackSlow or a1.engineSound,
                a1.trackFast or a1.engineSound,
                workspace.Gravity,
                a1.engineSound.RollOffMinDistance,
                a2:GetAttribute("HullAim"),
                a2:GetAttribute("NeutralSteer"),
                u16 and u16:GetAttribute("ReloadMultiplier"),
                u16 and u16:GetAttribute("RangefinderType"),
            }
            v2 = os.clock()
            v3 = not u17 or 0.6 <= v2 - u18

            if not v3 then
                for i = 1, 18 do
                    v4 = v1[i]
                    v5 = u17[i]

                    if not (if v4 == v5 then
                        true
                    else
                        if type(v4) ~= "number" or type(v5) ~= "number" then
                            false
                        else
                            (math.abs(v4 - v5))
                                <= math.max(math.abs(v5) * 0.02, 0.005)) then
                        v3 = true
                        break
                    end
                end
            end

            if v3 then
                u17 = v1
                u18 = v2

                ReplicatorChassis:FireServer((table.unpack(v1, 1, 18)))
            end
        until not u998:FindFirstChild("HullNode") and not u998:IsDescendantOf(workspace)
    end)
end

local function startTrackDamage(a1) -- Line: 243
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

GuiCreator.createBottomBar(u998)

local v8 = u998.Hull[u998.HullStr.Value]
local v9 = workspace:GetAttribute("UseQhassisV5") == true

local function applyLocalHullCollisionGroup(a1) -- Line: 269; upvalues: u998 (val); types: a1: boolean
    local v1 = if not a1 then "9MYBODY" else "9MYBODY2"

    for i, j in u998.Hull:GetDescendants() do
        if j:IsA("BasePart") and j.CollisionGroup == "4BODY" then
            j.CollisionGroup = v1
        end
    end
end

local SuspensionTuning = game.ReplicatedStorage:FindFirstChild("SuspensionTuning")
local u320 = SuspensionTuning and require(SuspensionTuning)
local SuspensionTunerGui = script.Parent:FindFirstChild("SuspensionTunerGui")
local u332 = SuspensionTunerGui and require(SuspensionTunerGui)
local SuspensionTune = game.ReplicatedStorage:FindFirstChild("SuspensionTune")

if u320 and u332 and SuspensionTune then
    table.insert(
        shared.chassisConns,
        (SuspensionTune.OnClientEvent:Connect(function(a1, a2, a3, a4, a5) -- Line: 286; upvalues: u332 (ref)
            u332.setStatus(string.format("Saved to %s (slot %s)", tostring(a4), (tostring(a5))))
        end))
    )
end

local function startSuspensionTuner(a1)
    -- Line: 291
    -- upvalues: u320 (ref), u998 (val), u332 (ref), SuspensionTune (val)
    if not u320 then
        return
    end

    u320.applyChassisAttributes(a1, u998)

    if not u332 then
        return
    end

    u332.show({
        hullName = u998.HullStr.Value,
        stiffness = u320.clampMul(u998:GetAttribute(u320.ATTR_STIFFNESS)),
        damping = u320.clampMul(u998:GetAttribute(u320.ATTR_DAMPING)),
        rideheight = u320.clampRideHeight(u998:GetAttribute(u320.ATTR_RIDEHEIGHT)),
        onChanged = function(a1_2, a2, a3, a4) -- Line: 300; upvalues: u320 (upval), a1 (val), SuspensionTune (upval)
            u320.applyToPhysics(a1, a1_2, a2, a3)

            if a4 and SuspensionTune then
                SuspensionTune:FireServer(a1_2, a2, a3)
            end
        end,
    })
end

if shared.crewRole == "gunner" then
    local v10
    shared._qhassisV5Physics = nil
    shared._qhassisV5Debug = nil

    local function trackAlt(a1) -- Line: 312; upvalues: UserInputService (val)
        if a1.UserInputType == Enum.UserInputType.Keyboard then
            local _shared = shared
            _shared.lAltPressed = UserInputService:IsKeyDown(Enum.KeyCode.LeftAlt)
        end
    end

    table.insert(shared.chassisConns, (UserInputService.InputBegan:Connect(trackAlt)))
    table.insert(shared.chassisConns, (UserInputService.InputEnded:Connect(trackAlt)))
    GuiCreator.createRepairSG()

    v3, v10 = GuiCreator.createDriveGui()
    v3.Visible = false
    v10.Visible = false
elseif v8:GetAttribute("Hover") == true then
    local v11
    GuiCreator.createRepairSG()

    v11, v3 = GuiCreator.createDriveGui()
    local Inputs = require(game.ReplicatedStorage.VehicleModuleScripts.Inputs)

    task.delay(
        0,
        function() -- Line: 329; upvalues: Inputs (val)
            Inputs.chassisInput()
        end
    )

    local v12 = require(game.ReplicatedStorage.VehicleModuleScripts.HoverControls).new()
    v12:init(u998, v11, v3)
    applyLocalHullCollisionGroup(false)

    if v12.engineSound then
        startSoundReplication(v12.engineSound, v8)
    end
else
    local v13, v14

    if v8:GetAttribute("Wheeled") ~= true then
        if v8:GetAttribute("Plane") == true then
            require((v8:WaitForChild("Config")):WaitForChild("PlaneControls"))
        elseif not v9 then
            local Config_3 = (u998.Hull:WaitForChild(u998.HullStr.Value)):WaitForChild("Config")
            v3 = require(game.ReplicatedStorage.VehicleModuleScripts:WaitForChild("ChassisSetupLOCAL"))

            v3.InitValues(u998, Config_3.SpringDamping.Value, Config_3.SpringLength.Value, Config_3.SpringLengthOffset.Value, Config_3.SpringStiffness.Value, Config_3.TrackThickness.Value, Config_3.TrackWidth.Value, Config_3.WheelFriction.Value, Config_3.HullWeight.Value, Config_3.Torque.Value, Config_3.SpringBias.Value)
            v3.Folders()
            v3.Mounts()
            require((v8:WaitForChild("Config")):WaitForChild("ChassisControls"))
        else
            GuiCreator.createRepairSG()

            local u618, u619 = GuiCreator.createDriveGui()
            local Physics_2 = require(game.ReplicatedStorage.VehicleModuleScripts.QhassisV5.Physics)
            local Controls_2 = require(game.ReplicatedStorage.VehicleModuleScripts.QhassisV5.Controls)
            local Debug_2 = require(game.ReplicatedStorage.VehicleModuleScripts.QhassisV5.Debug)
            local EngineSound_2 = require(game.ReplicatedStorage.VehicleModuleScripts.QhassisV5.EngineSound)
            local Inputs_3 = require(game.ReplicatedStorage.VehicleModuleScripts.Inputs)

            task.delay(
                0,
                function() -- Line: 444; upvalues: Inputs_3 (val)
                    Inputs_3.chassisInput()
                end
            )

            local u659 = Physics_2.new()
            local u662 = Controls_2.new()
            local u665 = Debug_2.new()
            local u668 = EngineSound_2.new()

            u662:setup(u998, (u659:init(u998)))
            u662:initCruise(u659)
            u662:initHullAim()
            applyLocalHullCollisionGroup(u662.trueHullAim)
            u665:setPhysics(u659)
            u668:init(u998)
            startSoundReplication(u668, v8)
            startTrackDamage(v8)

            v13 = game:GetService("RunService")
            v14 = v13.Stepped:Connect(function(a1, a2)
                -- Line: 464
                -- upvalues: u662 (val), u659 (val), u665 (val), u668 (val), u618 (val), u619 (val)
                if a2 == 0 then
                    return
                end

                u662:stepHullAim(a2)

                local v1, v2 = u662:getInput()
                u659:step(a2, v1, v2)

                shared.GroundedRatio = u659.groundedRatio
                u662:stepSpeedControlled()
                u665:step()
                u668:step(u659.engineRPM, u659.currentGear, u659.body and u659.body.AssemblyLinearVelocity.Magnitude or 0, v1, v2, u659.IDLE_RPM, u659.REDLINE_RPM, u659.maxCombinedSlip, u659.groundedRatio)

                v2 = u659.body
                    and u659.body.AssemblyLinearVelocity:Dot(u659.body.CFrame.LookVector)
                    or 0
                v1 = u659.currentGear or 0
                v2 = (if not shared.metric then "MPH: " else "KPH: ")
                    .. tostring((math.floor(v2 / (if not shared.metric then 1.61 else 1) + 0.5)))

                if u662.targetSpd ~= 0 then
                    local v3
                    local v4 = math.floor((math.abs(u662.targetSpd)) / v3 + 0.5)
                    v2 = v2 .. " / " .. tostring(if not (0 < u662.targetSpd) then v4 else -v4)
                end

                if u662.inWater then
                    v2 = v2 .. " 💧"
                end

                u618.Text = v2

                if v1 == 0 then
                    u619.Text = "Gear: N"
                    return
                end

                if v1 < 0 then
                    u619.Text = "Gear: R" .. tostring((math.abs(v1)))
                    return
                end

                u619.Text = "Gear: " .. tostring(v1)
            end)

            table.insert(shared.chassisConns, v14)

            v14 = v13.Heartbeat:Connect(function() -- Line: 503; upvalues: u659 (val), u665 (val)
                u659.suspension:poseAnchoredWheels()
                u665:refreshArrows()
            end)
            table.insert(shared.chassisConns, v14)

            shared._qhassisV5Physics = u659
            shared._qhassisV5Debug = u665

            table.insert(
                shared.chassisConns,
                (u998.Destroying:Connect(function() -- Line: 513; upvalues: u659 (val), u665 (val)
                    if shared._qhassisV5Physics == u659 then
                        shared._qhassisV5Physics = nil
                    end

                    if shared._qhassisV5Debug == u665 then
                        shared._qhassisV5Debug = nil
                    end
                end))
            )

            startSuspensionTuner(u659)
        end
    elseif not v9 then
        require((v8:WaitForChild("Config")):WaitForChild("WheeledControls"))
    else
        GuiCreator.createRepairSG()

        local u461, u462 = GuiCreator.createDriveGui()
        local Physics = require(game.ReplicatedStorage.VehicleModuleScripts.QhassisV5.Physics)
        local Controls = require(game.ReplicatedStorage.VehicleModuleScripts.QhassisV5.Controls)
        local Debug = require(game.ReplicatedStorage.VehicleModuleScripts.QhassisV5.Debug)
        local EngineSound = require(game.ReplicatedStorage.VehicleModuleScripts.QhassisV5.EngineSound)
        local Inputs_2 = require(game.ReplicatedStorage.VehicleModuleScripts.Inputs)

        task.delay(
            0,
            function() -- Line: 352; upvalues: Inputs_2 (val)
                Inputs_2.chassisInput()
            end
        )

        local u502 = Physics.new()
        local u505 = Controls.new()
        local u508 = Debug.new()
        local u511 = EngineSound.new()

        u505:setup(u998, (u502:init(u998)))
        u505:initCruise(u502)
        u505:initHullAim()
        applyLocalHullCollisionGroup(false)
        u508:setPhysics(u502)
        u511:init(u998)
        startSoundReplication(u511, v8)
        startTrackDamage(v8)

        v13 = game:GetService("RunService")
        v14 = v13.Stepped:Connect(function(a1, a2)
            -- Line: 372
            -- upvalues: u505 (val), u502 (val), u508 (val), u511 (val), u461 (val), u462 (val)
            if a2 == 0 then
                return
            end

            u505:stepHullAim(a2)

            local v1, v2 = u505:getInput()
            u502:step(a2, v1, v2)

            shared.GroundedRatio = u502.groundedRatio
            u505:stepSpeedControlled()
            u508:step()
            u511:step(u502.engineRPM, u502.currentGear, u502.body and u502.body.AssemblyLinearVelocity.Magnitude or 0, v1, v2, u502.IDLE_RPM, u502.REDLINE_RPM, u502.maxCombinedSlip, u502.groundedRatio)

            v2 = u502.body
                and u502.body.AssemblyLinearVelocity:Dot(u502.body.CFrame.LookVector)
                or 0
            v1 = u502.currentGear or 0
            v2 = (if not shared.metric then "MPH: " else "KPH: ")
                .. tostring((math.floor(v2 / (if not shared.metric then 1.61 else 1) + 0.5)))

            if u505.targetSpd ~= 0 then
                local v3
                local v4 = math.floor((math.abs(u505.targetSpd)) / v3 + 0.5)
                v2 = v2 .. " / " .. tostring(if not (0 < u505.targetSpd) then v4 else -v4)
            end

            if u505.inWater then
                v2 = v2 .. " 💧"
            end

            u461.Text = v2

            if v1 == 0 then
                u462.Text = "Gear: N"
                return
            end

            if v1 < 0 then
                u462.Text = "Gear: R" .. tostring((math.abs(v1)))
                return
            end

            u462.Text = "Gear: " .. tostring(v1)
        end)

        table.insert(shared.chassisConns, v14)

        v14 = v13.Heartbeat:Connect(function() -- Line: 411; upvalues: u502 (val), u508 (val)
            u502.suspension:poseAnchoredWheels()
            u508:refreshArrows()
        end)
        table.insert(shared.chassisConns, v14)

        shared._qhassisV5Physics = u502
        shared._qhassisV5Debug = u508

        table.insert(
            shared.chassisConns,
            (u998.Destroying:Connect(function() -- Line: 421; upvalues: u502 (val), u508 (val)
                if shared._qhassisV5Physics == u502 then
                    shared._qhassisV5Physics = nil
                end

                if shared._qhassisV5Debug == u508 then
                    shared._qhassisV5Debug = nil
                end
            end))
        )

        startSuspensionTuner(u502)
    end
end

if v9 then
    table.insert(
        shared.chassisConns,
        (UserInputService.InputBegan:Connect(function(a1, a2) -- Line: 533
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

if v9 then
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
    shared.isHullAim = v8:GetAttribute("HullAim")
end

require(((u998.Turret:WaitForChild(u998.TurretStr.Value)):WaitForChild("Config")):WaitForChild("TurretControls"))
require(((u998.Gun:WaitForChild(u998.GunStr.Value)):WaitForChild("Config")):WaitForChild("GunControls"))