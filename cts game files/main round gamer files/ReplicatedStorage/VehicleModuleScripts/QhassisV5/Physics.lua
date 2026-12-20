-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.QhassisV5.Physics
-- Decompile time: 1010.16 ms

local Suspension = require(script.Parent:WaitForChild("Suspension"))
local Float = require(script.Parent:WaitForChild("Float"))
local Players = game:GetService("Players")

local function repairingAlly() -- Line: 6; upvalues: Players (val)
    local LocalPlayer = Players.LocalPlayer
    local PlayerGui = LocalPlayer and LocalPlayer:FindFirstChild("PlayerGui")
    local v1 = PlayerGui and PlayerGui:FindFirstChild("ownNotif")
    local v2 = false

    if v1 ~= nil then
        v2 = v1:FindFirstChild("UnOtherRepairLabel") ~= nil
    end

    return v2
end

local u22 = {}
u22.__index = u22
local u23 = {
    [Enum.Material.Asphalt] = 0.6,
    [Enum.Material.Concrete] = 0.6,
    [Enum.Material.Pavement] = 0.6,
    [Enum.Material.SmoothPlastic] = 0.6,
    [Enum.Material.Plastic] = 0.7,
    [Enum.Material.ForceField] = 0.6,
    [Enum.Material.Metal] = 0.65,
    [Enum.Material.DiamondPlate] = 0.65,
    [Enum.Material.CorrodedMetal] = 0.8,
    [Enum.Material.Foil] = 0.65,
    [Enum.Material.Brick] = 0.8,
    [Enum.Material.Cobblestone] = 0.95,
    [Enum.Material.Granite] = 0.75,
    [Enum.Material.Marble] = 0.7,
    [Enum.Material.Limestone] = 0.9,
    [Enum.Material.Basalt] = 0.8,
    [Enum.Material.Slate] = 0.75,
    [Enum.Material.Sandstone] = 1,
    [Enum.Material.Rock] = 1.1,
    [Enum.Material.Pebble] = 1.3,
    [Enum.Material.CrackedLava] = 1.1,
    [Enum.Material.Grass] = 2.2,
    [Enum.Material.LeafyGrass] = 2.5,
    [Enum.Material.Ground] = 2.8,
    [Enum.Material.Mud] = 3.6,
    [Enum.Material.Sand] = 4,
    [Enum.Material.Snow] = 3,
    [Enum.Material.Salt] = 2.2,
    [Enum.Material.Ice] = 0.5,
    [Enum.Material.Glacier] = 0.5,
    [Enum.Material.Glass] = 0.7,
    [Enum.Material.Wood] = 1.15,
    [Enum.Material.WoodPlanks] = 1.15,
    [Enum.Material.Fabric] = 1.8,
    [Enum.Material.Water] = 5,
}
local u94 = {
    [Enum.Material.Asphalt] = 1.05,
    [Enum.Material.Concrete] = 1.05,
    [Enum.Material.Pavement] = 1.05,
    [Enum.Material.SmoothPlastic] = 1,
    [Enum.Material.Plastic] = 1.05,
    [Enum.Material.ForceField] = 1,
    [Enum.Material.Metal] = 1.05,
    [Enum.Material.DiamondPlate] = 1.05,
    [Enum.Material.CorrodedMetal] = 1.1,
    [Enum.Material.Foil] = 1.05,
    [Enum.Material.Brick] = 1.25,
    [Enum.Material.Cobblestone] = 1.4,
    [Enum.Material.Granite] = 1.2,
    [Enum.Material.Marble] = 1.1,
    [Enum.Material.Limestone] = 1.35,
    [Enum.Material.Basalt] = 1.25,
    [Enum.Material.Slate] = 1.2,
    [Enum.Material.Sandstone] = 1.4,
    [Enum.Material.Rock] = 1.55,
    [Enum.Material.Pebble] = 1.65,
    [Enum.Material.CrackedLava] = 1.55,
    [Enum.Material.Grass] = 1.2,
    [Enum.Material.LeafyGrass] = 1.3,
    [Enum.Material.Ground] = 1.4,
    [Enum.Material.Mud] = 1.7,
    [Enum.Material.Sand] = 1.85,
    [Enum.Material.Snow] = 1.5,
    [Enum.Material.Salt] = 1.2,
    [Enum.Material.Ice] = 0.6,
    [Enum.Material.Glacier] = 0.6,
    [Enum.Material.Glass] = 0.8,
    [Enum.Material.Wood] = 1.2,
    [Enum.Material.WoodPlanks] = 1.2,
    [Enum.Material.Fabric] = 1.3,
    [Enum.Material.Water] = 3.5,
}
u22.TIRE_GRIP = 1
u22.KINETIC_RATIO = 0.8
u22.SLIP_TRANSITION = 5
u22.LATERAL_RATE = 30
u22.LOAD_SENS_EXP = 0.25
u22.LOAD_SENS_REF_TONS_PER_WHEEL = 1.5
u22.LOAD_SENS_MIN_MUL = 0.75
u22.LOAD_SENS_MAX_MUL = 1.25
u22.LAT_FF_MAX_SLOPE = 35
u22.LAT_FF_SLIP_START = 1
u22.LAT_FF_BREAKAWAY_SPEED = 6
u22.LONG_FF_MAX_SLOPE = 40
u22.MAX_GRIP_SLOPE = 40
u22.MAX_GRIP_SLOPE_FADE = 10
u22.HOLD_ENGAGE_SPEED = 0.75
u22.ANCHOR_ENGAGE_SPEED = 10
u22.DRIVE_FORCE = 18000
u22.MAX_SPEED = 180
u22.GEAR_RATIOS = {3.6, 1.97, 1.388, 1, 0.807}
u22.FINAL_DRIVE = 3.583
u22.IDLE_RPM = 750
u22.REDLINE_RPM = 5500
u22.PEAK_TORQUE_RPM = 2800
u22.UPSHIFT_RPM = u22.REDLINE_RPM * 0.8
u22.DOWNSHIFT_RPM = u22.PEAK_TORQUE_RPM / 2
u22.SHIFT_UP_MARGIN = 1.3
u22.SHIFT_DOWN_MARGIN = 0.95
u22.SHIFT_HOLD_MARGIN = 1.3
u22.POST_UPSHIFT_DOWNSHIFT_LOCK = 0.5
u22.MIN_GEAR_DWELL = 0.6
u22.UPSHIFT_MIN_ACCEL = 0.5
u22.ANTIHUNT_LUG_WINDOW = 1.5
u22.ANTIHUNT_SPEED_MARGIN = 2
u22.SHIFT_FLYWHEEL_TAU = 0.8
u22.REVERSE_GEAR_RATIOS = {3.466}
u22.MAX_REVERSE_SPEED = 30
u22.NEUTRAL_TIME = 0.3
u22.POWER_SCALE = 60
u22.POWER_VFLOOR = 3
u22.LOW_SPEED_FLOOR_FRAC = 0.8
u22.LOW_SPEED_FLOOR_FRAC_MAX = 1.5
u22.LOW_SPEED_FLOOR_SPEED = 25
u22.CONV_RAMP_UP = 1
u22.CONV_RAMP_DOWN = 4
u22.ACCEL_PER_HPT = 1
u22.ACCEL_LIMIT_GAIN = 1
u22.YAW_ACCEL_PER_HPT = 0.017453292519943295
u22.YAW_ACCEL_MIN = 0.08726646259971647
u22.HANDBRAKE_YAW_ACCEL_MULT = 5
u22.HANDBRAKE_YAW_RATE_MULT = 3
u22.HANDBRAKE_TURN = false
u22.WHEELED_POWER_BOOST = 1.5
u22.SPEED_FADE_BAND = 0.01
u22.OVERSPEED_RETARD_GAIN = 2
u22.OVERSPEED_RETARD_MAX = 60
u22.STEER_FACTOR = 2
u22.TANK_LAT_SCALE = 0.1
u22.TANK_MAX_YAW = 0.5235987755982988
u22.ROLLING_RESIST = 0.02
u22.BRAKE_MULT = 3
u22.TCS_STRENGTH = 1
u22.TCS_LAT_RESERVE = 0.6
u22.TCS_SLIP_REF = 4
u22.TCS_MIN_SPEED = 8
u22.TCS_SPEED_SPAN = 10
u22.ESC_STRENGTH = 0.5
u22.ESC_LAT_MULT = 2
u22.CS_HOLD_MIN_SLIP = 0.10471975511965978
u22.CS_DEBUG = false
u22.ABS_STEER_RESERVE = 0.6
u22.TORQUE_RISE_RATE = 1.5
u22.BRAKE_STEER_ASSIST_SPEED = 8
u22.BRAKE_STEER_ASSIST_HYST = 3
u22.BRAKE_STEER_ASSIST_RAMP = 0.18
u22.INNER_BRAKE_CAP_FRAC = 0.2
u22.INNER_BRAKE_DEADBAND = 0.4
u22.INNER_BRAKE_FADE_SPEED = 20
u22.STANDSTILL_REVERSE_SPEED = 3
u22.ANG_DAMP = 3
u22.CHATTER_DAMP_TAU = 0
u22.LAT_STOP_SAFETY = 0.9
u22.SUBSTEP_DT = 0.004166666666666667
u22.SUBSTEP_MAX = 32
u22.LOW_SPEED_GRIP_FADE = 4
u22.REF_GRAVITY = 35
u22.MOTORCYCLE_MAX_LEAN = 0.6981317007977318
u22.MOTORCYCLE_LEAN_STIFFNESS = 120
u22.MOTORCYCLE_LEAN_DAMPING = 35
u22.MOTORCYCLE_LEAN_MIN_SPEED = 6
u22.SuspensionClass = Suspension

local function effMassAtContact(a1, a2, a3, a4, a5)
    -- Line: 239
    -- types: a1: vector, a2: vector, a3: vector, a4: number, a5: number
    if a4 <= 0 then
        return 0
    end

    if a5 <= 0 then
        return a4
    end

    local v1 = (a1:Cross(a2)):Dot(a3)

    return 1 / (1 / a4 + v1 * v1 / a5)
end

local function finite(a1) -- Line: 246; types: a1: number
    local v1 = false

    if a1 == a1 then
        v1 = false

        if a1 > (-1 / 0) then
            v1 = a1 < (1 / 0)
        end
    end

    return v1
end

local function finiteVec(a1) -- Line: 250; types: a1: vector
    local X = a1.X
    local v1 = false

    if X == X then
        v1 = false

        if X > (-1 / 0) then
            v1 = X < (1 / 0)
        end
    end

    if v1 then
        local Y = a1.Y
        v1 = false

        if Y == Y then
            v1 = false

            if Y > (-1 / 0) then
                v1 = Y < (1 / 0)
            end
        end

        if v1 then
            local Z = a1.Z
            v1 = false

            if Z == Z then
                v1 = false

                if Z > (-1 / 0) then
                    v1 = Z < (1 / 0)
                end
            end
        end
    end

    return v1
end

local function subLateralLaw(a1, a2, a3, a4) -- Line: 257; types: a2: number, a3: number, a4: number
    local latRate = a1.latRate
    local latStiffness = a1.latStiffness
    local v1 = (a3 - (if not (0.05 < (math.abs(a2))) then 0 else a2) * latStiffness * a4)
        / (1 + latRate * a4)

    if 0 < v1 * a2 and 0.5 < (math.abs(a2)) then
        v1 = 0
    end

    v1 = math.clamp(v1, -a1.maxAccum, a1.maxAccum)
    v1 = v1 * math.exp(-a1.decayRate * a4)
    local v2 = v1 - a2 * latStiffness / (1 + latRate * a4)

    if 0.01 < (math.abs(a2)) then
        local v3 = a1.mEffLat * math.abs(a2) * a1.stopSafety / (a1.numG * a4)

        if v3 >= 0 then
            v2 = math.clamp(v2, -v3, v3)
        end
    end

    return v2, v1
end

local function subHoldLaw(a1, a2, a3, a4) -- Line: 274; types: a2: number, a3: number, a4: number
    local holdBlend = a1.holdBlend
    local inputMag = a1.inputMag
    local v1 = 200 / (a4 * 200 + 1)

    if inputMag < 0.05 then
        a3 = a3 + -a2 * a1.mw * a1.gravity * v1 * a4 * holdBlend
    end

    local v2 = (math.clamp(a3, -a1.maxLongAccum, a1.maxLongAccum))
        * math.exp(-(math.max((math.max(inputMag * 6, (math.clamp(math.abs(a2) / 10, 0, 1)))) * 5, 1)) * a4)
    local v3 = false

    if (math.abs(a2)) < 0.1 then
        v3 = inputMag < 0.05
    end

    v3 = math.clamp(v2 + (if not v3 then -a2 * a1.mw * v1 * holdBlend else 0), -a1.maxLongAccum, a1.maxLongAccum)

    if holdBlend > 0 then
        v1 = a1.mEffLong * math.abs(a2) * a1.stopSafety / (a1.numG * a4)

        if v1 >= 0 then
            v3 = math.clamp(v3, -v1, v1)
        end
    end

    return v3, v2
end

local function subWheeledCircle(a1, a2, a3) -- Line: 293; types: a2: number, a3: number
    local v1 = math.max((math.abs(a2)) / a1.slipTransition - 1, 0)
    local v2 = math.min(math.sqrt(a1.longSlip * a1.longSlip + v1 * v1), 1)
    v1 = a1.maxStatic + (a1.kinetic - a1.maxStatic) * v2
    local drivePre = a1.drivePre
    local v3 = math.abs(drivePre)
    local resSteer = a1.resSteer

    if 0 < a1.resTcs then
        resSteer = math.max(resSteer, a1.resTcs * (math.clamp((math.abs(a2)) / a1.tcsSlipRef, 0, 1)))
    end

    if resSteer > 0 and v1 > 0 and not a1.resOff then
        local v4 = math.min(math.abs(a3), v1 * resSteer)
        local v5 = math.sqrt((math.max(v1 * v1 - v4 * v4, 0)))

        if v5 < v3 then
            drivePre = math.clamp(drivePre, -v5, v5)
            v3 = v5
        end
    end

    local v6 = math.sqrt((math.max(v1 * v1 - v3 * v3, 0)))

    return drivePre, (math.clamp(a3, -v6, v6))
end

local function subAssist(a1, a2, a3, a4, a5)
    -- Line: 316
    -- types: a1: number, a2: number, a3: boolean, a4: number, a5: number
    if a2 ~= 0 and not a3 then
        local v1 = a1 * math.sign(a2)

        if v1 >= 0 then
            v1 = math.sign(a2)
            local v2 = math.clamp(((a2 - a1) * v1 - a5) / (a5 * 0.25), 0, 1)

            if v2 > 0 then
                local v3 = v1 * math.min((math.abs(a2)) + math.abs(a1), a4)

                if 0 < (v3 - a1) * v1 then
                    a1 = a1 + (v3 - a1) * v2
                end
            end
        end
    end

    return a1
end

local function subSlew(a1, a2, a3, a4, a5)
    -- Line: 332
    -- types: a1: number, a2: number, a3: number, a4: number, a5: number
    local v1
    local v2 = a2 - a1

    if v2 == 0 then
        return a1
    end

    local v3 = a5

    if a1 ~= 0 then
        v1 = math.sign(v2)

        if v1 ~= math.sign(a1) then
            v1 = true

            if a2 ~= 0 then
                v1 = (math.sign(a2)) ~= math.sign(a1)
            end

            local v4 = if not v1 then math.abs(v2) else math.abs(a1)
            local v5 = v4 / a4

            if v3 <= v5 then
                return a1 + math.sign(v2) * a4 * v3
            end

            a1 = if not v1 then a2 else 0
            v3 = v3 - v5
        end
    end

    if a1 ~= a2 then
        v2 = a2 - a1
        v1 = a3 * v3

        if math.abs(v2) <= v1 then
            return a2
        end

        a1 = a1 + math.sign(v2) * v1
    end

    return a1
end

local function subTankCircle(a1, a2, a3) -- Line: 358; types: a2: number, a3: number
    local v1 = a1.maxStatic
        * (1
            - (math.min((math.abs(a2)) / a1.slipTransition, 1))
                * (1 - a1.kineticRatio))
    local rawDrive = a1.rawDrive
    local v2 = math.sqrt(rawDrive * rawDrive + a3 * a3)

    if v1 < v2 and v2 > 0 then
        local v3 = v1 / v2

        if not a1.brakeSteer then
            rawDrive = rawDrive * v3
            a3 = a3 * v3
        else
            local v4 = math.abs(a3)
            local v5 = math.abs(rawDrive)

            if not ((if not (0 < v4 + v5) then 0 else v4 / (v4 + v5)) < 0.3) then
                rawDrive = rawDrive * v3
                a3 = a3 * v3
            else
                local v6 = if not (v4 > 0) then 0 else math.min(v1 * 0.3 / v4, 1)
                rawDrive = rawDrive * (if not (v5 > 0) then 0 else math.min(v1 * 0.7 / v5, 1))
                a3 = a3 * v6
            end
        end
    end

    return rawDrive, a3
end

u22.DEBUG_YAW_INERTIA = false

