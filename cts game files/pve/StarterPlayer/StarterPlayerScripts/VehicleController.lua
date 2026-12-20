-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.VehicleController
-- Decompile time: 66.35 ms

local Lighting, err, success, thermalsenabled, v1, v2, v3, v4
local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")
local u894 = workspace.Vehicles:WaitForChild("Chassis" .. (tostring(game.Players.LocalPlayer)))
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
end)(u894)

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
shared.sightReady = false
shared.lAltPressed = false
shared.cPressed = false
shared.cLatch = false
shared.xRayEnabled = false

local function dcConns(a1) -- Line: 67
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

local function thermalsActive() -- Line: 84
    return shared.Thermals and shared.zoomed.Value and not shared.BToggle
end

dcConns(shared.thermalConns)

shared.thermalConns = {}
table.insert(
    shared.thermalConns,
    (workspace.Vehicles.DescendantAdded:Connect(function(a1) -- Line: 89; upvalues: thermal_func (val)
        local Thermals = shared.Thermals and shared.zoomed.Value and not shared.BToggle

        if not Thermals then
            return
        end

        thermal_func(a1)
    end))
)

table.insert(
    shared.thermalConns,
    (workspace.Terrain.DescendantAdded:Connect(function(a1) -- Line: 93; upvalues: thermal_func (val)
        local Thermals = shared.Thermals and shared.zoomed.Value and not shared.BToggle

        if not Thermals then
            return
        end

        thermal_func(a1)
    end))
)