function u22:_computeYawInertia() -- Line: 389; upvalues: u22 (val)
    local u15
    local body = self.body

    if not body then
        return 0
    end

    local AssemblyCenterOfMass = body.AssemblyCenterOfMass
    local UpVector = body.CFrame.UpVector
    local v1 = self._chassis or body
    local u8 = 0
    local DEBUG_YAW_INERTIA = u22.DEBUG_YAW_INERTIA

    if DEBUG_YAW_INERTIA then
        DEBUG_YAW_INERTIA = not self._yawInertiaDumped
    end

    if not DEBUG_YAW_INERTIA then
        u15 = nil
    else
        u15 = {}

        if not u15 then
            u15 = nil
        end
    end

    local u16 = 0
    local u17 = 0

    local function accum(a1)
        -- Line: 398
        -- upvalues: AssemblyCenterOfMass (val), UpVector (val), u8 (ref), DEBUG_YAW_INERTIA (val), u16 (ref), u17 (ref)
        -- upvalues: u15 (val)
        -- types: a1: userdata
        if a1.Massless then
            return
        end

        local Mass = a1:GetMass()

        if Mass <= 0 then
            return
        end

        local v1 = a1.Position - AssemblyCenterOfMass
        local Magnitude = (v1 - UpVector * v1:Dot(UpVector)).Magnitude
        local Size = a1.Size
        local v2 = Mass
            * (Magnitude * Magnitude
                + (Size.X * Size.X + Size.Z * Size.Z) / 12)
        u8 = u8 + v2

        if DEBUG_YAW_INERTIA then
            u16 = u16 + 1
            u17 = u17 + Mass

            table.insert(
                u15,
                {name = a1:GetFullName(), m = Mass, perp = Magnitude, contrib = v2}
            )
        end
    end

    for i, v in ipairs(v1:GetDescendants()) do
        if v:IsA("BasePart") then
            accum(v)
        end
    end

    if v1 == body then
        accum(body)
    end

    if DEBUG_YAW_INERTIA then
        local _print_2, contrib, format_2, v2, v3, v4
        self._yawInertiaDumped = true

        table.sort(
            u15,
            function(a1, a2) -- Line: 421
                return a2.contrib < a1.contrib
            end
        )

        local v5 = body.CFrame:PointToObjectSpace(AssemblyCenterOfMass)
        print(string.format("[YAWINERTIA] %s  Iyaw=%.0f | massiveParts=%d | massCounted=%.1f (AssemblyMass=%.1f) | COM(local)=(%.2f, %.2f, %.2f)", self._debugName or v1.Name, u8, u16, u17, body.AssemblyMass, v5.X, v5.Y, v5.Z))

        for i2 = 1, (math.min(8, #u15)) do
            v5 = u15[i2]
            _print_2 = print
            format_2 = string.format
            contrib = v5.contrib
            v3 = 100 * v5.contrib
            v4 = u8
            v2 = v3 / math.max(v4, 1)

            _print_2(format_2("   #%d  contrib=%9.0f (%.1f%%)  m=%8.2f  perp=%6.2f  %s", i2, contrib, v2, v5.m, v5.perp, v5.name))
        end
    end

    return u8
end

u22.DEBUG = false
u22.DEBUG_INTERVAL = 0.5
u22.DEBUG_STEER_OSC = false
u22.DEBUG_REVERSE = false
u22.DEBUG_SHIFTS = false

function u22.new() -- Line: 446; upvalues: u22 (val), Suspension (val), Float (val)
    local v1 = setmetatable(
        {},
        u22
    )
    v1.suspension = Suspension.new()
    v1.float = Float.new()
    v1.body = nil
    v1.wheels = {}
    v1.numPowered = 0
    v1.currentGear = 1
    v1.engineRPM = 750
    v1.isElectric = false
    v1.powerMul = 1
    v1.TIRE_GRIP = u22.TIRE_GRIP
    v1.KINETIC_RATIO = u22.KINETIC_RATIO
    v1.SLIP_TRANSITION = u22.SLIP_TRANSITION
    v1.LATERAL_RATE = u22.LATERAL_RATE
    v1.DRIVE_FORCE = u22.DRIVE_FORCE
    v1.enginePower = u22.DRIVE_FORCE * u22.POWER_SCALE
    v1.MAX_SPEED = u22.MAX_SPEED
    v1.GEAR_RATIOS = {(unpack(u22.GEAR_RATIOS))}
    v1.FINAL_DRIVE = u22.FINAL_DRIVE
    v1.IDLE_RPM = u22.IDLE_RPM
    v1.REDLINE_RPM = u22.REDLINE_RPM
    v1.PEAK_TORQUE_RPM = u22.PEAK_TORQUE_RPM
    v1.UPSHIFT_RPM = u22.UPSHIFT_RPM
    v1.DOWNSHIFT_RPM = u22.DOWNSHIFT_RPM
    v1.REVERSE_GEAR_RATIOS = {(unpack(u22.REVERSE_GEAR_RATIOS))}
    v1.MAX_REVERSE_SPEED = u22.MAX_REVERSE_SPEED
    v1.STEER_FACTOR = u22.STEER_FACTOR
    v1.TANK_LAT_SCALE = u22.TANK_LAT_SCALE
    v1.TANK_MAX_YAW = u22.TANK_MAX_YAW
    v1.ROLLING_RESIST = u22.ROLLING_RESIST
    v1.BRAKE_MULT = u22.BRAKE_MULT
    v1.BRAKE_FORCE = nil
    v1.TCS_STRENGTH = u22.TCS_STRENGTH
    v1.ESC_STRENGTH = u22.ESC_STRENGTH
    v1.TORQUE_RISE_RATE = u22.TORQUE_RISE_RATE
    v1.ANG_DAMP = u22.ANG_DAMP
    v1.LAT_STOP_SAFETY = u22.LAT_STOP_SAFETY
    v1.LOW_SPEED_GRIP_FADE = u22.LOW_SPEED_GRIP_FADE
    v1.HOLD_ENGAGE_SPEED = u22.HOLD_ENGAGE_SPEED
    v1.MAX_GRIP_SLOPE = u22.MAX_GRIP_SLOPE
    v1.ACCEL_PER_HPT = u22.ACCEL_PER_HPT
    v1.yawInertia = 0
    v1._yawInertiaTimer = 0
    v1.REF_GRAVITY = u22.REF_GRAVITY
    v1.vehicleMass = 0
    v1._loadGripMul = 1
    v1.NEUTRAL_STEER = true
    v1.HANDBRAKE_TURN = false
    v1.NEUTRAL_TIME = u22.NEUTRAL_TIME
    v1._shiftTimer = 0
    v1._lastShiftClock = 0
    v1._lastUpGear = nil
    v1._lastUpSpeed = 0
    v1._lastUpClock = 0
    v1._noDownshiftUntil = 0
    v1._lugGears = {}
    v1._configGears = false
    v1._lastStepClock = 0
    v1._lastYawRate = 0
    v1._brakeRamp = 0
    v1.maxCombinedSlip = 0
    v1._lastSteerSign = 0
    v1._equalizeTime = 0
    v1._brakeAssistRamp = 0
    v1._handbrakeRamp = 0
    v1._brakeSteerAssistOn = false
    v1._standstillReverse = false
    v1.cruiseActive = false
    v1.isMotorcycle = false

    return v1
end

function u22:_getGearRatio() -- Line: 521
    if self.currentGear < 0 then
        return -self.REVERSE_GEAR_RATIOS[(math.clamp(-self.currentGear, 1, #self.REVERSE_GEAR_RATIOS))]
            * self.FINAL_DRIVE
    end

    local GEAR_RATIOS = self.GEAR_RATIOS

    return GEAR_RATIOS[math.clamp(self.currentGear, 1, #GEAR_RATIOS)]
        * self.FINAL_DRIVE
end

function u22:_absRatioForGear(a2) -- Line: 531; types: self: table, a2: number
    if a2 < 0 then
        return self.REVERSE_GEAR_RATIOS[(math.clamp(-a2, 1, #self.REVERSE_GEAR_RATIOS))]
            * self.FINAL_DRIVE
    end

    return self.GEAR_RATIOS[(math.clamp(a2, 1, #self.GEAR_RATIOS))]
        * self.FINAL_DRIVE
end

function u22:_gearLugLocked(a2, a3) -- Line: 540; upvalues: u22 (val); types: self: table, a2: number, a3: number
    local v1 = self._lugGears[a2]
    local v2 = false

    if v1 ~= nil then
        v2 = (math.abs(a3)) <= v1 * u22.ANTIHUNT_SPEED_MARGIN
    end

    return v2
end

function u22:_upshiftPermitted(a2, a3, a4)
    -- Line: 546
    -- upvalues: u22 (val)
    -- types: self: table, a2: number, a3: number, a4: number
    if self.REDLINE_RPM <= a3 then
        return true, a2 <= u22.UPSHIFT_MIN_ACCEL
    end

    if a4 - (self._lastShiftClock or 0) < u22.MIN_GEAR_DWELL
        or a2 <= u22.UPSHIFT_MIN_ACCEL then
        return false, false
    end

    return true, false
end

function u22:_bestUpshiftGear(a2, a3, a4, a5, a6)
    -- Line: 555
    -- upvalues: u22 (val)
    -- types: self: table, a2: number, a3: number, a4: number, a5: number, a6: boolean
    local v1, v2
    local v3 = math.abs(self.currentGear)

    if a3 <= v3 then
        return nil
    end

    local v4 = self.DOWNSHIFT_RPM * u22.SHIFT_UP_MARGIN
    local v5 = self.DOWNSHIFT_RPM * u22.SHIFT_HOLD_MARGIN
    local v6 = v3 + 1
    local v7, v8, v9, v10, v11 = a2, a5, self, a4, a6

    for i = a3, v6, -1 do
        v1 = i * v7

        if not v9:_gearLugLocked(v1, v8) then
            v2 = v10 * v9:_absRatioForGear(v1)

            if v5 <= v2 then
                return v1
            end

            if i == v3 + 1 then
                if not (v4 <= v2) and not v11 then
                    continue
                end

                return v1
            end
        end
    end

    return nil
end

function u22:_bestDownshiftGear(a2, a3)
    -- Line: 572
    -- upvalues: u22 (val)
    -- types: self: table, a2: number, a3: number
    local v1, v2
    local v3 = math.abs(self.currentGear)

    if v3 <= 1 then
        return nil
    end

    local v4 = self.UPSHIFT_RPM * u22.SHIFT_DOWN_MARGIN
    local v5 = nil
    local v6 = (1 / 0)
    local v7, v8, v9 = a2, self, a3

    for i = v3 - 1, 1, -1 do
        v1 = v9 * v8:_absRatioForGear(i * v7)

        if v4 < v1 then
            break
        end

        v2 = math.abs(v1 - v8.PEAK_TORQUE_RPM)

        if v2 <= v6 then
            v5 = i * v7
            v6 = v2
        end
    end

    return v5
end

function u22:_beginShiftNeutral() -- Line: 589
    if self.isElectric then
        return
    end

    local v1 = self.NEUTRAL_TIME or 0

    if v1 <= 0 then
        return
    end

    self._shiftTimer = math.clamp(v1 / math.max((shared.transMult or 1) * (shared.qtune and shared.qtune.trans or 1), 0.01), 0, 3)
end

function u22._findConfig(a1, a2) -- Line: 597; types: a1: table, a2: userdata
    local HullStr = a2:FindFirstChild("HullStr")

    if HullStr and HullStr:IsA("StringValue") and HullStr.Value ~= "" then
        local Hull = a2:FindFirstChild("Hull")

        if Hull then
            local v1 = Hull:FindFirstChild(HullStr.Value)

            if v1 then
                local Config = v1:FindFirstChild("Config")

                if Config then
                    return Config
                end
            end
        end
    end

    local Config_2 = a2:FindFirstChild("Config")

    if Config_2 then
        return Config_2
    end

    return nil
end

function u22:_applyGearConfig(a2) -- Line: 616; upvalues: u22 (val); types: self: table, a2: userdata
    local v1, v2, v3, v4
    local v5 = self:_findConfig(a2)

    if not v5 then
        warn("[QhassisV5] Config not found in " .. a2:GetFullName())
        return
    end

    local HullStr = a2:FindFirstChild("HullStr")

    if HullStr and HullStr:IsA("StringValue") and HullStr.Value ~= "" then
        local Hull = a2:FindFirstChild("Hull")

        if Hull then
            v3 = Hull:FindFirstChild(HullStr.Value)

            if v3 then
                self.isElectric = v3:GetAttribute("Electric") == true
                self.powerMul = if v3:GetAttribute("Wheeled") ~= true then 1 else u22.WHEELED_POWER_BOOST
                local Attribute = v3:GetAttribute("TCS")

                if Attribute == true then
                    self.TCS_STRENGTH = 1
                elseif Attribute == false then
                    self.TCS_STRENGTH = 0
                elseif type(Attribute) == "number" then
                    self.TCS_STRENGTH = math.clamp(Attribute, 0, 1)
                end

                local Attribute_2 = v3:GetAttribute("ESC")

                if Attribute_2 == true then
                    self.ESC_STRENGTH = 1
                elseif Attribute_2 == false then
                    self.ESC_STRENGTH = 0
                elseif type(Attribute_2) == "number" then
                    self.ESC_STRENGTH = math.clamp(Attribute_2, 0, 1)
                end
            end
        end
    end

    self.ACCEL_PER_HPT = u22.ACCEL_PER_HPT * self.powerMul
    local ForwardGears = v5:FindFirstChild("ForwardGears")

    if ForwardGears and ForwardGears:IsA("StringValue") and ForwardGears.Value ~= "" then
        v2 = {}

        for i in string.gmatch(ForwardGears.Value, "[^,]+") do
            v1 = tonumber(i)

            if v1 and v1 > 0 then
                table.insert(v2, v1)
            end
        end

        if #v2 > 0 then
            v3 = v2[#v2]
            self.MAX_SPEED = v3
            self._baseMaxSpeed = v3
            self.GEAR_RATIOS = {}

            for i2, v in ipairs(v2) do
                self.GEAR_RATIOS[i2] = v3 / v
            end

            self.FINAL_DRIVE = 1
            self._configGears = true
        end
    end

    local ReverseGears = v5:FindFirstChild("ReverseGears")

    if ReverseGears and ReverseGears:IsA("StringValue") and ReverseGears.Value ~= "" then
        v2 = {}

        for j in string.gmatch(ReverseGears.Value, "[^,]+") do
            v1 = tonumber(j)

            if v1 and v1 > 0 then
                table.insert(v2, v1)
            end
        end

        if #v2 > 0 then
            v3 = v2[#v2]
            self.MAX_REVERSE_SPEED = v3
            self._baseMaxRev = v3
            self.REVERSE_GEAR_RATIOS = {}

            for i3, k in ipairs(v2) do
                self.REVERSE_GEAR_RATIOS[i3] = v3 / k
            end
        end
    end

    self.NEUTRAL_TIME = u22.NEUTRAL_TIME
    local Parent = script.Parent.Parent
    local NeutralTime = Parent and Parent:FindFirstChild("NeutralTime")

    if NeutralTime then
        if NeutralTime:IsA("NumberValue") or NeutralTime:IsA("IntValue") then
            self.NEUTRAL_TIME = NeutralTime.Value
        end
    end

    local NeutralTime_2 = v5:FindFirstChild("NeutralTime")

    if NeutralTime_2 then
        if NeutralTime_2:IsA("NumberValue") or NeutralTime_2:IsA("IntValue") then
            self.NEUTRAL_TIME = NeutralTime_2.Value
        end
    end

    local Horsepower = v5:FindFirstChild("Horsepower")

    if not Horsepower or not Horsepower:IsA("NumberValue") then
        warn("[QhassisV5] No Horsepower NumberValue found in", v5:GetFullName(), "using default", self.DRIVE_FORCE)
    else
        self.DRIVE_FORCE = Horsepower.Value * 10
    end

    self.enginePower = self.DRIVE_FORCE * u22.POWER_SCALE
    local RPM = v5:FindFirstChild("RPM")

    if RPM and RPM:IsA("NumberValue") and 0 < RPM.Value then
        local v6 = u22.IDLE_RPM / u22.REDLINE_RPM
        self.REDLINE_RPM = RPM.Value
        self.IDLE_RPM = math.clamp(self.REDLINE_RPM * v6, 1, self.REDLINE_RPM * 0.5)
        self.PEAK_TORQUE_RPM = math.clamp(self.REDLINE_RPM * 0.45, self.IDLE_RPM + 1, self.REDLINE_RPM * 0.9)
        self.UPSHIFT_RPM = self.REDLINE_RPM * 0.8
        self.DOWNSHIFT_RPM = self.PEAK_TORQUE_RPM / 2
        self.engineRPM = self.IDLE_RPM
    end

    local WheelFriction = v5:FindFirstChild("WheelFriction")

    if WheelFriction and WheelFriction:IsA("NumberValue") then
        self.TIRE_GRIP = WheelFriction.Value * 2.4
    end

    local BrakeForce = v5:FindFirstChild("BrakeForce")

    if not BrakeForce or not BrakeForce:IsA("NumberValue") then
        self.BRAKE_FORCE = nil
    else
        self.BRAKE_FORCE = BrakeForce.Value
    end

    local MaxGripSlope = v5:FindFirstChild("MaxGripSlope")

    if not MaxGripSlope or not MaxGripSlope:IsA("NumberValue") then
        self.MAX_GRIP_SLOPE = u22.MAX_GRIP_SLOPE
    else
        self.MAX_GRIP_SLOPE = MaxGripSlope.Value
    end

    v2 = false

    for i4, n in ipairs(self.wheels) do
        if n.steerMode == "Ackermann" then
            v2 = true
            break
        end
    end

    if v2 then
        local TurnRadius = v5:FindFirstChild("TurnRadius")

        if TurnRadius and TurnRadius:IsA("NumberValue") then
            self.suspension.MIN_TURN_RADIUS = TurnRadius.Value
        end
    end

    local TurnSpeed = v5:FindFirstChild("TurnSpeed")

    if TurnSpeed and TurnSpeed:IsA("NumberValue") then
        self.TURN_SPEED = math.rad(TurnSpeed.Value)
        self.TANK_MAX_YAW = self.TURN_SPEED
    end

    v3 = nil
    local HullStr_2 = a2:FindFirstChild("HullStr")

    if HullStr_2 and HullStr_2:IsA("StringValue") and HullStr_2.Value ~= "" then
        local Hull_2 = a2:FindFirstChild("Hull")

        if Hull_2 then
            v4 = Hull_2:FindFirstChild(HullStr_2.Value)

            if v4 then
                v3 = v4:GetAttribute("NeutralSteer")
            end
        end
    end

    if v3 == nil then
        v3 = a2:GetAttribute("NeutralSteer")
    end

    if v3 ~= nil then
        self.NEUTRAL_STEER = v3 == true
    end

    if v2 then
        self.NEUTRAL_STEER = false
    end

    self.HANDBRAKE_TURN = v2 and u22.HANDBRAKE_TURN == true
    local HullStr_3 = a2:FindFirstChild("HullStr")
    local Attribute_3 = false

    if HullStr_3 ~= nil then
        Attribute_3 = HullStr_3:IsA("StringValue")
            and (a2.Hull:FindFirstChild(HullStr_3.Value)):GetAttribute("Bike")
    end

    self.isMotorcycle = Attribute_3
    local SpringStiffness = v5:FindFirstChild("SpringStiffness")

    if SpringStiffness then
        if SpringStiffness:IsA("IntValue") or SpringStiffness:IsA("NumberValue") then
            self.suspension.SPRING_STIFFNESS = SpringStiffness.Value
        end
    end

    local SpringDamping = v5:FindFirstChild("SpringDamping")

    if SpringDamping then
        if SpringDamping:IsA("IntValue") or SpringDamping:IsA("NumberValue") then
            self.suspension.SPRING_DAMPING = SpringDamping.Value
        end
    end

    local SpringLength = v5:FindFirstChild("SpringLength")

    if SpringLength and SpringLength:IsA("NumberValue") then
        self.suspension.SPRING_FREE_LENGTH = SpringLength.Value
    end

    local SpringLengthOffset = v5:FindFirstChild("SpringLengthOffset")

    if SpringLengthOffset and SpringLengthOffset:IsA("NumberValue") then
        self.suspension.SPRING_LENGTH_OFFSET = SpringLengthOffset.Value
    end

    local Value_5 = 0
    v3 = v5:FindFirstChild("HullWeight")

    if v3 and v3:IsA("NumberValue") then
        Value_5 = v3.Value
    end

    local Value_7 = 0
    local Value_9 = 0
    v3 = a2:FindFirstChild("TurretStr")

    if v3 and v3:IsA("StringValue") and v3.Value ~= "" then
        v5 = a2:FindFirstChild("Turret")

        if v5 then
            local v7 = v5:FindFirstChild(v3.Value)

            if v7 then
                local Config = v7:FindFirstChild("Config")

                if Config then
                    local TurretWeight = Config:FindFirstChild("TurretWeight")

                    if TurretWeight and TurretWeight:IsA("NumberValue") then
                        Value_7 = TurretWeight.Value
                    end
                end
            end
        end
    end

    v3 = a2:FindFirstChild("GunStr")

    if v3 and v3:IsA("StringValue") and v3.Value ~= "" then
        local Gun = a2:FindFirstChild("Gun")

        if Gun then
            v1 = Gun:FindFirstChild(v3.Value)

            if v1 then
                local Config_2 = v1:FindFirstChild("Config")

                if Config_2 then
                    local GunWeight = Config_2:FindFirstChild("GunWeight")

                    if GunWeight and GunWeight:IsA("NumberValue") then
                        Value_9 = GunWeight.Value
                    end
                end
            end
        end
    end

    self.vehicleMass = (Value_5 + Value_7 + Value_9) * 100
    self._loadGripMul = 1

    if v2 and u22.LOAD_SENS_EXP ~= 0 and 0 < self.vehicleMass and #self.wheels > 0 then
        v4 = self.vehicleMass / 100 / #self.wheels

        if v4 > 0 then
            self._loadGripMul = math.clamp((u22.LOAD_SENS_REF_TONS_PER_WHEEL / v4) ^ u22.LOAD_SENS_EXP, u22.LOAD_SENS_MIN_MUL, u22.LOAD_SENS_MAX_MUL)
        end
    end

    local body = self.body or a2:FindFirstChild("HullNode")

    if Value_5 > 0 and body then
        v3 = a2.Hull:FindFirstChild("Bounding Box", true)

        if v3 then
            body.Size = v3.Size
        end

        local Size = body.Size
        v2 = Size.X * Size.Y * Size.Z

        if v2 > 0 then
            body.CustomPhysicalProperties = PhysicalProperties.new(Value_5 * 100 / v2, 0.3, 0, 1, 1)
        end
    end
end

function u22:_calibrateFinalDrive() -- Line: 860
    local REVERSE_GEAR_RATIOS

    if not self._configGears then
        return
    end

    local speed = shared.qtune and shared.qtune.speed or 1
    self._qtuneSpeed = speed

    if self._baseMaxSpeed then
        self.MAX_SPEED = self._baseMaxSpeed * speed
    end

    if self._baseMaxRev then
        self.MAX_REVERSE_SPEED = self._baseMaxRev * speed
    end

    local v1 = 0
    local v2 = 0

    for i, v in ipairs(self.wheels) do
        if v.powered then
            v1 = v1 + v.radius
            v2 = v2 + 1
        end
    end

    local v3 = if not (v2 > 0) then 1 else v1 / v2
    self.FINAL_DRIVE = self.REDLINE_RPM * 2 * 3.141592653589793 * v3 / (self.MAX_SPEED * 60)
    v2 = self.MAX_SPEED / self.MAX_REVERSE_SPEED
    local v4 = #self.REVERSE_GEAR_RATIOS

    for i2 = 1, v4 do
        REVERSE_GEAR_RATIOS = self.REVERSE_GEAR_RATIOS
        REVERSE_GEAR_RATIOS[i2] = REVERSE_GEAR_RATIOS[i2] * v2
    end
end

function u22:_debugConfigDump(a2) -- Line: 885; types: self: table, a2: userdata?
    local FullName = a2 and a2:GetFullName()
        or self._chassis and self._chassis:GetFullName() or "?"
    local v1 = self.DRIVE_FORCE / 10
    local v2 = self.vehicleMass / 100
    local enginePower = self.enginePower
    local v3 = {}

    for i, v in ipairs(self.GEAR_RATIOS) do
        v3[i] = (string.format("%.3f", v))
    end

    local _print = print
    local format = string.format
    local DRIVE_FORCE = self.DRIVE_FORCE
    local vehicleMass = self.vehicleMass
    local v4 = tostring(self.isElectric)
    local numPowered = self.numPowered
    local TIRE_GRIP = self.TIRE_GRIP
    local _loadGripMul = self._loadGripMul
    local v5 = #self.wheels > 0 and v2 / #self.wheels or 0
    local ROLLING_RESIST = self.ROLLING_RESIST
    local MAX_SPEED = self.MAX_SPEED
    local MAX_REVERSE_SPEED = self.MAX_REVERSE_SPEED
    local FINAL_DRIVE = self.FINAL_DRIVE
    local v6 = table.concat(v3, ", ")

    _print(format("[Qhassis DEBUG] CONFIG  %s\n  Horsepower=%.0f  DRIVE_FORCE=%.0f  mass=%.0f (%.2f t)  effective hp/t=%.2f\n  electric=%s  numPowered=%d  TIRE_GRIP=%.2f  loadGripMul=%.2f (%.2f t/wheel)  ROLLING_RESIST=%.3f\n  MAX_SPEED=%.1f  MAX_REVERSE=%.1f  FINAL_DRIVE=%.3f\n  GEAR_RATIOS=[%s]  REDLINE=%.0f  IDLE=%.0f  PEAK_TORQUE=%.0f\n  P=%.0f (Horsepower*600)", FullName, v1, DRIVE_FORCE, vehicleMass, v2, v2 > 0 and v1 / v2 or 0, v4, numPowered, TIRE_GRIP, _loadGripMul, v5, ROLLING_RESIST, MAX_SPEED, MAX_REVERSE_SPEED, FINAL_DRIVE, v6, self.REDLINE_RPM, self.IDLE_RPM, self.PEAK_TORQUE_RPM, enginePower))
end

function u22:setup(a2) -- Line: 914; upvalues: u22 (val); types: self: table, a2: userdata
    self._chassis = a2
    local v1, v2 = self.suspension:setup(a2)
    self.body = v1
    self.wheels = v2

    self:_applyGearConfig(a2)

    self.suspension.vehicleMass = self.vehicleMass
    self.suspension.REF_GRAVITY = self.REF_GRAVITY

    self.suspension:updateSprings()
    self.suspension:refreshProxies()
    self:_calibrateFinalDrive()

    self.numPowered = 0

    for i, v in ipairs(self.wheels) do
        if v.powered then
            self.numPowered = self.numPowered + 1
        end
    end

    if self.numPowered == 0 then
        self.numPowered = 1
    end

    if not self.BRAKE_FORCE then
        local vehicleMass = if not (0 < self.vehicleMass) then
            self.body.AssemblyMass
        else
            self.vehicleMass
        self.BRAKE_FORCE = vehicleMass * self.REF_GRAVITY * self.BRAKE_MULT
    end

    self.BRAKE_FORCE = math.max(self.BRAKE_FORCE, 2 * self.DRIVE_FORCE)
    self._debugName = a2.Name

    if u22.DEBUG then
        self:_debugConfigDump(a2)
    end

    return self.body
end

function u22:init(a2) -- Line: 946; upvalues: u22 (val); types: self: table, a2: userdata
    self._chassis = a2
    local v1, v2 = self.suspension:init(a2)
    self.body = v1
    self.wheels = v2

    self:_applyGearConfig(a2)

    self.suspension.vehicleMass = self.vehicleMass
    self.suspension.REF_GRAVITY = self.REF_GRAVITY

    self.suspension:updateSprings()
    self.suspension:refreshProxies()
    self:_calibrateFinalDrive()

    self.numPowered = 0

    for i, v in ipairs(self.wheels) do
        if v.powered then
            self.numPowered = self.numPowered + 1
        end
    end

    if self.numPowered == 0 then
        self.numPowered = 1
    end

    local YawTorqueAtt = self.body:FindFirstChild("YawTorqueAtt")

    if not YawTorqueAtt then
        YawTorqueAtt = Instance.new("Attachment")
        YawTorqueAtt.Name = "YawTorqueAtt"
        YawTorqueAtt.Parent = self.body
    end

    local AlignOrientation = Instance.new("AlignOrientation")
    AlignOrientation.Name = "SteerAO"
    AlignOrientation.MaxTorque = 0
    AlignOrientation.MaxAngularVelocity = 30
    AlignOrientation.Responsiveness = 20
    AlignOrientation.Mode = Enum.OrientationAlignmentMode.OneAttachment
    AlignOrientation.AlignType = Enum.AlignType.PrimaryAxisPerpendicular
    AlignOrientation.PrimaryAxis = Vector3.new(1, 0, 0)
    AlignOrientation.CFrame = self.body.CFrame * CFrame.Angles(0, 1.5707963267948966, 0)
    AlignOrientation.Attachment0 = YawTorqueAtt
    AlignOrientation.Parent = self.body
    self._steerAO = AlignOrientation
    self._steerAOAtt = YawTorqueAtt
    self._steerAOTorque = 0
    local ParkBrakeAtt = self.body:FindFirstChild("ParkBrakeAtt")

    if not ParkBrakeAtt then
        ParkBrakeAtt = Instance.new("Attachment")
        ParkBrakeAtt.Name = "ParkBrakeAtt"
        ParkBrakeAtt.Parent = self.body
    end

    v1 = Instance.new("LinearVelocity")
    v1.Name = "ParkLV"
    v1.Attachment0 = ParkBrakeAtt
    v1.RelativeTo = Enum.ActuatorRelativeTo.World
    v1.VelocityConstraintMode = Enum.VelocityConstraintMode.Plane
    v1.PrimaryTangentAxis = Vector3.new(1, 0, 0)
    v1.SecondaryTangentAxis = Vector3.new(0, 0, 1)
    v1.PlaneVelocity = Vector2.zero
    v1.MaxForce = 0
    v1.ForceLimitMode = Enum.ForceLimitMode.Magnitude
    v1.Parent = self.body
    self._parkLV = v1
    self._parkAtt = ParkBrakeAtt
    self._parkEngaged = false
    self._parkStillTimer = 0

    if not self.BRAKE_FORCE then
        local vehicleMass = if not (0 < self.vehicleMass) then
            self.body.AssemblyMass
        else
            self.vehicleMass
        self.BRAKE_FORCE = vehicleMass * self.REF_GRAVITY * self.BRAKE_MULT
    end

    self.BRAKE_FORCE = math.max(self.BRAKE_FORCE, 2 * self.DRIVE_FORCE)
    self.float:init(a2, self.body, self)

    self._debugName = a2.Name

    if u22.DEBUG then
        self:_debugConfigDump(a2)
    end

    return self.body
end

function u22:_stepSubsteps(a2, a3, a4, a5, a6, a7, a8, a9, a10)
    -- Line: 1023
    -- upvalues: u22 (val), subAssist (val), subSlew (val), subLateralLaw (val), subTankCircle (val)
    -- upvalues: subWheeledCircle (val), subHoldLaw (val)
    -- types: self: table, a3: number, a4: number, a5: number, a6: vector, a7: vector, a8: vector, a9: number
    -- types: a10: number
    local J, Unit, X, X_2, X_3, Y, Y_2, Y_3, Z, Z_2, Z_3, _debug, accumLong, anchorR0, drive, fwd0, hullR0, long0, r0,
        right0, steerCur, steerCur_3, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18,
        v19, v20, v21, wd
    local body = self.body
    local v22 = self.yawInertia or 0
    local AssemblyAngularVelocity = body.AssemblyAngularVelocity
    local v23 = not (body.AssemblyMass < (1 / 0))
    local AssemblyLinearVelocity = body.AssemblyLinearVelocity
    local v24 = AssemblyLinearVelocity + (if not v23 then self._predDV else Vector3.new(0, 0, 0))
    local v25 = (AssemblyAngularVelocity:Dot(a8)) + (if not v23 then self._predDWYaw else 0)
    v23 = AssemblyAngularVelocity - a8 * AssemblyAngularVelocity:Dot(a8)
    local v26 = Vector3.new(0, 0, 0)

    if not self._parkEngaged then
        v1 = Vector3.new(0, -a10, 0)
        v26 = v1 - a8 * v1:Dot(a8)
    end

    v1 = self._subAOActive and self._steerAO and self._steerAOTorque or 0
    local _subYawCap = self._subYawCap
    local ref = if not _subYawCap then 0 else _subYawCap.ref
    local v27 = 0

    for i, v in ipairs(a2) do
        v.J = Vector3.new(0, 0, 0)
        v.accumLat = v.accumLat0
        v.accumLong = v.accumLong0
        v.latSum = 0
        v.driveSum = 0
        v.rightEnd = v.right0

        if v.isAck then
            v.steerCur = v.steerPrev
        end
    end

    local suspension = self.suspension
    local SuspensionClass = u22.SuspensionClass
    local v28 = math.max(suspension.STEER_TIME or 1, 0.001)
    local v29 = math.max(suspension.STEER_RETURN_TIME or 0.3, 0.001)
    local COUNTERSTEER_TIME_MULT = SuspensionClass.COUNTERSTEER_TIME_MULT
    local COUNTERSTEER_ARM_ANGLE = SuspensionClass.COUNTERSTEER_ARM_ANGLE
    local _subFwd = self._subFwd or body.CFrame.LookVector
    local v30 = 0
    local v31 = a3
    local v32, v33, v34, v35, v36, v37, v38, v39, v40 = a6, a7, a8, a2, a3, a4, a9, self, a5

    for i2 = 1, v31 do
        if i2 ~= 1 then
            v4 = v23

            if v30 ~= 0 then
                v5 = math.cos(v30)
                v6 = math.sin(v30)
                v4 = v4 * v5 + v34:Cross(v4) * v6 + v34 * ((v34:Dot(v4)) * (1 - v5))
            end

            v2 = v24
            v3 = v34 * v25 + v4
        else
            v2 = v32
            v3 = v33
        end

        v4 = v30 ~= 0
        v5 = 1
        v6 = 0
        v7 = 0

        if v4 then
            v5 = math.cos(v30)
            v6 = math.sin(v30)
            v7 = 1 - v5
        end

        v8 = _subFwd

        if v4 then
            v8 = _subFwd * v5 + v34:Cross(_subFwd) * v6 + v34 * (v34:Dot(_subFwd) * v7)
        end

        v9 = false

        for i3, j in ipairs(v35) do
            if j.isAck then
                anchorR0 = j.anchorR0

                if v4 then
                    anchorR0 = anchorR0 * v5 + v34:Cross(anchorR0) * v6
                        + v34 * (v34:Dot(anchorR0) * v7)
                end

                v11 = v2 + v3:Cross(anchorR0)
                v11 = v11 - v34 * v11:Dot(v34)

                if 2 < (v11:Dot(v8)) then
                    Unit = v11.Unit

                    if COUNTERSTEER_ARM_ANGLE
                        < math.abs((math.atan2((v8:Cross(Unit)):Dot(v34), (v8:Dot(Unit)))) - j.steerCur) then
                        v9 = true
                    end
                end

                j.velAngle = 0
            end
        end

        v9 = math.max(v28 * (if not v9 then 1 else COUNTERSTEER_TIME_MULT), 0.001)
        v10 = math.max(v29 * v8, 0.001)

        for i4, k in ipairs(v35) do
            if k.isAck then
                v8 = subAssist(k.tgtBase, k.velAngle, k.isRear, k.fullLock, COUNTERSTEER_ARM_ANGLE)
                steerCur = k.steerCur
                v13 = k.fullLock / v9
                v14 = k.fullLock / v10
                k.steerCur = subSlew(steerCur, v8, v13, v14, v37)
            end
        end

        v10 = Vector3.new(0, 0, 0)
        v9 = 0

        for i5, n in ipairs(v35) do
            r0 = n.r0
            fwd0 = n.fwd0
            right0 = n.right0
            long0 = n.long0
            hullR0 = n.hullR0

            if v4 then
                r0 = r0 * v5 + v34:Cross(r0) * v6 + v34 * (v34:Dot(r0) * v7)
                fwd0 = fwd0 * v5 + v34:Cross(fwd0) * v6 + v34 * (v34:Dot(fwd0) * v7)
                right0 = right0 * v5 + v34:Cross(right0) * v6
                    + v34 * (v34:Dot(right0) * v7)
                long0 = long0 * v5 + v34:Cross(long0) * v6 + v34 * (v34:Dot(long0) * v7)
                hullR0 = hullR0 * v5 + v34:Cross(hullR0) * v6
                    + v34 * (v34:Dot(hullR0) * v7)
            end

            v15 = if not n.isAck then 0 else n.steerCur - n.steerNew

            if v15 ~= 0 then
                v16 = math.cos(v15)
                v17 = math.sin(v15)
                v18 = fwd0 * v16 - right0 * v17
                right0 = right0 * v16 + fwd0 * v17

                if n.longIsWheel then
                    long0 = v18
                end
            end

            v15 = v2 + v3:Cross(r0)
            v16 = v15:Dot(right0)
            v17 = v15:Dot(fwd0)
            v18, v19 = subLateralLaw(n, v16, n.accumLat, v37)

            if n.escOn and v18 ~= 0 then
                v15 = v3:Dot(v34)
                v12 = (math.abs(v15)) - n.escYawThresh

                if v12 > 0 then
                    v20 = (r0:Cross(right0)):Dot(v34) * v18 * v15

                    if v20 > 0 then
                        v20 = 1 - (math.clamp(v12 / 0.2617993877991494, 0, 1)) * n.escLatMul
                        v18 = v18 * v20
                        v19 = v19 * v20
                    end
                end
            end

            n.accumLat = v19
            drive = n.drive

            if not n.isTank then
                v20, v21 = subWheeledCircle(n, v16, v18)
            else
                v20, v21 = subTankCircle(n, v16, v18)
            end

            v19 = v20
            v18 = v21 * n.lowFade
            v16 = -v17 * n.rr / (1 + n.rrRate * v37)
            v20, v21 = subHoldLaw(n, v17, n.accumLong, v37)
            n.accumLong = v21
            v21 = long0 * (v19 + v16 + n.ffLong + v20) + right0 * v18
                + hullR0 * n.ffLat
            n.J = n.J + v21 * v37
            n.latSum = n.latSum + v18
            n.driveSum = n.driveSum + v19
            n.rightEnd = right0
            v10 = v10 + v21
            v9 = v9 + (r0:Cross(v21)):Dot(v34)
        end

        if i2 < v36 then
            v24 = v24 + ((v10 - v34 * v10:Dot(v34)) / v38 + v26) * v37

            if v22 > 0 then
                v25 = v25 + v9 / v22 * v37

                if v1 > 0 then
                    v7 = v1 * v37 / v22
                    v25 = v25 - math.clamp(v25, -v7, v7)
                end

                if _subYawCap then
                    v6 = v25
                    v5 = (math.abs(ref)) + _subYawCap.accel * v37

                    if v5 < math.abs(v25) then
                        v4 = math.sign(v25) * v5
                        v27 = v27 + (v4 - v25) * v22
                        v25 = v4
                    end

                    ref = v25

                    if _subYawCap.maxRate < (math.abs(v6)) then
                        v5 = -(v6 - (math.sign(v6)) * _subYawCap.maxRate)
                            * _subYawCap.crudeI
                        v27 = v27 + v5
                        v25 = v25 + v5 / v22
                    end
                end
            end

            v30 = v30 + v25 * v37
        end
    end

    local _parkResetStep = v39._parkResetStep

    for i6, m in ipairs(v35) do
        wd = m.wd

        if m.isAck then
            steerCur_3 = m.steerCur
            v4 = false

            if steerCur_3 == steerCur_3 then
                v4 = false

                if steerCur_3 > (-1 / 0) then
                    v4 = steerCur_3 < (1 / 0)
                end
            end

            if v4 then
                wd.currentSteer = m.steerCur
                wd._steerAngle = m.steerCur
            end
        end

        if not _parkResetStep then
            v29 = m.rightEnd * m.accumLat
            X = v29.X
            v5 = false

            if X == X then
                v5 = false

                if X > (-1 / 0) then
                    v5 = X < (1 / 0)
                end
            end

            if v5 then
                Y = v29.Y
                v5 = false

                if Y == Y then
                    v5 = false

                    if Y > (-1 / 0) then
                        v5 = Y < (1 / 0)
                    end
                end

                if v5 then
                    Z = v29.Z
                    v5 = false

                    if Z == Z then
                        v5 = false

                        if Z > (-1 / 0) then
                            v5 = Z < (1 / 0)
                        end
                    end
                end
            end

            wd._accumLatVec = if not v5 then Vector3.new(0, 0, 0) else v29
            accumLong = m.accumLong
            v5 = false

            if accumLong == accumLong then
                v5 = false

                if accumLong > (-1 / 0) then
                    v5 = accumLong < (1 / 0)
                end
            end

            wd._accumLongForce = if not v5 then 0 else m.accumLong
        end

        _debug = wd._debug

        if _debug then
            _debug.latForce = m.latSum / v36

            if m.isTank then
                _debug.driveForce = m.driveSum / v36
            end
        end

        if not wd.vecForce then
            J = m.J
            X_3 = J.X
            v4 = false

            if X_3 == X_3 then
                v4 = false

                if X_3 > (-1 / 0) then
                    v4 = X_3 < (1 / 0)
                end
            end

            if v4 then
                Y_3 = J.Y
                v4 = false

                if Y_3 == Y_3 then
                    v4 = false

                    if Y_3 > (-1 / 0) then
                        v4 = Y_3 < (1 / 0)
                    end
                end

                if v4 then
                    Z_3 = J.Z
                    v4 = false

                    if Z_3 == Z_3 then
                        v4 = false

                        if Z_3 > (-1 / 0) then
                            v4 = Z_3 < (1 / 0)
                        end
                    end
                end
            end

            if v4 then
                body:ApplyImpulseAtPosition(m.J, m.contactPos)
            end
        else
            v28 = m.J / v40
            X_2 = v28.X
            v4 = false

            if X_2 == X_2 then
                v4 = false

                if X_2 > (-1 / 0) then
                    v4 = X_2 < (1 / 0)
                end
            end

            if v4 then
                Y_2 = v28.Y
                v4 = false

                if Y_2 == Y_2 then
                    v4 = false

                    if Y_2 > (-1 / 0) then
                        v4 = Y_2 < (1 / 0)
                    end
                end

                if v4 then
                    Z_2 = v28.Z
                    v4 = false

                    if Z_2 == Z_2 then
                        v4 = false

                        if Z_2 > (-1 / 0) then
                            v4 = Z_2 < (1 / 0)
                        end
                    end
                end
            end

            if not v4 then
                v28 = Vector3.new(0, 0, 0)
            end

            wd.vecForce.Force = v28
            v39._oscNetYawTorque = v39._oscNetYawTorque + (v28:Cross(m.r0)):Dot(v34)
        end
    end

    if _subYawCap then
        v31 = false

        if ref == ref then
            v31 = false

            if ref > (-1 / 0) then
                v31 = ref < (1 / 0)
            end
        end

        if v31 then
            v39._yawCapped = ref
        end
    end

    if v27 ~= 0 then
        v31 = false

        if v27 == v27 then
            v31 = false

            if v27 > (-1 / 0) then
                v31 = v27 < (1 / 0)
            end
        end

        if v31 then
            local _yawLimTorque = v39._yawLimTorque

            if not _yawLimTorque then
                local v41 = body:FindFirstChild("YawTorqueAtt")

                if not v41 then
                    v41 = Instance.new("Attachment")
                    v41.Name = "YawTorqueAtt"
                    v41.Parent = body
                end

                _yawLimTorque = Instance.new("Torque")
                _yawLimTorque.Name = "SubstepYawCap"
                _yawLimTorque.RelativeTo = Enum.ActuatorRelativeTo.World
                _yawLimTorque.Attachment0 = v41
                _yawLimTorque.Parent = body
                v39._yawLimTorque = _yawLimTorque
            end

            _yawLimTorque.Torque = v34 * (v27 / v40)
        end
    end
end

function u22:step(a2, a3, a4)
    -- Line: 1252
    -- upvalues: Players (val), u22 (val), subLateralLaw (val), u94 (val), u23 (val), subHoldLaw (val)
    -- types: self: table, a2: number, a3: number?, a4: number?
    local AssemblyAngularVelocity, AssemblyCenterOfMass, AssemblyLinearVelocity, AssemblyMass, CFrame_2, EngineOn,
        Gravity, LocalPlayer, LookVector, MAX_REVERSE_SPEED, PlayerGui, RightVector, UpVector, _accelEMA, _brakeRamp,
        _brakeRamp_2, _loadGripMul, _qtuneSpeed, _simClock, _subWheels, body, engine, numPowered, repairing, speed,
        suspension, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21,
        v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43,
        v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55, v56, v57, v58, v59, v60, v61, v62, v63, v64, v65,
        v66, v67, v68, v69, v70, v71, v72, v73, v74, v75, v76, v77, v78, v79, v80, v81, v82, v83, v84, v85,
        vehicleMass, wheels
    local dispatch = 0

    while true do
        if dispatch < 714 then
            if dispatch < 86 then
                if dispatch < 41 then
                    if dispatch < 20 then
                        if dispatch < 10 then
                            if dispatch < 5 then
                                if dispatch < 2 then
                                    if dispatch < 1 then
                                        dispatch = if not shared.qfly then 5 else 1
                                    else
                                        self:clearForces()

                                        dispatch = if not self._parkLV then 4 else 2
                                    end
                                elseif dispatch < 3 then
                                    dispatch = if self._parkLV.MaxForce == 0 then 4 else 3
                                else
                                    if not (dispatch < 4) then
                                        self._parkEngaged = false
                                        self._parkStillTimer = 0
                                        self.groundedRatio = 0

                                        return 0, 0
                                    end

                                    self._parkLV.MaxForce = 0
                                    dispatch = 4
                                end
                            elseif dispatch < 7 then
                                if dispatch < 6 then
                                    v12 = a3 or 0
                                    v23 = a4 or 0
                                    v34 = v23
                                    Gravity = workspace.Gravity
                                    v55 = false
                                    dispatch = if not self._chassis then 10 else 6
                                else
                                    EngineOn = self._chassis:FindFirstChild("EngineOn")
                                    dispatch = if not EngineOn then 10 else 7
                                end
                            elseif dispatch < 8 then
                                dispatch = if not EngineOn:IsA("BoolValue") then 10 else 8
                            elseif dispatch < 9 then
                                dispatch = if EngineOn.Value then 10 else 9
                            else
                                v55 = true
                                dispatch = 10
                            end
                        elseif dispatch < 15 then
                            if dispatch < 12 then
                                if dispatch < 11 then
                                    repairing = true
                                    dispatch = if shared.driverMult == 0 then 26 else 11
                                else
                                    repairing = true
                                    dispatch = if shared.transMult == 0 then 26 else 12
                                end
                            elseif dispatch < 13 then
                                dispatch = if not self._chassis then 14 else 13
                            elseif dispatch < 14 then
                                repairing = true
                                dispatch = if self._chassis:GetAttribute("Dead") == true then 26 else 14
                            else
                                repairing = shared.repairing
                                dispatch = if repairing then 26 else 15
                            end
                        elseif dispatch < 17 then
                            if dispatch < 16 then
                                repairing = true
                                dispatch = if 0 < (shared.otherRepairing or 0) then 26 else 16
                            else
                                LocalPlayer = Players.LocalPlayer
                                PlayerGui = LocalPlayer
                                dispatch = if not PlayerGui then 18 else 17
                            end
                        elseif dispatch < 18 then
                            PlayerGui = LocalPlayer:FindFirstChild("PlayerGui")
                            dispatch = 18
                        elseif dispatch < 19 then
                            v77 = PlayerGui
                            dispatch = if not v77 then 20 else 19
                        else
                            v77 = PlayerGui:FindFirstChild("ownNotif")
                            dispatch = 20
                        end
                    elseif dispatch < 30 then
                        if dispatch < 25 then
                            if dispatch < 22 then
                                if dispatch < 21 then
                                    repairing = false
                                    dispatch = if v77 == nil then 24 else 21
                                else
                                    dispatch = if v77:FindFirstChild("UnOtherRepairLabel") ~= nil then 23 else 22
                                end
                            elseif dispatch < 23 then
                                repairing = false
                                dispatch = 24
                            elseif dispatch < 24 then
                                repairing = true
                                dispatch = 24
                            else
                                dispatch = if repairing then 26 else 25
                            end
                        elseif dispatch < 27 then
                            if dispatch < 26 then
                                repairing = v55
                                dispatch = 26
                            else
                                dispatch = if not repairing then 28 else 27
                            end
                        elseif dispatch < 28 then
                            v12 = 0
                            v23 = 0
                            dispatch = 28
                        elseif dispatch < 29 then
                            _qtuneSpeed = self._qtuneSpeed
                            dispatch = if not shared.qtune then 30 else 29
                        else
                            speed = shared.qtune.speed
                            dispatch = if speed then 31 else 30
                        end
                    elseif dispatch < 35 then
                        if dispatch < 32 then
                            if dispatch < 31 then
                                speed = 1
                                dispatch = 31
                            else
                                dispatch = if _qtuneSpeed == speed then 33 else 32
                            end
                        elseif dispatch < 33 then
                            self:_calibrateFinalDrive()

                            dispatch = 33
                        elseif dispatch < 34 then
                            v85 = shared.engineMult or 1
                            dispatch = if not shared.qtune then 35 else 34
                        else
                            engine = shared.qtune.engine
                            dispatch = if engine then 36 else 35
                        end
                    elseif dispatch < 38 then
                        if dispatch < 36 then
                            engine = 1
                            dispatch = 36
                        elseif dispatch < 37 then
                            v77 = v85 * engine
                            dispatch = if not (v77 <= 0) then 38 else 37
                        else
                            v85 = 0
                            dispatch = 39
                        end
                    elseif dispatch < 39 then
                        v85 = 0.25 + 0.75 * v77
                        dispatch = 39
                    elseif dispatch < 40 then
                        dispatch = if not v55 then 41 else 40
                    else
                        v85 = 0
                        dispatch = 41
                    end
                elseif dispatch < 65 then
                    if dispatch < 51 then
                        if dispatch < 46 then
                            if dispatch < 43 then
                                dispatch = if dispatch < 42 then
                                    if not self.hullAimTurn then 44 else 42
                                else
                                    if not ((math.abs(v23)) < 0.01) then 44 else 43
                            elseif dispatch < 44 then
                                v23 = math.clamp(self.hullAimTurn, -1, 1)
                                dispatch = 44
                            elseif dispatch < 45 then
                                self._simClock = (self._simClock or 1000) + a2
                                _simClock = self._simClock
                                self._predDV = Vector3.new(0, 0, 0)
                                self._predDWYaw = 0
                                self._subPending = false
                                self._subYawCap = nil
                                self._parkResetStep = false
                                self._subAOActive = false
                                dispatch = if not self._yawLimTorque then 47 else 45
                            else
                                dispatch = if self._yawLimTorque.Torque
                                    == Vector3.new(0, 0, 0) then
                                    47
                                else
                                    46
                            end
                        elseif dispatch < 48 then
                            if dispatch < 47 then
                                self._yawLimTorque.Torque = Vector3.new(0, 0, 0)
                                dispatch = 47
                            else
                                self._shiftTimer = math.max((self._shiftTimer or 0) - a2, 0)
                                self._oscNetYawTorque = 0
                                self._oscYawCtl = "-"
                                self._oscSpinCapHit = false
                                body = self.body
                                wheels = self.wheels
                                suspension = self.suspension
                                self._yawInertiaTimer = (self._yawInertiaTimer or 0) + a2
                                dispatch = if self.yawInertia == nil then 50 else 48
                            end
                        elseif dispatch < 49 then
                            dispatch = if self.yawInertia <= 0 then 50 else 49
                        elseif dispatch < 50 then
                            dispatch = if not (2 <= self._yawInertiaTimer) then 51 else 50
                        else
                            self._yawInertiaTimer = 0
                            self.yawInertia = self:_computeYawInertia()
                            dispatch = 51
                        end
                    elseif dispatch < 59 then
                        if dispatch < 53 then
                            if dispatch < 52 then
                                debug.profilebegin("qhassis.suspension")

                                v4, v5 = suspension:step(a2, v23, self.TIRE_GRIP * self._loadGripMul, v12, self.MAX_SPEED)
                                debug.profileend()
                                debug.profilebegin("qhassis.forces")

                                dispatch = if not (body.CFrame.UpVector.Y < 0.2) then 53 else 52
                            else
                                v12 = 0
                                v23 = 0
                                dispatch = 53
                            end
                        elseif dispatch < 57 then
                            v6 = math.abs(v23)
                            local dispatchExit = nil

                            for i8, i52 in ipairs(wheels) do
                                local dispatch2 = 54

                                while true do
                                    if not (dispatch2 < 55) then
                                        i52.vecForce.Force = Vector3.new(0, 0, 0)
                                        break
                                    end

                                    if not i52.vecForce then
                                        break
                                    else
                                        dispatch2 = 55
                                    end
                                end

                                if dispatchExit then
                                    break
                                end
                            end

                            dispatch = 57
                        elseif dispatch < 58 then
                            dispatch = if not (v4 > 0) then 668 else 58
                        else
                            CFrame_2 = body.CFrame
                            AssemblyLinearVelocity = body.AssemblyLinearVelocity
                            AssemblyAngularVelocity = body.AssemblyAngularVelocity
                            AssemblyCenterOfMass = body.AssemblyCenterOfMass
                            dispatch = if not (0 < self.vehicleMass) then 60 else 59
                        end
                    elseif dispatch < 62 then
                        if dispatch < 60 then
                            vehicleMass = self.vehicleMass
                            dispatch = 61
                        elseif dispatch < 61 then
                            vehicleMass = body.AssemblyMass
                            dispatch = 61
                        else
                            AssemblyMass = body.AssemblyMass
                            dispatch = if AssemblyMass < (1 / 0) then 63 else 62
                        end
                    elseif dispatch < 63 then
                        v15 = false
                        dispatch = 64
                    elseif dispatch < 64 then
                        v15 = true
                        dispatch = 64
                    else
                        v14 = not v15
                        dispatch = if v14 then 66 else 65
                    end
                elseif dispatch < 75 then
                    if dispatch < 70 then
                        if dispatch < 67 then
                            if dispatch < 66 then
                                dispatch = if AssemblyMass > 0 then 67 else 66
                            else
                                AssemblyMass = vehicleMass
                                dispatch = 67
                            end
                        elseif dispatch < 68 then
                            UpVector = CFrame_2.UpVector
                            LookVector = CFrame_2.LookVector
                            RightVector = CFrame_2.RightVector
                            v18 = #wheels
                            v19 = vehicleMass / v18
                            v20 = Vector3.new(0, -v19 * Gravity, 0)
                            _loadGripMul = self._loadGripMul
                            dispatch = if not v14 then 69 else 68
                        else
                            v22 = if dispatch < 69 then
                                1
                            else
                                math.clamp(math.floor(a2 / u22.SUBSTEP_DT + 0.5), 1, u22.SUBSTEP_MAX)
                            dispatch = 70
                        end
                    elseif dispatch < 72 then
                        if dispatch < 71 then
                            v14 = a2 / v22
                            v24 = (v22 + 1) / (v22 * 2)
                            _subWheels = self._subWheels
                            dispatch = if _subWheels then 72 else 71
                        else
                            _subWheels = {}
                            self._subWheels = _subWheels
                            dispatch = 72
                        end
                    elseif dispatch < 73 then
                        table.clear(_subWheels)

                        v26 = self.REF_GRAVITY / math.max(Gravity, 1)
                        v27 = AssemblyLinearVelocity:Dot(LookVector)
                        dispatch = if not (0 < self.vehicleMass) then 74 else 73
                    else
                        v28 = if dispatch < 74 then
                            self.DRIVE_FORCE * 10 / self.vehicleMass
                        else
                            0
                        dispatch = 75
                    end
                elseif dispatch < 80 then
                    if dispatch < 77 then
                        if dispatch < 76 then
                            v29 = math.max(v28 * self.ACCEL_PER_HPT, 0.5)
                            v28 = (v27 - (self._prevFwdSpeed or v27)) / math.max(a2, 0.001)
                            self._prevFwdSpeed = v27
                            self._accelEMA = (self._accelEMA or 0)
                                + (v28 - (self._accelEMA or 0))
                                    * (1 - (1 - math.clamp(v14 / 0.1, 0, 1)) ^ v22)
                            _accelEMA = self._accelEMA
                            dispatch = if not (v27 < 0) then 77 else 76
                        else
                            v31 = -1
                            dispatch = 78
                        end
                    elseif dispatch < 78 then
                        v31 = 1
                        dispatch = 78
                    elseif dispatch < 79 then
                        v31 = _accelEMA * v31 - v29
                        v30 = v31 / (math.max(v29, 0.1))
                        self._accelTrim = math.clamp((self._accelTrim or 0) + v30 * u22.ACCEL_LIMIT_GAIN * a2, 0, 1)
                        self._accelScale = 1 - self._accelTrim
                        v28 = repairing
                        dispatch = if v28 then 87 else 79
                    else
                        dispatch = if not (v27 > 1) then 82 else 80
                    end
                elseif dispatch < 83 then
                    if dispatch < 81 then
                        dispatch = if not (v12 < -0.01) then 82 else 81
                    elseif dispatch < 82 then
                        v28 = true
                        dispatch = if 1 <= self.currentGear then 87 else 82
                    else
                        v28 = false
                        dispatch = if not (v27 < -1) then 87 else 83
                    end
                elseif dispatch < 84 then
                    v28 = false
                    dispatch = if not (v12 > 0.01) then 87 else 84
                elseif dispatch < 85 then
                    dispatch = if self.currentGear < 0 then 86 else 85
                else
                    v28 = false
                    dispatch = 87
                end
            elseif dispatch < 141 then
                if dispatch < 109 then
                    if dispatch < 98 then
                        if dispatch < 93 then
                            if dispatch < 88 then
                                if dispatch < 87 then
                                    v28 = true
                                    dispatch = 87
                                else
                                    self._isBraking = v28
                                    _brakeRamp = self._brakeRamp
                                    dispatch = if not v28 then 89 else 88
                                end
                            elseif dispatch < 89 then
                                self._brakeRamp = math.min(self._brakeRamp + a2 / 0.4, 1)
                                dispatch = 94
                            elseif dispatch < 90 then
                                dispatch = if not (0 < self._brakeRamp) then 93 else 90
                            else
                                local dispatchExit2 = nil

                                for i9, i62 in ipairs(wheels) do
                                    local dispatch3 = 91

                                    while true do
                                        i62.currentRegenMul = 1
                                        i62.currentThrottle = 0
                                        break
                                    end

                                    if dispatchExit2 then
                                        break
                                    end
                                end

                                dispatch = 93
                            end
                        elseif dispatch < 95 then
                            if dispatch < 94 then
                                self._brakeRamp = 0
                                dispatch = 94
                            else
                                dispatch = if not v28 then 96 else 95
                            end
                        elseif dispatch < 96 then
                            _brakeRamp_2 = _brakeRamp + (self._brakeRamp - _brakeRamp) * v24
                            dispatch = 97
                        elseif dispatch < 97 then
                            _brakeRamp_2 = self._brakeRamp
                            dispatch = 97
                        else
                            v29 = false
                            dispatch = if not v28 then 111 else 98
                        end
                    elseif dispatch < 103 then
                        if dispatch < 100 then
                            dispatch = if dispatch < 99 then
                                if v27 == 0 then 111 else 99
                            else
                                if self.cruiseActive then 111 else 100
                        elseif dispatch < 101 then
                            v31 = math.abs(v27)
                            dispatch = if not (v27 < 0) then 102 else 101
                        else
                            MAX_REVERSE_SPEED = if dispatch < 102 then
                                self.MAX_REVERSE_SPEED
                            else
                                self.MAX_SPEED
                            dispatch = 103
                        end
                    elseif dispatch < 106 then
                        if dispatch < 104 then
                            v33 = math.min(u22.BRAKE_STEER_ASSIST_SPEED, MAX_REVERSE_SPEED * 0.6)
                            v35 = math.min(v33 + u22.BRAKE_STEER_ASSIST_HYST, MAX_REVERSE_SPEED)
                            dispatch = if not self._brakeSteerAssistOn then 108 else 104
                        elseif dispatch < 105 then
                            dispatch = if v31 < v35 then 106 else 105
                        else
                            v29 = false
                            dispatch = 107
                        end
                    elseif dispatch < 107 then
                        v29 = true
                        dispatch = 107
                    else
                        dispatch = if dispatch < 108 then 111 else if v31 < v33 then 110 else 109
                    end
                elseif dispatch < 126 then
                    if dispatch < 114 then
                        if dispatch < 111 then
                            v29 = not (dispatch < 110)
                            dispatch = 111
                        elseif dispatch < 112 then
                            self._brakeSteerAssistOn = v29
                            dispatch = if not v29 then 113 else 112
                        else
                            v31 = if dispatch < 113 then 1 else 0
                            dispatch = 114
                        end
                    elseif dispatch < 116 then
                        if dispatch < 115 then
                            v29 = a2 / math.max(u22.BRAKE_STEER_ASSIST_RAMP, 0.001)
                            self._brakeAssistRamp = self._brakeAssistRamp
                                + math.clamp(v31 - self._brakeAssistRamp, -v29, v29)
                            dispatch = if v27 < -u22.STANDSTILL_REVERSE_SPEED then 116 else 115
                        else
                            v32 = false
                            dispatch = 117
                        end
                    elseif dispatch < 117 then
                        v32 = true
                        dispatch = 117
                    elseif dispatch < 125 then
                        self._standstillReverse = v32
                        numPowered = 0
                        v29 = 0
                        v32 = 0
                        local dispatchExit3 = nil
                        v1, v2 = self, a2

                        for i10, i72 in ipairs(wheels) do
                            local dispatch4 = 118

                            while true do
                                if dispatch4 < 121 then
                                    if dispatch4 < 119 then
                                        if not i72._grounded then
                                            break
                                        else
                                            dispatch4 = 119
                                        end
                                    elseif dispatch4 < 120 then
                                        v29 = v29 + 1
                                        dispatch4 = if not i72.powered then 122 else 120
                                    else
                                        dispatch4 = if i72.steerMode ~= "Tank" then 122 else 121
                                    end
                                elseif dispatch4 < 122 then
                                    numPowered = numPowered + 1
                                    dispatch4 = 122
                                else
                                    if not (dispatch4 < 123) then
                                        v32 = v32 + 1
                                        break
                                    end

                                    if not i72.isRear then
                                        break
                                    else
                                        dispatch4 = 123
                                    end
                                end
                            end

                            if dispatchExit3 then
                                break
                            end
                        end

                        dispatch = 125
                    else
                        dispatch = if numPowered ~= 0 then 127 else 126
                    end
                elseif dispatch < 131 then
                    if dispatch < 128 then
                        if dispatch < 127 then
                            numPowered = v1.numPowered
                            dispatch = 127
                        else
                            dispatch = if v29 ~= 0 then 129 else 128
                        end
                    elseif dispatch < 129 then
                        v29 = v18
                        dispatch = 129
                    elseif dispatch < 130 then
                        dispatch = if not (v6 > 0.01) then 131 else 130
                    else
                        v18 = math.sign(v23)
                        dispatch = 132
                    end
                elseif dispatch < 134 then
                    if dispatch < 132 then
                        v18 = 0
                        dispatch = 132
                    else
                        dispatch = if dispatch < 133 then
                            if v1._lastSteerSign == 0 then 135 else 133
                        else
                            if v18 == v1._lastSteerSign then 135 else 134
                    end
                elseif dispatch < 135 then
                    v1._equalizeTime = 0.15
                    dispatch = 135
                elseif dispatch < 136 then
                    v1._lastSteerSign = v18
                    dispatch = if not (0 < v1._equalizeTime) then 147 else 136
                else
                    v1._equalizeTime = math.max(v1._equalizeTime - v2, 0)
                    v33 = 0
                    v35 = 0
                    v36 = 0
                    local dispatchExit4 = nil

                    for i11, i82 in ipairs(wheels) do
                        local dispatch5 = 137

                        while true do
                            if not (dispatch5 < 138) then
                                if not (dispatch5 < 139) then
                                    v33 = v33 + i82.currentThrottle
                                    v35 = v35 + i82.currentRegenMul
                                    v36 = v36 + 1
                                    break
                                end

                                if not i82.powered then
                                    break
                                else
                                    dispatch5 = 139
                                end
                            elseif i82.steerMode ~= "Tank" then
                                break
                            else
                                dispatch5 = 138
                            end
                        end

                        if dispatchExit4 then
                            break
                        end
                    end

                    dispatch = 141
                end
            elseif dispatch < 690 then
                if dispatch < 676 then
                    if dispatch < 668 then
                        if dispatch < 147 then
                            if dispatch < 142 then
                                dispatch = if not (v36 > 0) then 147 else 142
                            else
                                v33 = v33 / v36
                                v35 = v35 / v36
                                v18 = math.clamp(v2 / 0.05, 0, 1)
                                local dispatchExit5 = nil

                                for i12, i92 in ipairs(wheels) do
                                    local dispatch6 = 143

                                    while true do
                                        if not (dispatch6 < 144) then
                                            if not (dispatch6 < 145) then
                                                i92.currentThrottle = i92.currentThrottle
                                                    + (v33 - i92.currentThrottle) * v18
                                                i92.currentRegenMul = i92.currentRegenMul
                                                    + (v35 - i92.currentRegenMul) * v18
                                                break
                                            end

                                            if not i92.powered then
                                                break
                                            else
                                                dispatch6 = 145
                                            end
                                        elseif i92.steerMode ~= "Tank" then
                                            break
                                        else
                                            dispatch6 = 144
                                        end
                                    end

                                    if dispatchExit5 then
                                        break
                                    end
                                end

                                if not dispatchExit5 then end

                                dispatch = 147
                            end
                        elseif dispatch < 666 then
                            local dispatchExit6 = nil

                            for i13, i102 in ipairs(wheels) do
                                local dispatch7 = 148

                                while true do
                                    if dispatch7 < 402 then
                                        if dispatch7 < 275 then
                                            if dispatch7 < 211 then
                                                if dispatch7 < 179 then
                                                    if dispatch7 < 163 then
                                                        if dispatch7 < 155 then
                                                            if dispatch7 < 151 then
                                                                if dispatch7 < 149 then
                                                                    dispatch7 = if i102._grounded then
                                                                        150
                                                                    else
                                                                        149
                                                                elseif dispatch7 < 150 then
                                                                    i102._accumLatVec = Vector3.new(0, 0, 0)
                                                                    dispatch7 = 150
                                                                elseif not i102._grounded then
                                                                    break
                                                                else
                                                                    dispatch7 = 151
                                                                end
                                                            elseif dispatch7 < 153 then
                                                                if dispatch7 < 152 then
                                                                    v38 = i102._contactPos
                                                                    dispatch7 = if i102.steerMode
                                                                        == "Tank" then
                                                                        153
                                                                    else
                                                                        152
                                                                else
                                                                    v39 = false
                                                                    dispatch7 = 154
                                                                end
                                                            elseif dispatch7 < 154 then
                                                                v39 = true
                                                                dispatch7 = 154
                                                            else
                                                                dispatch7 = if i102.steerMode
                                                                    == "Ackermann" then
                                                                    156
                                                                else
                                                                    155
                                                            end
                                                        elseif dispatch7 < 159 then
                                                            if dispatch7 < 157 then
                                                                v40 = not (dispatch7 < 156)
                                                                dispatch7 = 157
                                                            elseif dispatch7 < 158 then
                                                                v41 = AssemblyLinearVelocity
                                                                    + AssemblyAngularVelocity:Cross(v38 - AssemblyCenterOfMass)
                                                                v42 = LookVector
                                                                v43 = RightVector
                                                                dispatch7 = if not v40 then 160 else 158
                                                            else
                                                                dispatch7 = if i102._steerAngle == 0 then
                                                                    160
                                                                else
                                                                    159
                                                            end
                                                        elseif not (dispatch7 < 161) then
                                                            dispatch7 = if dispatch7 < 162 then
                                                                if not (0.01 < v45.Magnitude) then
                                                                    169
                                                                else
                                                                    162
                                                            else
                                                                if not (0.1 < v45.Y) then 169 else 163
                                                        elseif dispatch7 < 160 then
                                                            v45 = math.cos(i102._steerAngle)
                                                            v46 = math.sin(i102._steerAngle)
                                                            v42 = LookVector * v45 - RightVector * v46
                                                            v43 = LookVector * v46 + RightVector * v45
                                                            dispatch7 = 160
                                                        else
                                                            v45 = i102._hitNormal
                                                            dispatch7 = if not v45 then 169 else 161
                                                        end
                                                    elseif dispatch7 < 171 then
                                                        if dispatch7 < 167 then
                                                            if dispatch7 < 165 then
                                                                if dispatch7 < 164 then
                                                                    v43 = v43 - v45 * v43:Dot(v45)
                                                                    dispatch7 = if not (0.01
                                                                        < v43.Magnitude) then
                                                                        165
                                                                    else
                                                                        164
                                                                else
                                                                    v43 = v43.Unit
                                                                    dispatch7 = 166
                                                                end
                                                            elseif dispatch7 < 166 then
                                                                v43 = RightVector
                                                                dispatch7 = 166
                                                            else
                                                                v42 = v42 - v45 * v42:Dot(v45)
                                                                dispatch7 = if not (0.01 < v42.Magnitude) then
                                                                    168
                                                                else
                                                                    167
                                                            end
                                                        elseif not (dispatch7 < 169) then
                                                            dispatch7 = if dispatch7 < 170 then
                                                                if not i102._lastHitNormal then 173 else 170
                                                            else
                                                                if not v45 then 173 else 171
                                                        else
                                                            v42 = if dispatch7 < 168 then
                                                                v42.Unit
                                                            else
                                                                LookVector
                                                            dispatch7 = 169
                                                        end
                                                    elseif dispatch7 < 175 then
                                                        if dispatch7 < 173 then
                                                            if dispatch7 < 172 then
                                                                dispatch7 = if not ((v45:Dot(i102._lastHitNormal))
                                                                    < 0.95) then
                                                                    173
                                                                else
                                                                    172
                                                            else
                                                                i102._accumLatVec = Vector3.new(0, 0, 0)
                                                                dispatch7 = 173
                                                            end
                                                        elseif dispatch7 < 174 then
                                                            i102._lastHitNormal = v45
                                                            v46 = v41:Dot(v43)
                                                            v47 = v41:Dot(v42)
                                                            v48 = v1.TIRE_GRIP
                                                            dispatch7 = if not i102._hitPart then 176 else 174
                                                        else
                                                            v49 = i102._hitPart.CurrentPhysicalProperties
                                                            dispatch7 = if not v49 then 176 else 175
                                                        end
                                                    elseif dispatch7 < 177 then
                                                        if dispatch7 < 176 then
                                                            v50 = v49.FrictionWeight
                                                            v51 = v49.Friction
                                                            v48 = (v1.TIRE_GRIP * 1 + v51 * v50)
                                                                / (1 + v50)
                                                            dispatch7 = 176
                                                        else
                                                            v48 = v48 * _loadGripMul
                                                            v48 = v48
                                                                * (1
                                                                    - math.clamp(((math.deg((math.acos((math.clamp(i102._hitNormal.Y, -1, 1)))))) - v1.MAX_GRIP_SLOPE) / math.max(u22.MAX_GRIP_SLOPE_FADE, 0.001), 0, 1))
                                                            v49 = i102._normalMag * v48 * v26
                                                            v50 = v49 * v1.KINETIC_RATIO
                                                            v51 = v12
                                                            v52 = 1
                                                            v53 = 0
                                                            dispatch7 = if not v39 then 232 else 177
                                                        end
                                                    elseif dispatch7 < 178 then
                                                        dispatch7 = if not v1.NEUTRAL_STEER then 203 else 178
                                                    else
                                                        v54 = v1.TANK_MAX_YAW
                                                            * (math.clamp((math.abs((AssemblyLinearVelocity:Dot(LookVector)))) / 25, 0, 3)
                                                                + 1)
                                                        v56 = AssemblyAngularVelocity:Dot(UpVector)
                                                        v57 = math.clamp(1 - math.abs(v56) / v54, -2, 1)
                                                        v58 = v6 * v1.STEER_FACTOR * v57
                                                        dispatch7 = if not (v27 > 1) then 180 else 179
                                                    end
                                                elseif dispatch7 < 195 then
                                                    if dispatch7 < 187 then
                                                        if dispatch7 < 183 then
                                                            if dispatch7 < 181 then
                                                                if dispatch7 < 180 then
                                                                    v59 = true
                                                                    dispatch7 = if v12 < -0.01 then 184 else 180
                                                                else
                                                                    v59 = false
                                                                    dispatch7 = if not (v27 < -1) then 184 else 181
                                                                end
                                                            elseif dispatch7 < 182 then
                                                                dispatch7 = if v12 > 0.01 then 183 else 182
                                                            else
                                                                v59 = false
                                                                dispatch7 = 184
                                                            end
                                                        elseif dispatch7 < 185 then
                                                            if dispatch7 < 184 then
                                                                v59 = true
                                                                dispatch7 = 184
                                                            else
                                                                dispatch7 = if not v59 then 186 else 185
                                                            end
                                                        elseif dispatch7 < 186 then
                                                            v58 = v58 * 0.3
                                                            dispatch7 = 186
                                                        else
                                                            dispatch7 = if 0 < v23 * i102.side then
                                                                188
                                                            else
                                                                187
                                                        end
                                                    elseif dispatch7 < 191 then
                                                        if dispatch7 < 189 then
                                                            v59 = not (dispatch7 < 188)
                                                            dispatch7 = 189
                                                        elseif dispatch7 < 190 then
                                                            dispatch7 = if not v59 then 191 else 190
                                                        else
                                                            v52 = 1 - v58
                                                            dispatch7 = 192
                                                        end
                                                    elseif not (dispatch7 < 193) then
                                                        dispatch7 = if dispatch7 < 194 then
                                                            if not (v6 > 0.01) then 196 else 194
                                                        else
                                                            if v1.cruiseActive then 196 else 195
                                                    elseif dispatch7 < 192 then
                                                        v52 = 1 + v58
                                                        dispatch7 = 192
                                                    else
                                                        dispatch7 = if not ((math.abs(v12)) < 0.01) then
                                                            196
                                                        else
                                                            193
                                                    end
                                                elseif dispatch7 < 203 then
                                                    if dispatch7 < 199 then
                                                        if not (dispatch7 < 197) then
                                                            dispatch7 = if dispatch7 < 198 then
                                                                if not (v57 > 0) then 232 else 198
                                                            else
                                                                if not (v6 > 0.05) then 232 else 199
                                                        elseif dispatch7 < 196 then
                                                            v51 = -i102.side * math.sign(v23)
                                                                * v58
                                                            v52 = 1
                                                            dispatch7 = 196
                                                        else
                                                            dispatch7 = if not v59 then 232 else 197
                                                        end
                                                    elseif dispatch7 < 201 then
                                                        if dispatch7 < 200 then
                                                            v58 = v6 * v54
                                                            v60 = math.max(0, v58 - (math.abs(v56)))
                                                            dispatch7 = if not (v58 > 0.001) then 201 else 200
                                                        else
                                                            v61 = v60 / v58
                                                            dispatch7 = 202
                                                        end
                                                    elseif dispatch7 < 202 then
                                                        v61 = 0
                                                        dispatch7 = 202
                                                    else
                                                        v53 = v61
                                                        dispatch7 = 232
                                                    end
                                                elseif dispatch7 < 207 then
                                                    if dispatch7 < 205 then
                                                        if dispatch7 < 204 then
                                                            dispatch7 = if not (v6 > 0.01) then 232 else 204
                                                        else
                                                            v54 = v1.TANK_MAX_YAW
                                                                * (math.clamp((math.abs((AssemblyLinearVelocity:Dot(LookVector)))) / 25, 0, 3)
                                                                    + 1)
                                                            v56 = AssemblyAngularVelocity:Dot(UpVector)
                                                            v57 = math.clamp(1 - math.abs(v56) / v54, -2, 1)
                                                            v58 = v6 * v1.STEER_FACTOR * v57
                                                            dispatch7 = if not (v27 > 1) then 206 else 205
                                                        end
                                                    elseif dispatch7 < 206 then
                                                        v59 = true
                                                        dispatch7 = if v12 < -0.01 then 210 else 206
                                                    else
                                                        v59 = false
                                                        dispatch7 = if not (v27 < -1) then 210 else 207
                                                    end
                                                elseif dispatch7 < 209 then
                                                    if dispatch7 < 208 then
                                                        dispatch7 = if v12 > 0.01 then 209 else 208
                                                    else
                                                        v59 = false
                                                        dispatch7 = 210
                                                    end
                                                elseif dispatch7 < 210 then
                                                    v59 = true
                                                    dispatch7 = 210
                                                else
                                                    dispatch7 = if not v59 then 212 else 211
                                                end
                                            elseif dispatch7 < 243 then
                                                if dispatch7 < 227 then
                                                    if dispatch7 < 219 then
                                                        if dispatch7 < 215 then
                                                            if dispatch7 < 213 then
                                                                if dispatch7 < 212 then
                                                                    v58 = v58 * 0.3
                                                                    dispatch7 = 212
                                                                else
                                                                    dispatch7 = if 0 < v23 * i102.side then
                                                                        214
                                                                    else
                                                                        213
                                                                end
                                                            else
                                                                v59 = not (dispatch7 < 214)
                                                                dispatch7 = 215
                                                            end
                                                        elseif dispatch7 < 217 then
                                                            dispatch7 = if dispatch7 < 216 then
                                                                if not ((math.abs(v12)) < 0.01) then
                                                                    223
                                                                else
                                                                    216
                                                            else
                                                                if v1.cruiseActive then 223 else 217
                                                        elseif dispatch7 < 218 then
                                                            dispatch7 = if not v1._standstillReverse then
                                                                219
                                                            else
                                                                218
                                                        else
                                                            v60 = -1
                                                            dispatch7 = 220
                                                        end
                                                    elseif dispatch7 < 223 then
                                                        if dispatch7 < 221 then
                                                            if dispatch7 < 220 then
                                                                v60 = 1
                                                                dispatch7 = 220
                                                            else
                                                                dispatch7 = if not v59 then 222 else 221
                                                            end
                                                        else
                                                            v51 = if dispatch7 < 222 then
                                                                0
                                                            else
                                                                v60 * -i102.side
                                                                    * math.sign(v23)
                                                                    * math.abs(v58)
                                                            dispatch7 = 226
                                                        end
                                                    elseif dispatch7 < 225 then
                                                        if dispatch7 < 224 then
                                                            v60 = math.max(1 - v58, 0)
                                                            dispatch7 = if not v59 then 225 else 224
                                                        else
                                                            v52 = v60
                                                            dispatch7 = 226
                                                        end
                                                    elseif dispatch7 < 226 then
                                                        v52 = math.max(v60 + 2 * v58, 0)
                                                        dispatch7 = 226
                                                    else
                                                        dispatch7 = if not v59 then 232 else 227
                                                    end
                                                elseif dispatch7 < 235 then
                                                    if dispatch7 < 231 then
                                                        if dispatch7 < 229 then
                                                            if dispatch7 < 228 then
                                                                dispatch7 = if not (v57 > 0) then 232 else 228
                                                            else
                                                                v58 = v6 * v54
                                                                v60 = math.max(0, v58 - (math.abs(v56)))
                                                                dispatch7 = if not (v58 > 0.001) then 230 else 229
                                                            end
                                                        else
                                                            v61 = if dispatch7 < 230 then v60 / v58 else 0
                                                            dispatch7 = 231
                                                        end
                                                    elseif dispatch7 < 233 then
                                                        if dispatch7 < 232 then
                                                            v53 = v61
                                                            dispatch7 = 232
                                                        else
                                                            v51 = math.clamp(v51, -1, 1)
                                                            dispatch7 = if not v1.isElectric then 234 else 233
                                                        end
                                                    else
                                                        if dispatch7 < 234 then
                                                            i102.currentRegenMul = v52
                                                        else
                                                            v54 = i102.currentRegenMul
                                                            v56 = v1.TORQUE_RISE_RATE * 3 * v2
                                                            v57 = v52 - i102.currentRegenMul
                                                            v58 = i102.currentRegenMul
                                                            v61 = -v56
                                                            i102.currentRegenMul = v58
                                                                + math.clamp(v57, v61, v56)
                                                            v52 = v54
                                                                + (i102.currentRegenMul - v54) * v24
                                                        end

                                                        dispatch7 = 235
                                                    end
                                                elseif dispatch7 < 239 then
                                                    if dispatch7 < 237 then
                                                        dispatch7 = if dispatch7 < 236 then
                                                            if v1.isElectric then 237 else 236
                                                        else
                                                            if not ((math.abs(v51)) < 0.01) then
                                                                238
                                                            else
                                                                237
                                                    else
                                                        if dispatch7 < 238 then
                                                            i102.currentThrottle = v51
                                                            v54 = v51
                                                        else
                                                            v56 = i102.currentThrottle
                                                            v57 = v1.TORQUE_RISE_RATE * v2
                                                            v58 = v51 - i102.currentThrottle
                                                            v59 = i102.currentThrottle
                                                            v62 = -v57
                                                            i102.currentThrottle = v59
                                                                + math.clamp(v58, v62, v57)
                                                            v54 = v56
                                                                + (i102.currentThrottle - v56) * v24
                                                        end

                                                        dispatch7 = 239
                                                    end
                                                elseif dispatch7 < 241 then
                                                    if dispatch7 < 240 then
                                                        v56 = 0
                                                        v57 = 0
                                                        v58 = 0
                                                        dispatch7 = if not i102.powered then 381 else 240
                                                    else
                                                        dispatch7 = if not (v1.currentGear < 0) then
                                                            242
                                                        else
                                                            241
                                                    end
                                                else
                                                    v59 = if dispatch7 < 242 then -1 else 1
                                                    dispatch7 = 243
                                                end
                                            elseif dispatch7 < 259 then
                                                if dispatch7 < 251 then
                                                    if dispatch7 < 247 then
                                                        if dispatch7 < 245 then
                                                            if dispatch7 < 244 then
                                                                v60 = (v1._accelEMA or 0) * v59
                                                                v61 = math.max(v47 * v59, 0)
                                                                v63 = v61 / (6.283185307179586 * i102.radius)
                                                                    * 60
                                                                v58 = v63
                                                                    * math.abs((v1:_getGearRatio()))
                                                                dispatch7 = if not (0
                                                                    < (shared.transMult or 1)) then
                                                                    245
                                                                else
                                                                    244
                                                            else
                                                                v64 = (shared.transMult or 1)
                                                                    ^ 1.4285714285714286
                                                                dispatch7 = 246
                                                            end
                                                        elseif dispatch7 < 246 then
                                                            v64 = 0
                                                            dispatch7 = 246
                                                        else
                                                            v65 = math.clamp(math.floor(#v1.GEAR_RATIOS * v64 + 0.5), 1, #v1.GEAR_RATIOS)
                                                            v67 = math.clamp(math.floor(#v1.REVERSE_GEAR_RATIOS * v64 + 0.5), 1, #v1.REVERSE_GEAR_RATIOS)
                                                            v64 = v1.currentGear
                                                            dispatch7 = if not (1 <= v1.currentGear) then
                                                                270
                                                            else
                                                                247
                                                        end
                                                    elseif dispatch7 < 249 then
                                                        if dispatch7 < 248 then
                                                            dispatch7 = if not (v65 < v1.currentGear) then
                                                                249
                                                            else
                                                                248
                                                        else
                                                            v1.currentGear = v65
                                                            v58 = v63 * math.abs((v1:_getGearRatio()))
                                                            dispatch7 = 249
                                                        end
                                                    elseif dispatch7 < 250 then
                                                        v68 = false
                                                        v69 = false
                                                        dispatch7 = if not (v1._shiftTimer <= 0) then
                                                            253
                                                        else
                                                            250
                                                    else
                                                        dispatch7 = if not (v1.UPSHIFT_RPM <= v58) then
                                                            253
                                                        else
                                                            251
                                                    end
                                                elseif dispatch7 < 255 then
                                                    if not (dispatch7 < 253) then
                                                        dispatch7 = if dispatch7 < 254 then
                                                            if not v68 then 264 else 254
                                                        else
                                                            if v1.REDLINE_RPM <= v58 then 256 else 255
                                                    elseif dispatch7 < 252 then
                                                        dispatch7 = if not (v1.currentGear < v65) then
                                                            253
                                                        else
                                                            252
                                                    else
                                                        v70, v71 = v1:_upshiftPermitted(v60, v58, _simClock)
                                                        v68 = v70
                                                        v69 = v71
                                                        dispatch7 = 253
                                                    end
                                                elseif dispatch7 < 257 then
                                                    v76 = not (dispatch7 < 256)
                                                    dispatch7 = 257
                                                elseif dispatch7 < 258 then
                                                    v70 = v1:_bestUpshiftGear(1, v65, v63, v47, v76)
                                                    dispatch7 = if not v70 then 294 else 258
                                                else
                                                    dispatch7 = if v69 then 261 else 259
                                                end
                                            elseif dispatch7 < 267 then
                                                if dispatch7 < 263 then
                                                    if dispatch7 < 261 then
                                                        if dispatch7 < 260 then
                                                            v71 = math.clamp((v1.NEUTRAL_TIME or 0) / math.max(shared.transMult or 1, 0.01), 0, 3)
                                                            dispatch7 = if not (math.max(v61 - Gravity * math.max(LookVector.Y, 0) * v71, 0)
                                                                / (6.283185307179586 * i102.radius)
                                                                * 60
                                                                * v1:_absRatioForGear(v70)
                                                                < v1.DOWNSHIFT_RPM) then
                                                                261
                                                            else
                                                                260
                                                        else
                                                            v69 = true
                                                            dispatch7 = 261
                                                        end
                                                    elseif dispatch7 < 262 then
                                                        v1.currentGear = v70
                                                        dispatch7 = if v69 then 263 else 262
                                                    else
                                                        v1:_beginShiftNeutral()

                                                        dispatch7 = 263
                                                    end
                                                elseif not (dispatch7 < 265) then
                                                    dispatch7 = if dispatch7 < 266 then
                                                        if not (v58 <= v1.DOWNSHIFT_RPM) then 294 else 266
                                                    else
                                                        if not (1 < v1.currentGear) then 294 else 267
                                                elseif dispatch7 < 264 then
                                                    v58 = v63 * math.abs((v1:_getGearRatio()))
                                                    dispatch7 = 294
                                                else
                                                    dispatch7 = if not (v1._shiftTimer <= 0) then 294 else 265
                                                end
                                            elseif dispatch7 < 271 then
                                                if dispatch7 < 269 then
                                                    if dispatch7 < 268 then
                                                        dispatch7 = if not ((v1._noDownshiftUntil or 0)
                                                            <= _simClock) then
                                                            294
                                                        else
                                                            268
                                                    else
                                                        v70 = v1:_bestDownshiftGear(1, v63)
                                                        dispatch7 = if not v70 then 294 else 269
                                                    end
                                                elseif dispatch7 < 270 then
                                                    v1.currentGear = v70
                                                    v58 = v63 * math.abs((v1:_getGearRatio()))
                                                    dispatch7 = 294
                                                else
                                                    dispatch7 = if not (v1.currentGear <= -1) then
                                                        294
                                                    else
                                                        271
                                                end
                                            elseif dispatch7 < 273 then
                                                if dispatch7 < 272 then
                                                    dispatch7 = if not (v67 < -v1.currentGear) then
                                                        273
                                                    else
                                                        272
                                                else
                                                    v1.currentGear = -v67
                                                    v58 = v63 * math.abs((v1:_getGearRatio()))
                                                    dispatch7 = 273
                                                end
                                            elseif dispatch7 < 274 then
                                                v68 = false
                                                v69 = false
                                                dispatch7 = if not (v1._shiftTimer <= 0) then 277 else 274
                                            else
                                                dispatch7 = if not (v1.UPSHIFT_RPM <= v58) then 277 else 275
                                            end
                                        elseif dispatch7 < 338 then
                                            if dispatch7 < 306 then
                                                if dispatch7 < 290 then
                                                    if dispatch7 < 282 then
                                                        if dispatch7 < 278 then
                                                            if dispatch7 < 276 then
                                                                dispatch7 = if not (-v1.currentGear
                                                                    < v67) then
                                                                    277
                                                                else
                                                                    276
                                                            elseif dispatch7 < 277 then
                                                                v70, v71 = v1:_upshiftPermitted(v60, v58, _simClock)
                                                                v68 = v70
                                                                v69 = v71
                                                                dispatch7 = 277
                                                            else
                                                                dispatch7 = if not v68 then 288 else 278
                                                            end
                                                        elseif dispatch7 < 280 then
                                                            if dispatch7 < 279 then
                                                                dispatch7 = if v1.REDLINE_RPM <= v58 then
                                                                    280
                                                                else
                                                                    279
                                                            else
                                                                v76 = false
                                                                dispatch7 = 281
                                                            end
                                                        elseif dispatch7 < 281 then
                                                            v76 = true
                                                            dispatch7 = 281
                                                        else
                                                            v70 = v1:_bestUpshiftGear(-1, v67, v63, v47, v76)
                                                            dispatch7 = if not v70 then 294 else 282
                                                        end
                                                    elseif dispatch7 < 286 then
                                                        if dispatch7 < 284 then
                                                            if dispatch7 < 283 then
                                                                dispatch7 = if v69 then 285 else 283
                                                            else
                                                                v71 = math.clamp((v1.NEUTRAL_TIME or 0) / math.max(shared.transMult or 1, 0.01), 0, 3)
                                                                dispatch7 = if not (math.max(v61 - Gravity * math.max(LookVector.Y * v59, 0) * v71, 0)
                                                                    / (6.283185307179586 * i102.radius)
                                                                    * 60
                                                                    * v1:_absRatioForGear(v70)
                                                                    < v1.DOWNSHIFT_RPM) then
                                                                    285
                                                                else
                                                                    284
                                                            end
                                                        elseif dispatch7 < 285 then
                                                            v69 = true
                                                            dispatch7 = 285
                                                        else
                                                            v1.currentGear = v70
                                                            dispatch7 = if v69 then 287 else 286
                                                        end
                                                    elseif not (dispatch7 < 288) then
                                                        dispatch7 = if dispatch7 < 289 then
                                                            if not (v1._shiftTimer <= 0) then 294 else 289
                                                        else
                                                            if not (v58 <= v1.DOWNSHIFT_RPM) then
                                                                294
                                                            else
                                                                290
                                                    elseif dispatch7 < 287 then
                                                        v1:_beginShiftNeutral()

                                                        dispatch7 = 287
                                                    else
                                                        v58 = v63 * math.abs((v1:_getGearRatio()))
                                                        dispatch7 = 294
                                                    end
                                                elseif dispatch7 < 298 then
                                                    if dispatch7 < 294 then
                                                        if dispatch7 < 292 then
                                                            dispatch7 = if dispatch7 < 291 then
                                                                if not (1 < -v1.currentGear) then
                                                                    294
                                                                else
                                                                    291
                                                            else
                                                                if not ((v1._noDownshiftUntil or 0)
                                                                    <= _simClock) then
                                                                    294
                                                                else
                                                                    292
                                                        elseif dispatch7 < 293 then
                                                            v70 = v1:_bestDownshiftGear(-1, v63)
                                                            dispatch7 = if not v70 then 294 else 293
                                                        else
                                                            v1.currentGear = v70
                                                            v58 = v63 * math.abs((v1:_getGearRatio()))
                                                            dispatch7 = 294
                                                        end
                                                    elseif dispatch7 < 296 then
                                                        if dispatch7 < 295 then
                                                            dispatch7 = if v1.currentGear == v64 then
                                                                318
                                                            else
                                                                295
                                                        else
                                                            v1._lastShiftClock = _simClock
                                                            v68 = v64
                                                            v69 = v1.currentGear
                                                            dispatch7 = if not u22.DEBUG_SHIFTS then
                                                                300
                                                            else
                                                                296
                                                        end
                                                    elseif dispatch7 < 297 then
                                                        v70 = print
                                                        v71 = string.format
                                                        v73 = v1._debugName or "?"
                                                        dispatch7 = if not (0 < (v1._shiftTimer or 0)) then
                                                            298
                                                        else
                                                            297
                                                    else
                                                        v79 = string.format("dwell=%.2fs", v1._shiftTimer)
                                                        dispatch7 = 299
                                                    end
                                                elseif dispatch7 < 302 then
                                                    if dispatch7 < 300 then
                                                        if dispatch7 < 299 then
                                                            v79 = "free"
                                                            dispatch7 = 299
                                                        else
                                                            v70(v71("[SHIFT] %s  %d>%d  v=%.1f  rpm=%.0f  %s  pitch=%.1f", v73, v68, v69, v47, v58, v79, (math.deg((math.asin((math.clamp(LookVector.Y, -1, 1))))))))

                                                            dispatch7 = 300
                                                        end
                                                    elseif dispatch7 < 301 then
                                                        dispatch7 = if not (v68 >= 1) then 302 else 301
                                                    else
                                                        v59 = true
                                                        dispatch7 = if v68 < v69 then 306 else 302
                                                    end
                                                elseif dispatch7 < 304 then
                                                    if dispatch7 < 303 then
                                                        v59 = false
                                                        dispatch7 = if not (v68 <= -1) then 306 else 303
                                                    else
                                                        dispatch7 = if v69 < v68 then 305 else 304
                                                    end
                                                else
                                                    v59 = not (dispatch7 < 305)
                                                    dispatch7 = 306
                                                end
                                            elseif dispatch7 < 322 then
                                                if dispatch7 < 314 then
                                                    if dispatch7 < 310 then
                                                        if dispatch7 < 308 then
                                                            if dispatch7 < 307 then
                                                                dispatch7 = if not (v68 >= 1) then 308 else 307
                                                            else
                                                                v70 = true
                                                                dispatch7 = if v69 < v68 then 312 else 308
                                                            end
                                                        elseif dispatch7 < 309 then
                                                            v70 = false
                                                            dispatch7 = if not (v68 <= -1) then 312 else 309
                                                        else
                                                            dispatch7 = if v68 < v69 then 311 else 310
                                                        end
                                                    elseif dispatch7 < 312 then
                                                        v70 = not (dispatch7 < 311)
                                                        dispatch7 = 312
                                                    elseif dispatch7 < 313 then
                                                        dispatch7 = if not v59 then 314 else 313
                                                    else
                                                        v71 = math.abs(v47)
                                                        v1._lastUpGear = v69
                                                        v1._lastUpSpeed = v71
                                                        v1._lastUpClock = _simClock
                                                        v1._noDownshiftUntil = _simClock
                                                            + (v1._shiftTimer or 0)
                                                            + u22.POST_UPSHIFT_DOWNSHIFT_LOCK
                                                        v1._lugGears[v69] = nil
                                                        dispatch7 = 318
                                                    end
                                                elseif dispatch7 < 318 then
                                                    if dispatch7 < 316 then
                                                        dispatch7 = if dispatch7 < 315 then
                                                            if not v70 then 318 else 315
                                                        else
                                                            if v68 ~= v1._lastUpGear then 318 else 316
                                                    elseif dispatch7 < 317 then
                                                        dispatch7 = if not (_simClock
                                                            - (v1._lastUpClock or 0)
                                                            < u22.ANTIHUNT_LUG_WINDOW) then
                                                            318
                                                        else
                                                            317
                                                    else
                                                        v1._lugGears[v68] = (math.max(v1._lastUpSpeed, v1._lugGears[v68] or 0))
                                                        dispatch7 = 318
                                                    end
                                                elseif dispatch7 < 320 then
                                                    dispatch7 = if dispatch7 < 319 then
                                                        if not ((math.abs(v12)) < 0.05) then 321 else 319
                                                    else
                                                        if next(v1._lugGears) == nil then 321 else 320
                                                elseif dispatch7 < 321 then
                                                    table.clear(v1._lugGears)

                                                    dispatch7 = 321
                                                else
                                                    v1._dbgWDRPM = v58
                                                    v1._dbgDrivenAccel = v60
                                                    dispatch7 = if not v1.cruiseActive then 323 else 322
                                                end
                                            elseif dispatch7 < 330 then
                                                if dispatch7 < 326 then
                                                    if not (dispatch7 < 324) then
                                                        dispatch7 = if dispatch7 < 325 then
                                                            if not v28 then 326 else 325
                                                        else
                                                            if v1.cruiseActive then 338 else 326
                                                    else
                                                        v64 = if dispatch7 < 323 then v54 else v12
                                                        dispatch7 = 324
                                                    end
                                                elseif dispatch7 < 328 then
                                                    if dispatch7 < 327 then
                                                        v60 = false
                                                        dispatch7 = if not (v64 < -0.01) then 331 else 327
                                                    else
                                                        dispatch7 = if not (1 <= v1.currentGear) then
                                                            331
                                                        else
                                                            328
                                                    end
                                                else
                                                    dispatch7 = if dispatch7 < 329 then
                                                        if v47 < -1 then 330 else 329
                                                    else
                                                        if not ((math.abs(v47)) < 3) then 331 else 330
                                                end
                                            elseif dispatch7 < 334 then
                                                if not (dispatch7 < 332) then
                                                    dispatch7 = if dispatch7 < 333 then
                                                        if not (v1.currentGear < 0) then 336 else 333
                                                    else
                                                        if v47 > 1 then 335 else 334
                                                elseif dispatch7 < 331 then
                                                    v1.currentGear = -1
                                                    v60 = true
                                                    dispatch7 = 336
                                                else
                                                    dispatch7 = if not (v64 > 0.01) then 336 else 332
                                                end
                                            elseif dispatch7 < 336 then
                                                if dispatch7 < 335 then
                                                    dispatch7 = if not ((math.abs(v47)) < 3) then
                                                        336
                                                    else
                                                        335
                                                else
                                                    v1.currentGear = 1
                                                    v60 = true
                                                    dispatch7 = 336
                                                end
                                            elseif dispatch7 < 337 then
                                                dispatch7 = if not v60 then 338 else 337
                                            else
                                                v58 = v63 * math.abs((v1:_getGearRatio()))
                                                dispatch7 = 338
                                            end
                                        elseif dispatch7 < 370 then
                                            if dispatch7 < 354 then
                                                if dispatch7 < 346 then
                                                    if dispatch7 < 342 then
                                                        if dispatch7 < 340 then
                                                            if dispatch7 < 339 then
                                                                dispatch7 = if not (v1.currentGear < 0) then
                                                                    340
                                                                else
                                                                    339
                                                            else
                                                                v64 = v1.MAX_REVERSE_SPEED
                                                                dispatch7 = 341
                                                            end
                                                        elseif dispatch7 < 341 then
                                                            v64 = v1.MAX_SPEED
                                                            dispatch7 = 341
                                                        else
                                                            dispatch7 = if not (1 <= v1.currentGear) then
                                                                344
                                                            else
                                                                342
                                                        end
                                                    elseif not (dispatch7 < 344) then
                                                        dispatch7 = if dispatch7 < 345 then
                                                            if not (v1.currentGear < 0) then 347 else 345
                                                        else
                                                            if not (v67 < #v1.REVERSE_GEAR_RATIOS) then
                                                                347
                                                            else
                                                                346
                                                    elseif dispatch7 < 343 then
                                                        dispatch7 = if not (v65 < #v1.GEAR_RATIOS) then
                                                            344
                                                        else
                                                            343
                                                    else
                                                        v64 = math.min(v64, v1.MAX_SPEED / v1.GEAR_RATIOS[v65])
                                                        dispatch7 = 347
                                                    end
                                                elseif dispatch7 < 350 then
                                                    if dispatch7 < 348 then
                                                        if dispatch7 < 347 then
                                                            v64 = math.min(v64, v1.MAX_REVERSE_SPEED / v1.REVERSE_GEAR_RATIOS[v67])
                                                            dispatch7 = 347
                                                        else
                                                            dispatch7 = if not v1.cruiseSpeedLimit then
                                                                350
                                                            else
                                                                348
                                                        end
                                                    elseif dispatch7 < 349 then
                                                        dispatch7 = if not (0 < v1.cruiseSpeedLimit) then
                                                            350
                                                        else
                                                            349
                                                    else
                                                        v64 = math.min(v64, v1.cruiseSpeedLimit)
                                                        dispatch7 = 350
                                                    end
                                                elseif dispatch7 < 352 then
                                                    if dispatch7 < 351 then
                                                        v67 = 1
                                                            - math.clamp(((math.abs(v47)) - v64 * (1 - u22.SPEED_FADE_BAND)) / (v64 * u22.SPEED_FADE_BAND), 0, 1)
                                                        dispatch7 = if not (0 < v1._shiftTimer) then
                                                            355
                                                        else
                                                            351
                                                    else
                                                        dispatch7 = if v28 then 355 else 352
                                                    end
                                                else
                                                    dispatch7 = if dispatch7 < 353 then
                                                        if 0.01 <= (math.abs(v12)) then 354 else 353
                                                    else
                                                        if not (v6 < 0.05) then 355 else 354
                                                end
                                            elseif dispatch7 < 362 then
                                                if dispatch7 < 358 then
                                                    if dispatch7 < 356 then
                                                        if dispatch7 < 355 then
                                                            v54 = 0
                                                            i102.currentThrottle = 0
                                                            dispatch7 = 355
                                                        else
                                                            dispatch7 = if not v39 then 357 else 356
                                                        end
                                                    else
                                                        v65 = if dispatch7 < 357 then
                                                            numPowered
                                                        else
                                                            v1.numPowered
                                                        dispatch7 = 358
                                                    end
                                                elseif dispatch7 < 360 then
                                                    if dispatch7 < 359 then
                                                        v64 = math.max(v61, u22.POWER_VFLOOR)
                                                        v57 = v54 * v1.enginePower * v1.powerMul
                                                            * v85
                                                            / (v65 * v64)
                                                        v64 = math.clamp(1 - (math.abs(v47)) / u22.LOW_SPEED_FLOOR_SPEED, 0, 1)
                                                        dispatch7 = if not (v85 > 0) then 360 else 359
                                                    else
                                                        v63 = v64 * math.abs(v54)
                                                        dispatch7 = 361
                                                    end
                                                elseif dispatch7 < 361 then
                                                    v63 = 0
                                                    dispatch7 = 361
                                                else
                                                    i102._convCharge = i102._convCharge or 0
                                                    v62 = i102._convCharge
                                                    dispatch7 = if not (i102._convCharge < v63) then
                                                        363
                                                    else
                                                        362
                                                end
                                            elseif dispatch7 < 366 then
                                                if dispatch7 < 364 then
                                                    v61 = if dispatch7 < 363 then
                                                        u22.CONV_RAMP_UP
                                                    else
                                                        u22.CONV_RAMP_DOWN
                                                    dispatch7 = 364
                                                elseif dispatch7 < 365 then
                                                    v68 = i102._convCharge
                                                    v70 = v63 - i102._convCharge
                                                    v75 = v61 * v14
                                                    i102._convCharge = v68
                                                        + v70
                                                            * (1 - (1 - math.clamp(v75, 0, 1)) ^ v22)
                                                    v63 = v62 + (i102._convCharge - v62) * v24
                                                    dispatch7 = if not (v64 > 0) then 367 else 365
                                                else
                                                    v61 = (u22.LOW_SPEED_FLOOR_FRAC
                                                        + (u22.LOW_SPEED_FLOOR_FRAC_MAX
                                                            - u22.LOW_SPEED_FLOOR_FRAC)
                                                            * v63)
                                                        * v49
                                                        * v64
                                                        * math.abs(v54)
                                                        * v85
                                                    dispatch7 = if not (math.abs(v57) < v61) then
                                                        367
                                                    else
                                                        366
                                                end
                                            elseif dispatch7 < 368 then
                                                if dispatch7 < 367 then
                                                    v57 = math.sign(v54) * v61
                                                    dispatch7 = 367
                                                else
                                                    v57 = v57 * (v1._accelScale or 1)
                                                    dispatch7 = if not v39 then 373 else 368
                                                end
                                            elseif dispatch7 < 369 then
                                                dispatch7 = if v52 == 1 then 373 else 369
                                            else
                                                v63 = v57 * v52 - v57
                                                dispatch7 = if not (v85 > 0) then 372 else 370
                                            end
                                        elseif dispatch7 < 386 then
                                            if dispatch7 < 378 then
                                                if dispatch7 < 374 then
                                                    if dispatch7 < 372 then
                                                        if dispatch7 < 371 then
                                                            v64 = vehicleMass * Gravity * 0.12
                                                                * math.abs(v52 - 1)
                                                                / v65
                                                            dispatch7 = if not (math.abs(v63) < v64) then
                                                                372
                                                            else
                                                                371
                                                        else
                                                            v63 = math.sign(v63) * v64
                                                            dispatch7 = 372
                                                        end
                                                    else
                                                        v56 = if dispatch7 < 373 then
                                                            v57 * v67 + v63
                                                        else
                                                            v57 * v52 * v67
                                                        dispatch7 = 374
                                                    end
                                                else
                                                    dispatch7 = if dispatch7 < 376 then
                                                        if dispatch7 < 375 then
                                                            if not v39 then 381 else 375
                                                        else
                                                            if not i102.powered then 381 else 376
                                                    else
                                                        if dispatch7 < 377 then
                                                            if not (v85 > 0) then 381 else 377
                                                        else
                                                            if not ((math.abs(v12)) < 0.01) then
                                                                381
                                                            else
                                                                378
                                                end
                                            elseif dispatch7 < 382 then
                                                if dispatch7 < 380 then
                                                    if dispatch7 < 379 then
                                                        dispatch7 = if not (0.01 < (math.abs(v23))) then
                                                            381
                                                        else
                                                            379
                                                    else
                                                        v67 = vehicleMass * Gravity * 0.12
                                                            * math.abs(v54)
                                                            / v65
                                                        dispatch7 = if not (math.abs(v56) < v67) then
                                                            381
                                                        else
                                                            380
                                                    end
                                                elseif dispatch7 < 381 then
                                                    v56 = math.sign(v54) * v67
                                                    dispatch7 = 381
                                                else
                                                    i102._innerBrakeRamp = i102._innerBrakeRamp or 0
                                                    v52 = u22.INNER_BRAKE_DEADBAND
                                                    v59 = math.clamp((v53 - v52) / (1 - v52), 0, 1)
                                                    dispatch7 = if not v28 then 383 else 382
                                                end
                                            elseif dispatch7 < 384 then
                                                v53 = if dispatch7 < 383 then 0 else v59
                                                dispatch7 = 384
                                            elseif dispatch7 < 385 then
                                                v59 = v2 / 0.6
                                                v52 = v2 / 0.2
                                                v60 = v53 - i102._innerBrakeRamp
                                                v61 = i102._innerBrakeRamp
                                                v64 = -v52
                                                i102._innerBrakeRamp = v61
                                                    + math.clamp(v60, v64, v59)
                                                v60 = 0
                                                dispatch7 = if not v39 then 390 else 385
                                            else
                                                dispatch7 = if not (0.001 < i102._innerBrakeRamp) then
                                                    390
                                                else
                                                    386
                                            end
                                        elseif dispatch7 < 394 then
                                            if dispatch7 < 390 then
                                                if dispatch7 < 388 then
                                                    if dispatch7 < 387 then
                                                        dispatch7 = if v28 then 390 else 387
                                                    else
                                                        v59 = 1
                                                            / (1
                                                                + (math.abs(v47))
                                                                    / u22.INNER_BRAKE_FADE_SPEED)
                                                        v53 = v1.BRAKE_FORCE * u22.INNER_BRAKE_CAP_FRAC
                                                            * v59
                                                            * i102._innerBrakeRamp
                                                            / v29
                                                        dispatch7 = if not v45 then 389 else 388
                                                    end
                                                elseif dispatch7 < 389 then
                                                    v59 = Vector3.new(0, -AssemblyMass * Gravity, 0)
                                                    v53 = math.max(v53, (math.min(math.abs(((v59 - v45 * v59:Dot(v45)):Dot(v42))) / v29 * i102._innerBrakeRamp, v1.BRAKE_FORCE / v29)))
                                                    dispatch7 = 389
                                                else
                                                    v60 = -math.sign(v47)
                                                        * math.clamp(math.abs(v47) * vehicleMass * 0.75, 0, v53)
                                                    v56 = v56 + v60
                                                    dispatch7 = 390
                                                end
                                            elseif dispatch7 < 392 then
                                                dispatch7 = if dispatch7 < 391 then
                                                    if not v28 then 435 else 391
                                                else
                                                    if not (2 < (math.abs(v27))) then 393 else 392
                                            else
                                                v61 = if dispatch7 < 393 then
                                                    -math.sign(v27)
                                                else
                                                    -v27 / 2
                                                dispatch7 = 394
                                            end
                                        elseif dispatch7 < 398 then
                                            if dispatch7 < 396 then
                                                if dispatch7 < 395 then
                                                    dispatch7 = if not (0 < v1.vehicleMass) then 396 else 395
                                                else
                                                    v45 = v1.DRIVE_FORCE * 10 / v1.vehicleMass
                                                    dispatch7 = 397
                                                end
                                            elseif dispatch7 < 397 then
                                                v45 = 0
                                                dispatch7 = 397
                                            else
                                                v62 = math.max(v45 * v1.ACCEL_PER_HPT, 0.5)
                                                dispatch7 = if not v39 then 399 else 398
                                            end
                                        elseif dispatch7 < 400 then
                                            v64 = if dispatch7 < 399 then 50 else 28
                                            dispatch7 = 400
                                        elseif dispatch7 < 401 then
                                            v45 = math.max(v64, v62)
                                            dispatch7 = if not v39 then 402 else 401
                                        else
                                            v63 = 1
                                            dispatch7 = 403
                                        end
                                    elseif dispatch7 < 537 then
                                        if dispatch7 < 465 then
                                            if dispatch7 < 433 then
                                                if dispatch7 < 417 then
                                                    if dispatch7 < 409 then
                                                        if dispatch7 < 405 then
                                                            if dispatch7 < 403 then
                                                                v63 = 0.5
                                                                dispatch7 = 403
                                                            elseif dispatch7 < 404 then
                                                                v64 = v45 * vehicleMass
                                                                v65 = math.min((math.max(v1.BRAKE_FORCE * v63, v62 * vehicleMass)) * _brakeRamp_2, v64)
                                                                    / v29
                                                                dispatch7 = if not shared.qtune then
                                                                    405
                                                                else
                                                                    404
                                                            else
                                                                v67 = shared.qtune.brake
                                                                dispatch7 = if v67 then 406 else 405
                                                            end
                                                        elseif not (dispatch7 < 407) then
                                                            dispatch7 = if dispatch7 < 408 then
                                                                if not repairing then 410 else 408
                                                            else
                                                                if not (v2 > 0) then 410 else 409
                                                        elseif dispatch7 < 406 then
                                                            v67 = 1
                                                            dispatch7 = 406
                                                        else
                                                            v63 = v65 * v67
                                                            dispatch7 = if not v39 then 408 else 407
                                                        end
                                                    elseif dispatch7 < 413 then
                                                        if dispatch7 < 411 then
                                                            if dispatch7 < 410 then
                                                                v63 = math.min(v63, math.abs(v47) * vehicleMass / (v29 * v2) * 0.9)
                                                                dispatch7 = 410
                                                            else
                                                                dispatch7 = if not v39 then 422 else 411
                                                            end
                                                        elseif dispatch7 < 412 then
                                                            dispatch7 = if not (v6 > 0.01) then 422 else 412
                                                        else
                                                            v45 = math.max(1 - v6 * 1.2, 0.15)
                                                            dispatch7 = if 0 < v23 * i102.side then
                                                                414
                                                            else
                                                                413
                                                        end
                                                    elseif dispatch7 < 415 then
                                                        v65 = not (dispatch7 < 414)
                                                        dispatch7 = 415
                                                    elseif dispatch7 < 416 then
                                                        dispatch7 = if not v65 then 417 else 416
                                                    else
                                                        v67 = 1
                                                        dispatch7 = 418
                                                    end
                                                elseif dispatch7 < 425 then
                                                    if dispatch7 < 421 then
                                                        if dispatch7 < 419 then
                                                            if dispatch7 < 418 then
                                                                v67 = v45
                                                                dispatch7 = 418
                                                            else
                                                                dispatch7 = if not v65 then 420 else 419
                                                            end
                                                        else
                                                            v68 = if dispatch7 < 420 then v45 else 1
                                                            dispatch7 = 421
                                                        end
                                                    elseif not (dispatch7 < 423) then
                                                        dispatch7 = if dispatch7 < 424 then
                                                            if v39 then 434 else 424
                                                        else
                                                            if not (v6 > 0.01) then 434 else 425
                                                    elseif dispatch7 < 422 then
                                                        v65 = v67 + (v68 - v67) * v1._brakeAssistRamp
                                                        v56 = v61 * v63 * v65
                                                        dispatch7 = 435
                                                    else
                                                        dispatch7 = if not v1.HANDBRAKE_TURN then 434 else 423
                                                    end
                                                elseif dispatch7 < 429 then
                                                    if dispatch7 < 427 then
                                                        dispatch7 = if dispatch7 < 426 then
                                                            if not (v32 > 0) then 434 else 426
                                                        else
                                                            if not i102.isRear then 433 else 427
                                                    elseif dispatch7 < 428 then
                                                        v67 = math.min(v1.BRAKE_FORCE * _brakeRamp_2, v64)
                                                            / v32
                                                        dispatch7 = if not shared.qtune then 429 else 428
                                                    else
                                                        v68 = shared.qtune.brake
                                                        dispatch7 = if v68 then 430 else 429
                                                    end
                                                elseif dispatch7 < 431 then
                                                    if dispatch7 < 430 then
                                                        v68 = 1
                                                        dispatch7 = 430
                                                    else
                                                        v65 = v67 * v68
                                                        dispatch7 = if not (v2 > 0) then 432 else 431
                                                    end
                                                elseif dispatch7 < 432 then
                                                    v65 = math.min(v65, math.abs(v47) * vehicleMass / (v32 * v2) * 0.9)
                                                    dispatch7 = 432
                                                else
                                                    v56 = v61 * v65
                                                    dispatch7 = 435
                                                end
                                            elseif dispatch7 < 449 then
                                                if dispatch7 < 441 then
                                                    if dispatch7 < 437 then
                                                        if dispatch7 < 435 then
                                                            v56 = if dispatch7 < 434 then 0 else v61 * v63
                                                            dispatch7 = 435
                                                        else
                                                            dispatch7 = if dispatch7 < 436 then
                                                                if v28 then 439 else 436
                                                            else
                                                                if not ((math.abs(v54)) < 0.01) then
                                                                    439
                                                                else
                                                                    437
                                                        end
                                                    elseif not (dispatch7 < 439) then
                                                        dispatch7 = if dispatch7 < 440 then
                                                            if not i102.powered then 450 else 440
                                                        else
                                                            if v28 then 450 else 441
                                                    elseif dispatch7 < 438 then
                                                        dispatch7 = if v1.cruiseActive then 439 else 438
                                                    else
                                                        v61 = math.min(vehicleMass * 10 / v29, v49 * 0.1)
                                                        v56 = -math.sign(v47) * v61
                                                            * math.clamp(math.abs(v47), 0, 1)
                                                            + v60
                                                        dispatch7 = 439
                                                    end
                                                elseif dispatch7 < 445 then
                                                    if dispatch7 < 443 then
                                                        if dispatch7 < 442 then
                                                            dispatch7 = if not (v47 >= 0) then 443 else 442
                                                        else
                                                            v60 = v1.MAX_SPEED
                                                            dispatch7 = 444
                                                        end
                                                    elseif dispatch7 < 444 then
                                                        v60 = v1.MAX_REVERSE_SPEED
                                                        dispatch7 = 444
                                                    else
                                                        dispatch7 = if not v1.cruiseActive then 448 else 445
                                                    end
                                                elseif dispatch7 < 447 then
                                                    dispatch7 = if dispatch7 < 446 then
                                                        if not v1.cruiseSpeedLimit then 448 else 446
                                                    else
                                                        if not (0 < v1.cruiseSpeedLimit) then 448 else 447
                                                elseif dispatch7 < 448 then
                                                    v60 = math.min(v60, v1.cruiseSpeedLimit)
                                                    dispatch7 = 448
                                                else
                                                    v61 = math.abs(v47) - v60
                                                    dispatch7 = if not (v61 > 0) then 450 else 449
                                                end
                                            elseif dispatch7 < 457 then
                                                if dispatch7 < 453 then
                                                    if dispatch7 < 451 then
                                                        if dispatch7 < 450 then
                                                            v60 = (math.min(v61 * u22.OVERSPEED_RETARD_GAIN, u22.OVERSPEED_RETARD_MAX))
                                                                * vehicleMass
                                                                / v29
                                                            v56 = v56 - math.sign(v47) * v60
                                                            dispatch7 = 450
                                                        else
                                                            dispatch7 = if not v39 then 456 else 451
                                                        end
                                                    elseif dispatch7 < 452 then
                                                        dispatch7 = if not (i102.side < 0) then 453 else 452
                                                    else
                                                        v61 = shared.leftTrackDestroyedMult or 1
                                                        dispatch7 = 454
                                                    end
                                                elseif dispatch7 < 455 then
                                                    if dispatch7 < 454 then
                                                        v61 = shared.rightTrackDestroyedMult or 1
                                                        dispatch7 = 454
                                                    else
                                                        dispatch7 = if v61 ~= 0 then 456 else 455
                                                    end
                                                elseif dispatch7 < 456 then
                                                    v62 = vehicleMass * Gravity / v29
                                                    v56 = -math.sign(v47) * v62
                                                        * math.clamp(math.abs(v47), 0, 1)
                                                    dispatch7 = 456
                                                else
                                                    dispatch7 = if v39 then 485 else 457
                                                end
                                            elseif dispatch7 < 461 then
                                                if dispatch7 < 459 then
                                                    if dispatch7 < 458 then
                                                        v61 = false
                                                        dispatch7 = if i102.isModelWheel ~= nil then
                                                            462
                                                        else
                                                            458
                                                    else
                                                        dispatch7 = if i102.part:GetAttribute("ModelWheel")
                                                            == true then
                                                            460
                                                        else
                                                            459
                                                    end
                                                else
                                                    v62 = not (dispatch7 < 460)
                                                    dispatch7 = 461
                                                end
                                            elseif dispatch7 < 463 then
                                                if dispatch7 < 462 then
                                                    i102.isModelWheel = v62
                                                    dispatch7 = 462
                                                else
                                                    dispatch7 = if not i102.isModelWheel then 477 else 463
                                                end
                                            elseif dispatch7 < 464 then
                                                v62 = i102.modelWheelHealthParts
                                                dispatch7 = if v62 ~= nil then 472 else 464
                                            else
                                                v62 = {}
                                                v63 = i102.part.Parent
                                                dispatch7 = if not v63 then 471 else 465
                                            end
                                        elseif dispatch7 < 505 then
                                            if dispatch7 < 489 then
                                                if dispatch7 < 481 then
                                                    if dispatch7 < 477 then
                                                        if dispatch7 < 471 then
                                                            if dispatch7 < 466 then
                                                                dispatch7 = if not v63:IsA("Model") then
                                                                    471
                                                                else
                                                                    466
                                                            else
                                                                local dispatchExit7 = nil

                                                                for i14, i112 in ipairs(v63:GetDescendants()) do
                                                                    local dispatch8 = 467

                                                                    while true do
                                                                        if not (dispatch8 < 468) then
                                                                            if not (dispatch8 < 469) then
                                                                                table.insert(v62, i112)
                                                                                break
                                                                            end

                                                                            if i112:GetAttribute("Health") == nil then
                                                                                break
                                                                            else
                                                                                dispatch8 = 469
                                                                            end
                                                                        elseif not i112:IsA("BasePart") then
                                                                            break
                                                                        else
                                                                            dispatch8 = 468
                                                                        end
                                                                    end

                                                                    if dispatchExit7 then
                                                                        break
                                                                    end
                                                                end

                                                                if not dispatchExit7 then end

                                                                dispatch7 = 471
                                                            end
                                                        elseif dispatch7 < 472 then
                                                            i102.modelWheelHealthParts = v62
                                                            dispatch7 = 472
                                                        else
                                                            local dispatchExit8 = nil

                                                            for i15, i122 in ipairs(v62) do
                                                                local dispatch9 = 473

                                                                while true do
                                                                    if dispatch9 < 474 then
                                                                        v69 = i122:GetAttribute("Health")

                                                                        if not v69 then
                                                                            break
                                                                        else
                                                                            dispatch9 = 474
                                                                        end
                                                                    else
                                                                        if not (dispatch9 < 475) then
                                                                            v61 = true
                                                                            dispatchExit8 = 477
                                                                            break
                                                                        end

                                                                        if not (v69 <= 0) then
                                                                            break
                                                                        else
                                                                            dispatch9 = 475
                                                                        end
                                                                    end
                                                                end

                                                                if dispatchExit8 then
                                                                    break
                                                                end
                                                            end

                                                            if not dispatchExit8 then end

                                                            dispatch7 = 477
                                                        end
                                                    elseif dispatch7 < 479 then
                                                        dispatch7 = if dispatch7 < 478 then
                                                            if v61 then 483 else 478
                                                        else
                                                            if i102._healthCacheInit then 480 else 479
                                                    elseif dispatch7 < 480 then
                                                        i102._healthCacheInit = true
                                                        i102._healthCached = i102.part:GetAttribute("Health")

                                                        ;(i102.part:GetAttributeChangedSignal("Health")):Connect(function()
                                                            -- Line: 1994
                                                            -- upvalues: i102 (val)
                                                            i102._healthCached = i102.part:GetAttribute("Health")
                                                        end)

                                                        dispatch7 = 480
                                                    else
                                                        v62 = i102._healthCached
                                                        dispatch7 = if not v62 then 483 else 481
                                                    end
                                                elseif dispatch7 < 485 then
                                                    if dispatch7 < 483 then
                                                        if dispatch7 < 482 then
                                                            dispatch7 = if not (v62 <= 0) then 483 else 482
                                                        else
                                                            v61 = true
                                                            dispatch7 = 483
                                                        end
                                                    elseif dispatch7 < 484 then
                                                        dispatch7 = if not v61 then 485 else 484
                                                    else
                                                        v62 = vehicleMass * Gravity / v29
                                                        v56 = -math.sign(v47) * v62
                                                            * math.clamp(math.abs(v47), 0, 1)
                                                        dispatch7 = 485
                                                    end
                                                elseif dispatch7 < 487 then
                                                    if dispatch7 < 486 then
                                                        v61 = v1.LATERAL_RATE
                                                        dispatch7 = if not v39 then 487 else 486
                                                    else
                                                        v61 = v61 * v1.TANK_LAT_SCALE
                                                        dispatch7 = 487
                                                    end
                                                elseif dispatch7 < 488 then
                                                    v63 = (math.clamp(math.abs(v47) * 0.02, 0, 1))
                                                        * 5
                                                    dispatch7 = if not v39 then 492 else 488
                                                else
                                                    dispatch7 = if not (v6 > 0.01) then 492 else 489
                                                end
                                            elseif dispatch7 < 497 then
                                                if dispatch7 < 493 then
                                                    if dispatch7 < 491 then
                                                        dispatch7 = if dispatch7 < 490 then
                                                            if not ((math.abs(v12)) < 0.01) then
                                                                492
                                                            else
                                                                490
                                                        else
                                                            if v1.cruiseActive then 492 else 491
                                                    elseif dispatch7 < 492 then
                                                        v63 = math.max(v63, 8)
                                                        dispatch7 = 492
                                                    else
                                                        v62 = i102._sub
                                                        dispatch7 = if v62 then 494 else 493
                                                    end
                                                elseif dispatch7 < 495 then
                                                    if dispatch7 < 494 then
                                                        v62 = {}
                                                        i102._sub = v62
                                                        dispatch7 = 494
                                                    else
                                                        v62.latRate = v61
                                                        v62.latStiffness = v19 * v61
                                                        v62.maxAccum = i102._normalMag * v1.TIRE_GRIP
                                                            * v26
                                                            * _loadGripMul
                                                        v62.decayRate = math.max(v63, 1.5)
                                                        v68 = v38 - AssemblyCenterOfMass
                                                        v71 = v1.yawInertia
                                                        dispatch7 = if not (AssemblyMass <= 0) then 496 else 495
                                                    end
                                                elseif dispatch7 < 496 then
                                                    v67 = 0
                                                    dispatch7 = 499
                                                else
                                                    dispatch7 = if not (v71 <= 0) then 498 else 497
                                                end
                                            elseif dispatch7 < 501 then
                                                if dispatch7 < 499 then
                                                    if dispatch7 < 498 then
                                                        v67 = AssemblyMass
                                                    else
                                                        v63 = (v68:Cross(v43)):Dot(UpVector)
                                                        v67 = 1 / (1 / AssemblyMass + v63 * v63 / v71)
                                                    end

                                                    dispatch7 = 499
                                                elseif dispatch7 < 500 then
                                                    v62.mEffLat = math.min(v19, v67)
                                                    v62.numG = v29
                                                    v62.stopSafety = v1.LAT_STOP_SAFETY
                                                    v62.slipTransition = v1.SLIP_TRANSITION
                                                    v62.kineticRatio = v1.KINETIC_RATIO
                                                    v62.escOn = false
                                                    v62.accumLat0 = i102._accumLatVec:Dot(v43)
                                                    v61 = subLateralLaw(v62, v46, v62.accumLat0, v14)
                                                    v64 = 0
                                                    v67 = 0
                                                    v71 = v56
                                                    v72 = 0
                                                    v73 = 0
                                                    v74 = 0
                                                    v75 = 0
                                                    dispatch7 = if not v39 then 524 else 500
                                                else
                                                    v78 = v49
                                                        * (1
                                                            - (math.min(math.abs(v46) / v1.SLIP_TRANSITION, 1))
                                                                * (1 - v1.KINETIC_RATIO))
                                                    v68 = v78
                                                    v51 = v56
                                                    v76 = math.sqrt(v51 * v51 + v61 * v61)
                                                    dispatch7 = if not (v78 < v76) then 517 else 501
                                                end
                                            elseif dispatch7 < 503 then
                                                if dispatch7 < 502 then
                                                    dispatch7 = if not (v76 > 0) then 517 else 502
                                                else
                                                    v79 = v78 / v76
                                                    dispatch7 = if not v28 then 516 else 503
                                                end
                                            elseif dispatch7 < 504 then
                                                dispatch7 = if not (v6 > 0.01) then 516 else 504
                                            else
                                                v80 = math.abs(v61)
                                                v81 = math.abs(v51)
                                                dispatch7 = if not (0 < v80 + v81) then 506 else 505
                                            end
                                        elseif dispatch7 < 521 then
                                            if dispatch7 < 513 then
                                                if dispatch7 < 509 then
                                                    if not (dispatch7 < 507) then
                                                        dispatch7 = if dispatch7 < 508 then
                                                            if not (v82 < 0.3) then 515 else 508
                                                        else
                                                            if not (v80 > 0) then 510 else 509
                                                    else
                                                        v82 = if dispatch7 < 506 then
                                                            v80 / (v80 + v81)
                                                        else
                                                            0
                                                        dispatch7 = 507
                                                    end
                                                elseif dispatch7 < 511 then
                                                    v83 = if dispatch7 < 510 then
                                                        math.min(v78 * 0.3 / v80, 1)
                                                    else
                                                        0
                                                    dispatch7 = 511
                                                elseif dispatch7 < 512 then
                                                    dispatch7 = if not (v81 > 0) then 513 else 512
                                                else
                                                    v84 = math.min(v78 * 0.7 / v81, 1)
                                                    dispatch7 = 514
                                                end
                                            elseif dispatch7 < 517 then
                                                if dispatch7 < 515 then
                                                    if dispatch7 < 514 then
                                                        v84 = 0
                                                        dispatch7 = 514
                                                    else
                                                        v51 = v51 * v84
                                                        v61 = v61 * v83
                                                        dispatch7 = 517
                                                    end
                                                else
                                                    if dispatch7 < 516 then end

                                                    v51 = v51 * v79
                                                    v61 = v61 * v79
                                                    dispatch7 = 517
                                                end
                                            elseif dispatch7 < 519 then
                                                if dispatch7 < 518 then
                                                    v70 = v78
                                                    v62.maxStatic = v49
                                                    v62.rawDrive = v56
                                                    v79 = v28
                                                    dispatch7 = if not v79 then 521 else 518
                                                else
                                                    dispatch7 = if v6 > 0.01 then 520 else 519
                                                end
                                            else
                                                v79 = not (dispatch7 < 520)
                                                dispatch7 = 521
                                            end
                                        elseif dispatch7 < 529 then
                                            if dispatch7 < 525 then
                                                if dispatch7 < 523 then
                                                    if dispatch7 < 522 then
                                                        v62.brakeSteer = v79
                                                        dispatch7 = if not (v78 > 0) then 523 else 522
                                                    else
                                                        v64 = math.max(math.abs(v56) / v78 - 1, 0)
                                                        dispatch7 = 523
                                                    end
                                                elseif dispatch7 < 524 then
                                                    v65 = math.max((math.abs(v46)) / v1.SLIP_TRANSITION - 1, 0)
                                                    dispatch7 = 576
                                                else
                                                    dispatch7 = if not (0 < v1.TCS_STRENGTH) then 530 else 525
                                                end
                                            elseif dispatch7 < 527 then
                                                dispatch7 = if dispatch7 < 526 then
                                                    if not (v49 > 0) then 530 else 526
                                                else
                                                    if v28 then 530 else 527
                                            elseif dispatch7 < 528 then
                                                dispatch7 = if not (v1.KINETIC_RATIO <= 1) then 530 else 528
                                            else
                                                v76 = math.abs(v56)
                                                dispatch7 = if not (v49 < v76) then 530 else 529
                                            end
                                        elseif dispatch7 < 533 then
                                            if dispatch7 < 531 then
                                                if dispatch7 < 530 then
                                                    v78 = v49 + (v76 - v49) * (1 - v1.TCS_STRENGTH)
                                                    v56 = math.clamp(v56, -v78, v78)
                                                    dispatch7 = 530
                                                else
                                                    dispatch7 = if not (0 < v1.ESC_STRENGTH) then 555 else 531
                                                end
                                            elseif dispatch7 < 532 then
                                                v76 = AssemblyAngularVelocity:Dot(UpVector)
                                                v78 = math.abs(v76)
                                                v79 = (AssemblyLinearVelocity - UpVector * AssemblyLinearVelocity:Dot(UpVector)).Magnitude
                                                dispatch7 = if not (v27 < -0.5) then 533 else 532
                                            else
                                                v80 = -v76
                                                dispatch7 = 534
                                            end
                                        elseif dispatch7 < 535 then
                                            if dispatch7 < 534 then
                                                v80 = v76
                                                dispatch7 = 534
                                            else
                                                v81 = 0
                                                dispatch7 = if not (v6 > 0.01) then 537 else 535
                                            end
                                        elseif dispatch7 < 536 then
                                            dispatch7 = if (math.sign(v23)) == math.sign(v80) then
                                                537
                                            else
                                                536
                                        else
                                            v81 = v79
                                                / math.max(math.max(suspension.MIN_TURN_RADIUS / v6, suspension._steerRadiusMin or 0), 0.001)
                                            dispatch7 = 537
                                        end
                                    elseif dispatch7 < 601 then
                                        if dispatch7 < 569 then
                                            if dispatch7 < 553 then
                                                if dispatch7 < 545 then
                                                    if dispatch7 < 541 then
                                                        if dispatch7 < 539 then
                                                            if dispatch7 < 538 then
                                                                v79 = math.max(v78 - v81 * 1.3, 0)
                                                                v78 = false
                                                                dispatch7 = if not (v6 > 0.05) then 541 else 538
                                                            else
                                                                dispatch7 = if (math.sign(v23))
                                                                    == math.sign(v80) then
                                                                    540
                                                                else
                                                                    539
                                                            end
                                                        else
                                                            v78 = not (dispatch7 < 540)
                                                            dispatch7 = 541
                                                        end
                                                    elseif dispatch7 < 543 then
                                                        dispatch7 = if dispatch7 < 542 then
                                                            if v78 then 544 else 542
                                                        else
                                                            if v28 then 544 else 543
                                                    elseif dispatch7 < 544 then
                                                        v80 = (math.clamp(v79 / 0.2617993877991494, 0, 1))
                                                            * v1.ESC_STRENGTH
                                                        v56 = v56 * (1 - v80)
                                                        v72 = v80
                                                        dispatch7 = 544
                                                    else
                                                        v62.escOn = true
                                                        v62.escYawThresh = v81 * 1.3
                                                        v62.escLatMul = math.min(v1.ESC_STRENGTH * u22.ESC_LAT_MULT, 1)
                                                        dispatch7 = if not (v79 > 0) then 548 else 545
                                                    end
                                                elseif dispatch7 < 549 then
                                                    if dispatch7 < 547 then
                                                        dispatch7 = if dispatch7 < 546 then
                                                            if v61 == 0 then 548 else 546
                                                        else
                                                            if not (0
                                                                < ((v38 - AssemblyCenterOfMass):Cross(v43)):Dot(UpVector)
                                                                    * v61
                                                                    * v76) then
                                                                548
                                                            else
                                                                547
                                                    elseif dispatch7 < 548 then
                                                        v82 = (math.clamp(v79 / 0.2617993877991494, 0, 1))
                                                            * math.min(v1.ESC_STRENGTH * u22.ESC_LAT_MULT, 1)
                                                        v61 = v61 * (1 - v82)
                                                        v73 = v82
                                                        dispatch7 = 548
                                                    else
                                                        dispatch7 = if not u22.CS_DEBUG then 555 else 549
                                                    end
                                                elseif not (dispatch7 < 551) then
                                                    dispatch7 = if dispatch7 < 552 then
                                                        if v1._csHoldDbg then 554 else 552
                                                    else
                                                        if not v1.suspension then 555 else 553
                                                elseif dispatch7 < 550 then
                                                    v82 = os.clock()
                                                    dispatch7 = if not (0.25 < v82 - (v1._csDbgT or 0)) then
                                                        555
                                                    else
                                                        550
                                                else
                                                    dispatch7 = if v79 > 0.02 then 554 else 551
                                                end
                                            elseif dispatch7 < 561 then
                                                if dispatch7 < 557 then
                                                    if dispatch7 < 555 then
                                                        if dispatch7 < 554 then
                                                            dispatch7 = if not v1.suspension._csExtActive then
                                                                555
                                                            else
                                                                554
                                                        else
                                                            v1._csDbgT = v82
                                                            print(string.format("[ESC] yaw %+.2f exp %.2f exc %.2f in %+.2f latF %+.0f cutD %.2f cutL %.2f hold %s", v76, v81, v79, v23, v61, v72, v73, (tostring(v1._csHoldDbg))))

                                                            dispatch7 = 555
                                                        end
                                                    elseif dispatch7 < 556 then
                                                        dispatch7 = if not (v49 > 0) then 557 else 556
                                                    else
                                                        v64 = math.abs(v56) / v49 - 1
                                                        dispatch7 = 558
                                                    end
                                                elseif dispatch7 < 559 then
                                                    if dispatch7 < 558 then
                                                        v64 = 0
                                                        dispatch7 = 558
                                                    else
                                                        v64 = math.max(v64, 0)
                                                        v65 = math.max((math.abs(v46)) / v1.SLIP_TRANSITION - 1, 0)
                                                        v67 = math.min(v64, 1)
                                                        v68 = v49 + (v50 - v49) * v67
                                                        v51 = math.clamp(v56, -v68, v68)
                                                        v62.drivePre = v51
                                                        v76 = math.min(math.sqrt(v64 * v64 + v65 * v65), 1)
                                                        v78 = v49 + (v50 - v49) * v76
                                                        v69 = math.abs(v51)
                                                        v76 = 0
                                                        dispatch7 = if not (v6 > 0.01) then 560 else 559
                                                    end
                                                elseif dispatch7 < 560 then
                                                    v76 = u22.ABS_STEER_RESERVE * v6
                                                    dispatch7 = 560
                                                else
                                                    v62.resSteer = v76
                                                    v62.resTcs = 0
                                                    v62.tcsSlipRef = math.max(u22.TCS_SLIP_REF, 0.001)
                                                    v79 = v1.HANDBRAKE_TURN
                                                    dispatch7 = if not v79 then 563 else 561
                                                end
                                            elseif not (dispatch7 < 565) then
                                                dispatch7 = if dispatch7 < 567 then
                                                    if dispatch7 < 566 then
                                                        if not (v76 > 0) then 575 else 566
                                                    else
                                                        if not (v78 > 0) then 575 else 567
                                                else
                                                    if dispatch7 < 568 then
                                                        if not v1.HANDBRAKE_TURN then 570 else 568
                                                    else
                                                        if not v28 then 570 else 569
                                            elseif dispatch7 < 563 then
                                                if dispatch7 < 562 then
                                                    v79 = v28
                                                    dispatch7 = if not v79 then 563 else 562
                                                else
                                                    v79 = i102.isRear
                                                    dispatch7 = 563
                                                end
                                            elseif dispatch7 < 564 then
                                                v62.resOff = v79
                                                dispatch7 = if not (0 < v1.TCS_STRENGTH) then 565 else 564
                                            else
                                                v79 = math.clamp(((math.abs(v47)) - u22.TCS_MIN_SPEED) / math.max(u22.TCS_SPEED_SPAN, 0.001), 0, 1)
                                                v76 = math.max(v76, u22.TCS_LAT_RESERVE * (math.clamp((math.abs(v46)) / math.max(u22.TCS_SLIP_REF, 0.001), 0, 1)) * v79 * v1.TCS_STRENGTH)
                                                v62.resTcs = u22.TCS_LAT_RESERVE * v79
                                                    * v1.TCS_STRENGTH
                                                dispatch7 = 565
                                            end
                                        elseif dispatch7 < 585 then
                                            if dispatch7 < 577 then
                                                if dispatch7 < 573 then
                                                    if dispatch7 < 571 then
                                                        if dispatch7 < 570 then
                                                            dispatch7 = if i102.isRear then 575 else 570
                                                        else
                                                            v74 = v76
                                                            v79 = math.min(math.abs(v61), v78 * v76)
                                                            v80 = math.sqrt((math.max(v78 * v78 - v79 * v79, 0)))
                                                            dispatch7 = if not (v80 < v69) then 575 else 571
                                                        end
                                                    elseif dispatch7 < 572 then
                                                        dispatch7 = if not (v69 > 0) then 573 else 572
                                                    else
                                                        v75 = 1 - v80 / v69
                                                        dispatch7 = 574
                                                    end
                                                elseif dispatch7 < 575 then
                                                    if dispatch7 < 574 then
                                                        v75 = 0
                                                        dispatch7 = 574
                                                    else
                                                        v51 = math.clamp(v51, -v80, v80)
                                                        v69 = v80
                                                        dispatch7 = 575
                                                    end
                                                elseif dispatch7 < 576 then
                                                    v70 = math.sqrt((math.max(v78 * v78 - v69 * v69, 0)))
                                                    v61 = math.clamp(v61, -v70, v70)
                                                    v62.maxStatic = v49
                                                    v62.kinetic = v50
                                                    v62.longSlip = v64
                                                    v62.driveUsed = v69
                                                    dispatch7 = 576
                                                else
                                                    dispatch7 = if not i102.powered then 587 else 577
                                                end
                                            elseif dispatch7 < 581 then
                                                dispatch7 = if dispatch7 < 579 then
                                                    if dispatch7 < 578 then
                                                        if not (v64 > 0) then 587 else 578
                                                    else
                                                        if v56 == 0 then 587 else 579
                                                else
                                                    if dispatch7 < 580 then
                                                        if i102._destroyed then 587 else 580
                                                    else
                                                        if v28 then 587 else 581
                                            elseif dispatch7 < 583 then
                                                if dispatch7 < 582 then
                                                    v69 = true
                                                    dispatch7 = if (math.sign(v56))
                                                        == math.sign(v47) then
                                                        585
                                                    else
                                                        582
                                                else
                                                    dispatch7 = if (math.abs(v47)) < 0.5 then 584 else 583
                                                end
                                            else
                                                v69 = not (dispatch7 < 584)
                                                dispatch7 = 585
                                            end
                                        elseif dispatch7 < 593 then
                                            if dispatch7 < 589 then
                                                if not (dispatch7 < 587) then
                                                    dispatch7 = if dispatch7 < 588 then
                                                        if not i102.powered then 596 else 588
                                                    else
                                                        if not v28 then 593 else 589
                                                elseif dispatch7 < 586 then
                                                    dispatch7 = if not v69 then 587 else 586
                                                else
                                                    v50 = v64 * math.sign(v56) * 15
                                                    i102.spinAngle = i102.spinAngle - v50 * v2
                                                    dispatch7 = 587
                                                end
                                            elseif dispatch7 < 591 then
                                                if dispatch7 < 590 then
                                                    dispatch7 = if not v1.isElectric then 591 else 590
                                                else
                                                    v76 = math.clamp(v58, 0, v1.REDLINE_RPM)
                                                    dispatch7 = 592
                                                end
                                            elseif dispatch7 < 592 then
                                                v76 = math.clamp(v58, v1.IDLE_RPM, v1.REDLINE_RPM)
                                                dispatch7 = 592
                                            else
                                                i102._wheelRPM = v76
                                                dispatch7 = 596
                                            end
                                        elseif dispatch7 < 597 then
                                            if dispatch7 < 595 then
                                                if dispatch7 < 594 then
                                                    v78 = v58 * (v64 + 1)
                                                    dispatch7 = if not v1.isElectric then 595 else 594
                                                else
                                                    i102._wheelRPM = math.clamp(v78, 0, v1.REDLINE_RPM)
                                                    dispatch7 = 596
                                                end
                                            elseif dispatch7 < 596 then
                                                v79 = math.max(v78, v1.IDLE_RPM + (math.abs(v54)) * (v1.PEAK_TORQUE_RPM - v1.IDLE_RPM))
                                                i102._wheelRPM = math.clamp(v79, v1.IDLE_RPM, v1.REDLINE_RPM)
                                                dispatch7 = 596
                                            else
                                                dispatch7 = if not i102.powered then 603 else 597
                                            end
                                        elseif dispatch7 < 599 then
                                            dispatch7 = if dispatch7 < 598 then
                                                if not (0.01 < (math.abs(v54))) then 603 else 598
                                            else
                                                if i102._destroyed then 603 else 599
                                        elseif dispatch7 < 600 then
                                            dispatch7 = if v28 then 603 else 600
                                        else
                                            v58 = math.abs((v1:_getGearRatio()))
                                            dispatch7 = if not (v58 > 0.01) then 603 else 601
                                        end
                                    elseif dispatch7 < 633 then
                                        if dispatch7 < 617 then
                                            if dispatch7 < 609 then
                                                if dispatch7 < 605 then
                                                    if dispatch7 < 603 then
                                                        if dispatch7 < 602 then
                                                            v76 = v1.engineRPM / v58 * 0.10471975511965977
                                                                * math.sign(v54)
                                                            v78 = i102._groundSpinRate or 0
                                                            v79 = math.abs(v76)
                                                            dispatch7 = if not (math.abs(v78) < v79) then
                                                                603
                                                            else
                                                                602
                                                        else
                                                            v79 = math.clamp(v64, 0, 1)
                                                            v80 = v78 + (v76 - v78) * v79
                                                            i102.spinAngle = i102.spinAngle
                                                                - (v80 - v78) * v2
                                                            dispatch7 = 603
                                                        end
                                                    elseif dispatch7 < 604 then
                                                        v62.lowFade = 1
                                                        dispatch7 = if not v40 then 606 else 604
                                                    else
                                                        dispatch7 = if not (0 < v1.LOW_SPEED_GRIP_FADE) then
                                                            606
                                                        else
                                                            605
                                                    end
                                                elseif dispatch7 < 607 then
                                                    if dispatch7 < 606 then
                                                        v62.lowFade = math.clamp((math.abs(v27)) / v1.LOW_SPEED_GRIP_FADE, 0, 1)
                                                        v61 = v61 * v62.lowFade
                                                        dispatch7 = 606
                                                    else
                                                        v76 = {
                                                            rawDrive = v56,
                                                            baseDrive = v57,
                                                            driveForce = v51,
                                                            latForce = v61,
                                                            normalMag = i102._normalMag,
                                                            staticGrip = v49,
                                                            effGrip = v68,
                                                            longSlip = v64,
                                                            latSlip = v65,
                                                            slipAmount = v67,
                                                            latBudget = v70,
                                                            vLong = v47,
                                                            vLat = v46,
                                                            angRoll = AssemblyAngularVelocity:Dot(LookVector),
                                                            angPitch = AssemblyAngularVelocity:Dot(RightVector),
                                                            angYaw = AssemblyAngularVelocity:Dot(UpVector),
                                                            lever = (v38 - AssemblyCenterOfMass).Magnitude,
                                                        }
                                                        v76.vRot = (AssemblyAngularVelocity:Cross(v38 - AssemblyCenterOfMass)):Dot(v43)
                                                        v76.throttleRamp = math.abs(v54)
                                                        dispatch7 = if v39 then 610 else 607
                                                    end
                                                else
                                                    dispatch7 = if dispatch7 < 608 then
                                                        if not i102.powered then 610 else 608
                                                    else
                                                        if not (0.01 < (math.abs(v71))) then 610 else 609
                                                end
                                            elseif dispatch7 < 613 then
                                                if dispatch7 < 611 then
                                                    v78 = if dispatch7 < 610 then
                                                        1 - (math.abs(v56)) / math.abs(v71)
                                                    else
                                                        0
                                                    dispatch7 = 611
                                                elseif dispatch7 < 612 then
                                                    v76.tcsCut = v78
                                                    v76.escCut = v72
                                                    v76.escLatCut = v73
                                                    v76.reserveShare = v74
                                                    v76.reserveCut = v75
                                                    v76.gear = v1.currentGear
                                                    v76.rpm = v1.engineRPM
                                                    i102._debug = v76
                                                    dispatch7 = if not v40 then 615 else 612
                                                else
                                                    dispatch7 = if (math.abs(v12)) < 0.01 then 614 else 613
                                                end
                                            elseif dispatch7 < 615 then
                                                if dispatch7 < 614 then
                                                    dispatch7 = if not v28 then 615 else 614
                                                else
                                                    v75 = LookVector
                                                    dispatch7 = 616
                                                end
                                            elseif dispatch7 < 616 then
                                                v75 = v42
                                                dispatch7 = 616
                                            else
                                                v74 = v75 * v51 + v43 * v61
                                                dispatch7 = if not v39 then 618 else 617
                                            end
                                        elseif dispatch7 < 625 then
                                            if dispatch7 < 621 then
                                                if dispatch7 < 619 then
                                                    v73 = if dispatch7 < 618 then u94 else u23
                                                    dispatch7 = 619
                                                elseif dispatch7 < 620 then
                                                    v72 = v73[i102._hitMaterial] or 1
                                                    v62.rr = v19 * v1.ROLLING_RESIST * v72
                                                    v62.rrRate = v1.ROLLING_RESIST * v72
                                                    v73 = -v47 * v62.rr
                                                        / (1 + v62.rrRate * v14)
                                                    v74 = v74 + v75 * v73
                                                    v72 = i102._hitNormal
                                                    v71 = ((v20 - v72 * v20:Dot(v72)) / v4):Dot(v42)
                                                    i102._debug.slopeLong = v71
                                                    i102._debug.rollResist = v73
                                                    v73 = math.abs(v12)
                                                    v70 = false
                                                    dispatch7 = if not v39 then 628 else 620
                                                else
                                                    v76 = not v1.NEUTRAL_STEER
                                                    dispatch7 = if not v76 then 626 else 621
                                                end
                                            elseif dispatch7 < 623 then
                                                if dispatch7 < 622 then
                                                    v76 = false
                                                    dispatch7 = if not ((math.abs(v12)) < 0.01) then
                                                        626
                                                    else
                                                        622
                                                else
                                                    v76 = not v1.cruiseActive
                                                    dispatch7 = if not v76 then 626 else 623
                                                end
                                            elseif dispatch7 < 624 then
                                                dispatch7 = if 0 < v23 * i102.side then 625 else 624
                                            else
                                                v76 = false
                                                dispatch7 = 626
                                            end
                                        elseif dispatch7 < 629 then
                                            if dispatch7 < 627 then
                                                if dispatch7 < 626 then
                                                    v76 = true
                                                    dispatch7 = 626
                                                else
                                                    v70 = v76
                                                    dispatch7 = if v70 then 628 else 627
                                                end
                                            elseif dispatch7 < 628 then
                                                v73 = math.max(v73, v6)
                                                dispatch7 = 628
                                            else
                                                v68 = 1 - math.clamp(v73, 0, 1)
                                                dispatch7 = if not v70 then 630 else 629
                                            end
                                        elseif dispatch7 < 631 then
                                            v67 = if dispatch7 < 630 then
                                                math.max(u22.ANCHOR_ENGAGE_SPEED, v1.HOLD_ENGAGE_SPEED)
                                            else
                                                v1.HOLD_ENGAGE_SPEED
                                            dispatch7 = 631
                                        elseif dispatch7 < 632 then
                                            dispatch7 = if not (v67 > 0) then 633 else 632
                                        else
                                            v70 = math.clamp(1 - math.abs(v47) / v67, 0, 1)
                                            dispatch7 = 634
                                        end
                                    elseif dispatch7 < 649 then
                                        if dispatch7 < 641 then
                                            if dispatch7 < 637 then
                                                if dispatch7 < 635 then
                                                    if dispatch7 < 634 then
                                                        v70 = 0
                                                        dispatch7 = 634
                                                    else
                                                        v68 = v68 * v70
                                                        dispatch7 = if not v40 then 637 else 635
                                                    end
                                                elseif dispatch7 < 636 then
                                                    dispatch7 = if i102._steerAngle == 0 then 637 else 636
                                                else
                                                    v70 = math.cos(i102._steerAngle)
                                                    v68 = v68 * (v70 * v70)
                                                    dispatch7 = 637
                                                end
                                            elseif dispatch7 < 639 then
                                                if dispatch7 < 638 then
                                                    dispatch7 = if not v1._parkEngaged then 639 else 638
                                                else
                                                    v68 = 0
                                                    dispatch7 = 639
                                                end
                                            elseif dispatch7 < 640 then
                                                v67 = math.min(v1.TIRE_GRIP * _loadGripMul, (math.tan((math.rad(u22.LONG_FF_MAX_SLOPE)))))
                                                v65 = i102._normalMag * v67
                                                v67 = math.clamp(-v71 * v68, -v65, v65)
                                                v74 = v74 + v75 * v67
                                                v71 = 0
                                                v64 = CFrame_2.RightVector
                                                    - v72 * CFrame_2.RightVector:Dot(v72)
                                                v61 = v64.Magnitude
                                                dispatch7 = if not (v61 > 0.0001) then 642 else 640
                                            else
                                                dispatch7 = if not (0.2 < v72.Y) then 642 else 641
                                            end
                                        elseif dispatch7 < 645 then
                                            if dispatch7 < 643 then
                                                if dispatch7 < 642 then
                                                    v64 = v64 / v61
                                                    v57 = -AssemblyMass * Gravity * v64.Y / v4
                                                    v54 = math.min(v48, (math.tan((math.rad(u22.LAT_FF_MAX_SLOPE)))))
                                                        * AssemblyMass
                                                        * Gravity
                                                        * v72.Y
                                                        / v4
                                                    v56 = math.clamp((v72.Y - 0.2) / 0.2, 0, 1)
                                                    v46 = 1
                                                        - math.clamp((math.abs((v41:Dot(v64))) - u22.LAT_FF_SLIP_START) / math.max(u22.LAT_FF_BREAKAWAY_SPEED - u22.LAT_FF_SLIP_START, 0.001), 0, 1)
                                                    v71 = math.clamp(-v57, -v54, v54) * v56
                                                        * v46
                                                    dispatch7 = 642
                                                else
                                                    i102._debug.ffLat = v71
                                                    v62.holdBlend = v68
                                                    v62.inputMag = v73
                                                    v62.maxLongAccum = v65
                                                    v80 = v38 - AssemblyCenterOfMass
                                                    v83 = v1.yawInertia
                                                    dispatch7 = if not (AssemblyMass <= 0) then 644 else 643
                                                end
                                            elseif dispatch7 < 644 then
                                                v79 = 0
                                                dispatch7 = 647
                                            else
                                                dispatch7 = if not (v83 <= 0) then 646 else 645
                                            end
                                        elseif dispatch7 < 647 then
                                            if dispatch7 < 646 then
                                                v79 = AssemblyMass
                                            else
                                                v73 = (v80:Cross(v42)):Dot(UpVector)
                                                v79 = 1 / (1 / AssemblyMass + v73 * v73 / v83)
                                            end

                                            dispatch7 = 647
                                        elseif dispatch7 < 648 then
                                            v62.mEffLong = math.min(v19, v79)
                                            v62.mw = v19
                                            v62.gravity = Gravity
                                            v62.accumLong0 = i102._accumLongForce
                                            v74 = v74
                                                + v75 * subHoldLaw(v62, v47, v62.accumLong0, v14)
                                            v74 = v74 + v64 * v71
                                            v62.wd = i102
                                            v62.isTank = v39
                                            v62.drive = v51
                                            v62.ffLong = v67
                                            v62.ffLat = v71
                                            v62.r0 = v38 - AssemblyCenterOfMass
                                            v62.fwd0 = v42
                                            v62.right0 = v43
                                            v62.long0 = v75
                                            v62.hullR0 = v64
                                            v62.contactPos = v38
                                            v62.isAck = v40
                                            dispatch7 = if not v40 then 649 else 648
                                        else
                                            v76 = i102._steerAngle
                                            dispatch7 = 650
                                        end
                                    elseif dispatch7 < 657 then
                                        if dispatch7 < 653 then
                                            if dispatch7 < 651 then
                                                if dispatch7 < 650 then
                                                    v76 = 0
                                                    dispatch7 = 650
                                                else
                                                    v62.steerNew = v76
                                                    dispatch7 = if not v40 then 653 else 651
                                                end
                                            elseif dispatch7 < 652 then
                                                v76 = i102._steerPrevFrame
                                                dispatch7 = if v76 then 654 else 652
                                            else
                                                v76 = i102._steerAngle
                                                dispatch7 = 654
                                            end
                                        elseif dispatch7 < 655 then
                                            if dispatch7 < 654 then
                                                v76 = 0
                                                dispatch7 = 654
                                            else
                                                v62.steerPrev = v76
                                                v78 = v40
                                                dispatch7 = if not v78 then 657 else 655
                                            end
                                        elseif dispatch7 < 656 then
                                            v78 = true
                                            dispatch7 = if (math.abs(v12)) < 0.01 then 657 else 656
                                        else
                                            v78 = v28
                                            dispatch7 = 657
                                        end
                                    elseif dispatch7 < 661 then
                                        if dispatch7 < 659 then
                                            if dispatch7 < 658 then
                                                v62.longIsWheel = not v78
                                                dispatch7 = if not v40 then 662 else 658
                                            else
                                                v62.anchorR0 = CFrame_2:PointToWorldSpace(i102.localOffset)
                                                    - AssemblyCenterOfMass
                                                v76 = i102._targetSteerBase
                                                dispatch7 = if v76 then 661 else 659
                                            end
                                        elseif dispatch7 < 660 then
                                            v76 = i102._targetSteer
                                            dispatch7 = if v76 then 661 else 660
                                        else
                                            v76 = 0
                                            dispatch7 = 661
                                        end
                                    elseif not (dispatch7 < 663) then
                                        if not (dispatch7 < 664) then
                                            table.insert(_subWheels, v62)
                                            break
                                        end

                                        i102.forceAtt.CFrame = CFrame_2:ToObjectSpace((CFrame.new(v38)))
                                        dispatch7 = 664
                                    elseif dispatch7 < 662 then
                                        v62.tgtBase = v76
                                        v62.isRear = i102.isRear
                                        v62.fullLock = math.atan2(math.abs(i102.ackConvZ - i102.localOffset.Z), suspension.MIN_TURN_RADIUS)
                                        dispatch7 = 662
                                    else
                                        dispatch7 = if not i102.vecForce then 664 else 663
                                    end
                                end

                                if dispatchExit6 then
                                    break
                                end
                            end

                            dispatch = 666
                        elseif dispatch < 667 then
                            dispatch = if not (#_subWheels > 0) then 668 else 667
                        else
                            v1._subPending = true
                            v1._subN = v22
                            v1._subH = v14
                            v1._subPreVel = AssemblyLinearVelocity
                            v1._subPreAngVel = AssemblyAngularVelocity
                            v1._subUp = UpVector
                            v1._subMass = AssemblyMass
                            v1._subGravity = Gravity
                            v1._subFwd = LookVector
                            dispatch = 668
                        end
                    elseif dispatch < 673 then
                        if dispatch < 672 then
                            v3 = false
                            local dispatchExit9 = nil

                            for i16, i132 in ipairs(wheels) do
                                local dispatch10 = 669

                                while true do
                                    if not (dispatch10 < 670) then
                                        v3 = true
                                        dispatchExit9 = 672
                                        break
                                    end

                                    if i132.steerMode ~= "Tank" then
                                        break
                                    else
                                        dispatch10 = 670
                                    end
                                end

                                if dispatchExit9 then
                                    break
                                end
                            end

                            if not dispatchExit9 then end

                            dispatch = 672
                        else
                            v66 = math.abs(v12)
                            dispatch = if not v3 then 674 else 673
                        end
                    elseif dispatch < 674 then
                        v66 = math.max(v66, (math.abs(v34)))
                        dispatch = 674
                    elseif dispatch < 675 then
                        v3 = body.AssemblyLinearVelocity
                        v7 = math.sqrt(v3.X * v3.X + v3.Z * v3.Z)
                        dispatch = if v66 >= 0.05 then 676 else 675
                    else
                        v3 = false
                        dispatch = 677
                    end
                elseif dispatch < 681 then
                    if dispatch < 678 then
                        if dispatch < 677 then
                            v3 = true
                            dispatch = 677
                        else
                            dispatch = if not (v4 > 0) then 679 else 678
                        end
                    elseif dispatch < 679 then
                        v1._parkAirTimer = 0
                        dispatch = 680
                    elseif dispatch < 680 then
                        v1._parkAirTimer = (v1._parkAirTimer or 0) + v2
                        dispatch = 680
                    else
                        dispatch = if 0.1 < (v1._parkAirTimer or 0) then 682 else 681
                    end
                elseif dispatch < 687 then
                    if dispatch < 682 then
                        v66 = false
                        dispatch = 683
                    elseif dispatch < 683 then
                        v66 = true
                        dispatch = 683
                    else
                        v8 = false
                        v9 = 0
                        v10 = 0
                        local dispatchExit10 = nil

                        for i17, i142 in ipairs(wheels) do
                            local dispatch11 = 684

                            while true do
                                if not (dispatch11 < 685) then
                                    v9 = v9 + i142._hitNormal.Y
                                    v10 = v10 + 1
                                    break
                                end

                                if not i142._grounded then
                                    break
                                else
                                    dispatch11 = 685
                                end
                            end

                            if dispatchExit10 then
                                break
                            end
                        end

                        dispatch = 687
                    end
                elseif dispatch < 688 then
                    dispatch = if not (v10 > 0) then 691 else 688
                elseif dispatch < 689 then
                    dispatch = if u22.LONG_FF_MAX_SLOPE
                        < (math.deg((math.acos((math.clamp(v9 / v10, -1, 1)))))) then
                        690
                    else
                        689
                else
                    v8 = false
                    dispatch = 691
                end
            elseif dispatch < 700 then
                if dispatch < 695 then
                    if dispatch < 692 then
                        if dispatch < 691 then
                            v8 = true
                            dispatch = 691
                        else
                            v9 = v3
                            dispatch = if v9 then 694 else 692
                        end
                    elseif dispatch < 693 then
                        v9 = v66
                        dispatch = if v9 then 694 else 693
                    elseif dispatch < 694 then
                        v9 = v8
                        dispatch = 694
                    else
                        v8 = false
                        dispatch = if v1._parkLV == nil then 701 else 695
                    end
                elseif dispatch < 697 then
                    if dispatch < 696 then
                        dispatch = if not v1._parkEngaged then 697 else 696
                    else
                        v8 = not v9
                        dispatch = 701
                    end
                elseif dispatch < 698 then
                    v8 = not v9
                    dispatch = if not v8 then 701 else 698
                elseif dispatch < 699 then
                    dispatch = if v7 <= 0.8 then 700 else 699
                else
                    v8 = false
                    dispatch = 701
                end
            elseif dispatch < 705 then
                if dispatch < 702 then
                    if dispatch < 701 then
                        v8 = true
                        dispatch = 701
                    else
                        dispatch = if not v8 then 712 else 702
                    end
                elseif dispatch < 703 then
                    v1._parkStillTimer = (v1._parkStillTimer or 0) + v2
                    dispatch = if not (0 < v1.vehicleMass) then 704 else 703
                else
                    v9 = if dispatch < 704 then v1.vehicleMass else body.AssemblyMass
                    dispatch = 705
                end
            elseif dispatch < 711 then
                if dispatch < 706 then
                    v7 = v9 * Gravity * 2
                    dispatch = if v1._parkEngaged then 710 else 706
                elseif dispatch < 710 then
                    v1._parkEngaged = true
                    v1._parkResetStep = true
                    local dispatchExit11 = nil

                    for i18, i152 in ipairs(wheels) do
                        local dispatch12 = 707

                        while true do
                            if not (dispatch12 < 708) then
                                i152._accumLatVec = Vector3.new(0, 0, 0)
                                break
                            end

                            i152._accumLongForce = 0

                            if not i152._accumLatVec then
                                break
                            else
                                dispatch12 = 708
                            end
                        end

                        if dispatchExit11 then
                            break
                        end
                    end

                    if not dispatchExit11 then end

                    dispatch = 710
                else
                    dispatch = if not v1._parkLV then 715 else 711
                end
            elseif dispatch < 712 then
                v1._parkLV.MaxForce = v7
                dispatch = 715
            elseif dispatch < 713 then
                v1._parkStillTimer = 0
                dispatch = if not v1._parkEngaged then 715 else 713
            else
                v1._parkEngaged = false
                dispatch = if not v1._parkLV then 715 else 714
            end
        elseif dispatch < 814 then
            if dispatch < 766 then
                if dispatch < 745 then
                    if dispatch < 729 then
                        if dispatch < 724 then
                            if dispatch < 716 then
                                if dispatch < 715 then
                                    v1._parkLV.MaxForce = 0
                                    dispatch = 715
                                else
                                    dispatch = if not v1.isElectric then 717 else 716
                                end
                            elseif dispatch < 717 then
                                v7 = 0
                                dispatch = 718
                            elseif dispatch < 718 then
                                v7 = v1.IDLE_RPM
                                dispatch = 718
                            else
                                v8 = 0
                                local dispatchExit12 = nil

                                for i19, i162 in ipairs(wheels) do
                                    local dispatch13 = 719

                                    while true do
                                        if not (dispatch13 < 721) then
                                            if not (dispatch13 < 722) then
                                                v8 = v17
                                                break
                                            end

                                            v15 = i162._debug.longSlip or 0
                                            v16 = i162._debug.latSlip or 0
                                            v17 = math.sqrt(v15 * v15 + v16 * v16)

                                            if not (v8 < v17) then
                                                break
                                            else
                                                dispatch13 = 722
                                            end
                                        elseif dispatch13 < 720 then
                                            if not i162._grounded then
                                                break
                                            else
                                                dispatch13 = 720
                                            end
                                        elseif not i162._debug then
                                            break
                                        else
                                            dispatch13 = 721
                                        end
                                    end

                                    if dispatchExit12 then
                                        break
                                    end
                                end

                                dispatch = 724
                            end
                        elseif dispatch < 726 then
                            if dispatch < 725 then
                                v1.maxCombinedSlip = v8
                                v1.groundedRatio = v4 / math.max(#wheels, 1)
                                v8 = v1.suspension.hullAimElevation or 0
                                dispatch = if v8 == 0 then 733 else 725
                            else
                                dispatch = if not (v4 > 0) then 733 else 726
                            end
                        elseif dispatch < 727 then
                            dispatch = if not (0 < v1.vehicleMass) then 728 else 727
                        else
                            v9 = if dispatch < 728 then v1.vehicleMass else body.AssemblyMass
                            dispatch = 729
                        end
                    elseif dispatch < 734 then
                        if dispatch < 731 then
                            if dispatch < 730 then
                                v10 = math.sin(v8) * v9 * Gravity
                                v1.suspension._dbgACreepRaw = v10
                                dispatch = if not (v10 >= 0) then 731 else 730
                            else
                                v9 = 1
                                dispatch = 732
                            end
                        elseif dispatch < 732 then
                            v9 = -1
                            dispatch = 732
                        else
                            if dispatch < 733 then
                                v10 = v10
                                    * math.clamp(1 - (math.max((body.AssemblyLinearVelocity:Dot(body.CFrame.LookVector)) * v9, 0)) / (0.25 * v1.MAX_SPEED), 0, 1)
                                v1.suspension._dbgACreepApp = v10
                                v11 = body.CFrame.LookVector * v10

                                body:ApplyImpulse(v11 * v2)

                                v1._predDV = v1._predDV
                                    + v11 * v2 / math.max(body.AssemblyMass, 0.001)
                                v11 = body.CFrame.RightVector
                                v10 = body.AssemblyAngularVelocity
                                v9 = v10:Dot(v11)
                                v13 = v1._hullAimPitchSlow or v9
                                v14 = 1 - (math.exp(-v2 / 0.3))
                                v15 = v13 + (v9 - v13) * v14
                                v1._hullAimPitchSlow = v15
                                body.AssemblyAngularVelocity = v10
                                    - v11 * ((v9 - v15) * (1 - math.exp(-v2 / 0.05)))
                            else
                                v1._hullAimPitchSlow = nil
                            end

                            dispatch = 734
                        end
                    elseif dispatch < 742 then
                        if dispatch < 735 then
                            dispatch = if v1._parkEngaged then 741 else 735
                        elseif dispatch < 741 then
                            local dispatchExit13 = nil

                            for i20, i172 in ipairs(wheels) do
                                local dispatch14 = 736

                                while true do
                                    if not (dispatch14 < 738) then
                                        if not (dispatch14 < 739) then
                                            v7 = math.max(v7, i172._wheelRPM)
                                            break
                                        end

                                        if not i172._wheelRPM then
                                            break
                                        else
                                            dispatch14 = 739
                                        end
                                    elseif dispatch14 < 737 then
                                        if not i172.powered then
                                            break
                                        else
                                            dispatch14 = 737
                                        end
                                    elseif not i172._grounded then
                                        break
                                    else
                                        dispatch14 = 738
                                    end
                                end

                                if dispatchExit13 then
                                    break
                                end
                            end

                            if not dispatchExit13 then end

                            dispatch = 741
                        else
                            dispatch = if not v1.isElectric then 743 else 742
                        end
                    elseif dispatch < 743 then
                        v9 = 0.02
                        dispatch = 749
                    else
                        dispatch = if dispatch < 744 then
                            if not (0 < v1._shiftTimer) then 748 else 744
                        else
                            if v1._isBraking then 748 else 745
                    end
                elseif dispatch < 755 then
                    if dispatch < 750 then
                        if dispatch < 747 then
                            dispatch = if dispatch < 746 then
                                if 0.01 <= (math.abs(v12)) then 747 else 746
                            else
                                if not (v6 < 0.05) then 748 else 747
                        elseif dispatch < 748 then
                            v7 = v1.IDLE_RPM
                            v9 = u22.SHIFT_FLYWHEEL_TAU
                            dispatch = 749
                        elseif dispatch < 749 then
                            v9 = 0.15
                            dispatch = 749
                        else
                            dispatch = if v4 ~= 0 then 751 else 750
                        end
                    elseif dispatch < 752 then
                        if dispatch < 751 then
                            v7 = math.max(v7, v1.IDLE_RPM + (math.abs(v12)) * (v1.REDLINE_RPM * 0.9 - v1.IDLE_RPM))
                            v9 = 0.25
                            dispatch = 751
                        else
                            v10 = 1 - math.exp(-v2 / v9)
                            v1.engineRPM = v1.engineRPM + (v7 - v1.engineRPM) * v10
                            dispatch = if not (v4 > 0) then 850 else 752
                        end
                    elseif dispatch < 753 then
                        dispatch = if not (0 < v1.vehicleMass) then 754 else 753
                    else
                        v10 = if dispatch < 754 then v1.vehicleMass else body.AssemblyMass
                        dispatch = 755
                    end
                elseif dispatch < 760 then
                    if dispatch < 757 then
                        if dispatch < 756 then
                            v9 = body.AssemblyAngularVelocity
                            v7 = body.CFrame
                            v11 = v7.UpVector
                            v13 = v7.RightVector
                            v14 = v7.LookVector
                            v15 = 1 + v1.ANG_DAMP * v2

                            body:ApplyAngularImpulse(-v9 * v10 * v1.ANG_DAMP * v2 / v15)

                            dispatch = if not (0 < (v1.yawInertia or 0)) then 757 else 756
                        else
                            v1._predDWYaw = v1._predDWYaw
                                + ((-v9 * v10 * v1.ANG_DAMP * v2 / v15):Dot(v11))
                                    / v1.yawInertia
                            dispatch = 757
                        end
                    elseif dispatch < 758 then
                        v15 = u22.CHATTER_DAMP_TAU
                        dispatch = if not v15 then 762 else 758
                    elseif dispatch < 759 then
                        dispatch = if not (v15 > 0) then 762 else 759
                    else
                        v16 = body.AssemblyAngularVelocity
                        v17 = v16 - v11 * v16:Dot(v11)
                        dispatch = if v8 == 0 then 761 else 760
                    end
                elseif dispatch < 763 then
                    if dispatch < 761 then
                        v17 = v17 - v13 * v17:Dot(v13)
                        dispatch = 761
                    elseif dispatch < 762 then
                        v18 = v1._chatterSlow or v17
                        v19 = 1 - (math.exp(-v2 / 0.3))
                        v20 = v18 + (v17 - v18) * v19
                        v1._chatterSlow = v20
                        body.AssemblyAngularVelocity = v16
                            - (v17 - v20) * (1 - math.exp(-v2 / v15))
                        dispatch = 762
                    else
                        v15 = body.AssemblyLinearVelocity
                        v17 = math.clamp(1 - math.abs((v15:Dot(v14))) / 15, 0, 1)
                        v16 = v17 * v17 * (3 - v17 * 2)
                        dispatch = if not (v16 > 0) then 765 else 763
                    end
                elseif dispatch < 764 then
                    v17 = v15:Dot(v13)
                    dispatch = if not (0.001 < (math.abs(v17))) then 765 else 764
                elseif dispatch < 765 then
                    v18 = -v17 * v10 * v16
                    v21 = math.min(1, (math.tan((math.rad(u22.LAT_FF_MAX_SLOPE)))) * (math.max(v11.Y, 0)))
                        * v10
                        * Gravity
                        * v2
                        * v16
                    v18 = math.clamp(v18, -v21, v21)

                    body:ApplyImpulse(v13 * v18)

                    v1._predDV = v1._predDV
                        + v13 * v18 / math.max(body.AssemblyMass, 0.001)
                    dispatch = 765
                else
                    dispatch = if not v1.isMotorcycle then 767 else 766
                end
            elseif dispatch < 790 then
                if dispatch < 779 then
                    if dispatch < 774 then
                        if dispatch < 768 then
                            if dispatch < 767 then
                                v1:_stepMotorcycleLean(v2, v10, v23)

                                dispatch = 767
                            else
                                dispatch = if v1._isTank ~= nil then 772 else 768
                            end
                        elseif dispatch < 772 then
                            v1._isTank = false
                            local dispatchExit14 = nil

                            for i21, i182 in ipairs(wheels) do
                                local dispatch15 = 769

                                while true do
                                    if not (dispatch15 < 770) then
                                        v1._isTank = true
                                        dispatchExit14 = 772
                                        break
                                    end

                                    if i182.steerMode ~= "Tank" then
                                        break
                                    else
                                        dispatch15 = 770
                                    end
                                end

                                if dispatchExit14 then
                                    break
                                end
                            end

                            if not dispatchExit14 then end

                            dispatch = 772
                        else
                            dispatch = if dispatch < 773 then
                                if v1.NEUTRAL_STEER then 774 else 773
                            else
                                if not v1._isTank then 800 else 774
                        end
                    elseif dispatch < 776 then
                        if dispatch < 775 then
                            v13 = v9:Dot(v11)
                            dispatch = if not v1._isTank then 778 else 775
                        else
                            dispatch = if not v1._isBraking then 778 else 776
                        end
                    elseif dispatch < 777 then
                        dispatch = if not (v6 > 0.01) then 778 else 777
                    else
                        v16 = if dispatch < 778 then 1 else 0
                        dispatch = 779
                    end
                elseif dispatch < 784 then
                    if dispatch < 781 then
                        if dispatch < 780 then
                            v17 = v1._handbrakeRamp or 0
                            v1._handbrakeRamp = math.clamp(v16, v17 - v2 / 0.3, v17 + v2 / 0.15)
                            v17 = 1 + (u22.HANDBRAKE_YAW_ACCEL_MULT - 1) * v1._handbrakeRamp
                            v16 = 1 + (u22.HANDBRAKE_YAW_RATE_MULT - 1) * v1._handbrakeRamp
                            dispatch = if not (0 < v1.vehicleMass) then 781 else 780
                        else
                            v18 = v1.DRIVE_FORCE * 10 / v1.vehicleMass
                            dispatch = 782
                        end
                    elseif dispatch < 782 then
                        v18 = 0
                        dispatch = 782
                    elseif dispatch < 783 then
                        v19 = math.max(v18 * u22.YAW_ACCEL_PER_HPT, u22.YAW_ACCEL_MIN)
                            * v17
                        dispatch = if not v1.NEUTRAL_STEER then 784 else 783
                    else
                        v21 = "NEU"
                        dispatch = 785
                    end
                elseif dispatch < 787 then
                    if dispatch < 785 then
                        v21 = ""
                        dispatch = 785
                    elseif dispatch < 786 then
                        dispatch = if not v1._isTank then 787 else 786
                    else
                        v22 = "TANK"
                        dispatch = 788
                    end
                elseif dispatch < 788 then
                    v22 = ""
                    dispatch = 788
                elseif dispatch < 789 then
                    v1._oscYawCtl = v21 .. v22
                    v17 = (math.abs(v1._yawCapped or v13)) + v19 * v2
                    dispatch = if not (v17 < math.abs(v13)) then 790 else 789
                else
                    v18 = math.sign(v13) * v17
                    v20 = body.AssemblyAngularVelocity
                    body.AssemblyAngularVelocity = v20 + v11 * (v18 - v20:Dot(v11))
                    v1._yawCapped = v18
                    dispatch = 791
                end
            elseif dispatch < 800 then
                if dispatch < 795 then
                    if dispatch < 792 then
                        if dispatch < 791 then
                            v1._yawCapped = v13
                            dispatch = 791
                        else
                            v17 = v1.TURN_SPEED
                            dispatch = if v17 then 793 else 792
                        end
                    elseif dispatch < 793 then
                        v17 = 1.0471975511965976
                        dispatch = 793
                    elseif dispatch < 794 then
                        v20 = v17
                            * (4
                                * math.clamp((math.abs((body.AssemblyLinearVelocity:Dot(v14))) - 5) / 15, 0, 1)
                                + 1)
                            * v16
                        v17 = v10 * (v1.suspension.TRACK_WIDTH or 3) ^ 2 / 4
                        dispatch = if not (v20 < math.abs(v13)) then 797 else 794
                    else
                        v21 = v13 - math.sign(v13) * v20
                        body:ApplyAngularImpulse(v11 * (-v21 * v17))

                        dispatch = if not (0 < (v1.yawInertia or 0)) then 796 else 795
                    end
                elseif dispatch < 797 then
                    if dispatch < 796 then
                        v1._predDWYaw = v1._predDWYaw - v21 * v17 / v1.yawInertia
                        dispatch = 796
                    else
                        v1._oscSpinCapHit = true
                        dispatch = 797
                    end
                elseif dispatch < 798 then
                    v1._lastYawRate = v13
                    v16 = v1._subYawCapT
                    dispatch = if v16 then 799 else 798
                elseif dispatch < 799 then
                    v16 = {}
                    v1._subYawCapT = v16
                    dispatch = 799
                else
                    v16.ref = v1._yawCapped
                    v16.accel = v19
                    v16.maxRate = v20
                    v16.crudeI = v17
                    v1._subYawCap = v16
                    dispatch = 800
                end
            elseif dispatch < 808 then
                if dispatch < 805 then
                    if dispatch < 801 then
                        dispatch = if not v1._steerAO then 853 else 801
                    else
                        v9 = v10 * 80
                        v17 = 0
                        local dispatchExit15 = nil

                        for i22, i192 in ipairs(wheels) do
                            local dispatch16 = 802

                            while true do
                                if not (dispatch16 < 803) then
                                    v17 = v17 + 1
                                    break
                                end

                                if i192.fixedWheel then
                                    break
                                else
                                    dispatch16 = 803
                                end
                            end

                            if dispatchExit15 then
                                break
                            end
                        end

                        dispatch = 805
                    end
                elseif dispatch < 806 then
                    dispatch = if v4 < math.max(v17, 1) / 2 then 807 else 806
                else
                    v18 = not (dispatch < 807)
                    dispatch = 808
                end
            elseif dispatch < 811 then
                if dispatch < 809 then
                    v17 = v7 * CFrame.Angles(0, 1.5707963267948966, 0)
                    v19 = v1.hullAimAzi
                    dispatch = if not v19 then 812 else 809
                elseif dispatch < 810 then
                    dispatch = if 0.01 <= (math.abs(v34)) then 811 else 810
                else
                    v19 = false
                    dispatch = 812
                end
            elseif dispatch < 812 then
                v19 = true
                dispatch = 812
            else
                dispatch = if dispatch < 813 then
                    if not v18 then 815 else 813
                else
                    if not v1.hullAimAzi then 815 else 814
            end
        elseif dispatch < 858 then
            if dispatch < 835 then
                if dispatch < 824 then
                    if dispatch < 819 then
                        if dispatch < 816 then
                            dispatch = if dispatch < 815 then
                                848
                            else
                                if not v1.hullAimAzi then 825 else 816
                        elseif dispatch < 817 then
                            dispatch = if v19 then 825 else 817
                        elseif dispatch < 818 then
                            v20 = v9 * 10
                            v16 = v20
                            dispatch = if v1._steerAOAtt.CFrame == CFrame.identity then
                                819
                            else
                                818
                        else
                            v1._steerAOAtt.CFrame = CFrame.identity
                            dispatch = 819
                        end
                    elseif dispatch < 821 then
                        if dispatch < 820 then
                            v1._steerAO.CFrame = CFrame.Angles(0, v1.hullAimAzi, 0) * v17
                            v21 = v1.TURN_SPEED
                            dispatch = if v21 then 821 else 820
                        else
                            v21 = 0.5235987755982988
                            dispatch = 821
                        end
                    elseif dispatch < 822 then
                        dispatch = if v1._steerAO.MaxAngularVelocity == v21 then 823 else 822
                    elseif dispatch < 823 then
                        v1._steerAO.MaxAngularVelocity = v21
                        dispatch = 823
                    else
                        dispatch = if not (v1._steerAOTorque < v16) then 848 else 824
                    end
                elseif dispatch < 829 then
                    if dispatch < 826 then
                        if dispatch < 825 then
                            v21 = v20 / 0.3
                            v1._steerAOTorque = v1._steerAOTorque
                                + math.min(v16 - v1._steerAOTorque, v21 * v2)
                            dispatch = 848
                        else
                            dispatch = if v1._steerAOAtt.CFrame == CFrame.identity then
                                827
                            else
                                826
                        end
                    elseif dispatch < 827 then
                        v1._steerAOAtt.CFrame = CFrame.identity
                        dispatch = 827
                    elseif dispatch < 828 then
                        v1._steerAO.CFrame = v17
                        v1._subAOActive = true
                        v20 = 0
                        v21 = body.AssemblyLinearVelocity
                        v21 = v21 - v11 * v21:Dot(v11)
                        dispatch = if not (2 < (v21:Dot(v14))) then 829 else 828
                    else
                        v22 = v21.Unit
                        v20 = math.atan2((v14:Cross(v22)):Dot(v11), (v14:Dot(v22)))
                        dispatch = 829
                    end
                elseif dispatch < 832 then
                    if dispatch < 830 then
                        v21 = false
                        dispatch = if not (0 < v1.ESC_STRENGTH) then 834 else 830
                    elseif dispatch < 831 then
                        v21 = false
                        dispatch = if not (u22.CS_HOLD_MIN_SLIP < (math.abs(v20))) then 834 else 831
                    else
                        dispatch = if (math.sign(v23)) == -math.sign(v20) then 833 else 832
                    end
                elseif dispatch < 833 then
                    v21 = false
                    dispatch = 834
                elseif dispatch < 834 then
                    v21 = true
                    dispatch = 834
                else
                    v1._csHoldDbg = v21
                    dispatch = if v6 < 0.1 then 836 else 835
                end
            elseif dispatch < 845 then
                if dispatch < 840 then
                    if dispatch < 837 then
                        dispatch = if dispatch < 836 then
                            if not v21 then 839 else 836
                        else
                            if v1._steerAO.MaxAngularVelocity == 30 then 838 else 837
                    elseif dispatch < 838 then
                        v1._steerAO.MaxAngularVelocity = 30
                        dispatch = 838
                    elseif dispatch < 839 then
                        v16 = v9
                        dispatch = 844
                    else
                        v20 = v1.TURN_SPEED
                        dispatch = if v20 then 841 else 840
                    end
                elseif dispatch < 842 then
                    if dispatch < 841 then
                        v20 = 1.0471975511965976
                        dispatch = 841
                    else
                        dispatch = if v1._steerAO.MaxAngularVelocity == v20 then 843 else 842
                    end
                elseif dispatch < 843 then
                    v1._steerAO.MaxAngularVelocity = v20
                    dispatch = 843
                elseif dispatch < 844 then
                    v16 = 0
                    v1._steerAOTorque = 0
                    dispatch = 844
                else
                    dispatch = if not (v1._steerAOTorque < v16) then 846 else 845
                end
            elseif dispatch < 850 then
                if dispatch < 847 then
                    if dispatch < 846 then
                        v21 = v9 / 0.3
                        v1._steerAOTorque = v1._steerAOTorque
                            + math.min(v16 - v1._steerAOTorque, v21 * v2)
                        dispatch = 848
                    else
                        dispatch = if not (v16 < v1._steerAOTorque) then 848 else 847
                    end
                elseif dispatch < 848 then
                    v22 = v9 / 0.2
                    v1._steerAOTorque = v1._steerAOTorque
                        - math.min(v1._steerAOTorque - v16, v22 * v2)
                    dispatch = 848
                elseif dispatch < 849 then
                    dispatch = if v1._steerAO.MaxTorque == v1._steerAOTorque then 853 else 849
                else
                    v1._steerAO.MaxTorque = v1._steerAOTorque
                    dispatch = 853
                end
            elseif dispatch < 853 then
                if dispatch < 851 then
                    dispatch = if not v1._steerAO then 853 else 851
                elseif dispatch < 852 then
                    dispatch = if v1._steerAO.MaxTorque == 0 then 853 else 852
                else
                    v1._steerAO.MaxTorque = 0
                    dispatch = 853
                end
            elseif dispatch < 854 then
                dispatch = if not v1._subPending then 855 else 854
            elseif dispatch < 855 then
                v1._subPending = false
                v1:_stepSubsteps(v1._subWheels, v1._subN, v1._subH, v2, v1._subPreVel, v1._subPreAngVel, v1._subUp, v1._subMass, v1._subGravity)

                dispatch = 855
            else
                local dispatchExit16 = nil

                for i23, i202 in ipairs(wheels) do
                    local dispatch17 = 856

                    while true do
                        i202._steerPrevFrame = i202._steerAngle
                        break
                    end

                    if dispatchExit16 then
                        break
                    end
                end

                dispatch = 858
            end
        elseif dispatch < 891 then
            if dispatch < 875 then
                if dispatch < 863 then
                    if dispatch < 860 then
                        dispatch = if dispatch < 859 then
                            if not u22.DEBUG then 874 else 859
                        else
                            if 0.05 < (math.abs(v12)) then 861 else 860
                    elseif dispatch < 861 then
                        dispatch = if not (0.05 < (math.abs(v23))) then 874 else 861
                    elseif dispatch < 862 then
                        v1._debugTimer = (v1._debugTimer or 0) + v2
                        dispatch = if not (u22.DEBUG_INTERVAL <= v1._debugTimer) then 874 else 862
                    else
                        v1._debugTimer = 0
                        dispatch = if not (0 < v1.vehicleMass) then 864 else 863
                    end
                elseif dispatch < 865 then
                    v8 = if dispatch < 864 then v1.vehicleMass else body.AssemblyMass
                    dispatch = 865
                elseif dispatch < 873 then
                    v11 = 0
                    v13 = 0
                    v14 = 0
                    v15 = 0
                    v16 = 0
                    v17 = 0
                    v18 = 0
                    local dispatchExit17 = nil

                    for i24, i212 in ipairs(wheels) do
                        local dispatch18 = 866

                        while true do
                            if dispatch18 < 869 then
                                if dispatch18 < 867 then
                                    v6 = i212._debug

                                    if not i212.powered then
                                        break
                                    else
                                        dispatch18 = 867
                                    end
                                elseif dispatch18 < 868 then
                                    if not i212._grounded then
                                        break
                                    else
                                        dispatch18 = 868
                                    end
                                elseif not v6 then
                                    break
                                else
                                    dispatch18 = 869
                                end
                            elseif dispatch18 < 870 then
                                v17 = v17 + 1
                                v11 = v11 + (v6.baseDrive or 0)
                                v13 = v13 + (v6.rawDrive or 0)
                                v14 = v14 + (v6.driveForce or 0)
                                v15 = v15 + (v6.slopeLong or 0)
                                v16 = v16 + (v6.rollResist or 0)
                                v44 = math.abs(v6.rawDrive or 0)

                                if not (v44 > 1) then
                                    break
                                else
                                    dispatch18 = 870
                                end
                            else
                                if not (dispatch18 < 871) then
                                    v18 = v18 + 1
                                    break
                                end

                                if not ((math.abs(v6.driveForce or 0)) < v44 * 0.95) then
                                    break
                                else
                                    dispatch18 = 871
                                end
                            end
                        end

                        if dispatchExit17 then
                            break
                        end
                    end

                    dispatch = 873
                elseif dispatch < 874 then
                    v34 = body.AssemblyLinearVelocity:Dot(body.CFrame.LookVector)
                    v19 = v14 + v15 + v16

                    print(string.format("[Qhassis DEBUG] %s  gear=%d rpm=%.0f gearRatio=%.2f\n  thr=%.2f steer=%.2f speed=%.1f  engScale=%.2f\n  baseDriveF=%.0f rawDriveF=%.0f driveF=%.0f  slopeResist=%.0f rollResist=%.0f\n  netForce=%.0f  accel=%.2f stud/s^2  poweredGrounded=%d/%d  gripLimited=%d", v1._debugName or "?", v1.currentGear, v1.engineRPM, math.abs((v1:_getGearRatio())), v12, v23, v34, v85, v11, v13, v14, v15, v16, v19, v19 / v8, v17, #wheels, v18))

                    dispatch = 874
                else
                    dispatch = if not u22.DEBUG_STEER_OSC then 902 else 875
                end
            elseif dispatch < 885 then
                if dispatch < 882 then
                    if dispatch < 881 then
                        v11 = nil
                        local dispatchExit18 = nil

                        for i25, i222 in ipairs(wheels) do
                            local dispatch19 = 876

                            while true do
                                if not (dispatch19 < 878) then
                                    if not (dispatch19 < 879) then
                                        v11 = i222
                                        dispatchExit18 = 881
                                        break
                                    end

                                    if not i222._debug then
                                        break
                                    else
                                        dispatch19 = 879
                                    end
                                elseif dispatch19 < 877 then
                                    if i222.steerMode ~= "Ackermann" then
                                        break
                                    else
                                        dispatch19 = 877
                                    end
                                elseif not i222._grounded then
                                    break
                                else
                                    dispatch19 = 878
                                end
                            end

                            if dispatchExit18 then
                                break
                            end
                        end

                        if not dispatchExit18 then end

                        dispatch = 881
                    else
                        v85 = v23
                        dispatch = if not v11 then 901 else 882
                    end
                elseif dispatch < 883 then
                    dispatch = if 0.05 < (math.abs(v85)) then 884 else 883
                elseif dispatch < 884 then
                    dispatch = if not (0.05 < (math.abs(v1._oscPrevYaw or 0))) then 901 else 884
                else
                    v14 = body.AssemblyAngularVelocity:Dot(body.CFrame.UpVector)
                    v13 = v11._debug
                    v15 = v11._steerAngle or 0
                    v16 = v13.latForce or 0
                    v17 = v1._oscPrevLatForce or v16
                    v18 = math.deg(v15 - (v1._oscPrevSteerAngle or v15))
                    v19 = v13.latBudget or 0
                    v20 = false
                    dispatch = if not (v19 > 0) then 888 else 885
                end
            elseif dispatch < 888 then
                if dispatch < 886 then
                    v21 = math.abs(v16)
                    dispatch = if v19 - 1 <= v21 then 887 else 886
                else
                    v20 = not (dispatch < 887)
                    dispatch = 888
                end
            elseif dispatch < 889 then
                v21 = v13.angYaw or 0
                v22 = v21 - (v1._oscPrevAngYaw or v21)
                dispatch = if not (0.05 < (math.abs(v22))) then 890 else 889
            else
                v24 = if dispatch < 890 then
                    math.abs((v1._oscPrevNetYaw or 0) * v2 / v22)
                else
                    0
                dispatch = 891
            end
        elseif dispatch < 901 then
            if dispatch < 896 then
                if dispatch < 893 then
                    if dispatch < 892 then
                        v25 = print
                        v26 = string.format
                        v29 = math.deg(v15)
                        v31 = v13.vLat or 0
                        v32 = v13.vRot or 0
                        dispatch = if not (v16 * v17 < 0) then 893 else 892
                    else
                        v35 = " FLIP"
                        dispatch = 894
                    end
                elseif dispatch < 894 then
                    v35 = "     "
                    dispatch = 894
                elseif dispatch < 895 then
                    v36 = v13.driveForce or 0
                    dispatch = if not v20 then 896 else 895
                else
                    v37 = " B"
                    dispatch = 897
                end
            elseif dispatch < 898 then
                if dispatch < 897 then
                    v37 = "  "
                    dispatch = 897
                else
                    v38 = math.deg(v13.angYaw or 0)
                    v39 = v13.lever or 0
                    v40 = v1._oscNetYawTorque or 0
                    v41 = v13.vLong or 0
                    v42 = v1.yawInertia or 0
                    v45 = v1._oscYawCtl or "?"
                    dispatch = if not v1._oscSpinCapHit then 899 else 898
                end
            elseif dispatch < 899 then
                v46 = "S"
                dispatch = 900
            elseif dispatch < 900 then
                v46 = "-"
                dispatch = 900
            else
                v25(v26("[OSC] steer=%+.2f A=%+6.1f dA=%+5.2f | vLat=%+6.2f vRot=%+7.1f lat=%+8.0f%s | drv=%+8.0f budg=%7.0f%s | aYaw=%+6.1f lev=%5.1f netT=%+9.0f spd=%5.1f | Iyaw=%.0f Iimp=%.0f ctl=%s%s", v85, v29, v18, v31, v32, v16, v35, v36, v19, v37, v38, v39, v40, v41, v42, v24, v45, v46))

                v1._oscPrevSteerAngle = v15
                v1._oscPrevYaw = v14
                v1._oscPrevLatForce = v16
                v1._oscPrevAngYaw = v21
                v1._oscPrevNetYaw = v1._oscNetYawTorque or 0
                dispatch = 902
            end
        elseif dispatch < 906 then
            if dispatch < 903 then
                if dispatch < 902 then
                    v1._oscPrevSteerAngle = nil
                    v1._oscPrevYaw = nil
                    v1._oscPrevLatForce = nil
                    dispatch = 902
                else
                    dispatch = if not u22.DEBUG_REVERSE then 918 else 903
                end
            elseif dispatch < 904 then
                dispatch = if v1.currentGear < 0 then 905 else 904
            elseif dispatch < 905 then
                dispatch = if not (v12 < -0.05) then 918 else 905
            else
                v1._dbgRevTimer = (v1._dbgRevTimer or 0) + v2
                dispatch = if not (0.12 <= v1._dbgRevTimer) then 918 else 906
            end
        elseif dispatch < 916 then
            if dispatch < 912 then
                v1._dbgRevTimer = 0
                v11 = 0
                v13 = 0
                local dispatchExit19 = nil

                for i26, i232 in ipairs(wheels) do
                    local dispatch20 = 907

                    while true do
                        if not (dispatch20 < 909) then
                            if not (dispatch20 < 910) then
                                v11 = v11 + (v19.driveForce or 0)
                                v13 = v19.slopeLong or v13
                                break
                            end

                            if not v19 then
                                break
                            else
                                dispatch20 = 910
                            end
                        elseif dispatch20 < 908 then
                            v19 = i232._debug

                            if not i232.powered then
                                break
                            else
                                dispatch20 = 908
                            end
                        elseif not i232._grounded then
                            break
                        else
                            dispatch20 = 909
                        end
                    end

                    if dispatchExit19 then
                        break
                    end
                end

                dispatch = 912
            elseif dispatch < 913 then
                v14 = body.CFrame.LookVector
                v15 = body.AssemblyLinearVelocity:Dot(v14)
                v16 = body.AssemblyLinearVelocity.Y
                v17 = math.deg((math.asin((math.clamp(v14.Y, -1, 1)))))
                v14 = "-"
                dispatch = if next(v1._lugGears) == nil then 917 else 913
            else
                v18 = {}
                local dispatchExit20 = nil

                for k2, i242 in pairs(v1._lugGears) do
                    local dispatch21 = 914

                    while true do
                        v18[#v18 + 1] = (string.format("%d@%.1f", k2, i242))
                        break
                    end

                    if dispatchExit20 then
                        break
                    end
                end

                dispatch = 916
            end
        elseif dispatch < 917 then
            v14 = table.concat(v18, ",")
            dispatch = 917
        else
            if not (dispatch < 918) then
                v1.float:step(v2, v12, v23)
                debug.profileend()

                return v4, v5
            end

            print(string.format("[REV] gear=%d shiftT=%.2f sinceShift=%.2f thr=%.2f | vLong=%.1f vUp=%.1f pitch=%.1f bodyY=%.2f | wdRPM=%.0f engRPM=%.0f drvAcc=%.2f | driveF=%.0f slopeF=%.0f | lug=%s | up=%.0f dn=%.0f rl=%.0f", v1.currentGear, v1._shiftTimer or 0, _simClock - (v1._lastShiftClock or 0), v12, v15, v16, v17, body.Position.Y, v1._dbgWDRPM or 0, v1.engineRPM, v1._dbgDrivenAccel or 0, v11, v13, v14, v1.UPSHIFT_RPM, v1.DOWNSHIFT_RPM, v1.REDLINE_RPM))

            dispatch = 918
        end
    end
end

function u22:_stepMotorcycleLean(a2, a3, a4)
    -- Line: 2879
    -- upvalues: u22 (val)
    -- types: self: table, a2: number, a3: number, a4: number
    local body = self.body

    if not body then
        return
    end

    local CFrame_2 = body.CFrame
    local LookVector = CFrame_2.LookVector
    local UpVector = CFrame_2.UpVector
    local AssemblyAngularVelocity = body.AssemblyAngularVelocity
    local AssemblyLinearVelocity = body.AssemblyLinearVelocity
    local v1 = math.clamp(((AssemblyLinearVelocity - Vector3.new(0, 1, 0) * AssemblyLinearVelocity:Dot((Vector3.new(0, 1, 0)))).Magnitude - u22.MOTORCYCLE_LEAN_MIN_SPEED) / 5, 0, 1)
    local v2 = (math.clamp(a4 or 0, -1, 1)) * u22.MOTORCYCLE_MAX_LEAN * v1
    v1 = CFrame_2.RightVector
        - Vector3.new(0, 1, 0) * CFrame_2.RightVector:Dot((Vector3.new(0, 1, 0)))
    local Unit = if not (0.0001 < v1.Magnitude) then CFrame_2.RightVector else v1.Unit
    local v3 = Vector3.new(0, 1, 0) * math.cos(v2) + Unit * math.sin(v2)
    v1 = v3 - LookVector * v3:Dot(LookVector)
    v2 = 0

    if 0.0001 < v1.Magnitude then
        local Unit_2 = v1.Unit
        v2 = math.atan2((UpVector:Cross(Unit_2)):Dot(LookVector), (UpVector:Dot(Unit_2)))
    end

    v1 = AssemblyAngularVelocity:Dot(LookVector)
    body:ApplyAngularImpulse(LookVector * ((u22.MOTORCYCLE_LEAN_STIFFNESS * v2 - u22.MOTORCYCLE_LEAN_DAMPING * v1) * a3 * a2))
end

function u22.getDebugData(a1) -- Line: 2915
    local v1
    local v2 = {}
    local v3 = a1.body
        and a1.body.AssemblyLinearVelocity:Dot(a1.body.CFrame.LookVector)
        or 0

    for i, v in ipairs(a1.wheels) do
        v1 = {
            name = v.part.Name,
            part = v.part,
            powered = v.powered,
            steerMode = v.steerMode,
            grounded = v._grounded,
            debug = v._debug,
            vecForce = v.vecForce,
            contactPos = v._contactPos,
        }
        v2[i] = v1
    end

    return v2, v3, a1.currentGear, a1.engineRPM
end

function u22:clearForces() -- Line: 2933
    if self._yawLimTorque then
        self._yawLimTorque.Torque = Vector3.new(0, 0, 0)
    end

    local v1 = self

    for i, v in ipairs(self.wheels) do
        if v.spring then
            v.spring.MaxForce = 0
        end

        if v.vecForce then
            v.vecForce.Force = Vector3.new(0, 0, 0)
        end

        if v.suspVForce then
            v.suspVForce.Force = Vector3.new(0, 0, 0)
        end
    end

    if v1._steerAO then
        if v1._steerAO.MaxTorque ~= 0 then
            v1._steerAO.MaxTorque = 0
        end

        v1._steerAOTorque = 0
    end
end

return u22