table.insert(
    shared.thermalConns,
    (workspace.Projectiles.DescendantAdded:Connect(function(a1) -- Line: 97; upvalues: thermal_func (val)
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
local v5 = {"TurretControls", "HeliControls"}
local v6 = nil

for k, v in _next, v5, v6 do
    v4 = game.ReplicatedStorage:FindFirstChild("VehicleModuleScripts")
    v4 = v4 and v4:FindFirstChild(v)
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
                pcall(function() -- Line: 133; upvalues: atmosphere (val)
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

task.defer(function() -- Line: 143; upvalues: thermal_func (val)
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

local function startSoundReplication(a1, a2) -- Line: 169; upvalues: u894 (val), Players (val)
    local ReplicatorChassis = game.ReplicatedStorage:WaitForChild("ReplicatorChassis", 5)

    if not ReplicatorChassis then
        return
    end

    local u16 = u894.Turret:FindFirstChild(u894.TurretStr.Value)
    local u17 = nil
    local u18 = 0

    local function same(a1, a2) -- Line: 180
        if a1 == a2 then
            return true
        end

        if type(a1) == "number" and type(a2) == "number" then
            return (math.abs(a1 - a2)) <= math.max(math.abs(a2) * 0.02, 0.005)
        end

        return false
    end

    task.defer(function()
        -- Line: 187
        -- upvalues: Players (upval), ReplicatorChassis (val), a1 (val), a2 (val), u16 (val), u17 (ref), u18 (ref)
        -- upvalues: u894 (upval)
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
        until not u894:FindFirstChild("HullNode") and not u894:IsDescendantOf(workspace)
    end)
end

local function startTrackDamage(a1) -- Line: 228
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

GuiCreator.createBottomBar(u894)

local v7 = u894.Hull[u894.HullStr.Value]
local v8 = workspace:GetAttribute("UseQhassisV5") == true

local function applyLocalHullCollisionGroup(a1) -- Line: 254; upvalues: u894 (val); types: a1: boolean
    local v1 = if not a1 then "9MYBODY" else "9MYBODY2"

    for i, j in u894.Hull:GetDescendants() do
        if j:IsA("BasePart") and j.CollisionGroup == "4BODY" then
            j.CollisionGroup = v1
        end
    end
end

local SuspensionTuning = game.ReplicatedStorage:FindFirstChild("SuspensionTuning")
local u261 = SuspensionTuning and require(SuspensionTuning)
local SuspensionTunerGui = script.Parent:FindFirstChild("SuspensionTunerGui")
local u273 = SuspensionTunerGui and require(SuspensionTunerGui)
local SuspensionTune = game.ReplicatedStorage:FindFirstChild("SuspensionTune")

if u261 and u273 and SuspensionTune then
    table.insert(
        shared.chassisConns,
        (SuspensionTune.OnClientEvent:Connect(function(a1, a2, a3, a4, a5) -- Line: 271; upvalues: u273 (ref)
            u273.setStatus(string.format("Saved to %s (slot %s)", tostring(a4), (tostring(a5))))
        end))
    )
end

local function startSuspensionTuner(a1)
    -- Line: 276
    -- upvalues: u261 (ref), u894 (val), u273 (ref), SuspensionTune (val)
    if not u261 then
        return
    end

    u261.applyChassisAttributes(a1, u894)

    if not u273 then
        return
    end

    u273.show({
        hullName = u894.HullStr.Value,
        stiffness = u261.clampMul(u894:GetAttribute(u261.ATTR_STIFFNESS)),
        damping = u261.clampMul(u894:GetAttribute(u261.ATTR_DAMPING)),
        rideheight = u261.clampRideHeight(u894:GetAttribute(u261.ATTR_RIDEHEIGHT)),
        onChanged = function(a1_2, a2, a3, a4) -- Line: 285; upvalues: u261 (upval), a1 (val), SuspensionTune (upval)
            u261.applyToPhysics(a1, a1_2, a2, a3)

            if a4 and SuspensionTune then
                SuspensionTune:FireServer(a1_2, a2, a3)
            end
        end,
    })
end

if v7:GetAttribute("Hover") == true then
    local v9
    GuiCreator.createRepairSG()

    v9, v3 = GuiCreator.createDriveGui()
    local Inputs = require(game.ReplicatedStorage.VehicleModuleScripts.Inputs)

    task.delay(
        0,
        function() -- Line: 300; upvalues: Inputs (val)
            Inputs.chassisInput()
        end
    )

    local v10 = require(game.ReplicatedStorage.VehicleModuleScripts.HoverControls).new()
    v10:init(u894, v9, v3)
    applyLocalHullCollisionGroup(false)

    if v10.engineSound then
        startSoundReplication(v10.engineSound, v7)
    end
else
    local v11, v12

    if v7:GetAttribute("Wheeled") ~= true then
        if v7:GetAttribute("Plane") == true then
            require((v7:WaitForChild("Config")):WaitForChild("PlaneControls"))
        elseif not v8 then
            local Config_3 = (u894.Hull:WaitForChild(u894.HullStr.Value)):WaitForChild("Config")
            v3 = require(game.ReplicatedStorage.VehicleModuleScripts:WaitForChild("ChassisSetupLOCAL"))

            v3.InitValues(u894, Config_3.SpringDamping.Value, Config_3.SpringLength.Value, Config_3.SpringLengthOffset.Value, Config_3.SpringStiffness.Value, Config_3.TrackThickness.Value, Config_3.TrackWidth.Value, Config_3.WheelFriction.Value, Config_3.HullWeight.Value, Config_3.Torque.Value, Config_3.SpringBias.Value)
            v3.Folders()
            v3.Mounts()
            require((v7:WaitForChild("Config")):WaitForChild("ChassisControls"))
        else
            GuiCreator.createRepairSG()

            local u521, u522 = GuiCreator.createDriveGui()
            local Physics_2 = require(game.ReplicatedStorage.VehicleModuleScripts.QhassisV5.Physics)
            local Controls_2 = require(game.ReplicatedStorage.VehicleModuleScripts.QhassisV5.Controls)
            local Debug_2 = require(game.ReplicatedStorage.VehicleModuleScripts.QhassisV5.Debug)
            local EngineSound_2 = require(game.ReplicatedStorage.VehicleModuleScripts.QhassisV5.EngineSound)
            local Inputs_3 = require(game.ReplicatedStorage.VehicleModuleScripts.Inputs)

            task.delay(
                0,
                function() -- Line: 415; upvalues: Inputs_3 (val)
                    Inputs_3.chassisInput()
                end
            )

            local u562 = Physics_2.new()
            local u565 = Controls_2.new()
            local u568 = Debug_2.new()
            local u571 = EngineSound_2.new()

            u565:setup(u894, (u562:init(u894)))
            u565:initCruise(u562)
            u565:initHullAim()
            applyLocalHullCollisionGroup(u565.trueHullAim)
            u568:setPhysics(u562)
            u571:init(u894)
            startSoundReplication(u571, v7)
            startTrackDamage(v7)

            v11 = game:GetService("RunService")
            v12 = v11.Stepped:Connect(function(a1, a2)
                -- Line: 435
                -- upvalues: u565 (val), u562 (val), u568 (val), u571 (val), u521 (val), u522 (val)
                if a2 == 0 then
                    return
                end

                u565:stepHullAim(a2)

                local v1, v2 = u565:getInput()
                u562:step(a2, v1, v2)

                shared.GroundedRatio = u562.groundedRatio
                u565:stepSpeedControlled()
                u568:step()
                u571:step(u562.engineRPM, u562.currentGear, u562.body and u562.body.AssemblyLinearVelocity.Magnitude or 0, v1, v2, u562.IDLE_RPM, u562.REDLINE_RPM, u562.maxCombinedSlip, u562.groundedRatio)

                v2 = u562.body
                    and u562.body.AssemblyLinearVelocity:Dot(u562.body.CFrame.LookVector)
                    or 0
                v1 = u562.currentGear or 0
                v2 = (if not shared.metric then "MPH: " else "KPH: ")
                    .. tostring((math.floor(v2 / (if not shared.metric then 1.61 else 1) + 0.5)))

                if u565.targetSpd ~= 0 then
                    local v3
                    local v4 = math.floor((math.abs(u565.targetSpd)) / v3 + 0.5)
                    v2 = v2 .. " / " .. tostring(if not (0 < u565.targetSpd) then v4 else -v4)
                end

                if u565.inWater then
                    v2 = v2 .. " 💧"
                end

                u521.Text = v2

                if v1 == 0 then
                    u522.Text = "Gear: N"
                    return
                end

                if v1 < 0 then
                    u522.Text = "Gear: R" .. tostring((math.abs(v1)))
                    return
                end

                u522.Text = "Gear: " .. tostring(v1)
            end)

            table.insert(shared.chassisConns, v12)

            v12 = v11.Heartbeat:Connect(function() -- Line: 474; upvalues: u562 (val), u568 (val)
                u562.suspension:poseAnchoredWheels()
                u568:refreshArrows()
            end)
            table.insert(shared.chassisConns, v12)

            shared._qhassisV5Physics = u562
            shared._qhassisV5Debug = u568

            table.insert(
                shared.chassisConns,
                (u894.Destroying:Connect(function() -- Line: 484; upvalues: u562 (val), u568 (val)
                    if shared._qhassisV5Physics == u562 then
                        shared._qhassisV5Physics = nil
                    end

                    if shared._qhassisV5Debug == u568 then
                        shared._qhassisV5Debug = nil
                    end
                end))
            )

            startSuspensionTuner(u562)
        end
    elseif not v8 then
        require((v7:WaitForChild("Config")):WaitForChild("WheeledControls"))
    else
        GuiCreator.createRepairSG()

        local u364, u365 = GuiCreator.createDriveGui()
        local Physics = require(game.ReplicatedStorage.VehicleModuleScripts.QhassisV5.Physics)
        local Controls = require(game.ReplicatedStorage.VehicleModuleScripts.QhassisV5.Controls)
        local Debug = require(game.ReplicatedStorage.VehicleModuleScripts.QhassisV5.Debug)
        local EngineSound = require(game.ReplicatedStorage.VehicleModuleScripts.QhassisV5.EngineSound)
        local Inputs_2 = require(game.ReplicatedStorage.VehicleModuleScripts.Inputs)

        task.delay(
            0,
            function() -- Line: 323; upvalues: Inputs_2 (val)
                Inputs_2.chassisInput()
            end
        )

        local u405 = Physics.new()
        local u408 = Controls.new()
        local u411 = Debug.new()
        local u414 = EngineSound.new()

        u408:setup(u894, (u405:init(u894)))
        u408:initCruise(u405)
        u408:initHullAim()
        applyLocalHullCollisionGroup(false)
        u411:setPhysics(u405)
        u414:init(u894)
        startSoundReplication(u414, v7)
        startTrackDamage(v7)

        v11 = game:GetService("RunService")
        v12 = v11.Stepped:Connect(function(a1, a2)
            -- Line: 343
            -- upvalues: u408 (val), u405 (val), u411 (val), u414 (val), u364 (val), u365 (val)
            if a2 == 0 then
                return
            end

            u408:stepHullAim(a2)

            local v1, v2 = u408:getInput()
            u405:step(a2, v1, v2)

            shared.GroundedRatio = u405.groundedRatio
            u408:stepSpeedControlled()
            u411:step()
            u414:step(u405.engineRPM, u405.currentGear, u405.body and u405.body.AssemblyLinearVelocity.Magnitude or 0, v1, v2, u405.IDLE_RPM, u405.REDLINE_RPM, u405.maxCombinedSlip, u405.groundedRatio)

            v2 = u405.body
                and u405.body.AssemblyLinearVelocity:Dot(u405.body.CFrame.LookVector)
                or 0
            v1 = u405.currentGear or 0
            v2 = (if not shared.metric then "MPH: " else "KPH: ")
                .. tostring((math.floor(v2 / (if not shared.metric then 1.61 else 1) + 0.5)))

            if u408.targetSpd ~= 0 then
                local v3
                local v4 = math.floor((math.abs(u408.targetSpd)) / v3 + 0.5)
                v2 = v2 .. " / " .. tostring(if not (0 < u408.targetSpd) then v4 else -v4)
            end

            if u408.inWater then
                v2 = v2 .. " 💧"
            end

            u364.Text = v2

            if v1 == 0 then
                u365.Text = "Gear: N"
                return
            end

            if v1 < 0 then
                u365.Text = "Gear: R" .. tostring((math.abs(v1)))
                return
            end

            u365.Text = "Gear: " .. tostring(v1)
        end)

        table.insert(shared.chassisConns, v12)

        v12 = v11.Heartbeat:Connect(function() -- Line: 382; upvalues: u405 (val), u411 (val)
            u405.suspension:poseAnchoredWheels()
            u411:refreshArrows()
        end)
        table.insert(shared.chassisConns, v12)

        shared._qhassisV5Physics = u405
        shared._qhassisV5Debug = u411

        table.insert(
            shared.chassisConns,
            (u894.Destroying:Connect(function() -- Line: 392; upvalues: u405 (val), u411 (val)
                if shared._qhassisV5Physics == u405 then
                    shared._qhassisV5Physics = nil
                end

                if shared._qhassisV5Debug == u411 then
                    shared._qhassisV5Debug = nil
                end
            end))
        )

        startSuspensionTuner(u405)
    end
end

if v8 then
    table.insert(
        shared.chassisConns,
        (UserInputService.InputBegan:Connect(function(a1, a2) -- Line: 504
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

if v8 then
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
    shared.isHullAim = v7:GetAttribute("HullAim")
end

require(((u894.Turret:WaitForChild(u894.TurretStr.Value)):WaitForChild("Config")):WaitForChild("TurretControls"))
require(((u894.Gun:WaitForChild(u894.GunStr.Value)):WaitForChild("Config")):WaitForChild("GunControls"))