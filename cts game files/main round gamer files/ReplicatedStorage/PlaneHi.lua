-- Script path: game:GetService("ReplicatedStorage").PlaneHi
-- Decompile time: 1693.41 ms

local u0 = {}
u0.__index = u0
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")
local TextChatService = game:GetService("TextChatService")
local u26 = Players.LocalPlayer:WaitForChild("PlayerGui")

local function isTyping() -- Line: 13; upvalues: UserInputService (val), TextChatService (val)
    if UserInputService:GetFocusedTextBox() then
        return true
    end

    local ChatInputBarConfiguration = TextChatService:FindFirstChildOfClass("ChatInputBarConfiguration")
    local v1 = false

    if ChatInputBarConfiguration ~= nil then
        v1 = ChatInputBarConfiguration.IsFocused == true
    end

    return v1
end

local CC = require((game:GetService("ReplicatedStorage")):WaitForChild("CC"))
local RigConversion = require((game:GetService("ReplicatedStorage")):WaitForChild("RigConversion"))
local Aero = require(script.Aero)
local ControlSurfaces = require(script.ControlSurfaces)
local FlightMode = require(script.FlightMode)
local Autopilot = require(script.Autopilot)
local Engine = require(script.Engine)
local UnattendedEngine = require(script.Parent:WaitForChild("UnattendedEngine"))
local FuelTanks = require(script.FuelTanks)
local Avionics = require(script.Avionics)
local CoolingSystem = require(script.CoolingSystem)
local LandingGear = require((((game:GetService("ReplicatedStorage")):WaitForChild("VehicleModuleScripts")):WaitForChild("HeliControls")):WaitForChild("LandingGear"))
local Sound = require(script.Sound)
local Contrails = require(script.Contrails)
local ExhaustReport = require(script.ExhaustReport)
local Lighting = require(script.Lighting)
local FlightDebug = require(script.FlightDebug)
local Surfaces = require(script.Surfaces)
local PropEffects = require(script.PropEffects)
local Turbulence = require(script.Turbulence)
local WindProfile = require(script.WindProfile)
local WindRegions = require(script.WindRegions)
local LandingScore = require(script.LandingScore)
local ILS = require(script.ILS)
local ILSDisplay = require(script.ILSDisplay)
local CrashCam = require(script.CrashCam)
local ThrottleQuadrant = require(script.ThrottleQuadrant)
local Stores = require(script.Stores)
local flightdeck = require(((game:GetService("ReplicatedStorage")):WaitForChild("PlaneCockpit")):WaitForChild("flightdeck"))
u0.planemodulesstr = {
    "Fuselage",
    "Wings",
    "Engine",
    "Fuel Tank",
    "Avionics",
    "Cooling System",
    "LandingGear",
    "Elevator",
    "Rudder",
    "Ailerons",
    "Prop",
    "Flap",
    "Driver",
    "Gunner",
    "Commander",
    "Missile",
    "MAW",
    "LWS",
    "IRCM",
    "Secondary",
    "Radar",
}
u0._studio = game:GetService("RunService"):IsStudio()

function u0.testAimCF(a1) -- Line: 76; upvalues: u0 (val)
    if u0._studio then
        local Attribute = workspace:GetAttribute("TestAimDir")

        if typeof(Attribute) == "Vector3" and 0.001 < Attribute.Magnitude then
            return CFrame.lookAt(Vector3.new(0, 0, 0), Attribute.Unit)
        end
    end

    return a1
end

u0.planemodulealiases = {Aileron = "Ailerons", Wing = "Wings", Elevon = "Elevator", Radiator = "Cooling System"}
local CleanRigging = RigConversion.Scales.CleanRigging
local u222 = {
    WING_AREA = 200,
    WING_ASPECT_RATIO = 6,
    LIFT_POWER = 1,
    RUDDER_POWER = 0.2,
    WING_PARASITE_DRAG = 0.0005,
    WING_GROUND_EFFECT_HEIGHT = 28,
    WING_GROUND_EFFECT_BONUS = 0.25,
    GROUND_EFFECT_ANNUNCIATE = 0.05,
    RUDDER_ASPECT_RATIO = 3,
    WING_SPAN = 44,
    FIN_SIDEWASH = 0.15,
    MOMENT_SCALE = 0.0012,
    STALL_ANGLE = 16,
    STALL_RECOVERY_ANGLE = 12,
    STALL_HYSTERESIS = 4,
    SPIN_DALPHA_CLAMP = 0.5,
    SPIN_DRAG_YAW_GAIN = 1,
    SPIN_TAIL_FADE = 0.75,
    STALL_PITCH_BREAK = 0,
    STALL_BREAK_RANGE = 4,
    STALL_ELEVATOR_AUTHORITY = 0.6,
    STALL_AILERON_AUTHORITY = 0.7,
    STALL_ELEVATOR_RECOVERY = 0.85,
    STALL_FLAT_PLATE_CL = 0.65,
    STALL_BREAK_CL_FRACTION = 0.8,
    STALL_BLEND_DEG = 8,
    CURVE_TAIL_BLEND_DEG = 10,
    STALL_DRAG_RANGE = 10,
    STALL_DRAG_MULT = 0,
    SPIN_AUTOROTATION = 0,
    SPIN_YAW_COUPLING = 0,
    STALL_WING_DROP = 0.15,
    THROTTLE_RATE = 0.5,
    AB_DETENT = 0.9,
    AB_DETENT_HOLD_TIME = 0.6,
    ENGINE_MAX_THRUST = 3000,
    ENGINE_MAX_TEMP = 950,
    ENGINE_CRITICAL_TEMP = 1150,
    ENGINE_MAX_RPM = 100,
    STUDS_PER_METER = 3.57,
    METERS_PER_SECOND_TO_KNOTS = 1.94384,
    FLIGHT_MODE_DEFAULT = 0,
    INDI_K_RATE = 8,
    INDI_AUTH = 6,
    INDI_AUTH_FBW = 40,
    INDI_LPF_HZ = 12,
    INDI_G_MIN = 0.05,
    INDI_G_TRIM = 0.45,
    INDI_G_TRIM_ROLL = 0.25,
    INDI_G_TRIM_PITCH = 0.9,
    INDI_NU_MARGIN = 0.8,
    AP_AT_KP = 0.04,
    AP_AT_KI = 0.012,
    AP_AT_KD = 2.5,
    AP_AT_RATE = 0.8,
    AP_AT_SEL_KT = 20,
    AP_MIN_ENGAGE_MS = 25,
    AP_SPD_MARGIN = 1.3,
    TREND_SECONDS = 10,
    CAMERA_EASE_SPEED = 1.8,
    CAMERA_EASE_TIME = 0.9,
}
u222.CAMERA_OFFSET = Vector3.new(0, 4, 40)
u222.AIM_ATT_PITCH_P_FBW = 5
u222.AIM_ATT_PITCH_D_FBW = 0.02
u222.AIM_ATT_ROLL_P_FBW = 2.5
u222.AIM_ATT_ROLL_D_FBW = 0.01
u222.AIM_BANK_D = 1.5
u222.CS_RAMP_UP_FBW = 16
u222.CS_RAMP_DOWN_FBW = 20
u222.VREF_FACTOR = 1.3
u222.VR_FACTOR = 1.15
u222.MOUSE_AIM_ENABLED = true
u222.MOUSE_AIM_MODE = "pid"
u222.MANUAL_STICK = false
u222.AIM_STICK_PITCH_DEG = 10
u222.AIM_STICK_ROLL_DEG = 15
u222.AIM_STICK_CURVE = 1.5
u222.LETGO_SEP_FULL = 0.15
u222.LETGO_SEP_RELEASE = 0.03
u222.LETGO_YAW_DEG = 10
u222.LETGO_ROLL_DEG = 20
u222.LETGO_RETURN_S = 1
u222.GYRO_CORRECTION = true
u222.CL_BETA_RESIDUAL = 0
u222.AIM_ATT_PITCH_P = 3
u222.AIM_ATT_PITCH_D = 0.03
u222.AIM_ATT_ROLL_P = 1.8
u222.AIM_ATT_ROLL_D = 0.02
u222.AIM_MAX_PITCH_RATE = 1.1
u222.AIM_MAX_ROLL_RATE = 2.2
u222.AIM_BANK_P = 2.4
u222.AIM_STEEP_BANK_DEG = 60
u222.AIM_LEVEL_TURN_COS_FLOOR = 0.25
u222.AIM_G_FRACTION = 1
u222.AIM_ALPHA_LIMIT = 0.75
u222.AIM_ALPHA_FADE = 0.25
u222.AIM_ROLL_PRIORITY = 0
u222.AIM_LEVEL_TURN = true
u222.AIM_LIFT_SLOPE = 4.9
u222.AIM_TURN_COMP_MAX_DEG = 5
u222.AIM_ALT_PROTECT = false
u222.AIM_ALT_PROTECT_MARGIN = 0.85
u222.AIM_ALT_PROTECT_FADE_DEG = 20
u222.AIM_ALT_PROTECT_MIN_BANK_DEG = 30
u222.AIM_ALT_HOLD = true
u222.AIM_ALT_HOLD_BAND_DEG = 3
u222.AIM_ALT_HOLD_BANK_DEG = 8
u222.AIM_ALT_HOLD_P = 0.5
u222.AIM_ALT_HOLD_VS_MAX = 30
u222.AIM_ALT_HOLD_MAX_DEG = 4
u222.AIM_TERRAIN_PROTECT = false
u222.AIM_TERRAIN_FLOOR_STUDS = 45
u222.AIM_TERRAIN_PRED_S = 1.6
u222.AIM_TERRAIN_MAX_BANK_DEG = 30
u222.AIM_TERRAIN_PULL_DEG = 8
u222.ENV_BANK_PROTECT = true
u222.ENV_BANK_NEUTRAL_DEG = 33
u222.ENV_BANK_MAX_DEG = 67
u222.ENV_BANK_RETURN_GAIN = 1.2
u222.ENV_ALPHA_PROTECT = true
u222.ENV_ALPHA_PROTECT_GAIN = 2
u222.ENV_ALPHA_MAX_FRAC = 0.9
u222.ENV_ALPHA_PUSH_GAIN = 3
u222.ENV_SPEED_PROTECT = true
u222.ENV_VMO_FRACTION = 0.95
u222.ENV_OVERSPEED_BAND = 0.08
u222.ENV_OVERSPEED_PULL_DEG = 6
u222.ENV_OVERSPEED_PULL = 0.15
u222.AIM_PURSUIT_START_DEG = 45
u222.AIM_PURSUIT_FULL_DEG = 120
u222.AIM_PURSUIT_MAX_BANK_DEG = 100
u222.AIM_PERSONALITY = "ga"
u222.AIM_PITCH_KP = 3
u222.AIM_PITCH_KI = 0.15
u222.AIM_PITCH_KD = 0.02
u222.AIM_ROLL_KP = 2.5
u222.AIM_ROLL_KI = 0
u222.AIM_ROLL_KD = 0.015
u222.AIM_ROLL_AUTHORITY = 0.6
u222.AIM_ROLL_AUTHORITY_FBW = 0.85
u222.AIM_I_LIMIT = 0.5
u222.AIM_I_LEAK = 0.6
u222.AIM_RECENTER_SPEED = 0
u222.AIM_COORD_GAIN = 0.22
u222.AIM_DEADZONE_DEG = 0.25
u222.AIM_SKID_GAIN = 0.14
u222.AIM_SKID_REF_SPEED = 30
u222.AIM_TOP_RUDDER_GAIN = 0.2
u222.AIM_TOP_RUDDER_ONSET_DEG = 45
u222.AIM_GAIN_REF_SPEED = 28
u222.INERTIA_PITCH = 5
u222.INERTIA_YAW = 6
u222.INERTIA_ROLL = 5
u222.CS_MIN_SPEED = 0
u222.CS_FULL_SPEED = 18
u222.FUEL_KG_PER_LITRE = 0.8
u222.KG_PER_MASS_UNIT = 21.952
u222.FUEL_BURN_RATE = 0.35
u222.ENGINE_HEAT_RATE = 85
u222.ENGINE_COOL_RATE = 0.3
u222.ENGINE_AB_HEAT_MULT = 1.8
u222.RATE_HAT_CLAMP = 0.5
u222.RUDDER_BETA_LIMIT = 18
u222.SURFACE_ELEVATOR_DEG = 25
u222.SURFACE_AILERON_DEG = 20
u222.SURFACE_RUDDER_DEG = 25
u222.SURFACE_FLAP_DEG = 40
u222.FLAP_NOTCHES = 3
u222.FLAP_RATE = 0.35
u222.AUTO_FLAPS = true
u222.AUTOFLAP_EXTEND_VS = 1.35
u222.AUTOFLAP_RETRACT_VS = 1.5
u222.AUTOFLAP_VFE_VS = 1.8
u222.AUTOFLAP_STEP_S = 2
u222.AUTOFLAP_MANUAL_HOLD_S = 15
u222.AUTOFLAP_TAKEOFF_DETENT = 1
u222.AUTOFLAP_TAXI_VS = 0.6
u222.AUTOFLAP_TAKEOFF_LOCK_S = 20
u222.AUTOFLAP_PERF_EXTEND_VS = 1.15
u222.AUTOFLAP_PERF_RETRACT_VS = 1.25
u222.AUTOFLAP_POWER_LO = 0.6
u222.AUTOFLAP_POWER_HI = 0.85
u222.AUTOFLAP_EXTEND_N_MAX = 1.2
u222.FLAPS_LIFT_BONUS = 0.45
u222.FLAPS_STALL_SHIFT = 4
u222.FLAPS_DRAG = 1.2
u222.WING_SPAN_STATION = 11.5
u222.WING_STRIKE_SPEED = 7
u222.WING_LOSS_ROLL_BOOST = 3.5
u222.MIN_AERO_SPEED = 2.2
u222.STALL_MIN_AIRSPEED = 8
u222.G_LIMIT_PITCH = 6
u222.G_LIMIT_NEG = -3
u222.G_LIMIT_FADE = 0.25
u222.TURBULENCE_ENABLED = true
u222.TURB_ROLL_LENGTH = 18
u222.TURB_EVOLVE_RATE = 0.05
u222.TURB_SPAN_GAIN = 1
u222.TURB_DALPHA_CLAMP = 0.12
u222.WIND_REGIONS_ENABLED = true
u222.REGION_MAX_MPS = 45
u222.REGION_DALPHA_CLAMP = 0.12
u222.GEAR_AUTO_TUNE = true
u222.GEAR_HEAVE_HZ = 2
u222.GEAR_DAMPING_RATIO = 0.4
u222.GEAR_REBOUND_RATIO = 1
u222.GEAR_STICTION = true
u222.GEAR_SLIP_ANGLE_TYRES = true
u222.LANDING_SCORE_ENABLED = true
u222.LANDING_PITCH_MIN_DEG = 2
u222.LANDING_PITCH_MAX_DEG = 9
u222.LANDING_TAILSTRIKE_DEG = 13
u222.LANDING_CARD_HOLD_S = 14
u222.PROP_EFFECTS_ENABLED = true
u222.PROP_DIRECTION = 1
u222.PROP_TORQUE_GAIN = 0.06
u222.PROP_SLIPSTREAM_GAIN = 0.1
u222.PROP_SLIPSTREAM_REF_SPEED = 25
u222.PROP_PFACTOR_GAIN = 0.35
u222.PROP_GYRO_GAIN = 0.03
u222.PROP_MAX_RPS = 45
u222.JET_N2_IDLE = 0.6
u222.JET_N1_FLOOR_N2 = 0.3
u222.JET_N1_MAP_EXP = 1.6
u222.JET_LEVER_EXP = 0.85
u222.JET_SPOOL_GAIN = 2.2
u222.JET_ACCEL_MIN = 0.05
u222.JET_ACCEL_MAX = 0.3
u222.JET_DECEL_RATE = 0.35
u222.JET_LP_TAU = 1.1
u222.JET_LP_TAU_WM = 3
u222.JET_SPOOLDOWN_TAU = 9
u222.JET_THRUST_EXP = 2.6
u222.JET_SIGMA_EXP = 0.85
u222.JET_RAM_FRAC = 0.3
u222.JET_RAM_REF_SPEED = 300
u222.JET_WM_N1_MAX = 0.5
u222.JET_WM_N2_MAX = 0.3
u222.JET_WM_REF_SPEED = 250
u222.JET_STARTER_ACCEL = 0.05
u222.JET_STARTER_CUT_N2 = 0.45
u222.JET_LIGHT_N2 = 0.16
u222.JET_CRANK_MIN_TIME = 2
u222.JET_LIGHT_RAMP = 2
u222.JET_START_ACCEL = 0.09
u222.JET_RELIGHT_N2 = 0.1
u222.JET_FLAMEOUT_FRAC = 0.6
u222.JET_EGT_IDLE = 430
u222.JET_EGT_MAX = 830
u222.JET_EGT_LIGHTOFF = 560
u222.JET_EGT_ACCEL_ADD = 90
u222.JET_AB_EGT_ADD = 90
u222.JET_EGT_TAU_UP = 1.6
u222.JET_EGT_TAU_DOWN = 6
u222.JET_IDLE_BURN = 0.1
u222.JET_START_BURN = 0.15
u222.PROP_RPM_MAX = 2700
u222.PROP_RPM_IDLE = 700
u222.PROP_RPM_REDLINE_FRAC = 1.05
u222.PROP_OVERSPEED_DAMAGE = 25
u222.PROP_RPM_BURST_FRAC = 1.55
u222.PROP_DIAMETER_M = nil
u222.PROP_GOVERNOR = true
u222.PROP_GOV_RPM = nil
u222.PROP_GOV_RPM_MIN = nil
u222.PROP_GOV_MIN_FRAC = 0.815
u222.PROP_GOV_SCHED_START = 0.2
u222.PROP_GOV_GAIN = 20
u222.PROP_GOV_RATE = 0.7
u222.PROP_GOV_LEAD = 0.15
u222.PROP_PITCH_FIXED = 0.45
u222.PROP_J_ZERO_FINE = 0.7
u222.PROP_J_ZERO_COARSE = 2.2
u222.PROP_CP_FINE = 0.75
u222.PROP_CP_PITCH_EXP = 1.5
u222.PROP_ETA_MAX = 0.85
u222.PROP_J_ETA_PEAK = 1.25
u222.PROP_ETA_FALLOFF = 1.2
u222.PROP_TORQUE_PEAK_FRAC = 0.65
u222.PROP_TORQUE_CURVATURE = 1.5
u222.PROP_IDLE_MAP = 0.15
u222.PROP_IDLE_GAIN = 1.5
u222.PROP_MOTORING_LINEAR = 0.04
u222.PROP_MOTORING_QUAD = 0.26
u222.PROP_MOTORING_OVERSPEED = 3
u222.PROP_SEIZE_FRICTION = 8
u222.PROP_WINDMILL_EXTRA = 1
u222.PROP_SHAFT_INERTIA = 2.5
u222.PROP_TURBO_DENSITY = nil
u222.PROP_COOL_STATIC = 0.3
u222.PROP_COOL_REF_SPEED = 50
u222.PROP_STARTER_TORQUE = 0.35
u222.PROP_STARTER_MAX_RPM = 0.15
u222.PROP_CRANK_TIME = 1.6
u222.PROP_LIGHT_RPM = 0.05
u222.PROP_FIRE_RAMP = 0.9
u222.PROP_START_ENRICH = 0.3
u222.PROP_RELIGHT_RPM = 0.18
u222.PROP_FLAMEOUT_RPM = 0.045
u222.PROP_PITCH_SPEED = 25
u222.PROP_WINDMILL_DRAG = 0.0124
u222.AIM_MAX_PUSH_RATE = 1.1
u222.FLAPS_PITCH_MOMENT = -1800
u222.FLAPS_MOMENT_REF_SPEED = 30
u222.WING_INDUCED_DRAG_FACTOR = 1.25
u222.SURFACE_SPOILER_DEG = 55
u222.SURFACE_AIRBRAKE_DEG = 60
u222.SPOILER_LIFT_LOSS = 0.75
u222.SPOILER_LIFT_EXP = 2
u222.SPOILER_CD = 0.08
u222.SPOILER_DRAG = 2
u222.AIRBRAKE_DRAG = 1.6
u222.SPOILERON_GAIN = 0
u222.SPOILER_RATE = 2.5
u222.AIRBRAKE_RATE = 1.2
u222.ANTISKID = true
local u539 = {
    ga = {},
    airliner = {
        AIM_BANK_LIMIT_DEG = 30,
        AIM_ALT_PROTECT_MAX_BANK_DEG = 33,
        AIM_PURSUIT_START_DEG = 150,
        AIM_PURSUIT_FULL_DEG = 180,
        AIM_G_FRACTION = 0.25,
        AIM_ALPHA_LIMIT = 0.6,
        AIM_ROLL_PRIORITY = 0.85,
        AIM_MAX_ROLL_RATE = 0.45,
        AIM_MAX_PITCH_RATE = 0.35,
    },
    fighter = {
        AIM_BANK_LIMIT_DEG = 80,
        AIM_ALT_PROTECT_MAX_BANK_DEG = 82,
        AIM_PURSUIT_START_DEG = 20,
        AIM_PURSUIT_FULL_DEG = 75,
        AIM_ALPHA_LIMIT = 0.9,
        AIM_STEEP_BANK_DEG = 75,
        AIM_MAX_ROLL_RATE = 3.2,
        AIM_MAX_PITCH_RATE = 1.6,
        AIM_ALT_HOLD = false,
    },
}

local function applyConfigDefaults(a1)
    -- Line: 576
    -- upvalues: RigConversion (val), u222 (val), u539 (val), CleanRigging (val)
    local v1, v2, v3, v4, v5
    a1.GRAVITY = workspace.Gravity
    a1.STUDS_PER_METER = RigConversion.WorldStudsPerMeter()
    a1.KG_PER_MASS_UNIT = RigConversion.KgPerRobloxMass()
    local AIM_PERSONALITY = a1.AIM_PERSONALITY or u222.AIM_PERSONALITY
    local ga = u539[AIM_PERSONALITY]
    local v6 = {}

    if not ga then
        warn(("[PlaneHi] AIM_PERSONALITY '%s' is not one of ga / airliner / fighter -- using ga"):format((tostring(AIM_PERSONALITY))))

        AIM_PERSONALITY = "ga"
        ga = u539.ga
    end

    local v7 = {}

    for k, v in pairs(ga) do
        if a1[k] == nil then
            a1[k] = v
            v6[k] = true
            v4 = tostring(v)

            table.insert(v7, (("%s=%s"):format(k, v4)))
        end
    end

    if #v7 > 0 then
        table.sort(v7)
        print(("[PlaneHi] control-law personality '%s': %s"):format(AIM_PERSONALITY, (table.concat(v7, "  "))))
    end

    v7 = {}

    for k2, i in pairs(u222) do
        if a1[k2] == nil then
            a1[k2] = i
            table.insert(v7, k2)
        end
    end

    if #v7 > 0 then
        table.sort(v7)
        warn(("[PlaneHi] Config missing %d fixed-wing key(s), using defaults: %s"):format(#v7, (table.concat(v7, ", "))))
    end

    v7 = {}
    local v8 = {
        INDI_AUTH = true,
        INDI_G_TRIM_PITCH = true,
        INDI_G_TRIM_ROLL = true,
        AIM_DEADZONE_DEG = true,
        AIM_KEY_ROLL_RATE = true,
        AIM_ROLL_RELEASE_STOP = true,
    }

    for k3, j in pairs(u222) do
        v1 = a1[k3]

        if v1 ~= nil
            and v1 ~= j
            and not v6[k3]
            and not v8[k3]
            and k3 ~= "AIM_PERSONALITY" then
            if k3:find("^AIM_")
                or k3:find("^INDI_")
                or k3:find("^CS_RAMP_")
                or k3:find("^AP_")
                or k3 == "FLIGHT_MODE_DEFAULT" then
                v4 = tostring(v1)
                v5 = tostring(j)

                table.insert(v7, (("%s=%s (synced %s)"):format(k3, v4, v5)))
            end
        end
    end

    if #v7 > 0 then
        table.sort(v7)
        warn(("[PlaneHi] Rig Config OVERRIDES %d synced control-law key(s) -- delete them from the rig Config unless deliberate: %s"):format(#v7, (table.concat(v7, "  "))))
    end

    local STUDS_PER_METER = a1.STUDS_PER_METER or CleanRigging
    v6 = {"LIFT_POWER", "RUDDER_POWER", "WING_PARASITE_DRAG", "PROP_WINDMILL_DRAG"}
    v8 = {"ENGINE_MAX_THRUST"}
    local v9 = {"MOMENT_SCALE"}
    local v10 = {"RATE_REF_MIN_SPEED"}
    local v11 = {
        "WING_SPAN",
        "WING_CHORD",
        "WING_GROUND_EFFECT_HEIGHT",
        "WING_SPAN_STATION",
        "STATIC_MARGIN",
        "COL_OFFSET",
        "FIN_OFFSET",
        "TAILPLANE_OFFSET",
        "THRUST_OFFSET",
        "CAMERA_OFFSET",
    }
    local v12 = {"WING_AREA"}
    local v13 = {"FLAPS_PITCH_MOMENT", "MOMENT_CLAMP"}
    local v14 = {"PROP_TORQUE_GAIN", "PROP_SLIPSTREAM_GAIN", "PROP_PFACTOR_GAIN", "PROP_GYRO_GAIN"}
    local __scaleRaw = a1.__scaleRaw

    if not __scaleRaw then
        __scaleRaw = {}

        for i2, k4 in ipairs({v6, v8, v9, v10, v11, v12, v13, v14}) do
            for i3, n in ipairs(k4) do
                __scaleRaw[n] = a1[n]
            end
        end

        if type(a1.DIRECTIONAL_DRAG) == "table" then
            v3 = {}

            for k5, m in pairs(a1.DIRECTIONAL_DRAG) do
                v3[k5] = m
            end

            __scaleRaw.DIRECTIONAL_DRAG = v3
        end

        a1.__scaleRaw = __scaleRaw
    end

    v3 = RigConversion.Factors(CleanRigging, STUDS_PER_METER)
    local Length = v3.Length

    local function put(a1_2, a2) -- Line: 671; upvalues: __scaleRaw (ref), a1 (val)
        local v1

        for i, v in ipairs(a1_2) do
            v1 = __scaleRaw[v]

            if type(v1) == "number" or typeof(v1) == "Vector3" then
                a1[v] = v1 * a2
            end
        end
    end

    put(v6, v3.Coefficient)
    put(v8, v3.RobloxForce)
    put(v9, v3.MomentCoefficient)
    put(v10, v3.Speed)
    put(v11, v3.MeshLength)
    put(v12, v3.MeshArea)
    put(v13, v3.RobloxTorque)
    put(v14, v3.Arm)

    if __scaleRaw.DIRECTIONAL_DRAG and type(a1.DIRECTIONAL_DRAG) == "table" then
        for k6, i5 in pairs(__scaleRaw.DIRECTIONAL_DRAG) do
            if type(i5) == "number" then
                a1.DIRECTIONAL_DRAG[k6] = i5 * v3.Coefficient
            end
        end
    end

    if 0.001 < (math.abs(Length - 1)) then
        print(("[PlaneHi] scale %.4f studs/m (ref %.4f, k=%.4f): mesh x%.4f, coefficients x%.4f, raw thrust x%.4f, moment coefficient x%.4f"):format(STUDS_PER_METER, CleanRigging, Length, v3.MeshLength, v3.Coefficient, v3.RobloxForce, v3.MomentCoefficient))
    end

    local STUDS_PER_METER_2 = a1.STUDS_PER_METER or CleanRigging
    local KG_PER_MASS_UNIT = a1.KG_PER_MASS_UNIT or 1000 / STUDS_PER_METER_2 ^ 3
    v11 = 1.225 / (KG_PER_MASS_UNIT * STUDS_PER_METER_2 ^ 3)
    v12 = STUDS_PER_METER_2 * STUDS_PER_METER_2
    a1.AIR_DENSITY_RIG = v11

    if type(a1.WING_AREA_M2) == "number" then
        a1.WING_AREA = a1.WING_AREA_M2 * v12
    end

    if type(a1.WING_SPAN_M) == "number" then
        a1.WING_SPAN = a1.WING_SPAN_M * STUDS_PER_METER_2
    end

    if type(a1.WING_AREA_M2) == "number" and type(a1.WING_SPAN_M) == "number" then
        a1.WING_ASPECT_RATIO = a1.WING_SPAN_M ^ 2 / a1.WING_AREA_M2
        a1.WING_CHORD = a1.WING_AREA / a1.WING_SPAN
    end

    v13 = a1.WING_AREA or 200
    a1.LIFT_POWER = 0.5 * v11 * v13
    a1.MOMENT_SCALE = v11
    v14 = {}

    if type(a1.FIN_AREA_M2) ~= "number" then
        table.insert(v14, "FIN_AREA_M2")
    else
        a1.RUDDER_POWER = 0.5 * v11 * a1.FIN_AREA_M2 * v12
    end

    if type(a1.TAIL_AREA_M2) == "number" then
        a1.TAIL_AREA = a1.TAIL_AREA_M2 * v12
    end

    if type(a1.WING_CD0) ~= "number" then
        table.insert(v14, "WING_CD0")
    else
        a1.WING_PARASITE_DRAG = 0.5 * v11 * a1.WING_CD0
    end

    if type(a1.FUSELAGE_CDA_M2) ~= "table" then
        table.insert(v14, "FUSELAGE_CDA_M2")
    else
        v2 = {}

        for k7, i6 in pairs(a1.FUSELAGE_CDA_M2) do
            if type(i6) == "number" then
                v2[k7] = 0.5 * v11 * i6 * v12
            end
        end

        a1.DIRECTIONAL_DRAG = v2
    end

    v2 = STUDS_PER_METER_2 / KG_PER_MASS_UNIT

    if a1.ENGINE_TYPE ~= "jet" then
        if type(a1.ENGINE_POWER_KW) ~= "number" then
            table.insert(v14, "ENGINE_POWER_KW")
        else
            a1.ENGINE_POWER_RIG = a1.ENGINE_POWER_KW * 1000 * v2
        end
    elseif type(a1.ENGINE_THRUST_KN) ~= "number" then
        table.insert(v14, "ENGINE_THRUST_KN")
    else
        a1.ENGINE_MAX_THRUST = a1.ENGINE_THRUST_KN * 1000 * v2
    end

    local _print_3 = print
    local v15 = a1.WING_ASPECT_RATIO or 0
    local LIFT_POWER = a1.LIFT_POWER
    local v16 = #v14 > 0 and "  -- LEGACY (unconverted): " .. table.concat(v14, ", ") or ""

    _print_3(("[PlaneHi] Air <- rho %.6f /stud^3 (ISA sea level): S %.2f m^2, AR %.1f, 1/2 rho S %.4f%s"):format(v11, v13 / v12, v15, LIFT_POWER, v16))

    return a1
end

local atmos = require((game:GetService("ReplicatedStorage")):WaitForChild("atmos"))

local function getTempPres(a1, a2) -- Line: 770; upvalues: atmos (val)
    return atmos.tp((a1 or 0) / (a2.STUDS_PER_METER or 3.57), atmos.surfaceC(a2.AMBIENT_TEMP_C_DEFAULT))
end

local function isStore(a1) -- Line: 775
    local Parent = a1

    while Parent do
        if Parent:GetAttribute("LoadoutItem") == nil and Parent:GetAttribute("Mass") == nil then
            if Parent.Name ~= "Missile"
                and Parent.Name ~= "Bomb"
                and Parent.Name ~= "Rocket"
                and Parent.Name ~= "Pylon" then
                Parent = Parent.Parent

                if Parent and (Parent:IsA("Workspace") or Parent.Name == "HullNode") then
                    break
                end

                continue
            end

            return true
        end

        return true
    end

    return false
end

local function getAirDensity(a1, a2) -- Line: 786; upvalues: atmos (val)
    return atmos.sigma((a1 or 0) / (a2.STUDS_PER_METER or 3.57), a2.AMBIENT_TEMP_C_DEFAULT)
end

function u0.Start(a1, a2)
    -- Line: 790
    -- upvalues: u0 (val), applyConfigDefaults (val), FlightMode (val), Aero (val), Avionics (val)
    -- upvalues: ControlSurfaces (val), Autopilot (val), Engine (val), FuelTanks (val), Stores (val)
    -- upvalues: CoolingSystem (val), LandingGear (val), Sound (val), Contrails (val), ExhaustReport (val)
    -- upvalues: Lighting (val), FlightDebug (val), Surfaces (val), PropEffects (val), Turbulence (val)
    -- upvalues: WindRegions (val), LandingScore (val), ILS (val), isStore (val), getAirDensity (val), u26 (val)
    -- upvalues: ILSDisplay (val), ThrottleQuadrant (val), flightdeck (val), RunService (val), UserInputService (val)
    -- upvalues: TextChatService (val), WindProfile (val), atmos (val), CC (val), CrashCam (val), UnattendedEngine (val)
    local VNE_MS, u7076, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17
    u0:Stop()
    require(script:WaitForChild("NetRep")).claim(a2.Parent)

    u0._gen = (u0._gen or 0) + 1
    local _gen = u0._gen
    local u7837 = {}

    local function discard() -- Line: 801; upvalues: u7837 (val)
        for i = #u7837, 1, -1 do
            local u8 = u7837[i]
            pcall(function() -- Line: 804; upvalues: u8 (val)
                if u8.Destroy then
                    u8:Destroy()
                    return
                end

                if u8.Stop then
                    u8:Stop()
                    return
                end

                if u8.Cleanup then
                    u8:Cleanup()
                end
            end)
        end

        table.clear(u7837)
    end

    local function v18() -- Line: 816; upvalues: u0 (upval), _gen (val), discard (val)
        if u0._gen == _gen then
            return false
        end

        discard()

        return true
    end

    u0._teardown = discard
    u0.planemodulesactual = {}
    u0.transparencyParts = {}
    u0._planeHotStarted = false
    local u7854 = {}
    local v19 = a2:FindFirstChild("Config")

    if not v19 then
        warn("Config folder not found")
        return
    end

    local v20 = v19:FindFirstChild("Config")

    if not v20 then
        warn("Config module not found")
        return
    end

    local v21 = require(v20)
    local v22, v23 = pcall(require, (script:WaitForChild("AircraftSpec", 5)))

    if not v22 then
        if type(v21) == "table" and v21.schema == 2 then
            warn("[PlaneHi] Config is a v2 spec sheet but PlaneHi.AircraftSpec did not load: " .. tostring(v23))
        end
    elseif type(v23) == "table" then
        v8, v10 = pcall(v23.Resolve, v21, a2, a2.Parent and a2.Parent.Name)

        if not v8 or type(v10) ~= "table" then
            warn("[PlaneHi] AircraftSpec failed, flying the raw Config: " .. tostring(v10))
        else
            v21 = v10
        end
    elseif type(v21) == "table" and v21.schema == 2 then
        warn("[PlaneHi] Config is a v2 spec sheet but PlaneHi.AircraftSpec did not load: " .. tostring(v23))
    end

    local u7860 = applyConfigDefaults(v21)
    v21 = v19:FindFirstChild("Profiles")

    if v21 and v21:IsA("ModuleScript") then
        v23, v8 = pcall(require, v21)

        if v23 and type(v8) == "table" then
            v10 = u7860.PROFILES or {}
            u7860.PROFILES = v10
            v19 = {}

            for k, v in pairs(v8) do
                if u7860.PROFILES[k] == nil then
                    u7860.PROFILES[k] = v
                    table.insert(v19, k)
                end
            end

            if #v19 > 0 then
                print("[PlaneHi] Profiles merged: " .. table.concat(v19, ", "))
            end
        end
    end

    print(("[PlaneHi] Config <- %s"):format((v20:GetFullName())))
    print(("[PlaneHi]   MOUSE_AIM_ENABLED=%s  MODE=%s  INERTIA P/Y/R=%s/%s/%s  ENGINE=%s  RUDDER_LIM=%s"):format(tostring(u7860.MOUSE_AIM_ENABLED), tostring(u7860.MOUSE_AIM_MODE), tostring(u7860.INERTIA_PITCH), tostring(u7860.INERTIA_YAW), tostring(u7860.INERTIA_ROLL), tostring(u7860.ENGINE_TYPE), (tostring(u7860.RUDDER_BETA_LIMIT))))
    print(("[PlaneHi]   FLIGHT MODE=%s (M cycles: MANUAL / ENVELOPE / FBW)"):format((FlightMode.name((FlightMode.clamp(u7860.FLIGHT_MODE_DEFAULT))))))

    v21 = u7860.STUDS_PER_METER or 3.57
    v20 = workspace.Gravity / v21

    if 0.5 < (math.abs(v20 - 9.80665)) then
        warn(("[PlaneHi] SCALE MISMATCH: workspace.Gravity=%.3f with STUDS_PER_METER=%.3f means gravity of %.2f m/s^2, not 9.81. Either set STUDS_PER_METER=%.3f (keep this world's scale) or workspace.Gravity=%.3f (keep the rig's). Stall speed is out by x%.3f until they agree."):format(workspace.Gravity, v21, v20, workspace.Gravity / 9.80665, v21 * 9.80665, (math.sqrt(v20 / 9.80665))))
    end

    print("[PlaneHi]   N toggles the rudder assist (coordination) off/on -- FD flag NOCOORD")

    if a2:WaitForChild("forces") then
        for k2, i in pairs(a2.forces:GetChildren()) do
            u7854[i.Name] = i
        end
    end

    for k3, j in pairs(a2.Parent:GetDescendants()) do
        if j:IsA("BasePart") then
            v11 = u0.planemodulealiases[j.Name] or j.Name

            if table.find(u0.planemodulesstr, v11) then
                if not u0.planemodulesactual[v11] then
                    u0.planemodulesactual[v11] = {}
                end

                table.insert(u0.planemodulesactual[v11], j)
            end

            if j:GetAttribute("changetransparency") then
                table.insert(u0.transparencyParts, j)
            end
        end
    end

    task.wait()

    if u0._gen ~= _gen then
        discard()

        v23 = true
    else
        v23 = false
    end

    if v23 then
        return
    end

    local u4021 = Aero.wings(a2, u7860, u0.planemodulesactual)

    if Avionics.fitted(u0.planemodulesactual, a2) or script:GetAttribute("FBWDefault") ~= false then
        u7860.FLIGHT_MODE_DEFAULT = FlightMode.FBW
    end

    local u4035 = ControlSurfaces.new(a2, u7860, u0.planemodulesactual)
    u4035:SetAileronHost(function(a1) -- Line: 923; upvalues: u4021 (val)
        return u4021:GetAileronHostAlive(a1)
    end)

    local u4079 = Autopilot.new(u7860)
    local u4111 = Engine.new(a2, u7860, u0.planemodulesactual)

    local function propRPMOf(a1) -- Line: 928; upvalues: u4111 (val)
        return u4111:GetPropRPM(a1)
    end

    local u4229 = Aero.fuselage(a2, u7860, u0.planemodulesactual)
    local u4288 = FuelTanks.new(a2, u7860, u0.planemodulesactual)
    local u4347 = Stores.new(a2.Parent, u7860)

    table.insert(u7837, u4347)

    local u4382 = Avionics.new(a2, u7860, u0.planemodulesactual)
    local u4441 = CoolingSystem.new(u7860, u0.planemodulesactual)
    local u4481 = LandingGear.new(a2, u7860, u0.planemodulesactual)

    if u4481.SetTorqueDivisors then
        u4481:SetTorqueDivisors(u7860.INERTIA_PITCH or 1, 1, u7860.INERTIA_ROLL or 1)
    end

    local u4540 = Sound.new(a2, u7860, u0.planemodulesactual)

    if u4481.OnImpact and u4540.OnGearImpact then
        u4481:OnImpact(function(a1, a2, a3, a4) -- Line: 945; upvalues: u4540 (val)
            u4540:OnGearImpact(a1, a2, a3, a4)
        end)
    end

    local u4598 = Contrails.new(a2, u7860, u0.planemodulesactual, u4021)
    local u4657 = ExhaustReport.new(a2.Parent, u7860, u4111)
    local u4716 = Lighting.new(a2, u7860, u0.planemodulesactual)
    local u4775 = FlightDebug.new(a2, u7860)
    local u4815 = Surfaces.new(a2, u7860)

    if u4815.SetBuffetSource then
        u4815:SetBuffetSource(
            u4021,
            {flap = 0.55, spoiler = 1, airbrake = 0.85}
        )
    end

    local u4874 = PropEffects.new(u7860)
    local u4933 = Turbulence.new(u7860)
    local u4992 = WindRegions.new(u7860)
    local u5051 = LandingScore.new(u7860)
    local u5083 = ILS.new(u7860.STUDS_PER_METER)
    local v24 = u5083:GetRunwayCount()

    print((("[PlaneHi] ILS <- %d runway%s"):format(v24, if v24 ~= 1 then "s" else "")) .. (if v24 ~= 0 then "" else "  (no part named \"ILS\" found -- see ILS.luau)"))

    v24 = ipairs
    local v25 = {
        u4021,
        u4035,
        u4079,
        u4111,
        u4229,
        u4288,
        u4382,
        u4441,
        u4481,
        u4540,
        u4598,
        u4657,
        u4716,
        u4775,
        u4815,
        u4874,
        u4933,
        u4992,
        u5051,
        u5083,
    }

    for i2, k4 in v24(v25) do
        table.insert(u7837, k4)
    end

    u0._netRep = require(script:WaitForChild("NetRep")).new(a2, u7860, u4111)
    u0._netRep.contrails = u4598

    table.insert(u7837, u0._netRep)

    if u0._gen ~= _gen then
        discard()

        v24 = true
    else
        v24 = false
    end

    if v24 then
        return
    end

    if u7860.AIRCRAFT_MASS_KG then
        local v26, v27, v28
        v24 = u7860.KG_PER_MASS_UNIT or 21.952
        v25 = u7860.AIRCRAFT_MASS_KG / v24
        local v29 = 0
        local v30 = {}

        for i3, n in ipairs(a2.Parent:GetDescendants()) do
            if n:IsA("BasePart")
                and not n.Massless
                and n:GetAttribute("fuel_litres") == nil
                and n:GetAttribute("payload") == nil
                and not isStore(n) then
                if n:GetAttribute("auth_density") == nil then
                    v28 = n.CurrentPhysicalProperties.Density
                    n:SetAttribute("auth_density", v28)
                end

                v26 = n:GetAttribute("auth_density")
                v27 = n.CurrentPhysicalProperties.Density

                if v26 > 0 and v27 > 0 then
                    v29 = v29 + v26 * (n:GetMass() / v27)
                    table.insert(
                        v30,
                        {part = n, authD = v26}
                    )
                end
            end
        end

        if v29 > 0 and v25 > 0 then
            local v31
            local v32 = v25 / v29
            local v33 = 0

            for i4, m in ipairs(v30) do
                v31 = m.part.CurrentPhysicalProperties
                v28 = m.authD * v32

                if v28 < 0.0001 or v28 > 100 then
                    v33 = v33 + 1
                    warn(("[PlaneHi] %s needs density %.4f (range 0.0001-100) -- mass will drift"):format(m.part:GetFullName(), v28))
                end

                m.part.CustomPhysicalProperties = PhysicalProperties.new(math.clamp(v28, 0.0001, 100), v31.Friction, v31.Elasticity, v31.FrictionWeight, v31.ElasticityWeight)
            end

            local v34 = print
            v26 = u7860.AIRCRAFT_MASS_KG
            v27 = #v30
            local v35 = v33 > 0 and (" [%d clamped]"):format(v33) or ""

            v34(("[PlaneHi] Mass <- AIRCRAFT_MASS_KG %.0f kg: %d parts x%.3f (rig authored %.0f kg)%s"):format(v26, v27, v32, v29 * v24, v35))
        end
    end

    v24 = u4111.DescribePowerplant and u4111:DescribePowerplant()

    if v24 then
        print("[PlaneHi] " .. (if not u4111:IsPropDriven() then "Jet <- " else "Prop <- ") .. v24)
    end

    local u5205 = 0
    local u5249 = 0
    local u884 = 0
    local u5295 = 0
    local u5341 = 0
    local u5387 = 0
    local u5433 = 0
    local u5161 = u4815:GetSpoilerFlightFraction() or 0.5
    local HasReverse = not u4111:IsPropDriven()

    if not HasReverse then
        HasReverse = u4111.HasReverse

        if HasReverse then
            HasReverse = u4111:HasReverse()
        end
    end

    if u7860.THRUST_REVERSER == false then
        HasReverse = false
    end

    local u5521 = not u4111:IsPropDriven()
    local u5565 = false
    local u5609 = false
    local u5653 = 0
    local u5697 = false
    local u5741 = 0
    local u5785 = false
    local u5817 = {
        throttle = 0,
        inGroundEffect = false,
        isStalled = false,
        verticalSpeed = 0,
        speedKnots = 0,
        gearDown = true,
        braking = false,
        spoilers = 0,
        airbrake = 0,
        _abDetentTimer = 0,
        _wasAboveDetent = false,
    }
    u5817.autoland = (require(script.Autoland)).new(
        u7860,
        {
            ils = u5083,
            autopilot = u4079,
            controlSurfaces = u4035,
            landingGear = u4481,
            wings = u4021,
            engine = u4111,
            surfaces = u4815,
            hasReverse = HasReverse,
            model = a2,
            wingParts = u0.planemodulesactual.Wings,
            densityAt = function(a1) -- Line: 1070; upvalues: getAirDensity (upval), u7860 (val)
                return getAirDensity(a1, u7860)
            end,
        }
    )

    table.insert(u7837, u5817.autoland)

    u5817.surfaceLoads = require(script.SurfaceLoads).new(a2, u7860)
    table.insert(u7837, u5817.surfaceLoads)

    function u5817.stepFlaps(a1) -- Line: 1077; upvalues: u4815 (val), u884 (ref), u5205 (ref), u7860 (val)
        local FlapSteps = u4815:GetFlapSteps()

        if FlapSteps then
            local v1
            u884 = math.clamp(u884 + a1, 0, #FlapSteps)
            u5205 = (if u884 ~= 0 then FlapSteps[u884] else 0) / FlapSteps[#FlapSteps]

            print(("[Flaps] %d deg (detent %d/%d)"):format(v1, u884, #FlapSteps))

            return
        end

        local FLAP_NOTCHES = u7860.FLAP_NOTCHES
        u5205 = math.clamp(u5205 + a1 / (FLAP_NOTCHES or 3), 0, 1)

        print(("[Flaps] %d%%"):format(u5205 * 100))
    end

    function u5817.manualFlaps(a1) -- Line: 1091; upvalues: u5817 (val), u7860 (val)
        u5817._afManualUntil = os.clock() + (u7860.AUTOFLAP_MANUAL_HOLD_S or 15)
        u5817.stepFlaps(a1)
    end

    function u5817._afDecide(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10) -- Line: 1096; upvalues: u7860 (val)
        local v1
        local v2 = u7860.AUTOFLAP_POWER_LO or 0.6
        local AUTOFLAP_POWER_HI = u7860.AUTOFLAP_POWER_HI
        local v3 = math.clamp(((a7 or 0) - v2) / math.max((AUTOFLAP_POWER_HI or 0.85) - v2, 0.01), 0, 1)

        if (a8 or 0) < -1.5 and (a10 or 0) <= 0 then
            v3 = 0
        end

        local v4 = (a9 or 0) + (a8 or 0) * 9.80665 / math.max(a3 * 0.514444, 15) * 1.94384
        v2 = (u7860.AUTOFLAP_EXTEND_VS or 1.35)
            + ((u7860.AUTOFLAP_PERF_EXTEND_VS or 1.15) - (u7860.AUTOFLAP_EXTEND_VS or 1.35)) * v3
        local v5 = u7860.AUTOFLAP_RETRACT_VS or 1.5

        if -0.5 < (a8 or 0) and -0.3 < (a9 or 0) then
            v5 = v5 + ((u7860.AUTOFLAP_PERF_RETRACT_VS or 1.25) - v5) * v3
        end

        local v6 = math.min(a5 or 1, u7860.AUTOFLAP_EXTEND_N_MAX or 1.2)
        local v7 = a4(a2[a1], v6)
        v6 = false

        if a1 > 1 then
            v6 = a4(a2[a1 - 1], a5)
        end

        local v8 = false

        if a1 < #a2 then
            v8 = a4(a2[a1 + 1])
        end

        if v6 and v5 * v6 < a3 then
            v1 = -1

            if v3 > 0.5 then
                return v1, "clean-up"
            end

            return v1, "speed"
        end

        if v7
            and v8
            and a3 < v2 * v7
            and a3 <= (u7860.AUTOFLAP_VFE_VS or 1.8) * v8
            and (a9 or 0) <= 0.5 then
            if not (v3 <= 0) and not (v4 <= 0.3) then
                return 0, nil
            end

            if (u7860.AUTOFLAP_TAKEOFF_LOCK_S or 20) < a6 then
                v1 = 1

                if v3 > 0.5 then
                    return v1, "margin"
                end

                return v1, "slow"
            end
        end

        return 0, nil
    end

    function u5817.autoFlaps(a1, a2, a3, a4, a5)
        -- Line: 1127
        -- upvalues: u7860 (val), FlightMode (upval), u5817 (val), u5249 (ref), u5205 (ref), u4815 (val), u4021 (val)
        -- upvalues: u4035 (val)
        if u7860.AUTO_FLAPS ~= false and FlightMode.autoFlaps(a5) then
            u5817._afAirT = if not a3 then (u5817._afAirT or 0) + a1 else 0
            u5817._afN = (u5817._afN or 1)
                + ((math.clamp(a4 or 1, 1, 3)) - (u5817._afN or 1)) * math.min(a1, 1)

            if u5817.autoland:IsActive() then
                return
            end

            local v1 = os.clock()

            if not (v1 < (u5817._afManualUntil or 0)) then
                local v2 = u5205

                if not (0.01 < (math.abs(u5249 - v2)))
                    and not (v1 - (u5817._afStepT or (-1 / 0)) < (u7860.AUTOFLAP_STEP_S or 2)) then
                    local v3
                    local _afDet = u5817._afDet

                    if not _afDet then
                        local v4
                        _afDet = {0}
                        local FlapSteps = u4815:GetFlapSteps()

                        if not FlapSteps then
                            if u4815:HasFlaps() then
                                v4 = u7860.FLAP_NOTCHES or 3

                                for i = 1, v4 do
                                    table.insert(_afDet, i / v4)
                                end
                            end
                        elseif #FlapSteps > 0 then
                            local v5

                            for i2, v in ipairs(FlapSteps) do
                                v5 = FlapSteps[#FlapSteps]
                                table.insert(_afDet, v / v5)
                            end
                        elseif u4815:HasFlaps() then
                            v4 = u7860.FLAP_NOTCHES or 3

                            for j = 1, v4 do
                                table.insert(_afDet, j / v4)
                            end
                        end

                        u5817._afDet = _afDet
                    end

                    if #_afDet < 2 then
                        return
                    end

                    local v6 = 1

                    for i3, k in ipairs(_afDet) do
                        if (math.abs(k - u5205)) < math.abs(_afDet[v6] - u5205) then
                            v6 = i3
                        end
                    end

                    v2 = u5817.speedKnots or 0
                    local v7 = 0
                    local v8 = nil

                    if not a3 then
                        local v9
                        local _aim = u4035._aim and u4035._aim._dbg
                        v3, v9 = u5817._afDecide(
                            v6,
                            _afDet,
                            v2,
                            function(a1, a2_2) -- Line: 1155; upvalues: u4021 (upval), a2 (val), u7860 (upval)
                                local StallSpeed = u4021:GetStallSpeed(a2, u7860.GRAVITY, 1, a2_2 or 1, a1, true)
                                return StallSpeed
                                    and StallSpeed * (u7860.METERS_PER_SECOND_TO_KNOTS or 1.94384)
                                    or nil
                            end,
                            u5817._afN,
                            u5817._afAirT,
                            u5817.throttle,
                            u5817.verticalSpeed,
                            u5817._iasTrend,
                            _aim and _aim.aimElev and math.deg(_aim.aimElev) or 0
                        )
                        v7 = v3
                        v8 = v9
                    else
                        local v10 = math.clamp((u7860.AUTOFLAP_TAKEOFF_DETENT or 1) + 1, 1, #_afDet)
                        local StallSpeed = u4021:GetStallSpeed(a2, u7860.GRAVITY, 1, 1, 0, true)
                        v3 = StallSpeed and StallSpeed * (u7860.METERS_PER_SECOND_TO_KNOTS or 1.94384)
                            or nil

                        if v3 and v2 < (u7860.AUTOFLAP_TAXI_VS or 0.6) * v3 and v6 ~= v10 then
                            v7 = if not (v6 < v10) then -1 else 1
                            v8 = "takeoff"
                        end
                    end

                    if v7 ~= 0 then
                        u5817._afStepT = v1
                        print(("[Auto flaps] %s, %.0f kt"):format(v8, v2))
                        u5817.stepFlaps(v7)

                        u5817._afHudT = os.clock()
                    end
                end
            end
        end
    end

    if u0._gen ~= _gen then
        discard()

        v12 = true
    else
        v12 = false
    end

    if v12 then
        return
    end

    local Crashed = (game:GetService("ReplicatedStorage")):WaitForChild("Crashed")
    local u5903 = false
    local u5946 = {}
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "PlaneFlightDisplay"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.Parent = u26
    local u5115 = ILSDisplay.new(ScreenGui, u7860.STUDS_PER_METER)

    table.insert(u7837, ScreenGui)
    table.insert(u7837, u5115)

    local u6030 = Color3.fromRGB(240, 242, 245)
    local u6071 = Color3.fromRGB(186, 192, 202)
    local u6112 = Color3.fromRGB(168, 175, 186)
    local u6155 = Color3.fromRGB(248, 196, 104)
    local u6198 = Color3.fromRGB(252, 116, 106)
    local u1180 = Color3.fromRGB(58, 62, 72)
    local Frame = Instance.new("Frame")
    Frame.Size = UDim2.new(0, 430, 0, 100)
    Frame.BackgroundColor3 = Color3.fromRGB(24, 26, 31)
    Frame.BackgroundTransparency = 0.02
    Frame.BorderSizePixel = 0
    Frame.Parent = ScreenGui
    Frame.Visible = u0._flightPanelShown == true
    local v36 = Instance.new("UIGradient")
    v36.Rotation = 90
    v36.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(37, 40, 47)),
        ColorSequenceKeypoint.new(0.55, Color3.fromRGB(26, 28, 33)),
        (ColorSequenceKeypoint.new(1, Color3.fromRGB(20, 21, 25))),
    })
    v36.Parent = Frame
    v36 = Instance.new("UIStroke")
    v36.Color = (Color3.fromRGB(0, 0, 0))
    v36.Transparency = 0.55
    v36.Thickness = 1
    v36.Parent = Frame

    local function hudText(a1, a2, a3, a4, a5, a6, a7, a8) -- Line: 1230; upvalues: u6030 (val), Frame (val)
        local TextLabel = Instance.new("TextLabel")
        TextLabel.BackgroundTransparency = 1
        TextLabel.Position = UDim2.new(0, a1, 0, a2)
        TextLabel.Size = UDim2.new(0, a3, 0, a4)
        TextLabel.Font = a6
        TextLabel.TextSize = a5
        TextLabel.TextXAlignment = a7
        TextLabel.TextYAlignment = Enum.TextYAlignment.Center
        TextLabel.TextColor3 = a8 or u6030
        TextLabel.Parent = Frame

        return TextLabel
    end

    local function hudRule(a1) -- Line: 1243; upvalues: u1180 (val), Frame (val)
        local Frame_2 = Instance.new("Frame")
        Frame_2.BorderSizePixel = 0
        Frame_2.BackgroundColor3 = u1180
        Frame_2.Position = UDim2.new(0, 18, 0, a1)
        Frame_2.Size = UDim2.new(1, -36, 0, 1)
        Frame_2.Parent = Frame

        return Frame_2
    end

    local u1248 = 0

    local function v37(a1, a2) -- Line: 1256; upvalues: hudText (val), u1248 (ref), u6112 (val), u6030 (val)
        local function one(a1, a2)
            -- Line: 1258
            -- upvalues: hudText (upval), u1248 (upval), u6112 (upval), u6030 (upval)
            if not a2 then
                return nil
            end

            local v1 = 18 + a1 * 197
            hudText(v1, u1248, 187, 17, 13, Enum.Font.GothamMedium, Enum.TextXAlignment.Left, u6112).Text = a2

            return (hudText(v1, u1248 + 17, 187, 25, 21, Enum.Font.Code, Enum.TextXAlignment.Left, u6030))
        end

        local v1 = one(0, a1)
        local v2 = one(1, a2)
        u1248 = u1248 + 17 + 25 + 7

        return v1, v2
    end

    local function v38() -- Line: 1271; upvalues: u1248 (ref), hudRule (val)
        u1248 = u1248 + 4
        hudRule(u1248)

        u1248 = u1248 + 12
    end

    u1248 = 16
    local v39 = hudText(18, u1248, 150, 18, 13, Enum.Font.GothamMedium, Enum.TextXAlignment.Left, u6112)
    v39.Text = "HDG"
    v39 = hudText(262, u1248, 150, 18, 13, Enum.Font.GothamMedium, Enum.TextXAlignment.Right, u6112)
    v39.Text = "IAS  KT"
    u1248 = u1248 + 18
    local u6362 = hudText(18, u1248, 150, 38, 34, Enum.Font.Code, Enum.TextXAlignment.Left, u6030)
    local u6404 = hudText(262, u1248, 150, 38, 34, Enum.Font.Code, Enum.TextXAlignment.Right, u6030)
    u1248 = u1248 + 38
    local u6446 = hudText(262, u1248, 150, 16, 14, Enum.Font.Code, Enum.TextXAlignment.Right, u6071)
    u1248 = u1248 + 16
    u1248 = u1248 + 4

    hudRule(u1248)

    u1248 = u1248 + 12

    local function v40(a1, a2) -- Line: 1258; upvalues: hudText (val), u1248 (ref), u6112 (val), u6030 (val)
        if not a2 then
            return nil
        end

        local v1 = 18 + a1 * 197
        hudText(v1, u1248, 187, 17, 13, Enum.Font.GothamMedium, Enum.TextXAlignment.Left, u6112).Text = a2

        return (hudText(v1, u1248 + 17, 187, 25, 21, Enum.Font.Code, Enum.TextXAlignment.Left, u6030))
    end

    local v41 = v40(0, "ALT  M")
    local v42 = v40(1, "AGL  M")
    u1248 = u1248 + 17 + 25 + 7
    local u6488 = v41
    local u6530 = v42

    local function v43(a1, a2) -- Line: 1258; upvalues: hudText (val), u1248 (ref), u6112 (val), u6030 (val)
        if not a2 then
            return nil
        end

        local v1 = 18 + a1 * 197
        hudText(v1, u1248, 187, 17, 13, Enum.Font.GothamMedium, Enum.TextXAlignment.Left, u6112).Text = a2

        return (hudText(v1, u1248 + 17, 187, 25, 21, Enum.Font.Code, Enum.TextXAlignment.Left, u6030))
    end

    v40 = v43(0, "V/S  FPM")
    local v44 = v43(1, "GS  KT")
    u1248 = u1248 + 17 + 25 + 7
    local u6572 = v40
    local u6614 = v44

    local function v45(a1, a2) -- Line: 1258; upvalues: hudText (val), u1248 (ref), u6112 (val), u6030 (val)
        if not a2 then
            return nil
        end

        local v1 = 18 + a1 * 197
        hudText(v1, u1248, 187, 17, 13, Enum.Font.GothamMedium, Enum.TextXAlignment.Left, u6112).Text = a2

        return (hudText(v1, u1248 + 17, 187, 25, 21, Enum.Font.Code, Enum.TextXAlignment.Left, u6030))
    end

    v43 = v45(0, "AOA / STALL")
    local v46 = v45(1, "G")
    u1248 = u1248 + 17 + 25 + 7
    local u6656 = v43
    local u6698 = v46

    local function v47(a1, a2) -- Line: 1258; upvalues: hudText (val), u1248 (ref), u6112 (val), u6030 (val)
        if not a2 then
            return nil
        end

        local v1 = 18 + a1 * 197
        hudText(v1, u1248, 187, 17, 13, Enum.Font.GothamMedium, Enum.TextXAlignment.Left, u6112).Text = a2

        return (hudText(v1, u1248 + 17, 187, 25, 21, Enum.Font.Code, Enum.TextXAlignment.Left, u6030))
    end

    v45 = v47(0, "STALL  KT")
    local v48 = v47(1, "VREF  KT")
    u1248 = u1248 + 17 + 25 + 7
    local u6740 = v45
    local u6782 = v48
    v48 = (function(a1, a2) -- Line: 1258; upvalues: hudText (val), u1248 (ref), u6112 (val), u6030 (val)
        if not a2 then
            return nil
        end

        local v1 = 18 + a1 * 197
        hudText(v1, u1248, 187, 17, 13, Enum.Font.GothamMedium, Enum.TextXAlignment.Left, u6112).Text = a2

        return (hudText(v1, u1248 + 17, 187, 25, 21, Enum.Font.Code, Enum.TextXAlignment.Left, u6030))
    end)(0, "VR  KT")
    u1248 = u1248 + 17 + 25 + 7
    local u6824 = v48

    local function v49(a1, a2) -- Line: 1258; upvalues: hudText (val), u1248 (ref), u6112 (val), u6030 (val)
        if not a2 then
            return nil
        end

        local v1 = 18 + a1 * 197
        hudText(v1, u1248, 187, 17, 13, Enum.Font.GothamMedium, Enum.TextXAlignment.Left, u6112).Text = a2

        return (hudText(v1, u1248 + 17, 187, 25, 21, Enum.Font.Code, Enum.TextXAlignment.Left, u6030))
    end

    local v50 = v49(0, "SPD TREND  KT")
    local v51 = v49(1, "AP SPD  KT")
    u1248 = u1248 + 17 + 25 + 7
    local u6866 = v50
    local u6908 = v51
    v51 = (function(a1, a2) -- Line: 1258; upvalues: hudText (val), u1248 (ref), u6112 (val), u6030 (val)
        if not a2 then
            return nil
        end

        local v1 = 18 + a1 * 197
        hudText(v1, u1248, 187, 17, 13, Enum.Font.GothamMedium, Enum.TextXAlignment.Left, u6112).Text = a2

        return (hudText(v1, u1248 + 17, 187, 25, 21, Enum.Font.Code, Enum.TextXAlignment.Left, u6030))
    end)(0, "AP MODE")
    u1248 = u1248 + 17 + 25 + 7
    local u6950 = v51
    u5817.alCells = {}
    v51 = u5817.alCells
    v49 = u5817.alCells

    local function v52(a1, a2) -- Line: 1258; upvalues: hudText (val), u1248 (ref), u6112 (val), u6030 (val)
        if not a2 then
            return nil
        end

        local v1 = 18 + a1 * 197
        hudText(v1, u1248, 187, 17, 13, Enum.Font.GothamMedium, Enum.TextXAlignment.Left, u6112).Text = a2

        return (hudText(v1, u1248 + 17, 187, 25, 21, Enum.Font.Code, Enum.TextXAlignment.Left, u6030))
    end

    local v53 = v52(0, "AUTOLAND")
    local v54 = v52(1, "VAPP / LDG  M")
    u1248 = u1248 + 17 + 25 + 7
    v51.mode = v53
    v49.info = v54
    u1248 = u1248 + 4

    hudRule(u1248)

    u1248 = u1248 + 12

    function v53(a1, a2) -- Line: 1258; upvalues: hudText (val), u1248 (ref), u6112 (val), u6030 (val)
        if not a2 then
            return nil
        end

        local v1 = 18 + a1 * 197
        hudText(v1, u1248, 187, 17, 13, Enum.Font.GothamMedium, Enum.TextXAlignment.Left, u6112).Text = a2

        return (hudText(v1, u1248 + 17, 187, 25, 21, Enum.Font.Code, Enum.TextXAlignment.Left, u6030))
    end

    local v55 = v53(0, "WIND  °/KT")
    local v56 = v53(1, "X-WIND  KT")
    u1248 = u1248 + 17 + 25 + 7
    local u6992 = v55
    local u7034 = v56
    u1248 = u1248 + 4

    hudRule(u1248)

    u1248 = u1248 + 12
    local u7118 = nil
    local u7160 = nil
    local u7202 = nil
    local u7244 = nil

    if u7860.ENGINE_TYPE ~= "prop" then
        function v15(a1, a2) -- Line: 1258; upvalues: hudText (val), u1248 (ref), u6112 (val), u6030 (val)
            if not a2 then
                return nil
            end

            local v1 = 18 + a1 * 197
            hudText(v1, u1248, 187, 17, 13, Enum.Font.GothamMedium, Enum.TextXAlignment.Left, u6112).Text = a2

            return (hudText(v1, u1248 + 17, 187, 25, 21, Enum.Font.Code, Enum.TextXAlignment.Left, u6030))
        end

        v13 = v15(0, "THR")
        v14 = v15(1, "ENG")
        u1248 = u1248 + 17 + 25 + 7
        u7076 = v13
        u7244 = v14

        function v15(a1, a2) -- Line: 1258; upvalues: hudText (val), u1248 (ref), u6112 (val), u6030 (val)
            if not a2 then
                return nil
            end

            local v1 = 18 + a1 * 197
            hudText(v1, u1248, 187, 17, 13, Enum.Font.GothamMedium, Enum.TextXAlignment.Left, u6112).Text = a2

            return (hudText(v1, u1248 + 17, 187, 25, 21, Enum.Font.Code, Enum.TextXAlignment.Left, u6030))
        end

        v13 = v15(0, "N1  FAN  %")
        v14 = v15(1, "N2  CORE  %")
        u1248 = u1248 + 17 + 25 + 7
        u7160 = v13
        u7202 = v14
    else
        function v15(a1, a2) -- Line: 1258; upvalues: hudText (val), u1248 (ref), u6112 (val), u6030 (val)
            if not a2 then
                return nil
            end

            local v1 = 18 + a1 * 197
            hudText(v1, u1248, 187, 17, 13, Enum.Font.GothamMedium, Enum.TextXAlignment.Left, u6112).Text = a2

            return (hudText(v1, u1248 + 17, 187, 25, 21, Enum.Font.Code, Enum.TextXAlignment.Left, u6030))
        end

        v13 = v15(0, "THR")
        v14 = v15(1, "RPM  ENG")
        u1248 = u1248 + 17 + 25 + 7
        u7076 = v13
        u7118 = v14
    end

    function v15(a1, a2) -- Line: 1258; upvalues: hudText (val), u1248 (ref), u6112 (val), u6030 (val)
        if not a2 then
            return nil
        end

        local v1 = 18 + a1 * 197
        hudText(v1, u1248, 187, 17, 13, Enum.Font.GothamMedium, Enum.TextXAlignment.Left, u6112).Text = a2

        return (hudText(v1, u1248 + 17, 187, 25, 21, Enum.Font.Code, Enum.TextXAlignment.Left, u6030))
    end

    v13 = v15(0, "FUEL  REMAIN")
    v14 = v15(1, "EGT  °C")
    u1248 = u1248 + 17 + 25 + 7
    local u7285 = v13
    local u7326 = v14

    local function v57(a1, a2) -- Line: 1258; upvalues: hudText (val), u1248 (ref), u6112 (val), u6030 (val)
        if not a2 then
            return nil
        end

        local v1 = 18 + a1 * 197
        hudText(v1, u1248, 187, 17, 13, Enum.Font.GothamMedium, Enum.TextXAlignment.Left, u6112).Text = a2

        return (hudText(v1, u1248 + 17, 187, 25, 21, Enum.Font.Code, Enum.TextXAlignment.Left, u6030))
    end

    v15 = v57(0, "T/W")
    local v58 = v57(1, "WEIGHT  KG")
    u1248 = u1248 + 17 + 25 + 7
    local u7367 = v15
    local u7408 = v58

    local function v59(a1, a2) -- Line: 1258; upvalues: hudText (val), u1248 (ref), u6112 (val), u6030 (val)
        if not a2 then
            return nil
        end

        local v1 = 18 + a1 * 197
        hudText(v1, u1248, 187, 17, 13, Enum.Font.GothamMedium, Enum.TextXAlignment.Left, u6112).Text = a2

        return (hudText(v1, u1248 + 17, 187, 25, 21, Enum.Font.Code, Enum.TextXAlignment.Left, u6030))
    end

    v57 = v59(0, "FLIGHT")
    local v60 = v59(1, "LOGGED")
    u1248 = u1248 + 17 + 25 + 7
    local u7449 = v57
    local u7490 = v60
    u1248 = u1248 + 4

    hudRule(u1248)

    u1248 = u1248 + 12
    local u6320 = hudText(18, u1248, 394, 20, 15, Enum.Font.GothamBold, Enum.TextXAlignment.Left, u6071)
    u1248 = u1248 + 21
    local u6279 = hudText(18, u1248, 394, 18, 13, Enum.Font.GothamMedium, Enum.TextXAlignment.Left, u6112)
    u1248 = u1248 + 18
    Frame.Size = UDim2.new(0, 430, 0, u1248 + 14)
    Frame.Position = UDim2.new(0, 14, 1, -(u1248 + 14) - 14)

    if not (game:GetService("ReplicatedStorage")):FindFirstChild("PlaneCockpit") then
        u5817._quadrant = ThrottleQuadrant.new(Frame, UDim2.new(1, 10, 1, -296))
    end

    u5817._quadNow = {}
    local u7530 = flightdeck.attach(
        a2.Parent,
        {
            flaps = u5817.manualFlaps,
            park = function() -- Line: 1352; upvalues: u4481 (val)
                if u4481.SetParkingBrake then
                    u4481:SetParkingBrake(not (u4481:IsParkingBrake()))
                end
            end,
        }
    )
    u7530.panel = Frame
    local u7567 = nil
    local u7603 = nil

    if u4815:HasFlaps() then
        v16 = u4815:GetFlapSteps()
        v17 = {0}
        u7603 = v17

        if not v16 then
            v17 = u7860.FLAP_NOTCHES or 3
            u7567 = u7860.SURFACE_FLAP_DEG or 40

            for i5 = 1, v17 do
                table.insert(u7603, u7567 * i5 / v17)
            end
        else
            u7567 = v16[#v16]

            for i6, i62 in ipairs(v16) do
                table.insert(u7603, i62)
            end
        end
    end

    v16 = a2.Parent:FindFirstChild("cam", true)
    v17 = require(game.ReplicatedStorage.PlaneHi.MouseYayPlane)
    u0.mouseController = v17.new({
        aircraft = a2,
        cameraSmoothSpeed = u7860.CAMERA_SMOOTH_SPEED,
        mouseSensitivity = u7860.MOUSE_SENSITIVITY,
        cameraOffset = u7860.CAMERA_OFFSET,
        freeLookKey = Enum.KeyCode.C,
        avionics = u4382,
        camPart = v16,
        firstPersonKey = u7860.FIRST_PERSON_KEY,
        normalFOV = u7860.NORMAL_FOV,
        zoomFOV = u7860.ZOOM_FOV,
        zoomSpeed = u7860.ZOOM_SPEED,
        cockpitViewFOV = u7860.COCKPIT_VIEW_FOV,
        autoLevelStrength = u7860.AUTO_LEVEL_STRENGTH,
        CONFIG = u7860,
    })

    u0.mouseController:Start()
    table.insert(u7837, u0.mouseController)

    local v61 = shared

    function v61.cyclePlaneLaw() -- Line: 1396; upvalues: u4035 (val), FlightMode (upval)
        local v1 = u4035:CycleFlightMode()
        print(("[Flight mode] %s"):format((FlightMode.name(v1))))
    end

    shared.planeLaw = u4035:GetFlightMode()
    v61, v1 = pcall(function() -- Line: 1402
        return require(game.ReplicatedStorage.VehicleModuleScripts.HeliHi.HeliCameraShake)
    end)

    if v61 and v1 then
        u0.cameraShake = v1.new()
        table.insert(u7837, u0.cameraShake)

        v17 = u0.cameraShake
        local v62 = u7860.SHAKE_PUSHBACK_PER_STUD or 0.018
        v17._swayPushbackPerStud = v62
        v62 = u7860.SHAKE_PUSHBACK_MAX or 5
        v17._swayPushbackMax = v62
        v17._swaySwayFreqBase = u7860.SHAKE_BOB_FREQ or 0.85

        if u0.mouseController.SetCameraShake then
            u0.mouseController:SetCameraShake(u0.cameraShake)
        end
    end

    local u1897 = (require(script.SurgeFX)).new(
        a2,
        function() -- Line: 1420; upvalues: u0 (upval)
            return u0.cameraShake and u0.cameraShake._shaker
        end
    )
    u5817.surgeFx = u1897

    table.insert(u7837, u1897)

    function u4111.onSurgePop(a1, a2, a3) -- Line: 1426; upvalues: u1897 (val)
        u1897:Pop(a2, a3, a1)
    end

    if u0.mouseController.SetOverlay then
        local u1936 = require(script:WaitForChild("DebugOverlay"))
        u0.mouseController:SetOverlay(function() -- Line: 1432; upvalues: u5115 (ref), u5083 (val), u1936 (val)
            if u5115 then
                u5115:Update(u5083)
            end

            u1936.renderFromCamera()
        end)
    end

    if u4035.SetWingDihedral and u4021.GetDihedral then
        u4035:SetWingDihedral((u4021:GetDihedral()))
    end

    if u4035.SetStallAngle and u4021.stallAngle then
        u4035:SetStallAngle(u4021.stallAngle)
    end

    local u7628 = false
    v16 = u7860.VNE_KNOTS
    local v63 = u7860.PROFILES and u7860.PROFILES.DRAG_CURVE

    if not v16 then
        if not u7860.VNE_MS then
            if not v63 or not (#v63 > 0) then
                VNE_MS = 78
                v2 = "DEFAULT -- nothing authored"
            else
                VNE_MS = v63[#v63].speed
                v2 = "last point of DRAG_CURVE"
            end
        elseif 0 < u7860.VNE_MS then
            VNE_MS = u7860.VNE_MS
            v2 = "VNE_MS"
        elseif not v63 or not (#v63 > 0) then
            VNE_MS = 78
            v2 = "DEFAULT -- nothing authored"
        else
            VNE_MS = v63[#v63].speed
            v2 = "last point of DRAG_CURVE"
        end
    elseif v16 > 0 then
        v3 = u7860.METERS_PER_SECOND_TO_KNOTS or 1.94384
        VNE_MS = v16 / v3
        v2 = "VNE_KNOTS"
    elseif not u7860.VNE_MS then
        if not v63 or not (#v63 > 0) then
            VNE_MS = 78
            v2 = "DEFAULT -- nothing authored"
        else
            VNE_MS = v63[#v63].speed
            v2 = "last point of DRAG_CURVE"
        end
    elseif 0 < u7860.VNE_MS then
        VNE_MS = u7860.VNE_MS
        v2 = "VNE_MS"
    elseif not v63 or not (#v63 > 0) then
        VNE_MS = 78
        v2 = "DEFAULT -- nothing authored"
    else
        VNE_MS = v63[#v63].speed
        v2 = "last point of DRAG_CURVE"
    end

    v3 = print
    local v64 = u7860.METERS_PER_SECOND_TO_KNOTS or 1.94384
    local v65 = VNE_MS * v64
    local v66 = VNE_MS * (u7860.STUDS_PER_METER or 3.57)

    v3(("[PlaneHi] Vne <- %.0f kt (%.1f m/s, %.0f studs/s) from %s"):format(v65, VNE_MS, v66, v2))

    if u4035.SetTailplaneModelled then
        v2 = u4021.HasTailplane and u4021:HasTailplane() or false
        u4035:SetTailplaneModelled(v2)

        if u4035.SetWingRateFlow then
            u4035:SetWingRateFlow(true)
        end

        if u4035.SetMachCrit then
            u4035:SetMachCrit((u4021:GetMachCrit()))
        end

        u7628 = v2

        if not v2 then
            print("[PlaneHi] Tailplane <- none found (no Horizontal Stabiliser/Tailplane/Elevator parts) -- pitch stays on CM_ALPHA/CM_Q")
        else
            v63, v3 = u4021:GetTailVolume(a2.CFrame:PointToObjectSpace(a2.AssemblyCenterOfMass).Z)
            print(("[PlaneHi] Tailplane <- %.1f area at %.1f studs arm (Vh %.2f)%s"):format(u4021:GetTailArea(), v3 or 0, v63 or 0, if not v63 then "" else if v63 < 0.35 then "  [outside 0.35-1.1 -- check the rig's tail parts]" else if not (v63 > 1.1) then "" else "  [outside 0.35-1.1 -- check the rig's tail parts]"))
        end
    end

    u4035:SetYoke(u0.mouseController._yoke)

    function v63(a1, a2_2) -- Line: 1490; upvalues: u0 (upval), a2 (val)
        local v1 = u0.planemodulesactual[a1]

        if v1 and #v1 ~= 0 then
            local v2 = Vector3.new(0, 0, 0)

            for i, v in ipairs(v1) do
                v2 = v2 + a2.CFrame:PointToObjectSpace((v:GetPivot()).Position)
            end

            return v2 / #v1
        end

        return a2_2
    end

    local COL_OFFSET = u7860.COL_OFFSET
    local FIN_OFFSET = u7860.FIN_OFFSET

    if not FIN_OFFSET then
        FIN_OFFSET = u4021:GetFinStation()
    end

    local TAILPLANE_OFFSET = u7860.TAILPLANE_OFFSET

    if not TAILPLANE_OFFSET then
        if not u4021.GetTailStation then
            TAILPLANE_OFFSET = v63("Rudder", (Vector3.new(0, 0, 0)))
        else
            TAILPLANE_OFFSET = u4021:GetTailStation()

            if not TAILPLANE_OFFSET then
                TAILPLANE_OFFSET = v63("Rudder", (Vector3.new(0, 0, 0)))
            end
        end
    end

    v65 = u7860.THRUST_OFFSET

    if v65 and v65.Magnitude < 0.0001 then
        v65 = nil
    end

    local u7708 = v65

    if not u7708 then
        if u7860.ENGINE_TYPE ~= "prop" then
            u7708 = v63("Engine", (Vector3.new(0, 0, 0)))
        else
            u7708 = v63("Prop", nil)

            if not u7708 then
                u7708 = v63("Engine", (Vector3.new(0, 0, 0)))
            end
        end
    end

    local Unit = Vector3.new(0, 0, -1)

    if u7860.ENGINE_TYPE == "prop" then
        v65 = Vector3.new(0, 0, 0)
        local v67 = ipairs
        v4 = u0.planemodulesactual.Prop or {}

        for i7, i72 in v67(v4) do
            v5 = i72.Size
            v6 = if not (v5.X < v5.Y) then
                if not (v5.Y < v5.Z) then
                    Vector3.new(0, 0, 1)
                else
                    Vector3.new(0, 1, 0)
            else
                if not (v5.X < v5.Z) then
                    if not (v5.Y < v5.Z) then
                        Vector3.new(0, 0, 1)
                    else
                        Vector3.new(0, 1, 0)
                else
                    Vector3.new(1, 0, 0)
            v5 = a2.CFrame:VectorToObjectSpace((i72.CFrame:VectorToWorldSpace(v6)))

            if -v5.Z < -0.05 then
                v5 = -v5
            end

            v65 = v65 + v5
        end

        if 0.0001 < v65.Magnitude then
            Unit = v65.Unit
        end
    end

    local u3857 = 0
    v4 = ipairs

    for i8, i82 in v4(
        not (u7860.ENGINE_TYPE ~= "prop") and u0.planemodulesactual.Prop or {}
    ) do
        v6 = i82.Size
        v7 = math.max(v6.X, v6.Y, v6.Z)
        u3857 = u3857 + 3.141592653589793 * (v7 * 0.5) ^ 2
    end

    local u2346 = v63("Wings", (Vector3.new(0, 0, 0)))
    local u2349 = u7860.STATIC_MARGIN or 0.5
    local WING_CHORD = u7860.WING_CHORD

    if not WING_CHORD then
        local v68 = u7860.WING_AREA or 200
        v5 = u7860.WING_SPAN
            or math.sqrt((u7860.WING_ASPECT_RATIO or 6) * (u7860.WING_AREA or 200))
        WING_CHORD = v68 / math.max(v5, 0.01)
    end

    local u2375 = Vector3.new(0, 0, 0)
    local u2376 = nil
    local u2382 = u2349

    local function updateStations(a1, a2_2)
        -- Line: 1552
        -- upvalues: u2375 (ref), a2 (val), COL_OFFSET (val), u2376 (ref), u5817 (val), u7860 (val), u4229 (val)
        -- upvalues: u4021 (val), WING_CHORD (val), u7628 (ref), u2349 (ref), u2346 (val), u2382 (ref)
        local v1
        u2375 = a1:PointToObjectSpace(a2.AssemblyCenterOfMass)

        if COL_OFFSET then
            return COL_OFFSET
        end

        if not u2376 then
            local v2, v3, v4, v5, v6, v7

            function u5817._fusShift(a1)
                -- Line: 1565
                -- upvalues: u7860 (upval), u4229 (upval), u4021 (upval), u2375 (upval)
                local v1 = true

                if u7860.FUSELAGE_MOMENT ~= true then
                    v1 = false

                    if u7860.FUSELAGE_MOMENT ~= false then
                        v1 = u7860.FUSELAGE_DIAMETER_M ~= nil
                    end
                end

                if v1 and u4229.GetBodyGeometry then
                    local success, err = pcall(function()
                        -- Line: 1569
                        -- upvalues: u4229 (upval), u4021 (upval), u7860 (upval), a1 (val), u2375 (upval)
                        local v1
                        local BodyGeometry = u4229:GetBodyGeometry()
                        local v2 = 0

                        if u4021.HasTailplane and u4021:HasTailplane() and u4021._tailPower then
                            v1 = u4021:_tailPower()
                            v2 = v1
                                * (1
                                    - (u4021._dEpsdAlpha and u4021:_dEpsdAlpha()
                                        or u7860.TAIL_DOWNWASH or 0.35))
                        end

                        v1 = ((u4021.liftPower or 0) + v2) * (u4021.liftSlope or 6.283185307179586)

                        if BodyGeometry and not (v1 <= 0) then
                            v2 = (BodyGeometry.k2 - BodyGeometry.k1)
                                * (u7860.AIR_DENSITY_RIG or 0.001225)
                                * BodyGeometry.sFore

                            if u4229.BodyForceOn and u4229:BodyForceOn() and a1 then
                                return v2 * (BodyGeometry.zFore - a1) / (v1 + v2)
                            end

                            return v2 * (BodyGeometry.zFore - u2375.Z) / v1
                        end

                        return 0
                    end)
                    return success and err or 0
                end

                return 0
            end

            if type(u7860.STATIC_MARGIN_NET_PCT) == "number" and not u7860.TAIL_POWER then
                v1 = u7860.STATIC_MARGIN_NET_PCT / 100 * WING_CHORD

                if not u7628 then
                    for j = 1, 6 do
                        u2349 = v1 - u5817._fusShift(u2375.Z + u2349)
                    end
                elseif u4021.TailPowerForNeutralPoint then
                    local v8
                    v3 = u2346.Z - 0.25 * WING_CHORD

                    for i = 1, 6 do
                        v2 = u2349
                        v7, v8 = u4021:TailPowerForNeutralPoint(v3, u2375.Z + v2)

                        if not v7 then
                            break
                        end

                        u4021:SetTailPower(v7)

                        v7 = u4021:GetNeutralPoint(v8)
                        v8 = v1 - (v7 + u5817._fusShift(v7) - u2375.Z)

                        if (math.abs(v8)) < 0.001 * WING_CHORD then
                            break
                        end

                        u2349 = u2349 + v8
                    end
                end
            end

            if not u7628 then
                v7 = u2349
                u2376 = Vector3.new(u2375.X, u2346.Y, u2375.Z + v7)
            else
                v1 = u2346.Z - 0.25 * WING_CHORD
                v3 = v1
                v4 = false

                if u7860.TAIL_AREA_M2 ~= nil then
                    v4 = u7860.STATIC_MARGIN == nil
                end

                if v4 then
                    print(("[PlaneHi] Tailplane <- physical (%.2f m^2, no STATIC_MARGIN): tail power %.4f"):format(u7860.TAIL_AREA_M2, (u4021:_tailPower())))
                end

                if not u7860.TAIL_POWER and not v4 and u4021.TailPowerForNeutralPoint then
                    local v9 = u2349
                    v5, v6 = u4021:TailPowerForNeutralPoint(v1, u2375.Z + v9)

                    if not v5 then
                        v9 = u2349
                        warn(("[PlaneHi] STATIC_MARGIN %+.2f is at or behind the tailplane -- unreachable, flying the geometric tail"):format(v9))
                    else
                        u4021:SetTailPower(v5)

                        v3 = v6
                        local _print_2 = print
                        v2 = v6 ~= v1
                            and ("  (tail at floor, wing lift moved %.2f studs forward)"):format(v1 - v6)
                            or ""

                        _print_2(("[PlaneHi] Static margin <- %+.2f studs: tail power %.3f%s"):format(u2349, v5, v2))
                    end
                end

                u2376 = Vector3.new(u2375.X, u2346.Y, v3)

                if v4 and u4021.GetNeutralPoint then
                    v1 = (u4021:GetNeutralPoint(v3)) - u2375.Z
                    print(("[PlaneHi] Static margin (from geometry) %+.2f studs = %.0f%% MAC"):format(v1, 100 * v1 / (math.max(WING_CHORD, 0.001))))
                end
            end

            v1 = 100 / math.max(WING_CHORD, 0.001)
            local NeutralPoint_2 = u4021.GetNeutralPoint and u4021:GetNeutralPoint(u2376.Z)
                or u2376.Z
            v4 = (NeutralPoint_2 - u2375.Z) * v1
            v5 = u5817._fusShift(NeutralPoint_2) * v1
            local CM_ALPHA_RESIDUAL = if not u7628 then
                u7860.CM_ALPHA or 0
            else
                u7860.CM_ALPHA_RESIDUAL or 0
            v6 = -CM_ALPHA_RESIDUAL / (u4021.liftSlope or 6.283185307179586) * 100
            u5817._extraShift = v6 / v1
            u5817._balText = ("%s %+.1f  body %+.1f  extra %+.1f"):format(if not u7628 then "wing" else "wing and tail", v4, v5, v6)
            local _print_4 = print
            local v10 = v4 + v5 + v6
            local v11 = u7860.STATIC_MARGIN_NET_PCT
                and (" (the sheet asks %+.1f)"):format(u7860.STATIC_MARGIN_NET_PCT)
                or " (no net margin in the sheet)"
            local v12 = u7628
                and ("the tail's own, and CM_Q_RESIDUAL %.1f"):format(u7860.CM_Q_RESIDUAL or -2)
                or ("CM_Q %.1f%s"):format(u7860.CM_Q or 0, if not u7860.CM_Q then " (none in the sheet)" else "")

            _print_4(("[PlaneHi] Balance, %% of the mean chord (+ stable): %s %+.1f, fuselage %+.1f, extra stiffness (%s %.2f) %+.1f = NET %+.1f%s | pitch damping: %s"):format(if not u7628 then "wing alone" else "wing and tail", v4, v5, if not u7628 then "CM_ALPHA" else "CM_ALPHA_RESIDUAL", CM_ALPHA_RESIDUAL, v6, v10, v11, v12))
        end

        local NeutralPoint_3 = u4021.GetNeutralPoint and u4021:GetNeutralPoint(u2376.Z)
            or u2376.Z
        u2382 = NeutralPoint_3 - u2375.Z
        v1 = (a2_2 or 0) + (u4021:GetMachACShift()) * WING_CHORD

        return u2376 + Vector3.new(0, 0, v1)
    end

    function v7(a1, a2) -- Line: 1670; upvalues: u2375 (ref)
        return (a1 - u2375):Cross(a2)
    end

    if u0._gen ~= _gen then
        discard()

        v9 = true
    else
        v9 = false
    end

    if v9 then
        return
    end

    local u2455 = a2.Parent:WaitForChild("EngineOn")
    v9 = a2.Parent:FindFirstChild("HotStart")

    if (not v9 or not v9:IsA("BoolValue") or not v9.Value or not u4288:HasFuel())
        and u2455.Value then
        u2455.Value = false
    end

    table.insert(
        u5946,
        ((u2455:GetPropertyChangedSignal("Value")):Connect(function()
            -- Line: 1684
            -- upvalues: u4111 (val), u2455 (val), u4288 (val)
            u4111:SetOn(u2455.Value and u4288:HasFuel())
        end))
    )

    u4111:SetOn(u2455.Value and u4288:HasFuel())

    local HotStart = a2.Parent:FindFirstChild("HotStart")

    if HotStart and HotStart:IsA("BoolValue") then
        if not u0._planeHotStarted and HotStart and HotStart.Value and u4288:HasFuel() then
            u0._planeHotStarted = true
            u2455.Value = true

            u4111:HotStart()
        end

        table.insert(
            u5946,
            ((HotStart:GetPropertyChangedSignal("Value")):Connect(function()
                -- Line: 1691
                -- upvalues: u0 (upval), HotStart (val), u4288 (val), u2455 (val), u4111 (val)
                if u0._planeHotStarted then
                    return
                end

                if HotStart and HotStart.Value and u4288:HasFuel() then
                    u0._planeHotStarted = true
                    u2455.Value = true

                    u4111:HotStart()
                end
            end))
        )
    end

    local u2564 = nil

    local function applyAirSpawn()
        -- Line: 1709
        -- upvalues: a2 (val), u2564 (ref), u7860 (val), u5817 (val), u4481 (val), u0 (upval), _gen (val)
        -- upvalues: RunService (upval), u4815 (val), u5205 (ref), u5249 (ref)
        local Attribute_3 = a2.Parent:GetAttribute("airspawn_at")

        if type(Attribute_3) == "number"
            and Attribute_3 ~= u2564
            and workspace:GetServerTimeNow() - Attribute_3 < 30 then
            local FlapSteps, v1
            u2564 = Attribute_3

            print(("[PlaneHi] Air start <- %.0f kt, gear %s"):format((tonumber((a2.Parent:GetAttribute("airspawn_speed"))) or 0) / (u7860.STUDS_PER_METER or 3.57) * 1.94384, (tostring((a2.Parent:GetAttribute("airspawn_gear"))))))

            local Attribute_6 = a2.Parent:GetAttribute("airspawn_throttle")

            if type(Attribute_6) == "number" then
                u5817.throttle = math.clamp(Attribute_6, 0, u7860.AB_DETENT or 0.9)
            end

            if a2.Parent:GetAttribute("airspawn_gear") == "up" then
                u5817.gearDown = u4481:SetDeployed(false)
            end

            local Attribute = a2.Parent:GetAttribute("airspawn_speed")
            local Attribute_2 = a2.Parent:GetAttribute("airspawn_vel")
            local PrimaryPart = a2.Parent.PrimaryPart

            if type(Attribute) == "number" and Attribute > 0 and PrimaryPart then
                u0._airKickUntil = os.clock() + 25
                task.spawn(function()
                    -- Line: 1729
                    -- upvalues: PrimaryPart (val), u0 (upval), _gen (upval), RunService (upval), Attribute_2 (val)
                    -- upvalues: Attribute (val)
                    local v1 = 0
                    local v2 = os.clock()

                    while PrimaryPart.Parent do
                        if not PrimaryPart.Anchored
                            or u0._gen ~= _gen
                            or not (os.clock() - v2 < 15) then
                            break
                        end

                        RunService.Heartbeat:Wait()
                    end

                    u0._airKickUntil = os.clock() + 8

                    for i = 1, 360 do
                        if not PrimaryPart.Parent or u0._gen ~= _gen or v1 >= 20 then
                            break
                        end

                        v2 = not (typeof(Attribute_2) ~= "Vector3") and Attribute_2
                            or PrimaryPart.CFrame.LookVector * Attribute

                        if PrimaryPart.Anchored then
                            if not PrimaryPart.Anchored then
                                PrimaryPart.AssemblyLinearVelocity = v2
                                PrimaryPart.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
                            end

                            v1 = 0
                        elseif not ((PrimaryPart.AssemblyLinearVelocity:Dot(v2.Unit)) < Attribute * 0.9) then
                            v1 = v1 + 1
                        else
                            if not PrimaryPart.Anchored then
                                PrimaryPart.AssemblyLinearVelocity = v2
                                PrimaryPart.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
                            end

                            v1 = 0
                        end

                        RunService.Heartbeat:Wait()
                    end

                    u0._airKickUntil = os.clock() + 0.5
                end)
            end

            local Attribute_7 = a2.Parent:GetAttribute("airspawn_flaps")

            if Attribute_7 == "landing" then
                FlapSteps = u4815:GetFlapSteps()

                for i = 1, FlapSteps and #FlapSteps or u7860.FLAP_NOTCHES or 3 do
                    if type(Attribute_7) == "number" then
                        v1 = u5205

                        if Attribute_7 - 0.01 <= v1 then
                            break
                        end
                    end

                    u5817.stepFlaps(1)
                end

                u5249 = u5205
            elseif type(Attribute_7) == "number" then
                FlapSteps = u4815:GetFlapSteps()

                for j = 1, FlapSteps and #FlapSteps or u7860.FLAP_NOTCHES or 3 do
                    if type(Attribute_7) == "number" then
                        v1 = u5205

                        if Attribute_7 - 0.01 <= v1 then
                            break
                        end
                    end

                    u5817.stepFlaps(1)
                end

                u5249 = u5205
            end
        end
    end

    applyAirSpawn()

    table.insert(
        u5946,
        ((a2.Parent:GetAttributeChangedSignal("airspawn_at")):Connect(function()
            -- Line: 1769
            -- upvalues: u0 (upval), _gen (val), applyAirSpawn (val)
            task.delay(
                0.1,
                function() -- Line: 1770; upvalues: u0 (upval), _gen (upval), applyAirSpawn (upval)
                    if u0._gen == _gen then
                        applyAirSpawn()
                    end
                end
            )
        end))
    )

    table.insert(
        u5946,
        (UserInputService.InputBegan:Connect(function(a1, a2_2)
            -- Line: 1775
            -- upvalues: UserInputService (upval), TextChatService (upval), u0 (upval), Frame (val), u5817 (val)
            -- upvalues: u4481 (val), u4079 (val), a2 (val)
            if not a2_2 then
                local v1

                if not UserInputService:GetFocusedTextBox() then
                    local ChatInputBarConfiguration = TextChatService:FindFirstChildOfClass("ChatInputBarConfiguration")
                    v1 = false

                    if ChatInputBarConfiguration ~= nil then
                        v1 = ChatInputBarConfiguration.IsFocused == true
                    end
                else
                    v1 = true
                end

                if not v1 then
                    if _G.freecam == false then
                        return
                    end

                    if a1.KeyCode == Enum.KeyCode.F8 then
                        u0._flightPanelShown = not Frame.Visible
                        Frame.Visible = u0._flightPanelShown

                        return
                    end

                    if a1.KeyCode == Enum.KeyCode.G then
                        u5817.gearDown = u4481:SetDeployed(not u5817.gearDown)
                        return
                    end

                    if a1.KeyCode == Enum.KeyCode.M then
                        shared.cyclePlaneLaw()
                        return
                    end

                    if a1.KeyCode == Enum.KeyCode.T then
                        u4079:Cycle(a2, u5817.speedKnots, u5817.throttle)
                        return
                    end

                    if a1.KeyCode == Enum.KeyCode.O then
                        if script:GetAttribute("Autoland") ~= true then
                            return
                        end

                        u5817.autoland:Toggle()

                        return
                    end

                    if a1.KeyCode == Enum.KeyCode.RightBracket
                        or a1.KeyCode == Enum.KeyCode.LeftBracket then
                        u5817.manualFlaps(if a1.KeyCode ~= Enum.KeyCode.RightBracket then -1 else 1)
                    end
                end
            end
        end))
    )

    local u2682 = nil

    function u0.stopWreckAero() -- Line: 1802; upvalues: u2682 (ref)
        if u2682 then
            u2682:Disconnect()

            u2682 = nil
        end
    end

    local function startWreckAero()
        -- Line: 1810
        -- upvalues: u2682 (ref), a2 (val), RunService (upval), a2 (val), u4229 (val), WindProfile (upval), u7860 (val)
        -- upvalues: atmos (upval), u4021 (val), FIN_OFFSET (val), TAILPLANE_OFFSET (val), updateStations (val)
        -- upvalues: COL_OFFSET (val), u2375 (ref), u4035 (val)
        if u2682 then
            return
        end

        local u2 = os.clock()
        local u4 = RaycastParams.new()
        u4.FilterType = Enum.RaycastFilterType.Exclude
        u4.FilterDescendantsInstances = {a2.Parent}
        u4.RespectCanCollide = true
        u2682 = RunService.PreSimulation:Connect(function(a1)
            -- Line: 1819
            -- upvalues: a2 (upval), a2 (upval), u2 (val), u2682 (upval), u4229 (upval), u4 (val), WindProfile (upval)
            -- upvalues: u7860 (upval), atmos (upval), u4021 (upval), FIN_OFFSET (upval), TAILPLANE_OFFSET (upval)
            -- upvalues: updateStations (upval), COL_OFFSET (upval), u2375 (upval), u4035 (upval)
            if a2.Parent and a2 and a2.Parent and not (120 < os.clock() - u2) then
                local v1
                local CFrame_2 = a2.CFrame
                local AssemblyLinearVelocity = a2.AssemblyLinearVelocity
                local Mass = u4229:GetMass()
                local v2 = workspace:Raycast(a2.Position, Vector3.new(0, -1000, 0), u4)
                local v3 = v2 and a2.Position.Y - v2.Position.Y or 1000
                local v4 = CFrame_2:VectorToObjectSpace(AssemblyLinearVelocity - (WindProfile.windAt(workspace.GlobalWind, v3, u7860.STUDS_PER_METER or 3.57)))
                local v5 = u7860
                v2 = atmos.sigma((a2.Position.Y or 0) / (v5.STUDS_PER_METER or 3.57), v5.AMBIENT_TEMP_C_DEFAULT)
                local v6 = CFrame_2:PointToObjectSpace(a2.AssemblyCenterOfMass)
                local v7 = u4021
                local v8 = Vector3.new(0, 0, 0)
                local v9 = TAILPLANE_OFFSET and TAILPLANE_OFFSET - v6 or nil

                v7:SetStationFlow(FIN_OFFSET and FIN_OFFSET - v6 or nil, v8, v9, (Vector3.new(0, 0, 0)))

                v7, _, v1, v8, v9 = u4021:CalculateLift(v4, CFrame_2, Mass, u7860.GRAVITY, v2, v3, a1)
                v5 = CFrame_2:VectorToWorldSpace((u4229:CalculateDrag(v4, v2, Mass)) + (u4229.GetBodyForce and u4229:GetBodyForce(v4, (u7860.AIR_DENSITY_RIG or 0) * v2) or Vector3.new(0, 0, 0)))
                v4 = a2:FindFirstChild("AeroForce")

                if v4 then
                    v3 = (v7 or Vector3.new(0, 0, 0)) + v5
                    local Magnitude = v3.Magnitude

                    if Magnitude == Magnitude then
                        v6 = 50 * workspace.Gravity * math.max(Mass, 0.01)

                        if v6 < Magnitude and Magnitude > 0 then
                            v3 = v3 * (v6 / Magnitude)
                        end
                    else
                        v3 = Vector3.new(0, 0, 0)
                    end

                    v4.Force = v3
                end

                v5 = updateStations(CFrame_2, u4021.GetSeparatedCPShift and u4021:GetSeparatedCPShift() or 0)

                if not COL_OFFSET then
                    local LiftCentroid, LiftCentroid_2 = u4021:GetLiftCentroid()
                    v5 = Vector3.new(LiftCentroid, v5.Y, v5.Z + LiftCentroid_2)
                end

                local v10 = ((v5 - u2375):Cross(v1 or Vector3.new(0, 0, 0)))
                    + (FIN_OFFSET - u2375):Cross(v8 or Vector3.new(0, 0, 0))
                local v11 = v10
                    + (TAILPLANE_OFFSET
                        and (TAILPLANE_OFFSET - u2375):Cross(v9 or Vector3.new(0, 0, 0))
                        or Vector3.new(0, 0, 0))
                v4 = v11
                    + Vector3.new(0, u4021.GetDragYawMoment and u4021:GetDragYawMoment() or 0, (u4021:GetRollMoment()))
                    - (Vector3.new(0, 0, 0)):Cross(v1 or Vector3.new(0, 0, 0))

                if u4035.WriteAeroMoment then
                    u4035:WriteAeroMoment(a2, v4, CFrame_2:VectorToObjectSpace(a2.AssemblyAngularVelocity), a1)
                end

                return
            end

            local AeroForce = a2:FindFirstChild("AeroForce")

            if AeroForce then
                AeroForce.Force = Vector3.new(0, 0, 0)
            end

            local AeroTorque = a2:FindFirstChild("AeroTorque")

            if AeroTorque then
                AeroTorque.Torque = Vector3.new(0, 0, 0)
            end

            if u2682 then
                u2682:Disconnect()

                u2682 = nil
            end
        end)
    end

    local function loseAirframe()
        -- Line: 1896
        -- upvalues: u5903 (ref), u4111 (val), u4540 (val), u4598 (val), u4657 (val), u2455 (val), startWreckAero (val)
        -- upvalues: u0 (upval), u5051 (val), u5115 (ref), u5083 (val), u4815 (val), u4481 (val), u4021 (val)
        -- upvalues: u4229 (val), flightdeck (upval), a2 (val), Crashed (val), CC (upval), RunService (upval)
        if u5903 then
            return
        end

        u5903 = true
        u4111:SetOn(false)
        u4540:StopAirflow()
        u4598:Stop()
        u4657:Stop()

        u2455.Value = false
        startWreckAero()

        if u0.cameraShake then
            u0.cameraShake:Destroy()

            u0.cameraShake = nil
        end

        u5051:LogCrash()
        u5051:Destroy()

        if u5115 then
            u5115:Destroy()
        end

        u5083:Destroy()
        u4815:Destroy()

        if u4481.Destroy then
            pcall(u4481.Destroy, u4481)
        end

        u4021:Destroy()
        u4229:Destroy()
        flightdeck.detach(a2.Parent)
        Crashed:Fire()
        CC:TerminateDirConnections("controllers")

        local v1 = RunService
        pcall(RunService.UnbindFromRenderStep, v1, "PlaneHiRender")
    end

    local u2853 = false
    local v69 = os.clock()
    local v70 = u7860.CRASH_ARM_DELAY or 3
    local u2860 = v69 + v70
    local u2866 = (u7860.CRASH_DV_MS or 12) * (u7860.STUDS_PER_METER or 3.57)
    local u2868 = RaycastParams.new()
    u2868.FilterType = Enum.RaycastFilterType.Exclude
    u2868.FilterDescendantsInstances = {a2.Parent}
    u2868.RespectCanCollide = true

    local function findImpact(a1) -- Line: 1937; upvalues: a2 (val), u2868 (val)
        local v1
        local Position = a2.Position

        if a1 and 1 < a1.Magnitude then
            v1 = workspace:Raycast(Position, a1.Unit * 40, u2868)

            if v1 then
                return v1.Position, v1.Instance
            end
        end

        v1 = workspace:Raycast(Position, Vector3.new(0, -250, 0), u2868)

        if v1 then
            return v1.Position, v1.Instance
        end

        return Position, nil
    end

    local function crash(a1, a2_2, a3)
        -- Line: 1948
        -- upvalues: u2853 (ref), findImpact (val), u0 (upval), u4111 (val), u7860 (val), loseAirframe (val)
        -- upvalues: CrashCam (upval), a2 (val)
        if u2853 then
            return
        end

        u2853 = true
        shared.planeCrashed = true

        if not a1 then
            local v1, v2 = findImpact(a3)
            a1 = v1
            a2_2 = v2
        end

        local damageown = game.ReplicatedStorage:FindFirstChild("damageown")

        if damageown then
            local _pairs, v3

            for i, v in ipairs({"Wings", "Elevator", "Rudder", "Ailerons", "Flap"}) do
                _pairs = pairs
                v3 = u0.planemodulesactual[v] or {}

                for k, i2 in _pairs(v3) do
                    if i2.Parent and i2:GetAttribute("Health") then
                        damageown:FireServer(i2, 0)
                    end
                end
            end
        end

        u4111:SetOn(false)
        task.delay(u7860.CRASH_BAIL_DELAY or 0.25, loseAirframe)

        if u0._crashConn then
            u0._crashConn:Disconnect()

            u0._crashConn = nil
        end

        CrashCam.start({
            chassis = a2.Parent,
            hull = a2,
            impactPos = a1,
            hitPart = a2_2,
            mouseController = u0.mouseController,
        })
    end

    u0.crash = crash

    function u4229.onCatastrophic(a1, a2) -- Line: 1982; upvalues: crash (val)
        crash(a1.Position, a2)
    end

    local u2882 = nil
    u0._crashConn = RunService.PreSimulation:Connect(function(a1)
        -- Line: 1988
        -- upvalues: u2853 (ref), a2 (val), u2882 (ref), u2860 (val), u0 (upval), u2866 (val), crash (val)
        if not u2853 and a2.Parent then
            if a2.Anchored then
                u2882 = nil
                return
            end

            local AssemblyLinearVelocity = a2.AssemblyLinearVelocity
            local v1 = u2882
            u2882 = AssemblyLinearVelocity

            if v1
                and not (os.clock() < u2860)
                and not (os.clock() < (u0._airKickUntil or 0))
                and not (a1 <= 0) then
                local Magnitude = (AssemblyLinearVelocity - v1).Magnitude

                if u2866 < Magnitude then
                    local v2 = Magnitude / a1

                    if workspace.Gravity * 8 < v2 then
                        crash(nil, nil, v1)
                    end
                end
            end
        end
    end)
    local u2891 = RaycastParams.new()
    u2891.ExcludeInstances = {a2.Parent}
    u2891.RespectCanCollide = true
    local u2895 = nil
    local u2896 = (-1 / 0)

    local function raltAttachmentOf() -- Line: 2008; upvalues: u2895 (ref), a2 (val), u2896 (ref)
        if u2895 and u2895.Parent and u2895:IsDescendantOf(a2.Parent) then
            return u2895
        end

        local v1 = os.clock()

        if u2895 or 1 < v1 - u2896 then
            u2896 = v1
            u2895 = a2.Parent and a2.Parent:FindFirstChild("RALT", true)
        end

        return u2895
    end

    function u0.SimulatedTime(a1, a2, a3) -- Line: 2031; upvalues: u0 (upval)
        local _stepGate = u0._stepGate
        local part = _stepGate and _stepGate.part

        if part and part.Parent and a1 then
            local Force, RelativeTo
            local v1 = os.clock()
            local forces = _stepGate.forces

            if not forces then
                forces = {}

                for i, j in (part:FindFirstAncestorOfClass("Model") or part):GetDescendants() do
                    if j:IsA("VectorForce") then
                        table.insert(forces, j)
                    end
                end

                _stepGate.forces = forces
                _stepGate.forcesAt = v1
            elseif 2 < v1 - (_stepGate.forcesAt or 0) then
                forces = {}

                for k, n in (part:FindFirstAncestorOfClass("Model") or part):GetDescendants() do
                    if n:IsA("VectorForce") then
                        table.insert(forces, n)
                    end
                end

                _stepGate.forces = forces
                _stepGate.forcesAt = v1
            end

            local AssemblyMass = part.AssemblyMass

            if AssemblyMass <= 0 then
                return a3
            end

            local v2 = Vector3.new(0, 0, 0)
            local v3 = nil
            local v4 = nil
            local v5, v6, v7 = a3, a2, a1

            for m, i5 in forces, v3, v4 do
                if i5.Enabled and i5.Parent then
                    Force = i5.Force
                    RelativeTo = i5.RelativeTo

                    if RelativeTo ~= Enum.ActuatorRelativeTo.Attachment0 then
                        if RelativeTo == Enum.ActuatorRelativeTo.Attachment1 and i5.Attachment1 then
                            Force = i5.Attachment1.WorldCFrame:VectorToWorldSpace(Force)
                        end
                    elseif i5.Attachment0 then
                        Force = i5.Attachment0.WorldCFrame:VectorToWorldSpace(Force)
                    elseif RelativeTo == Enum.ActuatorRelativeTo.Attachment1 and i5.Attachment1 then
                        Force = i5.Attachment1.WorldCFrame:VectorToWorldSpace(Force)
                    end

                    v2 = v2 + Force
                end
            end

            local v8 = v2 / AssemblyMass - Vector3.new(0, workspace.Gravity, 0)
            v1 = v8:Dot(v8)

            if v1 < 1 then
                return v5
            end

            v2 = v6 - v7
            local v9 = math.floor((v2:Dot(v8)) / v1 * 240 + 0.5)

            if v9 < 1 then
                return v5
            end

            v1 = v9 / 240
            local Magnitude = (v2 - v8 * v1).Magnitude

            if 0.05 * v2.Magnitude + 0.001 < Magnitude then
                return v5
            end

            return v1
        end

        return a3
    end

    local u2900 = 0

    local function update(a1)
        -- Line: 2071
        -- upvalues: a2 (val), u2900 (ref), u4035 (val), u4382 (val), FlightMode (upval), u7860 (val), u5903 (ref)
        -- upvalues: loseAirframe (val), u4229 (val), u0 (upval), a2 (val), raltAttachmentOf (val), u2891 (val)
        -- upvalues: WindProfile (upval), u4992 (val), u4933 (val), u4021 (val), atmos (upval), u5817 (val), u4111 (val)
        -- upvalues: u5249 (ref), VNE_MS (ref), u4481 (val), u5205 (ref), u2382 (ref), u2349 (ref), u2375 (ref)
        -- upvalues: u2376 (ref), UserInputService (upval), TextChatService (upval), u4079 (val), u5697 (ref)
        -- upvalues: u5741 (ref), u5785 (ref), u4815 (val), u5565 (ref), u5609 (ref), u5295 (ref), u5161 (val)
        -- upvalues: HasReverse (ref), u5653 (ref), u4288 (val), u4441 (val), u2455 (val), UnattendedEngine (upval)
        -- upvalues: u2346 (val), FIN_OFFSET (val), u4347 (val), u5521 (val), Unit (ref), u7854 (val), u5083 (val)
        -- upvalues: u5051 (val), updateStations (val), COL_OFFSET (val), u3857 (ref), u4874 (val)
        -- upvalues: TAILPLANE_OFFSET (val), u7708 (val), u5387 (ref), u5341 (ref), u5433 (ref), u4775 (val)
        -- upvalues: u6362 (val), u6404 (val), u6446 (val), u6198 (val), u6155 (val), u6030 (val), u6488 (val)
        -- upvalues: u6530 (val), u6572 (val), u6614 (val), u6656 (val), u6071 (val), u6740 (val), u6782 (val)
        -- upvalues: u6824 (val), u6866 (val), u6908 (val), u6950 (val), u6698 (val), u6992 (val), u7034 (val)
        -- upvalues: u7076 (ref), u7118 (ref), u7160 (ref), u7202 (ref), u7244 (ref), u7285 (val), u7326 (val)
        -- upvalues: u7408 (val), u7367 (val), u7449 (val), LandingScore (upval), u7490 (val), u6320 (val), u6112 (val)
        -- upvalues: u7530 (val), u7567 (ref), u7603 (ref), u4540 (val), u4657 (val), u4716 (val), u6279 (val)
        local AssemblyAngularVelocity, AssemblyLinearVelocity, AssemblyLinearVelocity_2, BodyForce, CFrame_2,
            ChatInputBarConfiguration, DragForce, FlightMode_2, GetTailStation, GlobalWind, LiftCentroid,
            LiftCentroid_2, LiftForce, Magnitude, Magnitude_2, Magnitude_3, Mass, Position, SeparatedCPShift,
            StallSpeed, StallSpeed_2, ThrustAttachment, ThrustForce, WorldPosition, Y, _flutterT, _iasPrev, _print_2,
            _print_3, _print_4, _stepGate, err, keybindSystem, show, success, throttle, throttle_3, toasts, v1, v2,
            v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24,
            v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45,
            v46, v47, v48, v49, v50, v51, v52, v53, v54, v55, v56, v57, v58, v59, v60, v61, v62, v63, v64, v65, v66,
            v67, v68, v69, v70, v71, v72, v73, v74, v75, v76, v77, v78, v79
        local dispatch = 0

        while true do
            if dispatch < 481 then
                if dispatch < 242 then
                    if dispatch < 122 then
                        if dispatch < 59 then
                            if dispatch < 29 then
                                if dispatch < 14 then
                                    if dispatch < 7 then
                                        if dispatch < 3 then
                                            if dispatch < 1 then
                                                dispatch = if not a2 then 2 else 1
                                            else
                                                if not (dispatch < 2) then
                                                    return
                                                end

                                                dispatch = if a2.Parent then 3 else 2
                                            end
                                        elseif dispatch < 5 then
                                            if dispatch < 4 then
                                                v1 = math.min(a1, 0.05)
                                                u2900 = u2900 - v1
                                                dispatch = if not (u2900 <= 0) then 17 else 4
                                            else
                                                u2900 = 0.5
                                                dispatch = if not u4035:SetLawCeiling((u4382:LawCeiling())) then
                                                    17
                                                else
                                                    5
                                            end
                                        elseif dispatch < 6 then
                                            FlightMode_2 = u4035:GetFlightMode()
                                            dispatch = if not (FlightMode.FBW <= FlightMode_2) then 7 else 6
                                        else
                                            v12 = "NORMAL"
                                            dispatch = 10
                                        end
                                    elseif dispatch < 10 then
                                        if dispatch < 8 then
                                            dispatch = if not (FlightMode.ENVELOPE <= FlightMode_2) then
                                                9
                                            else
                                                8
                                        else
                                            v12 = if dispatch < 9 then "ALTERNATE" else "DIRECT"
                                            dispatch = 10
                                        end
                                    elseif dispatch < 12 then
                                        if dispatch < 11 then
                                            print(("[Flight mode] %s (avionics)"):format((FlightMode.name(FlightMode_2))))

                                            toasts = (game:GetService("ReplicatedStorage")):FindFirstChild("toasts")
                                            success, err = pcall(require, toasts)
                                            dispatch = if not success then 17 else 11
                                        else
                                            dispatch = if type(err) ~= "table" then 17 else 12
                                        end
                                    elseif dispatch < 13 then
                                        dispatch = if not err.show then 17 else 13
                                    else
                                        show = err.show
                                        v77 = {title = "FLIGHT LAW", text = v12}
                                        dispatch = if not (FlightMode.FBW <= FlightMode_2) then 15 else 14
                                    end
                                elseif dispatch < 21 then
                                    if dispatch < 17 then
                                        if dispatch < 15 then
                                            v79 = "success"
                                            dispatch = 16
                                        elseif dispatch < 16 then
                                            v79 = "danger"
                                            dispatch = 16
                                        else
                                            v77.theme = v79
                                            pcall(show, v77)

                                            dispatch = 17
                                        end
                                    elseif not (dispatch < 19) then
                                        if not (dispatch < 20) then
                                            return
                                        end

                                        loseAirframe()

                                        dispatch = 20
                                    elseif dispatch < 18 then
                                        u7860.GRAVITY = workspace.Gravity
                                        dispatch = if not a2.Parent:GetAttribute("Dead") then 21 else 18
                                    else
                                        dispatch = if u5903 then 20 else 19
                                    end
                                elseif not (dispatch < 25) then
                                    dispatch = if dispatch < 27 then
                                        if dispatch < 26 then
                                            if _stepGate.part ~= a2 then 32 else 26
                                        else
                                            if a2.Anchored then 32 else 27
                                    else
                                        if dispatch < 28 then
                                            if _stepGate.v ~= AssemblyLinearVelocity then 32 else 28
                                        else
                                            if _stepGate.w ~= AssemblyAngularVelocity then 32 else 29
                                elseif dispatch < 23 then
                                    dispatch = if dispatch < 22 then
                                        if not u4229:IsCriticallyDamaged() then 24 else 22
                                    else
                                        if u5903 then 24 else 23
                                elseif dispatch < 24 then
                                    loseAirframe()
                                    return
                                else
                                    _stepGate = u0._stepGate
                                    AssemblyLinearVelocity = a2.AssemblyLinearVelocity
                                    AssemblyAngularVelocity = a2.AssemblyAngularVelocity
                                    Position = a2.Position
                                    dispatch = if not _stepGate then 32 else 25
                                end
                            elseif dispatch < 44 then
                                if dispatch < 36 then
                                    if dispatch < 32 then
                                        if dispatch < 30 then
                                            dispatch = if _stepGate.pos ~= Position then 32 else 30
                                        else
                                            if not (dispatch < 31) then
                                                _stepGate.held = _stepGate.held + v1
                                                return
                                            end

                                            dispatch = if not (_stepGate.held + v1 < 0.05) then 32 else 31
                                        end
                                    elseif dispatch < 34 then
                                        if dispatch < 33 then
                                            v44 = v1
                                            dispatch = if not _stepGate then 35 else 33
                                        else
                                            dispatch = if _stepGate.part ~= a2 then 35 else 34
                                        end
                                    else
                                        if dispatch < 35 then
                                            v1 = math.min(u0.SimulatedTime(_stepGate.v, AssemblyLinearVelocity, _stepGate.held + _stepGate.coming), 0.1)
                                        else
                                            _stepGate = {}
                                            u0._stepGate = _stepGate
                                        end

                                        dispatch = 36
                                    end
                                elseif dispatch < 40 then
                                    if dispatch < 38 then
                                        if dispatch < 37 then
                                            _stepGate.part = a2
                                            _stepGate.v = AssemblyLinearVelocity
                                            _stepGate.w = AssemblyAngularVelocity
                                            _stepGate.pos = Position
                                            _stepGate.held = 0
                                            _stepGate.coming = v44
                                            u4035._simDt = v44
                                            Mass = u4229:GetMass()
                                            CFrame_2 = a2.CFrame
                                            AssemblyLinearVelocity_2 = a2.AssemblyLinearVelocity
                                            v33 = CFrame_2:VectorToObjectSpace(AssemblyLinearVelocity_2)
                                            Y = a2.Position.Y
                                            v55 = CFrame_2:VectorToObjectSpace(a2.AssemblyAngularVelocity)
                                            GlobalWind = workspace.GlobalWind
                                            v77 = raltAttachmentOf()
                                            dispatch = if not v77 then 38 else 37
                                        else
                                            WorldPosition = v77.WorldPosition
                                            dispatch = if WorldPosition then 39 else 38
                                        end
                                    elseif dispatch < 39 then
                                        WorldPosition = a2.Position
                                        dispatch = 39
                                    else
                                        v77 = workspace:Raycast(WorldPosition, Vector3.new(0, -1000, 0), u2891)
                                        dispatch = if not v77 then 41 else 40
                                    end
                                elseif dispatch < 42 then
                                    if dispatch < 41 then
                                        v2 = WorldPosition.Y - v77.Position.Y
                                        dispatch = if v2 then 42 else 41
                                    else
                                        v2 = 1000
                                        dispatch = 42
                                    end
                                elseif dispatch < 43 then
                                    v77 = WindProfile.windAt(GlobalWind, v2, u7860.STUDS_PER_METER or 3.57)
                                    Magnitude = (AssemblyLinearVelocity_2 - v77).Magnitude
                                    v4, v5 = u4992:Weather(a2.Position, v2, a2.Parent)
                                    v6, v7 = u4933:Sample(a2.Position, CFrame_2.RightVector, GlobalWind, v2, Magnitude, u4021:GetSpanStation(), v4, v5)
                                    v8, v9, v10 = u4992:Sample(a2.Position, CFrame_2.RightVector, CFrame_2.UpVector, u4021:GetSpanStation(), Magnitude)
                                    v5 = v77 + v6 + v8
                                    v4 = CFrame_2:VectorToObjectSpace(AssemblyLinearVelocity_2 - v5)

                                    u4021:SetGustAlphaSplit((math.clamp(v7 + v9, -(u7860.TURB_DALPHA_CLAMP or 0.12), u7860.TURB_DALPHA_CLAMP or 0.12)))

                                    v3 = atmos.sigma((Y or 0) / (u7860.STUDS_PER_METER or 3.57), u7860.AMBIENT_TEMP_C_DEFAULT)
                                    Magnitude_2 = (AssemblyLinearVelocity_2 - v5).Magnitude
                                    Magnitude_3 = AssemblyLinearVelocity_2.Magnitude
                                    v13 = Magnitude_2 / u7860.STUDS_PER_METER
                                    u5817.speedKnotsTrue = v13 * u7860.METERS_PER_SECOND_TO_KNOTS
                                    u5817.speedKnots = u5817.speedKnotsTrue
                                        * math.sqrt((math.max(v3, 0)))
                                    u5817.groundSpeed = Magnitude_3 / u7860.STUDS_PER_METER
                                        * u7860.METERS_PER_SECOND_TO_KNOTS
                                    u5817.verticalSpeed = AssemblyLinearVelocity_2.Y
                                        / u7860.STUDS_PER_METER
                                    v17, v18 = atmos.tp((Y or 0) / (u7860.STUDS_PER_METER or 3.57), atmos.surfaceC(u7860.AMBIENT_TEMP_C_DEFAULT))
                                    v14 = v17
                                    v15 = v18
                                    v16 = v13 / math.sqrt(401.87 * v14)
                                    u5817.mach = v16

                                    u4021:SetMach(v16)
                                    u4021:SetAirTemp(v14)

                                    dispatch = if not u4111.SetAir then 44 else 43
                                else
                                    u4111:SetAir(v16, v14 / 288.15, v15 / (atmos.P0 or 101325))

                                    dispatch = 44
                                end
                            elseif dispatch < 51 then
                                if dispatch < 47 then
                                    if dispatch < 45 then
                                        dispatch = if not u4035.SetMach then 46 else 45
                                    elseif dispatch < 46 then
                                        u4035:SetMach(v16)

                                        dispatch = 46
                                    else
                                        _iasPrev = u5817._iasPrev
                                        dispatch = if _iasPrev then 48 else 47
                                    end
                                elseif dispatch < 49 then
                                    if dispatch < 48 then
                                        _iasPrev = u5817.speedKnots
                                        dispatch = 48
                                    else
                                        v18 = (u5817.speedKnots - _iasPrev) / math.max(v1, 0.0001)
                                        u5817._iasPrev = u5817.speedKnots
                                        u5817._iasTrend = (u5817._iasTrend or 0)
                                            + (v18 - (u5817._iasTrend or 0))
                                                * math.min(v1 * 2, 1)
                                        StallSpeed = u4021:GetStallSpeed(Mass, u7860.GRAVITY, v3, 1, u5249)
                                        dispatch = if not StallSpeed then 50 else 49
                                    end
                                elseif dispatch < 50 then
                                    v18 = StallSpeed * (u7860.METERS_PER_SECOND_TO_KNOTS or 1.94384)
                                    dispatch = if v18 then 51 else 50
                                else
                                    v18 = nil
                                    dispatch = 51
                                end
                            elseif dispatch < 55 then
                                if dispatch < 53 then
                                    if dispatch < 52 then
                                        StallSpeed_2 = u4021:GetStallSpeed(Mass, u7860.GRAVITY, v3, 1, u5249, true)
                                        v20 = u5817
                                        dispatch = if not StallSpeed_2 then 53 else 52
                                    else
                                        v21 = StallSpeed_2 * (u7860.METERS_PER_SECOND_TO_KNOTS or 1.94384)
                                        dispatch = if v21 then 54 else 53
                                    end
                                elseif dispatch < 54 then
                                    v21 = nil
                                    dispatch = 54
                                else
                                    v20.vsRefKt = v21
                                    dispatch = if not u4035.SetStallSpeed then 56 else 55
                                end
                            elseif dispatch < 57 then
                                if dispatch < 56 then
                                    u4035:SetStallSpeed(StallSpeed)

                                    dispatch = 56
                                else
                                    v19 = VNE_MS
                                    v20 = v13 * math.sqrt((math.max(v3, 0)))
                                    v21 = v20 / math.max(v19, 1)
                                    dispatch = if not u4021.ApplyOverspeed then 58 else 57
                                end
                            elseif dispatch < 58 then
                                v23 = u4021:ApplyOverspeed(v21, v1)
                                dispatch = if v23 then 59 else 58
                            else
                                v23 = 0
                                dispatch = 59
                            end
                        elseif dispatch < 89 then
                            if dispatch < 74 then
                                if dispatch < 66 then
                                    if dispatch < 62 then
                                        if dispatch < 60 then
                                            dispatch = if not u4035.SetOverspeed then 61 else 60
                                        elseif dispatch < 61 then
                                            u4035:SetOverspeed(v21)

                                            dispatch = 61
                                        else
                                            u5817.surfaceLoads:Update(v1, v21)

                                            u5817._flutterT = (u5817._flutterT or 0) + v1
                                            v24 = Vector3.new(0, 0, 0)
                                            dispatch = if not (v23 > 0) then 63 else 62
                                        end
                                    elseif dispatch < 64 then
                                        if dispatch < 63 then
                                            _flutterT = u5817._flutterT
                                            v26 = 2500 * v23 * v23
                                            v24 = Vector3.new(v26 * math.sin(_flutterT * 2 * 3.141592653589793 * 9), 0, v26 * (math.sin(_flutterT * 2 * 3.141592653589793 * 13)))
                                            dispatch = 63
                                        else
                                            u5817.autoland:Update(
                                                v1,
                                                {
                                                    cf = CFrame_2,
                                                    vel = AssemblyLinearVelocity_2,
                                                    angVel = v55,
                                                    mass = Mass,
                                                    heightAGL = v2,
                                                    rayOrigin = WorldPosition,
                                                    gradientWind = GlobalWind,
                                                    meanWind = v77,
                                                    regionWind = v8,
                                                    wind = v5,
                                                    airDensity = v3,
                                                    ias = u5817.speedKnots,
                                                    throttle = u5817.throttle,
                                                    grounded = u4481:IsGrounded(),
                                                    gearDown = u5817.gearDown,
                                                    flapTarget = u5205,
                                                    flapNow = u5249,
                                                    spoilers = u5817.spoilers,
                                                    turbSigma = u4933:GetIntensity(),
                                                    shear = v10,
                                                    staticMargin = u2382,
                                                    designMargin = u2349,
                                                    comBody = u2375,
                                                    acBody = u2376,
                                                    flightMode = u4035:GetFlightMode(),
                                                    liveEngines = u4111:GetLiveEngineCount(),
                                                    engines = u4111:GetEngineCount(),
                                                }
                                            )

                                            v66 = true
                                            dispatch = if _G.freecam == false then 70 else 64
                                        end
                                    elseif dispatch < 65 then
                                        dispatch = if not UserInputService:GetFocusedTextBox() then 66 else 65
                                    else
                                        v66 = true
                                        dispatch = 70
                                    end
                                elseif dispatch < 70 then
                                    if dispatch < 68 then
                                        if dispatch < 67 then
                                            ChatInputBarConfiguration = TextChatService:FindFirstChildOfClass("ChatInputBarConfiguration")
                                            v66 = false
                                            dispatch = if ChatInputBarConfiguration == nil then 70 else 67
                                        else
                                            dispatch = if ChatInputBarConfiguration.IsFocused == true then
                                                69
                                            else
                                                68
                                        end
                                    else
                                        v66 = not (dispatch < 69)
                                        dispatch = 70
                                    end
                                elseif dispatch < 72 then
                                    if dispatch < 71 then
                                        v25 = not v66
                                        dispatch = if not v25 then 72 else 71
                                    else
                                        v25 = UserInputService:IsKeyDown(Enum.KeyCode.LeftShift)
                                        dispatch = 72
                                    end
                                elseif dispatch < 73 then
                                    v26 = not v66
                                    dispatch = if not v26 then 74 else 73
                                else
                                    v26 = UserInputService:IsKeyDown(Enum.KeyCode.LeftControl)
                                    dispatch = 74
                                end
                            elseif dispatch < 81 then
                                if dispatch < 77 then
                                    if dispatch < 75 then
                                        v66 = u7860.AB_DETENT or 0.9
                                        v27 = u7860.AB_DETENT_HOLD_TIME or 0.6
                                        v28 = u7860.THROTTLE_RATE or 0.5
                                        dispatch = if u7860.ENGINE_TYPE ~= "prop" then 76 else 75
                                    elseif dispatch < 76 then
                                        v66 = 1
                                        v27 = (1 / 0)
                                        dispatch = 76
                                    else
                                        v29 = u4079:UpdateSpeed(v1, u5817.speedKnots, u5817.vsRefKt, u5817._iasTrend, v66)
                                        dispatch = if not v29 then 83 else 77
                                    end
                                elseif dispatch < 79 then
                                    if dispatch < 78 then
                                        v30 = u7860.AP_AT_SEL_KT or 12
                                        dispatch = if not v25 then 79 else 78
                                    else
                                        u4079:AdjustSpeed(v30 * v1)

                                        dispatch = 79
                                    end
                                elseif dispatch < 80 then
                                    dispatch = if not v26 then 81 else 80
                                else
                                    u4079:AdjustSpeed(-v30 * v1)

                                    dispatch = 81
                                end
                            elseif dispatch < 85 then
                                if dispatch < 83 then
                                    if dispatch < 82 then
                                        u5817.throttle = v29
                                        u5817._abDetentTimer = 0
                                        dispatch = if not u5817._wasAboveDetent then 91 else 82
                                    else
                                        u4111:SetAfterburnerEnabled(false)

                                        u5817._wasAboveDetent = false
                                        dispatch = 91
                                    end
                                elseif dispatch < 84 then
                                    dispatch = if not v25 then 88 else 84
                                else
                                    throttle = u5817.throttle
                                    dispatch = if not (throttle < v66) then 86 else 85
                                end
                            elseif dispatch < 87 then
                                if dispatch < 86 then
                                    u5817.throttle = math.min(v66, throttle + v28 * v1)
                                    u5817._abDetentTimer = 0
                                    dispatch = 91
                                else
                                    u5817._abDetentTimer = u5817._abDetentTimer + v1
                                    dispatch = if not (v27 <= u5817._abDetentTimer) then 91 else 87
                                end
                            elseif dispatch < 88 then
                                u5817.throttle = math.min(1, throttle + v28 * v1)
                                dispatch = 91
                            else
                                u5817._abDetentTimer = 0
                                dispatch = if v26 then 90 else 89
                            end
                        elseif dispatch < 104 then
                            if dispatch < 96 then
                                if dispatch < 92 then
                                    if dispatch < 90 then
                                        dispatch = if not u5817.autoland.cmd.idle then 91 else 90
                                    elseif dispatch < 91 then
                                        u5817.throttle = math.max(0, u5817.throttle - v28 * v1)
                                        dispatch = 91
                                    else
                                        dispatch = if not u0._studio then 94 else 92
                                    end
                                elseif not (dispatch < 94) then
                                    dispatch = if dispatch < 95 then
                                        if not (1 <= u5817.throttle) then 98 else 95
                                    else
                                        if not (v27 <= u5817._abDetentTimer) then 98 else 96
                                elseif dispatch < 93 then
                                    dispatch = if type((workspace:GetAttribute("TestThrottle")))
                                        ~= "number" then
                                        94
                                    else
                                        93
                                else
                                    u5817.throttle = math.clamp(workspace:GetAttribute("TestThrottle"), 0, v66)
                                    dispatch = 94
                                end
                            elseif dispatch < 100 then
                                if not (dispatch < 98) then
                                    dispatch = if dispatch < 99 then
                                        if not (u5817.throttle < v66) then 101 else 99
                                    else
                                        if not u5817._wasAboveDetent then 101 else 100
                                elseif dispatch < 97 then
                                    dispatch = if u5817._wasAboveDetent then 98 else 97
                                else
                                    u4111:SetAfterburnerEnabled(true)

                                    u5817._wasAboveDetent = true
                                    dispatch = 101
                                end
                            elseif dispatch < 102 then
                                if dispatch < 101 then
                                    u4111:SetAfterburnerEnabled(false)

                                    u5817._wasAboveDetent = false
                                    dispatch = 101
                                else
                                    keybindSystem = _G.keybindSystem
                                    dispatch = if u5817._spoilerBound ~= nil then 108 else 102
                                end
                            else
                                dispatch = if dispatch < 103 then
                                    if not keybindSystem then 108 else 103
                                else
                                    if type(keybindSystem.bindings) ~= "table" then 108 else 104
                            end
                        elseif dispatch < 114 then
                            if dispatch < 110 then
                                if dispatch < 108 then
                                    u5817._spoilerBound = false
                                    local dispatchExit = nil

                                    for i2, i3 in ipairs(keybindSystem.bindings) do
                                        local dispatch2 = 105

                                        while true do
                                            if not (dispatch2 < 106) then
                                                u5817._spoilerBound = true
                                                dispatchExit = 108
                                                break
                                            end

                                            if i3.name ~= "planespoilers" then
                                                break
                                            else
                                                dispatch2 = 106
                                            end
                                        end

                                        if dispatchExit then
                                            break
                                        end
                                    end

                                    dispatch = 108
                                else
                                    dispatch = if dispatch < 109 then
                                        if not u5817._spoilerBound then 114 else 109
                                    else
                                        if not keybindSystem.isActionActive then 114 else 110
                                end
                            elseif dispatch < 112 then
                                if dispatch < 111 then
                                    dispatch = if not keybindSystem:isActionActive("planespoilers") then
                                        112
                                    else
                                        111
                                else
                                    v30 = true
                                    dispatch = 113
                                end
                            elseif dispatch < 113 then
                                v30 = false
                                dispatch = 113
                            else
                                v28 = v30
                                dispatch = 115
                            end
                        elseif dispatch < 118 then
                            if dispatch < 116 then
                                if dispatch < 115 then
                                    v28 = UserInputService:IsKeyDown(Enum.KeyCode.H)
                                    dispatch = 115
                                else
                                    dispatch = if not UserInputService:GetFocusedTextBox() then 117 else 116
                                end
                            elseif dispatch < 117 then
                                v30 = true
                                dispatch = 121
                            else
                                v27 = TextChatService:FindFirstChildOfClass("ChatInputBarConfiguration")
                                v30 = false
                                dispatch = if v27 == nil then 121 else 118
                            end
                        elseif dispatch < 120 then
                            if dispatch < 119 then
                                dispatch = if v27.IsFocused == true then 120 else 119
                            else
                                v30 = false
                                dispatch = 121
                            end
                        elseif dispatch < 121 then
                            v30 = true
                            dispatch = 121
                        else
                            dispatch = if not v30 then 123 else 122
                        end
                    elseif dispatch < 182 then
                        if dispatch < 152 then
                            if dispatch < 137 then
                                if dispatch < 129 then
                                    if dispatch < 125 then
                                        if dispatch < 123 then
                                            v28 = false
                                            u5697 = false
                                            dispatch = 123
                                        elseif dispatch < 124 then
                                            v30 = os.clock()
                                            dispatch = if not v28 then 126 else 124
                                        else
                                            dispatch = if u5697 then 126 else 125
                                        end
                                    elseif dispatch < 127 then
                                        if dispatch < 126 then
                                            u5741 = v30
                                            u5785 = false
                                            dispatch = 147
                                        else
                                            dispatch = if not v28 then 135 else 127
                                        end
                                    else
                                        dispatch = if dispatch < 128 then
                                            if u5785 then 135 else 128
                                        else
                                            if not (0.4 <= v30 - u5741) then 135 else 129
                                    end
                                elseif dispatch < 133 then
                                    if dispatch < 131 then
                                        if dispatch < 130 then
                                            u5785 = true
                                            dispatch = if u4815:HasSpoilers() then 131 else 130
                                        else
                                            print("[Spoilers] this airframe has none")

                                            dispatch = 147
                                        end
                                    elseif dispatch < 132 then
                                        u5565 = not u5565
                                        _print_2 = print
                                        dispatch = if not u5565 then 133 else 132
                                    else
                                        v35 = "ARMED"
                                        dispatch = 134
                                    end
                                elseif not (dispatch < 135) then
                                    dispatch = if dispatch < 136 then
                                        if v28 then 147 else 136
                                    else
                                        if not u5697 then 147 else 137
                                elseif dispatch < 134 then
                                    v35 = "DISARMED"
                                    dispatch = 134
                                else
                                    _print_2(("[Spoilers] %s"):format(v35))

                                    dispatch = 147
                                end
                            elseif dispatch < 144 then
                                if dispatch < 140 then
                                    if dispatch < 138 then
                                        dispatch = if u5785 then 147 else 138
                                    elseif dispatch < 139 then
                                        dispatch = if u4815:HasSpoilers() then 140 else 139
                                    else
                                        print("[Spoilers] this airframe has none")

                                        dispatch = 147
                                    end
                                elseif dispatch < 142 then
                                    if dispatch < 141 then
                                        u5609 = false
                                        dispatch = if not (u5295 > 0.01) then 142 else 141
                                    else
                                        v31 = 0
                                        dispatch = 143
                                    end
                                elseif dispatch < 143 then
                                    v31 = u5161
                                    dispatch = 143
                                else
                                    _print_3 = print
                                    dispatch = if not (v31 > 0) then 145 else 144
                                end
                            elseif dispatch < 148 then
                                if dispatch < 146 then
                                    v35 = if dispatch < 145 then "OUT" else "IN"
                                    dispatch = 146
                                elseif dispatch < 147 then
                                    _print_3(("[Spoilers] flight %s"):format(v35))

                                    dispatch = 147
                                else
                                    u5697 = v28
                                    dispatch = if not u5817.autoland.cmd.armSpoilers then
                                        152
                                    else
                                        148
                                end
                            elseif dispatch < 150 then
                                dispatch = if dispatch < 149 then
                                    if u5565 then 152 else 149
                                else
                                    if u4815:HasSpoilers() then 151 else 150
                            elseif dispatch < 151 then
                                dispatch = if not HasReverse then 152 else 151
                            else
                                u5565 = true
                                print("[Autoland] spoilers ARMED")

                                dispatch = 152
                            end
                        elseif dispatch < 167 then
                            if dispatch < 159 then
                                if dispatch < 155 then
                                    dispatch = if dispatch < 153 then
                                        if not u5817.autoland.cmd.speedbrake then 156 else 153
                                    else
                                        if dispatch < 154 then
                                            if u5609 then 156 else 154
                                        else
                                            if not u4815:HasSpoilers() then 156 else 155
                                elseif not (dispatch < 157) then
                                    dispatch = if dispatch < 158 then
                                        if u5609 then 160 else 158
                                    else
                                        if not (u5295 > 0) then 160 else 159
                                elseif dispatch < 156 then
                                    u5295 = u5161
                                    dispatch = 160
                                else
                                    dispatch = if not u5817.autoland.cmd.stowSpeedbrake then
                                        160
                                    else
                                        157
                                end
                            elseif not (dispatch < 163) then
                                dispatch = if dispatch < 165 then
                                    if dispatch < 164 then
                                        if not u5565 then 171 else 164
                                    else
                                        if not u5817._groundedPrev then 171 else 165
                                else
                                    if dispatch < 166 then
                                        if v26 then 167 else 166
                                    else
                                        if not u5817.autoland.cmd.groundSpoilers then 171 else 167
                            elseif dispatch < 161 then
                                if dispatch < 160 then
                                    u5295 = 0
                                    dispatch = 160
                                else
                                    dispatch = if u5565 then 163 else 161
                                end
                            elseif dispatch < 162 then
                                dispatch = if not u5609 then 163 else 162
                            else
                                u5609 = false
                                u5295 = 0
                                dispatch = 163
                            end
                        elseif dispatch < 174 then
                            if dispatch < 170 then
                                if dispatch < 168 then
                                    dispatch = if v29 then 171 else 168
                                elseif dispatch < 169 then
                                    dispatch = if u5609 then 171 else 169
                                else
                                    u5609 = true
                                    dispatch = if not u4815:HasSpoilers() then 175 else 170
                                end
                            elseif dispatch < 172 then
                                if dispatch < 171 then
                                    print("[Spoilers] ground spoilers DEPLOYED")

                                    dispatch = 175
                                else
                                    dispatch = if not u5609 then 175 else 172
                                end
                            elseif dispatch < 173 then
                                dispatch = if not v25 then 175 else 173
                            else
                                u5609 = false
                                u5295 = 0
                                dispatch = if not u4815:HasSpoilers() then 175 else 174
                            end
                        elseif not (dispatch < 178) then
                            dispatch = if dispatch < 180 then
                                if dispatch < 179 then
                                    if v26 then 180 else 179
                                else
                                    if not u5817.autoland.cmd.reverse then 183 else 180
                            else
                                if dispatch < 181 then
                                    if not (u5817.throttle <= 0.001) then 183 else 181
                                else
                                    if not HasReverse then 183 else 182
                        elseif dispatch < 176 then
                            if dispatch < 175 then
                                print("[Spoilers] ground spoilers stowed")

                                dispatch = 175
                            else
                                dispatch = if not u5609 then 177 else 176
                            end
                        elseif dispatch < 177 then
                            u5295 = 1
                            dispatch = 177
                        else
                            dispatch = if not u5817._groundedPrev then 183 else 178
                        end
                    elseif dispatch < 212 then
                        if dispatch < 197 then
                            if dispatch < 189 then
                                if dispatch < 185 then
                                    if dispatch < 183 then
                                        v30 = true
                                        dispatch = 184
                                    elseif dispatch < 184 then
                                        v30 = false
                                        dispatch = 184
                                    else
                                        v34 = u5653
                                        dispatch = if not v30 then 186 else 185
                                    end
                                elseif dispatch < 187 then
                                    v36 = if dispatch < 186 then 0.6666666666666666 else -0.6666666666666666
                                    dispatch = 187
                                elseif dispatch < 188 then
                                    u5653 = math.clamp(v34 + v36 * v1, 0, 1)
                                    dispatch = if u5817._reverseCmd == true then 189 else 188
                                else
                                    v31 = false
                                    dispatch = 190
                                end
                            elseif dispatch < 193 then
                                if dispatch < 191 then
                                    if dispatch < 190 then
                                        v31 = true
                                        dispatch = 190
                                    else
                                        dispatch = if v30 == v31 then 195 else 191
                                    end
                                elseif dispatch < 192 then
                                    u5817._reverseCmd = v30
                                    _print_4 = print
                                    dispatch = if not v30 then 193 else 192
                                else
                                    v35 = "DEPLOYED"
                                    dispatch = 194
                                end
                            elseif dispatch < 195 then
                                if dispatch < 194 then
                                    v35 = "stowed"
                                    dispatch = 194
                                else
                                    _print_4(("[Reverse] %s"):format(v35))

                                    dispatch = 195
                                end
                            elseif dispatch < 196 then
                                dispatch = if not u4111.SetReverse then 197 else 196
                            else
                                u4111:SetReverse(u5653)

                                dispatch = 197
                            end
                        elseif dispatch < 204 then
                            if dispatch < 200 then
                                if dispatch < 198 then
                                    v31 = u4111
                                    dispatch = if not v30 then 200 else 198
                                elseif dispatch < 199 then
                                    dispatch = if not (u5653 >= 1) then 200 else 199
                                else
                                    throttle_3 = 0.75
                                    dispatch = 201
                                end
                            elseif dispatch < 202 then
                                if dispatch < 201 then
                                    throttle_3 = u5817.throttle
                                    dispatch = 201
                                else
                                    v31:SetThrottle(throttle_3)
                                    u4288:Update(v1)
                                    u4441:Update(v1)

                                    v29 = u4288:HasFuel()
                                    dispatch = if v29 then 204 else 202
                                end
                            elseif dispatch < 203 then
                                dispatch = if not u4111:IsRunning() then 204 else 203
                            else
                                u4111:SetOn(false)

                                u2455.Value = false
                                dispatch = 204
                            end
                        elseif dispatch < 208 then
                            if dispatch < 206 then
                                dispatch = if dispatch < 205 then
                                    if not u4111:IsRunning() then 208 else 205
                                else
                                    if not v29 then 208 else 206
                            elseif dispatch < 207 then
                                dispatch = if u4288:ConsumeFuel(u4111:GetFuelBurnRate() * v1) then
                                    208
                                else
                                    207
                            else
                                u4111:SetOn(false)

                                u2455.Value = false
                                dispatch = 208
                            end
                        elseif dispatch < 210 then
                            if dispatch < 209 then
                                UnattendedEngine.push(a2.Parent, u4111:GetIdleBurnRate())

                                v30, v31 = u4111:Update(v1, u4441:GetCoolingEfficiency(), v13, v3)
                                u4288:Refuel(v1, not (u4111:IsRunning()))

                                v29 = math.max(v2 + (CFrame_2:PointToWorldSpace(u2346).Y - WorldPosition.Y), 0)
                                v25 = CFrame_2:PointToObjectSpace(a2.AssemblyCenterOfMass)
                                dispatch = if not FIN_OFFSET then 210 else 209
                            else
                                v32 = FIN_OFFSET - v25
                                dispatch = if v32 then 211 else 210
                            end
                        elseif dispatch < 211 then
                            v32 = nil
                            dispatch = 211
                        else
                            dispatch = if not u4933.GustAt then 213 else 212
                        end
                    elseif dispatch < 227 then
                        if dispatch < 219 then
                            if dispatch < 215 then
                                if dispatch < 213 then
                                    v34 = u4933:GustAt(a2.Position)
                                    dispatch = if v34 then 214 else 213
                                elseif dispatch < 214 then
                                    v34 = Vector3.new(0, 0, 0)
                                    dispatch = 214
                                else
                                    dispatch = if not v32 then 217 else 215
                                end
                            elseif dispatch < 217 then
                                if dispatch < 216 then
                                    dispatch = if not u4933.GustAt then 217 else 216
                                else
                                    v35 = v34 - u4933:GustAt((CFrame_2:PointToWorldSpace(FIN_OFFSET)))
                                    dispatch = if v35 then 218 else 217
                                end
                            elseif dispatch < 218 then
                                v35 = Vector3.new(0, 0, 0)
                                dispatch = 218
                            else
                                v36 = nil
                                v37 = Vector3.new(0, 0, 0)
                                GetTailStation = u4021.GetTailStation
                                dispatch = if not GetTailStation then 220 else 219
                            end
                        elseif dispatch < 223 then
                            if dispatch < 221 then
                                if dispatch < 220 then
                                    GetTailStation = u4021:GetTailStation()
                                    dispatch = 220
                                else
                                    dispatch = if not GetTailStation then 223 else 221
                                end
                            elseif dispatch < 222 then
                                v36 = GetTailStation - v25
                                dispatch = if not u4933.GustAt then 223 else 222
                            else
                                v37 = v34 - u4933:GustAt((CFrame_2:PointToWorldSpace(GetTailStation)))
                                dispatch = 223
                            end
                        elseif dispatch < 225 then
                            if dispatch < 224 then
                                u4021:SetStationFlow(v32, v35, v36, v37)

                                v32, v34, v35, v36, v37 = u4021:CalculateLift(v4, CFrame_2, Mass, u7860.GRAVITY, v3, v29, v1)
                                dispatch = if not u4035.SetControlFlow then 226 else 224
                            else
                                dispatch = if not u4021.GetControlFlow then 226 else 225
                            end
                        elseif dispatch < 226 then
                            u4035:SetControlFlow((u4021:GetControlFlow()))

                            dispatch = 226
                        else
                            dispatch = if not u4035.SetTailFade then 228 else 227
                        end
                    elseif dispatch < 234 then
                        if dispatch < 230 then
                            if dispatch < 228 then
                                u4035:SetTailFade((u4021:GetTailFade()))

                                dispatch = 228
                            elseif dispatch < 229 then
                                u5817._fuseMassRef = u5817._fuseMassRef or Mass
                                u4229:SetFrictionRatio((u4021:GetFrictionRatio()))

                                v29 = u4229:CalculateDrag(v4, v3, u5817._fuseMassRef)
                                v40 = v32 + CFrame_2:VectorToWorldSpace(v29)
                                dispatch = if not u4229.GetBodyForce then 230 else 229
                            else
                                BodyForce = u4229:GetBodyForce(v4, (u7860.AIR_DENSITY_RIG or 0) * v3)
                                dispatch = if BodyForce then 231 else 230
                            end
                        elseif not (dispatch < 232) then
                            dispatch = if dispatch < 233 then
                                if u7860.ENGINE_TYPE ~= "prop" then 237 else 233
                            else
                                if u4111:ModelsPropDrag() then 237 else 234
                        elseif dispatch < 231 then
                            BodyForce = Vector3.new(0, 0, 0)
                            dispatch = 231
                        else
                            v39 = v40 + CFrame_2:VectorToWorldSpace(BodyForce)
                            v40, v41, v42 = u4347:Update(CFrame_2, u2375, AssemblyLinearVelocity_2 - v5, v3)
                            v39 = v39 + v40
                            u5817._storeMoment = v41
                            u5817._storeKg = v42
                            v42 = u7860.PROP_WINDMILL_DRAG or 0
                            dispatch = if not (v42 > 0) then 237 else 232
                        end
                    elseif dispatch < 238 then
                        if dispatch < 236 then
                            if dispatch < 235 then
                                dispatch = if not (Magnitude_2 > 1) then 237 else 235
                            else
                                v40 = v42 * (1 - math.clamp(u4111:GetAverageRPM(), 0, 1))
                                    * Magnitude_2
                                    * Magnitude_2
                                    * v3
                                dispatch = if not (v40 > 0) then 237 else 236
                            end
                        elseif dispatch < 237 then
                            v39 = v39 - (AssemblyLinearVelocity_2 - v5).Unit * v40
                            dispatch = 237
                        else
                            dispatch = if not u5521 then 240 else 238
                        end
                    elseif dispatch < 240 then
                        if dispatch < 239 then
                            dispatch = if not (u5653 > 0) then 240 else 239
                        else
                            v30 = v30 * (1 - 1.45 * u5653)
                            dispatch = 240
                        end
                    elseif dispatch < 241 then
                        v42 = CFrame_2:VectorToWorldSpace(Unit) * v30
                        v38 = a2:FindFirstChild("AeroForce")
                        dispatch = if v38 then 242 else 241
                    else
                        v32 = Instance.new("Attachment")
                        v32.Name = "AeroAttachment"
                        v32.Parent = a2
                        v38 = Instance.new("VectorForce")
                        v38.Name = "AeroForce"
                        v38.RelativeTo = Enum.ActuatorRelativeTo.World
                        v38.ApplyAtCenterOfMass = true
                        v38.Attachment0 = v32
                        v38.Parent = a2
                        dispatch = 242
                    end
                elseif dispatch < 361 then
                    if dispatch < 301 then
                        if dispatch < 271 then
                            if dispatch < 256 then
                                if dispatch < 249 then
                                    if dispatch < 245 then
                                        if dispatch < 243 then
                                            v38.Force = v39 + v42
                                            LiftForce = a2:FindFirstChild("LiftForce")
                                            dispatch = if LiftForce then 246 else 243
                                        elseif dispatch < 244 then
                                            LiftForce = u7854.lift
                                            dispatch = if not LiftForce then 246 else 244
                                        else
                                            LiftForce = u7854.lift.Parent
                                            dispatch = if not LiftForce then 246 else 245
                                        end
                                    elseif dispatch < 247 then
                                        if dispatch < 246 then
                                            LiftForce = u7854.lift
                                            dispatch = 246
                                        else
                                            DragForce = a2:FindFirstChild("DragForce")
                                            ThrustForce = a2:FindFirstChild("ThrustForce")
                                            ThrustAttachment = a2:FindFirstChild("ThrustAttachment")
                                            dispatch = if not LiftForce then 249 else 247
                                        end
                                    elseif dispatch < 248 then
                                        dispatch = if LiftForce == v38 then 249 else 248
                                    else
                                        LiftForce:Destroy()

                                        dispatch = 249
                                    end
                                elseif dispatch < 252 then
                                    if dispatch < 250 then
                                        dispatch = if not DragForce then 252 else 250
                                    elseif dispatch < 251 then
                                        dispatch = if DragForce == v38 then 252 else 251
                                    else
                                        DragForce:Destroy()

                                        dispatch = 252
                                    end
                                elseif dispatch < 254 then
                                    dispatch = if dispatch < 253 then
                                        if not ThrustForce then 255 else 253
                                    else
                                        if ThrustForce == v38 then 255 else 254
                                elseif dispatch < 255 then
                                    ThrustForce:Destroy()

                                    dispatch = 255
                                else
                                    dispatch = if not ThrustAttachment then 257 else 256
                                end
                            elseif dispatch < 263 then
                                if dispatch < 259 then
                                    if dispatch < 257 then
                                        ThrustAttachment:Destroy()

                                        dispatch = 257
                                    elseif dispatch < 258 then
                                        u5817.isStalled = u4021:IsStalled()
                                        u5817.inGroundEffect = v34
                                        v48 = u4021
                                        dispatch = if u5817._groundedPrev == true then 259 else 258
                                    else
                                        v51 = false
                                        dispatch = 260
                                    end
                                elseif dispatch < 261 then
                                    if dispatch < 260 then
                                        v51 = true
                                        dispatch = 260
                                    else
                                        v48:UpdateStallWarning(v1, v51)
                                        u5083:Update(CFrame_2)

                                        v48 = u5051
                                        v50 = v1
                                        v51 = {}
                                        dispatch = if not u4481.IsGrounded then 262 else 261
                                    end
                                elseif dispatch < 262 then
                                    v52 = u4481:IsGrounded()
                                    dispatch = if v52 then 263 else 262
                                else
                                    v52 = false
                                    dispatch = 263
                                end
                            elseif dispatch < 267 then
                                if dispatch < 265 then
                                    if dispatch < 264 then
                                        v51.grounded = v52
                                        v51.heightAGL = v2
                                        v51.worldVel = AssemblyLinearVelocity_2
                                        v51.cf = CFrame_2
                                        v51.gearDown = u5817.gearDown
                                        v51.windWorld = v5
                                        v51.turbSigma = u4933:GetIntensity()
                                        v51.shear = v10

                                        v48:Update(v50, v51)

                                        v47 = updateStations
                                        v48 = CFrame_2
                                        dispatch = if not u4021.GetSeparatedCPShift then 265 else 264
                                    else
                                        SeparatedCPShift = u4021:GetSeparatedCPShift()
                                        dispatch = if SeparatedCPShift then 266 else 265
                                    end
                                elseif dispatch < 266 then
                                    SeparatedCPShift = 0
                                    dispatch = 266
                                else
                                    v47 = v47(v48, SeparatedCPShift)
                                    v48 = u5817
                                    dispatch = if not u2376 then 269 else 267
                                end
                            elseif dispatch < 269 then
                                if dispatch < 268 then
                                    dispatch = if COL_OFFSET then 269 else 268
                                else
                                    v49 = v47.Z - u2376.Z
                                    dispatch = if v49 then 270 else 269
                                end
                            elseif dispatch < 270 then
                                v49 = 0
                                dispatch = 270
                            else
                                v48._cpShift = v49
                                v46 = 0
                                dispatch = if COL_OFFSET then 272 else 271
                            end
                        elseif dispatch < 286 then
                            if dispatch < 278 then
                                if dispatch < 274 then
                                    if dispatch < 272 then
                                        LiftCentroid, LiftCentroid_2 = u4021:GetLiftCentroid()
                                        v46 = LiftCentroid
                                        v47 = Vector3.new(v46, v47.Y, v47.Z + LiftCentroid_2)
                                        dispatch = 272
                                    elseif dispatch < 273 then
                                        v45 = Unit * v30
                                        v43 = 0
                                        dispatch = if not (u3857 > 0) then 276 else 273
                                    else
                                        dispatch = if not (v30 > 0) then 276 else 274
                                    end
                                elseif dispatch < 276 then
                                    if dispatch < 275 then
                                        v38 = 2 * (u7860.LIFT_POWER or 0)
                                            / math.max(u7860.WING_AREA or 1, 0.001)
                                            * math.max(v3, 0.05)
                                        dispatch = if not (v38 > 1e-09) then 276 else 275
                                    else
                                        v43 = 2 * v30 / (v38 * u3857)
                                        dispatch = 276
                                    end
                                elseif dispatch < 277 then
                                    dispatch = if not u4035.SetPropwash then 278 else 277
                                else
                                    u4035:SetPropwash(v43)

                                    dispatch = 278
                                end
                            elseif dispatch < 282 then
                                if dispatch < 280 then
                                    if dispatch < 279 then
                                        v49 = 0
                                        dispatch = if not u4021.GetDragYawMoment then 280 else 279
                                    else
                                        v50 = u4021:GetDragYawMoment()
                                        dispatch = if v50 then 281 else 280
                                    end
                                elseif dispatch < 281 then
                                    v50 = 0
                                    dispatch = 281
                                else
                                    v43 = (Vector3.new(v49, v50, (u4021:GetRollMoment())))
                                        - (Vector3.new(v46, 0, 0)):Cross(v35 or Vector3.new(0, 0, 0))
                                    v48 = u4874
                                    v50 = v30
                                    v51 = (math.atan2(-v4.Y, -v4.Z))
                                    v52 = v13
                                    v53 = v55
                                    dispatch = if not u4815.GetPropDirection then 283 else 282
                                end
                            elseif dispatch < 284 then
                                if dispatch < 283 then
                                    v54 = u4815:GetPropDirection()
                                    dispatch = if v54 then 284 else 283
                                else
                                    v54 = nil
                                    dispatch = 284
                                end
                            elseif dispatch < 285 then
                                v48 = v48:GetMoments(v50, v51, v52, v53, v54)
                                v34 = 0.5 * u7860.AIR_DENSITY_RIG * v3 * Magnitude_2 * Magnitude_2
                                v49 = u7860.WING_CHORD
                                dispatch = if v49 then 286 else 285
                            else
                                v49 = u7860.WING_AREA / math.max(u7860.WING_SPAN or 1, 0.001)
                                dispatch = 286
                            end
                        elseif dispatch < 293 then
                            if dispatch < 289 then
                                if dispatch < 287 then
                                    v56 = u7860.FLAPS_CM
                                    dispatch = if v56 then 288 else 287
                                elseif dispatch < 288 then
                                    v56 = -0.05
                                    dispatch = 288
                                else
                                    v50 = Vector3.new(v56 * (u4021:GetFlaps() or 0) * v34 * u7860.WING_AREA * v49, 0, 0)
                                    v52 = 0
                                    dispatch = if not u4111.GetYawMoment then 290 else 289
                                end
                            elseif dispatch < 291 then
                                if dispatch < 290 then
                                    v53 = u4111:GetYawMoment(CFrame_2, u2375)
                                    dispatch = if v53 then 291 else 290
                                else
                                    v53 = 0
                                    dispatch = 291
                                end
                            elseif dispatch < 292 then
                                v49 = Vector3.new(v52, v53, 0)
                                v51 = u4035
                                v63 = ((v47 - u2375):Cross(v35 or Vector3.new(0, 0, 0)))
                                    + (FIN_OFFSET - u2375):Cross(v36 or Vector3.new(0, 0, 0))
                                dispatch = if not u4229.GetMoment then 293 else 292
                            else
                                v64 = u4229:GetMoment(v4, (u7860.AIR_DENSITY_RIG or 0) * v3, u2375, v29)
                                dispatch = if v64 then 294 else 293
                            end
                        elseif dispatch < 297 then
                            if dispatch < 295 then
                                if dispatch < 294 then
                                    v64 = Vector3.new(0, 0, 0)
                                    dispatch = 294
                                else
                                    v62 = v63 + v64
                                    dispatch = if not TAILPLANE_OFFSET then 296 else 295
                                end
                            elseif dispatch < 296 then
                                v63 = (TAILPLANE_OFFSET - u2375):Cross(v37 or Vector3.new(0, 0, 0))
                                dispatch = if v63 then 297 else 296
                            else
                                v63 = Vector3.new(0, 0, 0)
                                dispatch = 297
                            end
                        elseif dispatch < 299 then
                            if dispatch < 298 then
                                v51:SetExternalMoment(v62 + v63 + (u7708 - u2375):Cross(v45) + v43 + v48 + v50 + v49 + v24 + (u5817._storeMoment or Vector3.new(0, 0, 0)))

                                dispatch = if not u4481.IsGrounded then 299 else 298
                            else
                                v50 = u4481:IsGrounded()
                                dispatch = if v50 then 300 else 299
                            end
                        elseif dispatch < 300 then
                            v50 = false
                            dispatch = 300
                        else
                            dispatch = if not v50 then 304 else 301
                        end
                    elseif dispatch < 331 then
                        if dispatch < 316 then
                            if dispatch < 308 then
                                if dispatch < 304 then
                                    if dispatch < 302 then
                                        dispatch = if u5817._groundedPrev then 304 else 302
                                    elseif dispatch < 303 then
                                        dispatch = if not u4079:IsEngaged() then 304 else 303
                                    else
                                        u4079:Disengage("touchdown")

                                        dispatch = 304
                                    end
                                elseif dispatch < 306 then
                                    if dispatch < 305 then
                                        u5817._groundedPrev = v50
                                        dispatch = if not u4035.SetGrounded then 306 else 305
                                    else
                                        u4035:SetGrounded(v50)

                                        dispatch = 306
                                    end
                                elseif dispatch < 307 then
                                    v51 = u4035
                                    v53 = u5817.autoland:GetAimCF()
                                    dispatch = if v53 then 308 else 307
                                else
                                    v53 = u0.testAimCF(u0.mouseController:GetAimCF())
                                    dispatch = 308
                                end
                            elseif dispatch < 312 then
                                if dispatch < 310 then
                                    if dispatch < 309 then
                                        v51:SetMouseAimCF(v53)

                                        v51 = u4035
                                        dispatch = if u5817.autoland:GetAimCF() then 311 else 309
                                    else
                                        dispatch = if not u0.mouseController.IsAimCarried then
                                            311
                                        else
                                            310
                                    end
                                elseif dispatch < 311 then
                                    v53 = u0.mouseController:IsAimCarried()
                                    dispatch = if v53 then 312 else 311
                                else
                                    v53 = false
                                    dispatch = 312
                                end
                            elseif dispatch < 314 then
                                if dispatch < 313 then
                                    v51:SetAimCarried(v53)

                                    dispatch = if not u5817.autoland:TakeHandback() then 315 else 313
                                else
                                    dispatch = if not u0.mouseController.SyncAimToNose then 315 else 314
                                end
                            elseif dispatch < 315 then
                                u0.mouseController:SyncAimToNose()

                                dispatch = 315
                            else
                                v51 = u4035
                                dispatch = if not u0.mouseController.IsAimFrozen then 317 else 316
                            end
                        elseif dispatch < 323 then
                            if dispatch < 319 then
                                if dispatch < 317 then
                                    v53 = u0.mouseController:IsAimFrozen()
                                    dispatch = if v53 then 318 else 317
                                elseif dispatch < 318 then
                                    v53 = false
                                    dispatch = 318
                                else
                                    v51:SetAimFrozen(v53)

                                    dispatch = if not u4481.SetSteerTarget then 364 else 319
                                end
                            elseif dispatch < 321 then
                                if dispatch < 320 then
                                    v49 = false
                                    dispatch = if _G.freecam == false then 332 else 320
                                else
                                    dispatch = if not UserInputService:GetFocusedTextBox() then 322 else 321
                                end
                            elseif dispatch < 322 then
                                v51 = true
                                dispatch = 326
                            else
                                v48 = TextChatService:FindFirstChildOfClass("ChatInputBarConfiguration")
                                v51 = false
                                dispatch = if v48 == nil then 326 else 323
                            end
                        elseif dispatch < 327 then
                            if dispatch < 325 then
                                if dispatch < 324 then
                                    dispatch = if v48.IsFocused == true then 325 else 324
                                else
                                    v51 = false
                                    dispatch = 326
                                end
                            elseif dispatch < 326 then
                                v51 = true
                                dispatch = 326
                            else
                                v49 = not v51
                                dispatch = if not v49 then 332 else 327
                            end
                        elseif dispatch < 329 then
                            if dispatch < 328 then
                                v51 = UserInputService:IsKeyDown(Enum.KeyCode.LeftAlt)
                                dispatch = if v51 then 329 else 328
                            else
                                v51 = UserInputService:IsKeyDown(Enum.KeyCode.RightAlt)
                                dispatch = 329
                            end
                        elseif dispatch < 330 then
                            v49 = not v51
                            dispatch = if not v49 then 332 else 330
                        else
                            v49 = UserInputService:IsKeyDown(Enum.KeyCode.Q)
                            dispatch = if v49 then 332 else 331
                        end
                    elseif dispatch < 346 then
                        if dispatch < 338 then
                            if dispatch < 334 then
                                if dispatch < 332 then
                                    v49 = UserInputService:IsKeyDown(Enum.KeyCode.E)
                                    dispatch = 332
                                else
                                    dispatch = if dispatch < 333 then
                                        if v49 then 334 else 333
                                    else
                                        if u5817._groundedPrev then 335 else 334
                                end
                            elseif dispatch < 336 then
                                if dispatch < 335 then
                                    u5817._steerHoldAim = nil
                                    dispatch = 341
                                else
                                    dispatch = if not u5817._keySteerPrev then 341 else 336
                                end
                            elseif dispatch < 337 then
                                dispatch = if not u0.mouseController then 341 else 337
                            else
                                v45 = u0.mouseController:GetAimCF()
                                v51 = u5817
                                dispatch = if not v45 then 339 else 338
                            end
                        elseif dispatch < 342 then
                            if dispatch < 340 then
                                if dispatch < 339 then
                                    v52 = v45.LookVector
                                    dispatch = if v52 then 340 else 339
                                else
                                    v52 = nil
                                    dispatch = 340
                                end
                            elseif dispatch < 341 then
                                v51._steerHoldAim = v52
                                dispatch = 341
                            else
                                dispatch = if not u5817._steerHoldAim then 346 else 342
                            end
                        elseif dispatch < 344 then
                            if dispatch < 343 then
                                dispatch = if not u0.mouseController then 346 else 343
                            else
                                v43 = u0.mouseController:GetAimCF()
                                dispatch = if not v43 then 346 else 344
                            end
                        elseif dispatch < 345 then
                            dispatch = if not ((v43.LookVector:Dot(u5817._steerHoldAim))
                                < 0.9990482215818578) then
                                346
                            else
                                345
                        else
                            u5817._steerHoldAim = nil
                            dispatch = 346
                        end
                    elseif dispatch < 353 then
                        if dispatch < 349 then
                            if dispatch < 347 then
                                u5817._keySteerPrev = v49
                                v49 = nil
                                v34 = u5817.autoland:GetAimCF()
                                dispatch = if v34 then 348 else 347
                            elseif dispatch < 348 then
                                v34 = u0.mouseController:GetAimCF()
                                dispatch = 348
                            else
                                dispatch = if not u5817._steerHoldAim then 351 else 349
                            end
                        elseif not (dispatch < 351) then
                            dispatch = if dispatch < 352 then
                                if not v50 then 363 else 352
                            else
                                if not v34 then 363 else 353
                        elseif dispatch < 350 then
                            dispatch = if u5817.autoland:GetAimCF() then 351 else 350
                        else
                            v34 = nil
                            dispatch = 351
                        end
                    elseif dispatch < 357 then
                        if dispatch < 355 then
                            if dispatch < 354 then
                                dispatch = if not u4481.GetSteerGeometry then 363 else 354
                            else
                                v51, v52 = u4481:GetSteerGeometry()
                                v24 = CFrame_2:VectorToObjectSpace(v34.LookVector)
                                v53 = v55.Y
                                v54 = (math.atan2(-v24.X, -v24.Z)) - v53 * 0.15
                                v24 = -v33.Z
                                dispatch = if not (v24 < 0) then 356 else 355
                            end
                        else
                            v57 = if dispatch < 356 then -1 else 1
                            dispatch = 357
                        end
                    elseif dispatch < 359 then
                        if dispatch < 358 then
                            v56 = v57 * math.max(math.abs(v24), 2)
                            v57 = math.abs(v56)
                            v58 = math.min(0.9, v57 * math.tan((math.rad((math.min(v52, 89))))) / v51, 0.6 * workspace.Gravity / v57)
                            v57 = math.abs(v54)
                            v59 = (math.sign(v54))
                                * math.min(v58, math.sqrt(v57 * 12), v57 / 0.22)
                            v49 = math.deg((math.atan(v51 * (v59 + 0.25 * (v59 - v53)) / v56)))
                            dispatch = if not (v57 > 0.2617993877991494) then 359 else 358
                        else
                            v49 = (math.sign(v54)) * math.sign(v56) * v52
                            dispatch = 359
                        end
                    elseif dispatch < 360 then
                        v59 = math.clamp(((math.abs(v24)) - 1.5) / 7.5, 0, 1)
                        dispatch = if not (v59 > 0) then 361 else 360
                    else
                        v60 = v49 * v59
                        dispatch = if v60 then 362 else 361
                    end
                elseif dispatch < 421 then
                    if dispatch < 391 then
                        if dispatch < 376 then
                            if dispatch < 368 then
                                if dispatch < 364 then
                                    if dispatch < 362 then
                                        v60 = nil
                                        dispatch = 362
                                    elseif dispatch < 363 then
                                        v49 = v60
                                        dispatch = 363
                                    else
                                        u4481:SetSteerTarget(v49, 0.6)

                                        dispatch = 364
                                    end
                                elseif dispatch < 366 then
                                    if dispatch < 365 then
                                        u4035:SetHeightAGL(v2)
                                        u4035:SetAirVelocity(AssemblyLinearVelocity_2 - v5)

                                        v51, v52, v53 = u4035:ApplyToForces(a2, v55, v13, u5817.isStalled, Mass, u7854, v1, v3)
                                        dispatch = if not u4021.SetAileron then 366 else 365
                                    else
                                        u4021:SetAileron(v53)

                                        dispatch = 366
                                    end
                                elseif dispatch < 367 then
                                    v22 = u4035._dbg
                                    dispatch = if not v22 then 374 else 367
                                else
                                    dispatch = if not v22.gNow then 374 else 368
                                end
                            elseif dispatch < 372 then
                                if dispatch < 370 then
                                    if dispatch < 369 then
                                        dispatch = if not u4021.ApplyOverstress then 374 else 369
                                    else
                                        v54 = u4021
                                        v57 = v22.gNow
                                        v58 = u7860.G_LIMIT_PITCH
                                        dispatch = if v58 then 371 else 370
                                    end
                                elseif dispatch < 371 then
                                    v58 = 6
                                    dispatch = 371
                                else
                                    v59 = u7860.G_LIMIT_NEG
                                    dispatch = if v59 then 373 else 372
                                end
                            elseif dispatch < 374 then
                                if dispatch < 373 then
                                    v59 = -3
                                    dispatch = 373
                                else
                                    v54:ApplyOverstress(v57, v58, v59, v1)

                                    dispatch = 374
                                end
                            elseif dispatch < 375 then
                                v54 = u5817.autoFlaps
                                v58 = u4481:IsGrounded()
                                v59 = v22
                                dispatch = if not v59 then 376 else 375
                            else
                                v59 = v22.gNow
                                dispatch = 376
                            end
                        elseif dispatch < 383 then
                            if dispatch < 379 then
                                if dispatch < 377 then
                                    v54(v1, Mass, v58, v59, u4035:GetFlightMode())

                                    v56 = u7860.FLAP_RATE
                                    dispatch = if v56 then 378 else 377
                                elseif dispatch < 378 then
                                    v56 = 0.35
                                    dispatch = 378
                                else
                                    v54 = v56 * v1
                                    u5249 = u5249 + math.clamp(u5205 - u5249, -v54, v54)

                                    u4021:SetFlaps(u5249)

                                    dispatch = if not u4035.SetStallAngle then 380 else 379
                                end
                            elseif dispatch < 381 then
                                if dispatch < 380 then
                                    u4035:SetStallAngle((u4021:GetEffectiveStallAngle()))

                                    dispatch = 380
                                else
                                    dispatch = if not u4815:HasAirbrake() then 390 else 381
                                end
                            elseif dispatch < 382 then
                                dispatch = if not UserInputService:GetFocusedTextBox() then 383 else 382
                            else
                                v56 = true
                                dispatch = 387
                            end
                        elseif dispatch < 387 then
                            if dispatch < 385 then
                                if dispatch < 384 then
                                    v22 = TextChatService:FindFirstChildOfClass("ChatInputBarConfiguration")
                                    v56 = false
                                    dispatch = if v22 == nil then 387 else 384
                                else
                                    dispatch = if v22.IsFocused == true then 386 else 385
                                end
                            else
                                v56 = not (dispatch < 386)
                                dispatch = 387
                            end
                        elseif dispatch < 389 then
                            dispatch = if dispatch < 388 then
                                if v56 then 390 else 388
                            else
                                if not UserInputService:IsKeyDown(Enum.KeyCode.Quote) then
                                    390
                                else
                                    389
                        else
                            v54 = if dispatch < 390 then 1 else 0
                            dispatch = 391
                        end
                    elseif dispatch < 406 then
                        if dispatch < 398 then
                            if dispatch < 394 then
                                if dispatch < 392 then
                                    u5387 = v54
                                    dispatch = if u5817.autoland.cmd.gearDown == nil then
                                        395
                                    else
                                        392
                                elseif dispatch < 393 then
                                    dispatch = if u5817.autoland.cmd.gearDown
                                        == u5817.gearDown then
                                        394
                                    else
                                        393
                                else
                                    u5817.gearDown = u4481:SetDeployed(u5817.autoland.cmd.gearDown)
                                    dispatch = 394
                                end
                            elseif dispatch < 396 then
                                if dispatch < 395 then
                                    u5817.autoland.cmd.gearDown = nil
                                    dispatch = 395
                                else
                                    dispatch = if u5817.autoland.cmd.flapStep == 0 then 397 else 396
                                end
                            elseif dispatch < 397 then
                                u5817.stepFlaps(u5817.autoland.cmd.flapStep)

                                u5817.autoland.cmd.flapStep = 0
                                dispatch = 397
                            else
                                v56 = u7860.SPOILER_RATE
                                dispatch = if v56 then 399 else 398
                            end
                        elseif dispatch < 402 then
                            if dispatch < 400 then
                                if dispatch < 399 then
                                    v56 = 2.5
                                    dispatch = 399
                                else
                                    v54 = v56 * v1
                                    v57 = u7860.AIRBRAKE_RATE
                                    dispatch = if v57 then 401 else 400
                                end
                            elseif dispatch < 401 then
                                v57 = 1.2
                                dispatch = 401
                            else
                                v56 = v57 * v1
                                u5341 = u5341 + math.clamp(u5295 - u5341, -v54, v54)
                                u5433 = u5433 + math.clamp(u5387 - u5433, -v56, v56)
                                dispatch = if not u4815:HasSpoilers() then 403 else 402
                            end
                        elseif dispatch < 404 then
                            if dispatch < 403 then
                                v56 = u5341
                                dispatch = if v56 then 404 else 403
                            else
                                v56 = 0
                                dispatch = 404
                            end
                        elseif dispatch < 405 then
                            dispatch = if not u4815:HasAirbrake() then 406 else 405
                        else
                            v54 = u5433
                            dispatch = if v54 then 407 else 406
                        end
                    elseif dispatch < 413 then
                        if dispatch < 409 then
                            if dispatch < 407 then
                                v54 = 0
                                dispatch = 407
                            elseif dispatch < 408 then
                                u4021:SetSpoilers(v56)
                                u4021:SetAirbrake(v54)
                                u4021:SetGearDeploy((u4481:GetDeployFraction()))
                                u4815:SetDragDevices(v56, v54)
                                u4035:SetHasSpoilers((u4815:HasSpoilers()))

                                u5817.spoilers = v56
                                u5817.airbrake = v54
                                dispatch = if not u4021.IsSideDestroyed then 415 else 408
                            else
                                dispatch = if not u4021:IsSideDestroyed("left") then 410 else 409
                            end
                        elseif dispatch < 411 then
                            v56 = if dispatch < 410 then 0.5 else 0
                            dispatch = 411
                        elseif dispatch < 412 then
                            dispatch = if not u4021:IsSideDestroyed("right") then 413 else 412
                        else
                            v57 = 0.5
                            dispatch = 414
                        end
                    elseif dispatch < 417 then
                        if dispatch < 415 then
                            if dispatch < 414 then
                                v57 = 0
                                dispatch = 414
                            else
                                u4035:SetRollAuthorityScale(1 - (v56 + v57))

                                dispatch = 415
                            end
                        elseif dispatch < 416 then
                            v54, v56, v57 = u4035:GetCommand()
                            dispatch = if not u4035._dbg then 417 else 416
                        else
                            v59 = u4035._dbg.spin
                            dispatch = if v59 then 418 else 417
                        end
                    elseif dispatch < 419 then
                        if dispatch < 418 then
                            v59 = 0
                            dispatch = 418
                        else
                            dispatch = if not u4021.GetTransonic then 420 else 419
                        end
                    elseif dispatch < 420 then
                        v60 = u4021:GetTransonic()
                        dispatch = if v60 then 421 else 420
                    else
                        v60 = 0
                        dispatch = 421
                    end
                elseif dispatch < 451 then
                    if dispatch < 436 then
                        if dispatch < 428 then
                            if dispatch < 424 then
                                if dispatch < 422 then
                                    dispatch = if not u4035._dbg then 423 else 422
                                elseif dispatch < 423 then
                                    v61 = u4035._dbg.gNow
                                    dispatch = if v61 then 424 else 423
                                else
                                    v61 = 1
                                    dispatch = 424
                                end
                            elseif dispatch < 426 then
                                if dispatch < 425 then
                                    v62 = math.clamp(math.abs(v61) / 2, 0.5, 1.5)
                                    v61 = (math.clamp((v60 - 0.3) / 0.5, 0, 1))
                                        * math.clamp((1.2 - v16) / 0.15, 0, 1)
                                        * v62
                                    v63 = {}
                                    dispatch = if not u5817.isStalled then 426 else 425
                                else
                                    v64 = math.max(0.35, v59)
                                    dispatch = if v64 then 427 else 426
                                end
                            elseif dispatch < 427 then
                                v64 = 0
                                dispatch = 427
                            else
                                v63.stall = v64
                                v63.overspeed = math.clamp((v20 - (v19 - (u7860.VNE_RAMP_MS or 12))) / (u7860.VNE_RAMP_MS or 12), 0, 1)
                                v63.mach = math.min(v61, 1)
                                v63.flutter = v23 or 0
                                v58 = v63
                                u5817.machBuffet = v58.mach
                                dispatch = if not u4815.SetBuffetFlow then 432 else 428
                            end
                        elseif dispatch < 432 then
                            if dispatch < 430 then
                                if dispatch < 429 then
                                    v59 = v20 / math.max(v19, 1)
                                    dispatch = if not StallSpeed then 430 else 429
                                else
                                    v60 = v20 / math.max(StallSpeed, 0.1)
                                    dispatch = if v60 then 431 else 430
                                end
                            elseif dispatch < 431 then
                                v60 = 0
                                dispatch = 431
                            else
                                u4815:SetBuffetFlow(v59 * v59, v60 * v60, Magnitude_2, v58)

                                dispatch = 432
                            end
                        elseif dispatch < 434 then
                            if dispatch < 433 then
                                u5817._cmdP = v54
                                u5817._cmdR = v56
                                u5817._cmdY = v57
                                v59 = u0._netRep
                                v61 = v1
                                v62 = v54
                                v63 = v56
                                v64 = v57
                                v65 = u5249
                                v67 = u5817.spoilers
                                v68 = u5817.airbrake
                                v69 = u5817.gearDown
                                dispatch = if not HasReverse then 434 else 433
                            else
                                v70 = u5653
                                dispatch = if v70 then 435 else 434
                            end
                        elseif dispatch < 435 then
                            v70 = 0
                            dispatch = 435
                        else
                            v59:Update(v61, v62, v63, v64, v65, v67, v68, v69, v70, nil, false)

                            dispatch = if not u0.cameraShake then 469 else 436
                        end
                    elseif dispatch < 443 then
                        if dispatch < 439 then
                            if dispatch < 437 then
                                v11 = u0.cameraShake
                                v59 = u0.mouseController
                                dispatch = if not v59 then 440 else 437
                            elseif dispatch < 438 then
                                dispatch = if u0.mouseController._cockpit == true then 439 else 438
                            else
                                v59 = false
                                dispatch = 440
                            end
                        elseif dispatch < 441 then
                            if dispatch < 440 then
                                v59 = true
                                dispatch = 440
                            else
                                v11:SetFirstPerson(v59)

                                v60 = u7860.VNE_RAMP_MS or 12
                                dispatch = if not v59 then 442 else 441
                            end
                        elseif dispatch < 442 then
                            v61 = 1
                            dispatch = 444
                        else
                            v61 = u7860.THIRD_PERSON_SHAKE
                            dispatch = if v61 then 444 else 443
                        end
                    elseif dispatch < 447 then
                        if dispatch < 445 then
                            if dispatch < 444 then
                                v61 = 0.55
                                dispatch = 444
                            else
                                v11:UpdateVNE(v61 * (math.max(math.clamp((v20 - (v19 - v60)) / v60, 0, 1.6), v23 * 1.6)))

                                v60 = math.clamp(v20 / math.max(v19, 1), 0, 1.4)
                                u5817._vneFraction = v60
                                dispatch = if not u4035._dbg then 446 else 445
                            end
                        elseif dispatch < 446 then
                            v62 = u4035._dbg.spin
                            dispatch = if v62 then 447 else 446
                        else
                            v62 = 0
                            dispatch = 447
                        end
                    elseif dispatch < 449 then
                        if dispatch < 448 then
                            dispatch = if not u5817.isStalled then 449 else 448
                        else
                            v65 = math.max(0.35, v62)
                            dispatch = if v65 then 450 else 449
                        end
                    elseif dispatch < 450 then
                        v65 = 0
                        dispatch = 450
                    else
                        v11:UpdateVRS(v65)
                        v11:UpdateConfigBuffet(v61 * (math.max((math.min((u4021:GetFlaps() or 0) * 0.55 + (u5817.spoilers or 0) * 1 + (u5817.airbrake or 0) * 0.85, 1)) * (v60 * v60), 0.6 * (u5817.machBuffet or 0))))

                        dispatch = if not u4111.GetHealthPercent then 452 else 451
                    end
                elseif dispatch < 466 then
                    if dispatch < 458 then
                        if dispatch < 454 then
                            if dispatch < 452 then
                                v62 = u4111:GetHealthPercent()
                                dispatch = if v62 then 453 else 452
                            elseif dispatch < 453 then
                                v62 = 1
                                dispatch = 453
                            else
                                v61 = 0
                                dispatch = if not v59 then 468 else 454
                            end
                        elseif dispatch < 456 then
                            dispatch = if dispatch < 455 then
                                if not u4111:IsRunning() then 468 else 455
                            else
                                if not u4111:IsPropDriven() then 461 else 456
                        elseif dispatch < 457 then
                            v60 = u4111:GetMaxRPM()
                            dispatch = if not (v60 < 0.95) then 467 else 457
                        else
                            dispatch = if not (v60 <= 0.7) then 459 else 458
                        end
                    elseif dispatch < 462 then
                        if dispatch < 460 then
                            if dispatch < 459 then
                                v63 = v60 / 0.7
                                dispatch = if v63 then 460 else 459
                            else
                                v63 = math.max(0, 1 - (v60 - 0.7) / 0.25)
                                dispatch = 460
                            end
                        elseif dispatch < 461 then
                            v61 = v63
                            dispatch = 467
                        else
                            v63 = u4111:GetStartState()
                            dispatch = if v63 ~= "LIGHT" then 463 else 462
                        end
                    elseif dispatch < 464 then
                        if dispatch < 463 then
                            v64 = 0.5
                            dispatch = 466
                        else
                            dispatch = if v63 ~= "CRANK" then 465 else 464
                        end
                    else
                        v64 = if dispatch < 465 then 0.15 else 0
                        dispatch = 466
                    end
                elseif dispatch < 473 then
                    if dispatch < 469 then
                        if dispatch < 467 then
                            v61 = v64
                            dispatch = 467
                        elseif dispatch < 468 then
                            v61 = math.max(v61, (1 - v62) * 2)
                            dispatch = 468
                        else
                            v11:UpdateStartup(v61)

                            v62 = a2.CFrame:VectorToObjectSpace(a2.AssemblyLinearVelocity).Y
                            u5817._lastLocalVelY = u5817._lastLocalVelY or v62
                            v61 = (v62 - u5817._lastLocalVelY) / math.max(v1, 0.0001)
                            u5817._lastLocalVelY = v62
                            u5817._smoothedGLoad = (u5817._smoothedGLoad or 0)
                                + (v61 / u7860.GRAVITY - (u5817._smoothedGLoad or 0))
                                    * (1 - math.exp(-v1 / 0.1))

                            v11:UpdateInertia(u5817._smoothedGLoad)

                            dispatch = 469
                        end
                    elseif dispatch < 471 then
                        if dispatch < 470 then
                            v59 = _G.planedebug
                            dispatch = if v59 then 474 else 470
                        else
                            v59 = u4775._bufOn
                            dispatch = if v59 then 474 else 471
                        end
                    elseif dispatch < 472 then
                        dispatch = if _G.planetrail == true then 473 else 472
                    else
                        v59 = false
                        dispatch = 474
                    end
                elseif dispatch < 477 then
                    if dispatch < 475 then
                        if dispatch < 474 then
                            v59 = true
                            dispatch = 474
                        else
                            v60 = u4775
                            v62 = v1
                            dispatch = if not v59 then 531 else 475
                        end
                    elseif dispatch < 476 then
                        v63 = {wind = v5, massNow = Mass}
                        dispatch = if not u4288 then 478 else 476
                    else
                        dispatch = if not u4288.GetFuelPercentage then 478 else 477
                    end
                elseif dispatch < 479 then
                    if dispatch < 478 then
                        v64 = u4288:GetFuelPercentage()
                        dispatch = if v64 then 479 else 478
                    else
                        v64 = -1
                        dispatch = 479
                    end
                elseif dispatch < 480 then
                    v63.fuelPct = v64
                    v64 = {com = u2375, col = v47}
                    dispatch = if not u4021.GetNeutralPoint then 482 else 480
                else
                    dispatch = if not u2376 then 482 else 481
                end
            elseif dispatch < 722 then
                if dispatch < 602 then
                    if dispatch < 542 then
                        if dispatch < 512 then
                            if dispatch < 495 then
                                if dispatch < 488 then
                                    if dispatch < 484 then
                                        if dispatch < 482 then
                                            v65 = Vector3.new(u2375.X, v47.Y, (u4021:GetNeutralPoint(u2376.Z)))
                                            dispatch = if v65 then 483 else 482
                                        elseif dispatch < 483 then
                                            v65 = nil
                                            dispatch = 483
                                        else
                                            v64.np = v65
                                            v64.fin = FIN_OFFSET
                                            v64.thrust = u7708
                                            v64.tail = TAILPLANE_OFFSET
                                            v64.staticMargin = u2382
                                            v64.designMargin = u2349
                                            v64.cpShift = u5817._cpShift
                                            v63.stations = v64
                                            v63.envelope = {
                                                vneRatio = v21,
                                                vneMS = v19,
                                                iasMS = v20,
                                                flutter = v23,
                                                mach = v16,
                                            }
                                            v63.wingPanels = u4021:GetPanels()
                                            v63.spanStation = u4021:GetSpanStation()
                                            v63.flaps = u4021:GetFlaps()
                                            v63.spoilers = u4021:GetSpoilers()
                                            v63.airbrake = u4021:GetAirbrake()
                                            v63.wingForce = v35
                                            v63.finForce = v36
                                            v63.tailForce = v37
                                            dispatch = if not u4021.GetForceSplit then 485 else 484
                                        end
                                    elseif dispatch < 486 then
                                        if dispatch < 485 then
                                            v64 = u4021:GetForceSplit()
                                            dispatch = if v64 then 486 else 485
                                        else
                                            v64 = nil
                                            dispatch = 486
                                        end
                                    elseif dispatch < 487 then
                                        v63.forceSplit = v64
                                        dispatch = if not u4021.GetTailSurfaceFlow then 488 else 487
                                    else
                                        v64 = u4021:GetTailSurfaceFlow()
                                        dispatch = if v64 then 489 else 488
                                    end
                                elseif dispatch < 491 then
                                    if dispatch < 489 then
                                        v64 = nil
                                        dispatch = 489
                                    elseif dispatch < 490 then
                                        v63.tailFlow = v64
                                        dispatch = if not u4021.GetRollMoment then 491 else 490
                                    else
                                        v64 = u4021:GetRollMoment()
                                        dispatch = if v64 then 492 else 491
                                    end
                                elseif dispatch < 493 then
                                    if dispatch < 492 then
                                        v64 = 0
                                        dispatch = 492
                                    else
                                        v63.rollM = v64
                                        dispatch = if not u4021.GetMinPanelMult then 494 else 493
                                    end
                                elseif dispatch < 494 then
                                    v64 = select(1, u4021:GetMinPanelMult())
                                    dispatch = if v64 then 495 else 494
                                else
                                    v64 = 1
                                    dispatch = 495
                                end
                            elseif dispatch < 504 then
                                if dispatch < 498 then
                                    if dispatch < 496 then
                                        v63.wingMult = v64
                                        dispatch = if not u4021.GetMinPanelMult then 497 else 496
                                    elseif dispatch < 497 then
                                        v64 = select(2, u4021:GetMinPanelMult())
                                        dispatch = if v64 then 498 else 497
                                    else
                                        v64 = 0
                                        dispatch = 498
                                    end
                                elseif dispatch < 502 then
                                    if dispatch < 499 then
                                        v63.wingX = v64
                                        v63.colX = v46
                                        v63.comX = u2375.X
                                        dispatch = if not _G.planedebug then 503 else 499
                                    else
                                        v64 = {}
                                        local dispatchExit2 = nil

                                        for i4, j in ipairs(u4021:GetPanels()) do
                                            local dispatch3 = 500

                                            while true do
                                                v64[#v64 + 1] = {x = j.x, mult = select(1, u4021:_panelMult(j))}
                                                break
                                            end

                                            if dispatchExit2 then
                                                break
                                            end
                                        end

                                        dispatch = 502
                                    end
                                elseif dispatch < 503 then
                                    dispatch = if v64 then 504 else 503
                                else
                                    v64 = nil
                                    dispatch = 504
                                end
                            elseif dispatch < 508 then
                                if dispatch < 506 then
                                    if dispatch < 505 then
                                        v63.panelMults = v64
                                        v63.fuseDrag = v29
                                        v63.thrust = v30
                                        dispatch = if not u4111.GetEngineThrusts then 506 else 505
                                    else
                                        v64 = u4111:GetEngineThrusts()
                                        dispatch = if v64 then 507 else 506
                                    end
                                elseif dispatch < 507 then
                                    v64 = nil
                                    dispatch = 507
                                else
                                    v63.engineThrusts = v64
                                    dispatch = if not u4481.GetWheelForces then 509 else 508
                                end
                            elseif dispatch < 510 then
                                if dispatch < 509 then
                                    v64 = u4481:GetWheelForces()
                                    dispatch = if v64 then 510 else 509
                                else
                                    v64 = nil
                                    dispatch = 510
                                end
                            elseif dispatch < 511 then
                                v63.wheelForces = v64
                                v63.aeroTotal = v39 + v42
                                dispatch = if not u4035._dbg then 512 else 511
                            else
                                v64 = {
                                    geo = u4035._dbg.geo,
                                    deriv = u4035._dbg.deriv,
                                    total = u4035._dbg.total,
                                }
                                dispatch = if v64 then 513 else 512
                            end
                        elseif dispatch < 527 then
                            if dispatch < 519 then
                                if dispatch < 515 then
                                    if dispatch < 513 then
                                        v64 = nil
                                        dispatch = 513
                                    elseif dispatch < 514 then
                                        v63.moments = v64
                                        v63.coeffs = u4035._dbg
                                        dispatch = if not u4035._aim then 515 else 514
                                    else
                                        v64 = u4035._aim._dbg
                                        dispatch = if v64 then 516 else 515
                                    end
                                elseif dispatch < 517 then
                                    if dispatch < 516 then
                                        v64 = nil
                                        dispatch = 516
                                    else
                                        v63.aim = v64
                                        v64 = false
                                        dispatch = if u7860.MOUSE_AIM_ENABLED == false then 520 else 517
                                    end
                                elseif dispatch < 518 then
                                    v65 = u0.mouseController._yoke
                                    dispatch = if not v65 then 519 else 518
                                else
                                    v65 = u0.mouseController._yoke:IsEnabled()
                                    dispatch = 519
                                end
                            elseif dispatch < 523 then
                                if dispatch < 521 then
                                    if dispatch < 520 then
                                        v64 = not v65
                                        dispatch = 520
                                    else
                                        v63.aimActive = v64
                                        v63.inputs = {
                                            pitch = v51,
                                            roll = v53,
                                            yaw = v52,
                                            throttle = u5817.throttle,
                                        }
                                        v63.command = {pitch = v54, roll = v56, yaw = v57}
                                        v63.flags = {
                                            stalled = u5817.isStalled,
                                            inGE = u5817.inGroundEffect,
                                            engineOn = u4111:IsRunning(),
                                            ab = u4111:IsAfterburnerActive(),
                                        }
                                        v65 = u4111.GetPropDebug
                                        dispatch = if not v65 then 522 else 521
                                    end
                                elseif dispatch < 522 then
                                    v65 = u4111:GetPropDebug()
                                    dispatch = 522
                                else
                                    dispatch = if not v65 then 524 else 523
                                end
                            elseif dispatch < 525 then
                                if dispatch < 524 then
                                    v65.map = u4111:GetManifoldPressure(v3, v13)
                                    v64 = v65
                                    dispatch = 527
                                else
                                    dispatch = if not u4111.GetJetDebug then 526 else 525
                                end
                            elseif dispatch < 526 then
                                v64 = u4111:GetJetDebug()
                                dispatch = if v64 then 527 else 526
                            else
                                v64 = nil
                                dispatch = 527
                            end
                        elseif dispatch < 534 then
                            if dispatch < 530 then
                                if dispatch < 528 then
                                    v63.powerplant = v64
                                    v63.heightAGL = v2
                                    v63.airDensity = v3
                                    v63.wind = {
                                        mean = v77,
                                        gust = v6,
                                        sigma = u4933:GetIntensity(),
                                        split = math.deg(v7 + v9),
                                        region = v8,
                                        shear = v10,
                                    }
                                    v64 = {
                                        transonic = u4021:GetTransonic(),
                                        machCrit = u4021:GetMachCrit(),
                                        acShift = u4021:GetMachACShift(),
                                        reynolds = u4021:GetReynolds(),
                                        cfRatio = u4021:GetFrictionRatio(),
                                        waveCD = u4021:GetWaveCD(),
                                        kSlope = u4021._kW or 1,
                                        fClMax = u4021._fW or 1,
                                        idMult = u4021._idMachMult or 1,
                                        stallDeg = u4021:GetEffectiveStallAngle(),
                                        ctl = u4021:GetControlFlow(),
                                        tailShield = u4021:GetTailShielding(),
                                        theta = v14 / 288.15,
                                        delta = v15 / (atmos.P0 or 101325),
                                        airTK = v14,
                                        vsMS = StallSpeed,
                                        iasMS = v20,
                                        vneMS = v19,
                                    }
                                    dispatch = if not u4111.IsAfterburnerLighting then 529 else 528
                                elseif dispatch < 529 then
                                    v65 = u4111:IsAfterburnerLighting()
                                    dispatch = if v65 then 530 else 529
                                else
                                    v65 = false
                                    dispatch = 530
                                end
                            elseif dispatch < 532 then
                                if dispatch < 531 then
                                    v64.abLighting = v65
                                    v64.buffet = v58
                                    v63.aero = v64
                                    dispatch = if v63 then 532 else 531
                                else
                                    v63 = nil
                                    dispatch = 532
                                end
                            elseif dispatch < 533 then
                                v60:Update(v62, v63)

                                v59 = u4382:GetGUICapabilities()
                                v58 = u7860.STUDS_PER_METER
                                v57 = math.deg((math.atan2(-v4.Y, -v4.Z)))
                                v60 = u7860.STALL_MIN_AIRSPEED
                                dispatch = if v60 then 534 else 533
                            else
                                v60 = 8
                                dispatch = 534
                            end
                        elseif dispatch < 538 then
                            if dispatch < 536 then
                                if dispatch < 535 then
                                    dispatch = if v60 <= v13 then 536 else 535
                                else
                                    v56 = false
                                    dispatch = 537
                                end
                            elseif dispatch < 537 then
                                v56 = true
                                dispatch = 537
                            else
                                v54 = u4021:GetEffectiveStallAngle()
                                v53 = CFrame_2.LookVector
                                v51 = ((math.deg((math.atan2(v53.X, -v53.Z)))) + 360)
                                    % 360
                                u6362.Text = string.format("%03d°", (math.floor(v51 + 0.5)) % 360)
                                dispatch = if not v59.showSpeed then 560 else 538
                            end
                        elseif dispatch < 540 then
                            if dispatch < 539 then
                                v60 = u5817
                                v62 = u5817._iasShown
                                dispatch = if v62 then 540 else 539
                            else
                                v62 = u5817.speedKnots
                                dispatch = 540
                            end
                        elseif dispatch < 541 then
                            v65 = u5817.speedKnots
                            v67 = u5817._iasShown
                            dispatch = if v67 then 542 else 541
                        else
                            v67 = u5817.speedKnots
                            dispatch = 542
                        end
                    elseif dispatch < 572 then
                        if dispatch < 557 then
                            if dispatch < 549 then
                                if dispatch < 545 then
                                    if dispatch < 543 then
                                        v60._iasShown = v62
                                            + (v65 - v67) * (1 - math.exp(-v1 / 0.3))
                                        u6404.Text = string.format("%3.0f", u5817._iasShown)
                                        u6446.Text = string.format("%3.0f KM/H", u5817._iasShown * 1.852)
                                        v60 = u6404
                                        dispatch = if not u5817.isStalled then 544 else 543
                                    elseif dispatch < 544 then
                                        v61 = u6198
                                        dispatch = if v61 then 548 else 544
                                    else
                                        dispatch = if not v56 then 547 else 545
                                    end
                                elseif dispatch < 547 then
                                    if dispatch < 546 then
                                        dispatch = if not (v54 * 0.8 < v57) then 547 else 546
                                    else
                                        v61 = u6155
                                        dispatch = if v61 then 548 else 547
                                    end
                                elseif dispatch < 548 then
                                    v61 = u6030
                                    dispatch = 548
                                else
                                    v60.TextColor3 = v61
                                    u6488.Text = string.format("%5.0f", Y / v58)
                                    v47 = v2 / v58
                                    v60 = u6530
                                    dispatch = if not (v2 >= 999) then 550 else 549
                                end
                            elseif dispatch < 553 then
                                if dispatch < 551 then
                                    v61 = if dispatch < 550 then
                                        "  ---"
                                    else
                                        string.format("%5.0f", v47)
                                    dispatch = 551
                                elseif dispatch < 552 then
                                    v60.Text = v61
                                    v60 = u6530
                                    dispatch = if not (v2 < 999) then 555 else 552
                                else
                                    dispatch = if not (v47 < 60) then 555 else 553
                                end
                            elseif dispatch < 555 then
                                if dispatch < 554 then
                                    dispatch = if not (u5817.verticalSpeed < -2) then 555 else 554
                                else
                                    v61 = u6155
                                    dispatch = if v61 then 556 else 555
                                end
                            elseif dispatch < 556 then
                                v61 = u6030
                                dispatch = 556
                            else
                                v60.TextColor3 = v61
                                v47 = u5817.verticalSpeed * 196.850394
                                u6572.Text = string.format("%+5.0f", v47)
                                v60 = u6572
                                dispatch = if not (v47 < -1500) then 558 else 557
                            end
                        elseif dispatch < 564 then
                            if dispatch < 560 then
                                if dispatch < 558 then
                                    v61 = u6155
                                    dispatch = if v61 then 559 else 558
                                elseif dispatch < 559 then
                                    v61 = u6030
                                    dispatch = 559
                                else
                                    v60.TextColor3 = v61
                                    u6614.Text = string.format("%3.0f", u5817.groundSpeed)
                                    dispatch = 561
                                end
                            elseif dispatch < 562 then
                                if dispatch < 561 then
                                    u6404.Text = "---"
                                    u6488.Text = "---"
                                    u6530.Text = "---"
                                    u6572.Text = "---"
                                    u6614.Text = "---"
                                    u6446.Text = "--- KM/H"
                                    dispatch = 561
                                else
                                    dispatch = if not v56 then 568 else 562
                                end
                            elseif dispatch < 563 then
                                u6656.Text = string.format("%+4.1f°/%2.0f", v57, v54)
                                v60 = u6656
                                dispatch = if not u5817.isStalled then 564 else 563
                            else
                                v61 = u6198
                                dispatch = if v61 then 567 else 564
                            end
                        elseif dispatch < 568 then
                            if dispatch < 566 then
                                if dispatch < 565 then
                                    dispatch = if not (v54 * 0.8 < v57) then 566 else 565
                                else
                                    v61 = u6155
                                    dispatch = if v61 then 567 else 566
                                end
                            elseif dispatch < 567 then
                                v61 = u6030
                                dispatch = 567
                            else
                                v60.TextColor3 = v61
                                dispatch = 569
                            end
                        elseif dispatch < 570 then
                            if dispatch < 569 then
                                u6656.Text = ("  ---/%2.0f"):format(v54)
                                u6656.TextColor3 = u6071
                                dispatch = 569
                            else
                                dispatch = if not v18 then 580 else 570
                            end
                        elseif dispatch < 571 then
                            u6740.Text = string.format("%5.0f", v18)
                            v46 = u5817.vsRefKt or v18
                            v60 = u6782
                            v61 = string.format
                            v64 = u7860.VREF_FACTOR
                            dispatch = if v64 then 572 else 571
                        else
                            v64 = 1.3
                            dispatch = 572
                        end
                    elseif dispatch < 587 then
                        if dispatch < 579 then
                            if dispatch < 575 then
                                if dispatch < 573 then
                                    v60.Text = v61("%5.0f", v46 * v64)
                                    v60 = u6824
                                    v61 = string.format
                                    v64 = u7860.VR_FACTOR
                                    dispatch = if v64 then 574 else 573
                                elseif dispatch < 574 then
                                    v64 = 1.15
                                    dispatch = 574
                                else
                                    v60.Text = v61("%5.0f", v46 * v64)
                                    v60 = u6740
                                    dispatch = if not (u5817.speedKnots < v18) then 576 else 575
                                end
                            elseif dispatch < 577 then
                                if dispatch < 576 then
                                    v61 = u6198
                                    dispatch = if v61 then 579 else 576
                                else
                                    dispatch = if not (u5817.speedKnots < v18 * 1.15) then 578 else 577
                                end
                            elseif dispatch < 578 then
                                v61 = u6155
                                dispatch = if v61 then 579 else 578
                            else
                                v61 = u6030
                                dispatch = 579
                            end
                        elseif dispatch < 583 then
                            if dispatch < 581 then
                                if dispatch < 580 then
                                    v60.TextColor3 = v61
                                else
                                    u6740.Text = "  ---"
                                    u6782.Text = "  ---"
                                    u6824.Text = "  ---"
                                    u6740.TextColor3 = u6071
                                end

                                dispatch = 581
                            elseif dispatch < 582 then
                                v42 = u7860.TREND_SECONDS
                                dispatch = if v42 then 583 else 582
                            else
                                v42 = 10
                                dispatch = 583
                            end
                        elseif dispatch < 585 then
                            if dispatch < 584 then
                                v39 = (u5817._iasTrend or 0) * v42
                                u6866.Text = string.format("%+5.0f", v39)
                                v60 = u6866
                                dispatch = if not v18 then 586 else 584
                            else
                                dispatch = if not (u5817.speedKnots + v39 < v18) then 586 else 585
                            end
                        elseif dispatch < 586 then
                            v61 = u6155
                            dispatch = if v61 then 587 else 586
                        else
                            v61 = u6030
                            dispatch = 587
                        end
                    elseif dispatch < 594 then
                        if dispatch < 590 then
                            if dispatch < 588 then
                                v60.TextColor3 = v61
                                v42 = u4079:GetSpeedTarget()
                                dispatch = if not v42 then 595 else 588
                            elseif dispatch < 589 then
                                u6908.Text = string.format("%5.0f", v42)
                                v60 = u6908
                                dispatch = if not u5817.vsRefKt then 593 else 589
                            else
                                v64 = u5817.vsRefKt
                                v65 = u7860.AP_SPD_MARGIN
                                dispatch = if v65 then 591 else 590
                            end
                        elseif dispatch < 592 then
                            if dispatch < 591 then
                                v65 = 1.3
                                dispatch = 591
                            else
                                dispatch = if not (v42 <= v64 * v65 + 0.5) then 593 else 592
                            end
                        elseif dispatch < 593 then
                            v61 = u6155
                            dispatch = if v61 then 594 else 593
                        else
                            v61 = u6030
                            dispatch = 594
                        end
                    elseif dispatch < 598 then
                        if dispatch < 596 then
                            if dispatch < 595 then
                                v60.TextColor3 = v61
                            else
                                u6908.Text = "  ---"
                                u6908.TextColor3 = u6071
                            end

                            dispatch = 596
                        elseif dispatch < 597 then
                            v42 = u5817.autoland.status
                            v60 = u6950
                            dispatch = if not v42.active then 600 else 597
                        else
                            dispatch = if v42.thr == "" then 599 else 598
                        end
                    elseif dispatch < 600 then
                        if dispatch < 599 then
                            v61 = v42.thr
                            dispatch = if v61 then 601 else 599
                        else
                            v61 = u4079:ModeName()
                            dispatch = if v61 then 601 else 600
                        end
                    elseif dispatch < 601 then
                        v61 = u4079:ModeName()
                        dispatch = 601
                    else
                        v60.Text = v61
                        v60 = u6950
                        dispatch = if u4079:IsEngaged() then 603 else 602
                    end
                elseif dispatch < 662 then
                    if dispatch < 632 then
                        if dispatch < 617 then
                            if dispatch < 609 then
                                if dispatch < 605 then
                                    if dispatch < 603 then
                                        dispatch = if not v42.active then 604 else 603
                                    elseif dispatch < 604 then
                                        v61 = u6030
                                        dispatch = if v61 then 605 else 604
                                    else
                                        v61 = u6071
                                        dispatch = 605
                                    end
                                elseif dispatch < 607 then
                                    if dispatch < 606 then
                                        v60.TextColor3 = v61
                                        v60 = u5817.alCells.mode
                                        dispatch = if not v42.active then 607 else 606
                                    else
                                        v61 = v42.mode
                                        dispatch = if v61 then 609 else 607
                                    end
                                elseif dispatch < 608 then
                                    v61 = v42.alert
                                    dispatch = if v61 then 609 else 608
                                else
                                    v61 = "OFF"
                                    dispatch = 609
                                end
                            elseif dispatch < 613 then
                                if dispatch < 611 then
                                    if dispatch < 610 then
                                        v60.Text = v61
                                        v60 = u5817.alCells.mode
                                        dispatch = if v42.alertLevel ~= "warning" then 611 else 610
                                    else
                                        v61 = u6198
                                        dispatch = if v61 then 616 else 611
                                    end
                                elseif dispatch < 612 then
                                    dispatch = if v42.alertLevel ~= "caution" then 613 else 612
                                else
                                    v61 = u6155
                                    dispatch = if v61 then 616 else 613
                                end
                            elseif dispatch < 615 then
                                if dispatch < 614 then
                                    dispatch = if not v42.active then 615 else 614
                                else
                                    v61 = u6030
                                    dispatch = if v61 then 616 else 615
                                end
                            elseif dispatch < 616 then
                                v61 = u6071
                                dispatch = 616
                            else
                                v60.TextColor3 = v61
                                v60 = u5817.alCells.info
                                dispatch = if not v42.vapp then 618 else 617
                            end
                        elseif dispatch < 624 then
                            if dispatch < 620 then
                                if dispatch < 618 then
                                    v61 = string.format("%3.0f %4.0f/%-4.0f", v42.vapp, v42.ldM or 0, v42.ldaM or 0)
                                    dispatch = if v61 then 619 else 618
                                elseif dispatch < 619 then
                                    v61 = "  ---"
                                    dispatch = 619
                                else
                                    v60.Text = v61
                                    dispatch = if not u4035._dbg then 621 else 620
                                end
                            elseif dispatch < 622 then
                                if dispatch < 621 then
                                    v39 = u4035._dbg.gNow
                                    dispatch = if v39 then 622 else 621
                                else
                                    v39 = 1
                                    dispatch = 622
                                end
                            elseif dispatch < 623 then
                                u6698.Text = string.format("%+4.1f", v39)
                                v60 = u6698
                                v63 = u7860.G_LIMIT_PITCH
                                dispatch = if v63 then 624 else 623
                            else
                                v63 = 6
                                dispatch = 624
                            end
                        elseif dispatch < 628 then
                            if dispatch < 626 then
                                if dispatch < 625 then
                                    dispatch = if v63 * 0.85 < v39 then 628 else 625
                                else
                                    v63 = u7860.G_LIMIT_NEG
                                    dispatch = if v63 then 627 else 626
                                end
                            elseif dispatch < 627 then
                                v63 = -3
                                dispatch = 627
                            else
                                dispatch = if not (v39 < v63 * 0.85) then 629 else 628
                            end
                        elseif dispatch < 630 then
                            if dispatch < 629 then
                                v61 = u6155
                                dispatch = if v61 then 630 else 629
                            else
                                v61 = u6030
                                dispatch = 630
                            end
                        elseif dispatch < 631 then
                            v60.TextColor3 = v61
                            v39 = Vector3.new(v5.X, 0, v5.Z)
                            v37 = v39.Magnitude / v58 * 1.94384
                            dispatch = if not (v37 < 1) then 632 else 631
                        else
                            u6992.Text = " CALM"
                            u7034.Text = "    0"
                            u7034.TextColor3 = u6030
                            dispatch = 639
                        end
                    elseif dispatch < 647 then
                        if dispatch < 639 then
                            if dispatch < 635 then
                                if dispatch < 633 then
                                    u6992.Text = string.format("%03d/%02.0f", (math.floor(((math.deg((math.atan2(v39.X, -v39.Z)))) + 180 + 360) % 360 + 0.5)) % 360, v37)
                                    v36 = v39:Dot(CFrame_2.RightVector) / v58 * 1.94384
                                    v60 = u7034
                                    v61 = string.format
                                    v63 = math.abs(v36)
                                    dispatch = if not (v36 < 0) then 634 else 633
                                else
                                    v64 = if dispatch < 634 then "L" else "R"
                                    dispatch = 635
                                end
                            elseif dispatch < 637 then
                                if dispatch < 636 then
                                    v60.Text = v61("%2.0f %s", v63, v64)
                                    v60 = u7034
                                    dispatch = if not (20 < (math.abs(v36))) then 637 else 636
                                else
                                    v61 = u6155
                                    dispatch = if v61 then 638 else 637
                                end
                            elseif dispatch < 638 then
                                v61 = u6030
                                dispatch = 638
                            else
                                v60.TextColor3 = v61
                                dispatch = 639
                            end
                        elseif dispatch < 643 then
                            if dispatch < 641 then
                                if dispatch < 640 then
                                    dispatch = if not u5817._quadrant then 669 else 640
                                else
                                    v39 = u5817._quadNow
                                    v37 = u7860.AB_DETENT or 0.9
                                    v39.throttle = u5817.throttle
                                    dispatch = if not HasReverse then 642 else 641
                                end
                            elseif dispatch < 642 then
                                v60 = u5653
                                dispatch = if v60 then 643 else 642
                            else
                                v60 = 0
                                dispatch = 643
                            end
                        elseif dispatch < 645 then
                            if dispatch < 644 then
                                v39.reverse = v60
                                v39.hasreverse = HasReverse
                                dispatch = if u7860.ENGINE_TYPE == "prop" then 646 else 644
                            else
                                dispatch = if not (v37 < 1) then 646 else 645
                            end
                        elseif dispatch < 646 then
                            v60 = v37
                            dispatch = if v60 then 647 else 646
                        else
                            v60 = nil
                            dispatch = 647
                        end
                    elseif dispatch < 654 then
                        if dispatch < 650 then
                            if dispatch < 648 then
                                v39.detent = v60
                                v39.reheat = u4111:IsAfterburnerActive()
                                v39.autothrottle = u4079:HoldsSpeed()
                                v39.speedset = u4079:GetSpeedTarget()
                                v39.output = u4111:GetOutputFraction()
                                dispatch = if u4111:IsRunning() then 649 else 648
                            elseif dispatch < 649 then
                                v60 = "off"
                                dispatch = 654
                            else
                                dispatch = if u4111:GetLiveEngineCount() ~= 0 then 651 else 650
                            end
                        elseif dispatch < 652 then
                            if dispatch < 651 then
                                v60 = "fail"
                                dispatch = 654
                            else
                                dispatch = if not u4111:IsCombusting() then 653 else 652
                            end
                        else
                            v60 = if dispatch < 653 then "run" else "out"
                            dispatch = 654
                        end
                    elseif dispatch < 658 then
                        if dispatch < 656 then
                            if dispatch < 655 then
                                v39.engine = v60
                                v39.engines = u4111:GetEngineStates(v39.engines)
                                dispatch = if not u4111.IsTurboprop then 667 else 655
                            else
                                dispatch = if not u4111:IsTurboprop() then 667 else 656
                            end
                        elseif dispatch < 657 then
                            v60 = u4111:GetTorqueFraction()
                            v61 = u4111:GetNgFraction()
                            dispatch = if not v60 then 658 else 657
                        else
                            v62 = v60 * 100
                            dispatch = if v62 then 659 else 658
                        end
                    elseif dispatch < 660 then
                        if dispatch < 659 then
                            v62 = nil
                            dispatch = 659
                        else
                            v63 = u4111:GetITT()
                            dispatch = if not v61 then 661 else 660
                        end
                    elseif dispatch < 661 then
                        v64 = v61 * 100
                        dispatch = if v64 then 662 else 661
                    else
                        v64 = nil
                        dispatch = 662
                    end
                elseif dispatch < 692 then
                    if dispatch < 677 then
                        if dispatch < 669 then
                            if dispatch < 665 then
                                if dispatch < 663 then
                                    v39.tq = v62
                                    v39.itt = v63
                                    v39.ng = v64
                                    dispatch = if not u4111:IsStarting() then 664 else 663
                                elseif dispatch < 664 then
                                    v62 = 1000
                                    dispatch = 666
                                else
                                    v62 = u7860.TURBINE_ITT_MAX
                                    dispatch = if v62 then 666 else 665
                                end
                            elseif dispatch < 667 then
                                if dispatch < 666 then
                                    v62 = 805
                                    dispatch = 666
                                else
                                    v39.ittmax = v62
                                    dispatch = 668
                                end
                            elseif dispatch < 668 then
                                v39.tq = nil
                                v39.itt = nil
                                v39.ng = nil
                                v39.ittmax = nil
                                dispatch = 668
                            else
                                u5817._quadrant:Update(v1, v39)

                                dispatch = 669
                            end
                        elseif dispatch < 673 then
                            if dispatch < 671 then
                                dispatch = if dispatch < 670 then
                                    if not v59.showCollective then 679 else 670
                                else
                                    if not u4111:IsAfterburnerActive() then 672 else 671
                            elseif dispatch < 672 then
                                v35 = " AB"
                                dispatch = 675
                            else
                                dispatch = if not u4111:IsAfterburnerLighting() then 674 else 673
                            end
                        elseif dispatch < 675 then
                            v35 = if dispatch < 674 then " ~AB" else ""
                            dispatch = 675
                        elseif dispatch < 676 then
                            u7076.Text = string.format("%3d%%%s", math.floor(u5817.throttle * 100), v35)
                            v60 = u7076
                            dispatch = if not u4111:IsAfterburnerActive() then 677 else 676
                        else
                            v61 = u6155
                            dispatch = if v61 then 678 else 677
                        end
                    elseif dispatch < 684 then
                        if dispatch < 680 then
                            if dispatch < 678 then
                                v61 = u6030
                                dispatch = 678
                            else
                                if dispatch < 679 then
                                    v60.TextColor3 = v61
                                else
                                    u7076.Text = "---"
                                end

                                dispatch = 680
                            end
                        elseif dispatch < 682 then
                            if dispatch < 681 then
                                dispatch = if not v59.showRPM then 702 else 681
                            else
                                v60 = u4111:GetLiveEngineCount()
                                v61 = u4111:GetEngineCount()
                                v29 = u4111:GetStartState()
                                v23 = true
                                dispatch = if v29 == "CRANK" then 686 else 682
                            end
                        elseif dispatch < 683 then
                            v23 = true
                            dispatch = if v29 == "START" then 686 else 683
                        else
                            dispatch = if v29 == "LIGHT" then 685 else 684
                        end
                    elseif dispatch < 688 then
                        if not (dispatch < 686) then
                            dispatch = if dispatch < 687 then
                                if not u7118 then 695 else 687
                            else
                                if not v23 then 689 else 688
                        else
                            v23 = not (dispatch < 685)
                            dispatch = 686
                        end
                    elseif dispatch < 690 then
                        if dispatch < 689 then
                            u7118.Text = string.format("%-5s %d/%d", v29, v60, v61)
                            u7118.TextColor3 = u6155
                            dispatch = 706
                        else
                            u7118.Text = string.format("%4.0f %d/%d", u4111:GetDisplayRPM(), v60, v61)
                            v62 = u7118
                            dispatch = if not (v60 < v61) then 691 else 690
                        end
                    elseif dispatch < 691 then
                        v63 = u6198
                        dispatch = if v63 then 694 else 691
                    else
                        dispatch = if not u4111:IsOverspeeding() then 693 else 692
                    end
                elseif dispatch < 707 then
                    if dispatch < 699 then
                        if dispatch < 695 then
                            if dispatch < 693 then
                                v63 = u6155
                                dispatch = if v63 then 694 else 693
                            elseif dispatch < 694 then
                                v63 = u6030
                                dispatch = 694
                            else
                                v62.TextColor3 = v63
                                dispatch = 706
                            end
                        elseif dispatch < 697 then
                            if dispatch < 696 then
                                u7160.Text = string.format("%3.0f", (u4111:GetN1Fraction()) * 100)
                                u7202.Text = string.format("%3.0f", (u4111:GetN2Fraction()) * 100)
                                u7160.TextColor3 = u6030
                                v62 = u7202
                                dispatch = if not v23 then 697 else 696
                            else
                                v63 = u6155
                                dispatch = if v63 then 698 else 697
                            end
                        elseif dispatch < 698 then
                            v63 = u6030
                            dispatch = 698
                        else
                            v62.TextColor3 = v63
                            u7244.Text = string.format("%d/%d", v60, v61)
                            v62 = u7244
                            dispatch = if not (v60 < v61) then 700 else 699
                        end
                    elseif dispatch < 703 then
                        if dispatch < 701 then
                            if dispatch < 700 then
                                v63 = u6198
                                dispatch = if v63 then 701 else 700
                            else
                                v63 = u6030
                                dispatch = 701
                            end
                        elseif dispatch < 702 then
                            v62.TextColor3 = v63
                            dispatch = 706
                        else
                            dispatch = if not u7118 then 704 else 703
                        end
                    elseif dispatch < 705 then
                        if dispatch < 704 then
                            u7118.Text = "---"
                            dispatch = 704
                        else
                            dispatch = if not u7160 then 706 else 705
                        end
                    elseif dispatch < 706 then
                        v61 = u7202
                        v62 = u7244
                        u7160.Text = "---"
                        v61.Text = "---"
                        v62.Text = "---"
                        dispatch = 706
                    else
                        dispatch = if not v59.showFuel then 716 else 707
                    end
                elseif dispatch < 714 then
                    if dispatch < 710 then
                        if dispatch < 708 then
                            v21 = u4288:GetFuelPercentage()
                            v18 = u4111:GetFuelBurnRate()
                            dispatch = if not (v18 > 0) then 709 else 708
                        elseif dispatch < 709 then
                            v17 = u4288:GetCurrentFuel() / v18
                            dispatch = if v17 then 710 else 709
                        else
                            v17 = 0
                            dispatch = 710
                        end
                    elseif dispatch < 712 then
                        if dispatch < 711 then
                            u7285.Text = string.format("%3.0f%% %d:%02d", v21, math.floor(v17 / 60), (math.floor(v17 % 60)))
                            v60 = u7285
                            dispatch = if not (v21 > 30) then 712 else 711
                        else
                            v61 = u6030
                            dispatch = if v61 then 715 else 712
                        end
                    elseif dispatch < 713 then
                        dispatch = if not (v21 > 15) then 714 else 713
                    else
                        v61 = u6155
                        dispatch = if v61 then 715 else 714
                    end
                elseif dispatch < 718 then
                    if dispatch < 716 then
                        if dispatch < 715 then
                            v61 = u6198
                            dispatch = 715
                        else
                            v60.TextColor3 = v61
                            dispatch = 717
                        end
                    elseif dispatch < 717 then
                        u7285.Text = "---"
                        dispatch = 717
                    else
                        dispatch = if not v59.showTemp then 724 else 718
                    end
                elseif dispatch < 720 then
                    if dispatch < 719 then
                        v16 = u4111:GetAverageTemp()
                        u7326.Text = string.format("%4.0f", v16)
                        v60 = u7326
                        dispatch = if not (v16 <= u7860.ENGINE_MAX_TEMP) then 720 else 719
                    else
                        v61 = u6030
                        dispatch = if v61 then 723 else 720
                    end
                elseif dispatch < 721 then
                    dispatch = if not (v16 <= u7860.ENGINE_CRITICAL_TEMP * 0.85) then 722 else 721
                else
                    v61 = u6155
                    dispatch = if v61 then 723 else 722
                end
            elseif dispatch < 848 then
                if dispatch < 784 then
                    if dispatch < 751 then
                        if dispatch < 736 then
                            if dispatch < 729 then
                                if dispatch < 725 then
                                    if dispatch < 723 then
                                        v61 = u6198
                                        dispatch = 723
                                    else
                                        if dispatch < 724 then
                                            v60.TextColor3 = v61
                                        else
                                            u7326.Text = "---"
                                        end

                                        dispatch = 725
                                    end
                                elseif dispatch < 727 then
                                    dispatch = if dispatch < 726 then
                                        if Mass ~= Mass then 730 else 726
                                    else
                                        if not (Mass < (1 / 0)) then 730 else 727
                                elseif dispatch < 728 then
                                    v15 = u7860.KG_PER_MASS_UNIT
                                    dispatch = if v15 then 729 else 728
                                else
                                    v15 = 21.952
                                    dispatch = 729
                                end
                            elseif dispatch < 732 then
                                if dispatch < 730 then
                                    u7408.Text = string.format("%5.0f", Mass * v15)
                                    dispatch = 731
                                elseif dispatch < 731 then
                                    u7408.Text = "  ---"
                                    dispatch = 731
                                else
                                    dispatch = if not v59.showCollective then 736 else 732
                                end
                            elseif dispatch < 734 then
                                if dispatch < 733 then
                                    dispatch = if not (Mass > 0) then 736 else 733
                                else
                                    v14 = u7860.GRAVITY
                                    dispatch = if v14 then 735 else 734
                                end
                            elseif dispatch < 735 then
                                v14 = workspace.Gravity
                                dispatch = 735
                            else
                                u7367.Text = string.format("%4.2f", v30 / (Mass * v14))
                                dispatch = 737
                            end
                        elseif dispatch < 743 then
                            if dispatch < 739 then
                                if dispatch < 737 then
                                    u7367.Text = "---"
                                    dispatch = 737
                                elseif dispatch < 738 then
                                    v60, v61 = u5051:GetFlightTime()
                                    v62 = u7449
                                    dispatch = if not v60 then 739 else 738
                                else
                                    v63 = LandingScore.FormatDuration(v60)
                                    dispatch = if v63 then 740 else 739
                                end
                            elseif dispatch < 741 then
                                if dispatch < 740 then
                                    v63 = "--:--"
                                    dispatch = 740
                                else
                                    v62.Text = v63
                                    v62 = u7449
                                    dispatch = if not v61 then 742 else 741
                                end
                            elseif dispatch < 742 then
                                v63 = u6030
                                dispatch = if v63 then 743 else 742
                            else
                                v63 = u6071
                                dispatch = 743
                            end
                        elseif dispatch < 747 then
                            if dispatch < 745 then
                                if dispatch < 744 then
                                    v62.TextColor3 = v63
                                    u7490.Text = LandingScore.FormatDuration(u5051:GetLifetime().flightTime)
                                    v60 = {}
                                    v61 = {}
                                    v62 = {}
                                    dispatch = if not u5817.isStalled then 745 else 744
                                else
                                    table.insert(v60, "STALL")

                                    dispatch = 745
                                end
                            elseif dispatch < 746 then
                                dispatch = if not u4111:IsOverheating() then 747 else 746
                            else
                                table.insert(v60, "OVERHEAT")

                                dispatch = 747
                            end
                        elseif not (dispatch < 749) then
                            dispatch = if dispatch < 750 then
                                if not u4481.IsGearFailed then 752 else 750
                            else
                                if not u4481:IsGearFailed() then 752 else 751
                        elseif dispatch < 748 then
                            dispatch = if not (v31 < u4111:GetEngineCount()) then 749 else 748
                        else
                            table.insert(v60, "ENG FAIL")

                            dispatch = 749
                        end
                    elseif dispatch < 766 then
                        if dispatch < 758 then
                            if dispatch < 754 then
                                if dispatch < 752 then
                                    table.insert(v60, "GEAR FAIL")

                                    dispatch = 752
                                else
                                    dispatch = if dispatch < 753 then
                                        if not u4111:IsRunning() then 756 else 753
                                    else
                                        if u4111:IsCombusting() then 756 else 754
                                end
                            elseif dispatch < 756 then
                                if dispatch < 755 then
                                    dispatch = if u4111:IsStarting() then 756 else 755
                                else
                                    table.insert(v60, "ENG OUT")

                                    dispatch = 756
                                end
                            elseif dispatch < 757 then
                                dispatch = if not u4111:IsStarting() then 760 else 757
                            else
                                v65 = u4111:GetStartState()
                                dispatch = if v65 then 759 else 758
                            end
                        elseif dispatch < 762 then
                            if not (dispatch < 760) then
                                dispatch = if dispatch < 761 then
                                    if not u4111:IsPropDriven() then 763 else 761
                                else
                                    if not u4111:IsOverspeeding() then 763 else 762
                            elseif dispatch < 759 then
                                v65 = "STARTING"
                                dispatch = 759
                            else
                                table.insert(v62, v65)

                                dispatch = 760
                            end
                        elseif dispatch < 764 then
                            if dispatch < 763 then
                                table.insert(v61, "PROP O/S")

                                dispatch = 763
                            else
                                dispatch = if u5817.gearDown then 765 else 764
                            end
                        elseif dispatch < 765 then
                            table.insert(v61, "GEAR UP")

                            dispatch = 765
                        else
                            dispatch = if not u5817.autoland.status.alert then 770 else 766
                        end
                    elseif dispatch < 776 then
                        if dispatch < 769 then
                            if dispatch < 767 then
                                dispatch = if u5817.autoland.status.alertLevel ~= "warning" then
                                    768
                                else
                                    767
                            elseif dispatch < 768 then
                                v64 = v60
                                dispatch = if v64 then 769 else 768
                            else
                                v64 = v61
                                dispatch = 769
                            end
                        elseif dispatch < 771 then
                            if dispatch < 770 then
                                table.insert(v64, u5817.autoland.status.alert)

                                dispatch = 770
                            else
                                v63 = ipairs
                                v64 = u4288.tanks
                                dispatch = if v64 then 772 else 771
                            end
                        elseif dispatch < 772 then
                            v64 = {}
                            dispatch = 772
                        else
                            local dispatchExit3 = nil

                            for i5, k in v63(v64) do
                                local dispatch4 = 773

                                while true do
                                    if not (dispatch4 < 774) then
                                        table.insert(v61, "FUEL FIRE")

                                        dispatchExit3 = 776
                                        break
                                    end

                                    if not k:GetAttribute("Burning") then
                                        break
                                    else
                                        dispatch4 = 774
                                    end
                                end

                                if dispatchExit3 then
                                    break
                                end
                            end

                            dispatch = 776
                        end
                    elseif dispatch < 780 then
                        if dispatch < 778 then
                            if dispatch < 777 then
                                v59 = u4933:GetIntensity()
                                dispatch = if not (v59 >= 3) then 778 else 777
                            else
                                table.insert(v61, "SEVERE TURB")

                                dispatch = 780
                            end
                        elseif dispatch < 779 then
                            dispatch = if not (v59 >= 1) then 780 else 779
                        else
                            table.insert(v62, "TURB")

                            dispatch = 780
                        end
                    elseif dispatch < 782 then
                        if dispatch < 781 then
                            dispatch = if not (v10 >= 0.05) then 782 else 781
                        else
                            table.insert(v61, "WIND SHEAR")

                            dispatch = 782
                        end
                    elseif dispatch < 783 then
                        dispatch = if not u5817.inGroundEffect then 784 else 783
                    else
                        table.insert(v62, "GND EFFECT")

                        dispatch = 784
                    end
                elseif dispatch < 818 then
                    if dispatch < 803 then
                        if dispatch < 795 then
                            if dispatch < 789 then
                                if dispatch < 785 then
                                    dispatch = if not u0.mouseController._yoke:IsEnabled() then
                                        786
                                    else
                                        785
                                elseif dispatch < 786 then
                                    table.insert(v62, "YOKE")

                                    dispatch = 786
                                else
                                    local dispatchExit4 = nil

                                    for i6, n in ipairs(v61) do
                                        local dispatch5 = 787

                                        while true do
                                            table.insert(v60, n)
                                            break
                                        end

                                        if dispatchExit4 then
                                            break
                                        end
                                    end

                                    dispatch = 789
                                end
                            elseif dispatch < 793 then
                                if dispatch < 792 then
                                    local dispatchExit5 = nil

                                    for i7, m in ipairs(v62) do
                                        local dispatch6 = 790

                                        while true do
                                            table.insert(v60, m)
                                            break
                                        end

                                        if dispatchExit5 then
                                            break
                                        end
                                    end

                                    dispatch = 792
                                else
                                    dispatch = if #v60 ~= 0 then 794 else 793
                                end
                            elseif dispatch < 794 then
                                u6320.Text = "NORMAL"
                                u6320.TextColor3 = u6112
                                dispatch = 800
                            else
                                u6320.Text = table.concat(v60, "   ")
                                v63 = u6320
                                dispatch = if not (#v60 > 0) then 796 else 795
                            end
                        elseif dispatch < 799 then
                            if dispatch < 797 then
                                if dispatch < 796 then
                                    v64 = u6198
                                    dispatch = if v64 then 799 else 796
                                else
                                    dispatch = if not (#v61 > 0) then 798 else 797
                                end
                            elseif dispatch < 798 then
                                v64 = u6155
                                dispatch = if v64 then 799 else 798
                            else
                                v64 = u6071
                                dispatch = 799
                            end
                        elseif dispatch < 801 then
                            if dispatch < 800 then
                                v63.TextColor3 = v64
                                dispatch = 800
                            else
                                shared.planeLaw = u4035:GetFlightMode()
                                debug.profilebegin("Plane.hudfeed")

                                v62 = u7530
                                v62.heading = v51
                                v63 = u5817._iasShown
                                dispatch = if v63 then 802 else 801
                            end
                        elseif dispatch < 802 then
                            v63 = u5817.speedKnots
                            dispatch = 802
                        else
                            v62.ias = v63
                            v62.altitude = Y / v58 * 3.28084
                            dispatch = if not u5817.isStalled then 804 else 803
                        end
                    elseif dispatch < 810 then
                        if dispatch < 806 then
                            if dispatch < 804 then
                                v63 = 2
                                dispatch = 808
                            else
                                dispatch = if dispatch < 805 then
                                    if not v56 then 807 else 805
                                else
                                    if not u4021:IsStallWarning() then 807 else 806
                            end
                        elseif dispatch < 808 then
                            v63 = if dispatch < 807 then 1 else 0
                            dispatch = 808
                        elseif dispatch < 809 then
                            v62.stall = v63
                            v62.throttle = u5817.throttle
                            v62.reheat = u4111:IsAfterburnerActive()
                            v62.rpm = u4111:GetAverageRPM()
                            v62.output = u4111:GetOutputFraction()
                            dispatch = if not (v66 < 1) then 810 else 809
                        else
                            v63 = v66
                            dispatch = if v63 then 811 else 810
                        end
                    elseif dispatch < 814 then
                        if dispatch < 812 then
                            if dispatch < 811 then
                                v63 = nil
                                dispatch = 811
                            else
                                v62.detent = v63
                                v62.autothrottle = u4079:HoldsSpeed()
                                v62.speedset = u4079:GetSpeedTarget()
                                v63 = u5817.autoland.status.mode
                                v64 = u5817.autoland.status.alert
                                v62.autoland = v63
                                v62.autolandalert = v64
                                v62.overheat = u4111:IsOverheating()
                                dispatch = if not u4481.IsGearFailed then 813 else 812
                            end
                        elseif dispatch < 813 then
                            v63 = u4481:IsGearFailed()
                            dispatch = if v63 then 814 else 813
                        else
                            v63 = false
                            dispatch = 814
                        end
                    elseif dispatch < 816 then
                        if dispatch < 815 then
                            v62.gearfail = v63
                            v63 = u4111:IsPropDriven()
                            dispatch = if not v63 then 816 else 815
                        else
                            v63 = u4111:IsOverspeeding()
                            dispatch = 816
                        end
                    elseif dispatch < 817 then
                        v62.propos = v63
                        dispatch = if v10 >= 0.05 then 818 else 817
                    else
                        v63 = false
                        dispatch = 819
                    end
                elseif dispatch < 833 then
                    if dispatch < 825 then
                        if dispatch < 821 then
                            if dispatch < 819 then
                                v63 = true
                                dispatch = 819
                            elseif dispatch < 820 then
                                v62.shear = v63
                                v62.fuel = u4288:GetFuelPercentage()
                                v62.autoflapsT = u5817._afHudT
                                dispatch = if not (v31 < u4111:GetEngineCount()) then 821 else 820
                            else
                                v62.engine = "fail"
                                dispatch = 831
                            end
                        elseif dispatch < 823 then
                            if dispatch < 822 then
                                dispatch = if not u4111:IsStarting() then 825 else 822
                            else
                                v63 = string.lower
                                v64 = u4111:GetStartState()
                                dispatch = if v64 then 824 else 823
                            end
                        elseif dispatch < 824 then
                            v64 = "start"
                            dispatch = 824
                        else
                            v62.engine = v63(v64)
                            dispatch = 831
                        end
                    elseif dispatch < 829 then
                        if dispatch < 827 then
                            dispatch = if dispatch < 826 then
                                if not u4111:IsRunning() then 830 else 826
                            else
                                if not u4111:IsCombusting() then 828 else 827
                        else
                            v63 = if dispatch < 828 then "run" else "out"
                            dispatch = 829
                        end
                    elseif dispatch < 831 then
                        if dispatch < 830 then
                            v62.engine = v63
                        else
                            v62.engine = "off"
                        end

                        dispatch = 831
                    elseif dispatch < 832 then
                        dispatch = if not u7567 then 833 else 832
                    else
                        v62.flaps = u5249 * u7567
                        v62.flapsset = u5205 * u7567
                        v62.flapstops = u7603
                        dispatch = 833
                    end
                elseif dispatch < 840 then
                    if dispatch < 836 then
                        if dispatch < 834 then
                            dispatch = if not u4481.GetBrake then 835 else 834
                        elseif dispatch < 835 then
                            v63 = u4481:GetBrake()
                            dispatch = if v63 then 836 else 835
                        else
                            v63 = nil
                            dispatch = 836
                        end
                    elseif dispatch < 838 then
                        if dispatch < 837 then
                            v62.brake = v63
                            dispatch = if not u4481.IsParkingBrake then 838 else 837
                        else
                            v63 = u4481:IsParkingBrake()
                            dispatch = if v63 then 839 else 838
                        end
                    elseif dispatch < 839 then
                        v63 = nil
                        dispatch = 839
                    else
                        v62.parked = v63
                        v62.dump = nil
                        v62.flapover = false
                        v62.ice = 0
                        v62.icelevel = 0
                        v63, v64 = u5051:GetFlightTime()
                        v62.flight = v63
                        v62.airborne = v64
                        dispatch = if not u4481.GetDeployFraction then 841 else 840
                    end
                elseif dispatch < 844 then
                    if dispatch < 842 then
                        if dispatch < 841 then
                            v65 = u4481:GetDeployFraction()
                            dispatch = if v65 then 842 else 841
                        else
                            v65 = nil
                            dispatch = 842
                        end
                    elseif dispatch < 843 then
                        v62.gear = v65
                        v62.geardown = u5817.gearDown
                        dispatch = if not u4815:HasSpoilers() then 844 else 843
                    else
                        v65 = u5341
                        dispatch = if v65 then 845 else 844
                    end
                elseif dispatch < 846 then
                    if dispatch < 845 then
                        v65 = nil
                        dispatch = 845
                    else
                        v62.spoiler = v65
                        v62.spoilerarm = u5565
                        v62.groundspoil = u5609
                        dispatch = if not u4815:HasAirbrake() then 847 else 846
                    end
                elseif dispatch < 847 then
                    v65 = u5433
                    dispatch = if v65 then 848 else 847
                else
                    v65 = nil
                    dispatch = 848
                end
            elseif dispatch < 912 then
                if dispatch < 882 then
                    if dispatch < 863 then
                        if dispatch < 855 then
                            if dispatch < 851 then
                                if dispatch < 849 then
                                    v62.airbrake = v65
                                    dispatch = if not HasReverse then 850 else 849
                                elseif dispatch < 850 then
                                    v65 = u5653
                                    dispatch = if v65 then 851 else 850
                                else
                                    v65 = nil
                                    dispatch = 851
                                end
                            elseif dispatch < 853 then
                                if dispatch < 852 then
                                    v62.reverse = v65
                                    v62.hasreverse = HasReverse
                                    dispatch = if not u4111.IsTurboprop then 864 else 852
                                else
                                    dispatch = if not u4111:IsTurboprop() then 864 else 853
                                end
                            elseif dispatch < 854 then
                                v63 = u4111:GetTorqueFraction()
                                dispatch = if not v63 then 855 else 854
                            else
                                v65 = v63 * 100
                                dispatch = if v65 then 856 else 855
                            end
                        elseif dispatch < 859 then
                            if dispatch < 857 then
                                if dispatch < 856 then
                                    v65 = nil
                                    dispatch = 856
                                else
                                    v62.tq = v65
                                    v62.itt = u4111:GetITT()
                                    v63 = u4111:GetNgFraction()
                                    dispatch = if not v63 then 858 else 857
                                end
                            elseif dispatch < 858 then
                                v65 = v63 * 100
                                dispatch = if v65 then 859 else 858
                            else
                                v65 = nil
                                dispatch = 859
                            end
                        elseif dispatch < 861 then
                            if dispatch < 860 then
                                v62.ng = v65
                                dispatch = if not u4111:IsStarting() then 861 else 860
                            else
                                v65 = 1000
                                dispatch = 863
                            end
                        elseif dispatch < 862 then
                            v65 = u7860.TURBINE_ITT_MAX
                            dispatch = if v65 then 863 else 862
                        else
                            v65 = 805
                            dispatch = 863
                        end
                    elseif dispatch < 870 then
                        if dispatch < 866 then
                            if dispatch < 864 then
                                v62.ittmax = v65
                                dispatch = 865
                            elseif dispatch < 865 then
                                v62.tq = nil
                                v62.itt = nil
                                v62.ng = nil
                                v62.ittmax = nil
                                dispatch = 865
                            else
                                dispatch = if not u4111.GetEngineStates then 869 else 866
                            end
                        elseif dispatch < 868 then
                            if dispatch < 867 then
                                v65 = u4111
                                v68 = v62.engines
                                dispatch = if v68 then 868 else 867
                            else
                                v68 = {}
                                dispatch = 868
                            end
                        elseif dispatch < 869 then
                            v65 = v65:GetEngineStates(v68)
                            dispatch = if v65 then 870 else 869
                        else
                            v65 = nil
                            dispatch = 870
                        end
                    elseif dispatch < 878 then
                        if dispatch < 872 then
                            if dispatch < 871 then
                                v62.engines = v65
                                v62.rwynum = nil
                                v62.rwyhdg = nil
                                dispatch = if v64 then 878 else 871
                            else
                                v61 = u5083:IsOnRunway(a2.Position, (u4021:GetSpanStation()))
                                dispatch = if not v61 then 878 else 872
                            end
                        elseif dispatch < 877 then
                            v65 = nil
                            v67 = nil
                            local dispatchExit6 = nil

                            for i8, i52 in ipairs(v61.ends) do
                                local dispatch7 = 873

                                while true do
                                    if dispatch7 < 874 then
                                        v60 = i52.cf.LookVector:Dot(v53)
                                        dispatch7 = if not v67 then 875 else 874
                                    else
                                        if not (dispatch7 < 875) then
                                            v65 = i52
                                            v67 = v60
                                            break
                                        end

                                        if not (v67 < v60) then
                                            break
                                        else
                                            dispatch7 = 875
                                        end
                                    end
                                end

                                if dispatchExit6 then
                                    break
                                end
                            end

                            dispatch = 877
                        else
                            v67 = v65.cf.LookVector
                            v62.rwynum = v65.number
                            v62.rwyhdg = ((math.deg((math.atan2(v67.X, -v67.Z)))) + 360)
                                % 360
                            dispatch = 878
                        end
                    elseif dispatch < 880 then
                        if dispatch < 879 then
                            v62.pitch = math.deg((math.asin((math.clamp(v53.Y, -1, 1)))))
                            v62.bank = math.deg((math.atan2(-CFrame_2.RightVector.Y, CFrame_2.UpVector.Y)))
                            dispatch = if not v56 then 880 else 879
                        else
                            v65 = math.deg((math.atan2(v4.X, -v4.Z)))
                            dispatch = if v65 then 881 else 880
                        end
                    elseif dispatch < 881 then
                        v65 = nil
                        dispatch = 881
                    else
                        v62.slip = v65
                        dispatch = if not v56 then 883 else 882
                    end
                elseif dispatch < 897 then
                    if dispatch < 889 then
                        if dispatch < 885 then
                            if dispatch < 883 then
                                v65 = v57
                                dispatch = if v65 then 884 else 883
                            elseif dispatch < 884 then
                                v65 = nil
                                dispatch = 884
                            else
                                v62.aoa = v65
                                v62.stallaoa = v54
                                v62.vs = u5817.verticalSpeed * 196.850394
                                v62.mode = u4035:GetFlightMode()
                                v62.modename = FlightMode.name(v62.mode)
                                v67 = v62.mode
                                dispatch = if not (FlightMode.FBW <= v67) then 886 else 885
                            end
                        elseif dispatch < 887 then
                            if dispatch < 886 then
                                v65 = "NORMAL"
                                dispatch = 889
                            else
                                v67 = v62.mode
                                dispatch = if not (FlightMode.ENVELOPE <= v67) then 888 else 887
                            end
                        else
                            v65 = if dispatch < 888 then "ALTN" else "DIRECT"
                            dispatch = 889
                        end
                    elseif dispatch < 893 then
                        if dispatch < 891 then
                            if dispatch < 890 then
                                v62.law = v65
                                v62.bankprot = FlightMode.bankProtect(v62.mode)
                                v65 = false
                                dispatch = if u0.mouseController == nil then 891 else 890
                            else
                                v65 = u0.mouseController:IsStickLocked()
                                dispatch = 891
                            end
                        elseif dispatch < 892 then
                            v62.sticklock = v65
                            v62.al = u5817.autoland.status
                            v62.nav = nil
                            dispatch = if not (30 < u5817.groundSpeed) then 894 else 892
                        else
                            dispatch = if not (v33.Z < 0) then 894 else 893
                        end
                    elseif dispatch < 895 then
                        if dispatch < 894 then
                            v65 = Vector2.new(math.deg((math.atan2(v33.X, -v33.Z))), (math.deg((math.atan2(v33.Y, -v33.Z)))))
                            dispatch = if v65 then 895 else 894
                        else
                            v65 = nil
                            dispatch = 895
                        end
                    elseif dispatch < 896 then
                        v62.fpv = v65
                        dispatch = if not (v2 < 999) then 897 else 896
                    else
                        v64 = v2
                        dispatch = if v64 then 898 else 897
                    end
                elseif dispatch < 904 then
                    if dispatch < 900 then
                        if dispatch < 898 then
                            v64 = (1 / 0)
                            dispatch = 898
                        elseif dispatch < 899 then
                            dispatch = if not (v64 < 999) then 900 else 899
                        else
                            v65 = v64 / v58 * 3.28084
                            dispatch = if v65 then 901 else 900
                        end
                    elseif dispatch < 902 then
                        if dispatch < 901 then
                            v65 = nil
                            dispatch = 901
                        else
                            v62.radalt = v65
                            dispatch = if not u5083:IsActive() then 916 else 902
                        end
                    elseif dispatch < 903 then
                        v64 = u5083:GetDev()
                        v65 = v62.ils
                        dispatch = if v65 then 904 else 903
                    else
                        v65 = {}
                        dispatch = 904
                    end
                elseif dispatch < 908 then
                    if dispatch < 906 then
                        if dispatch < 905 then
                            v62.ils = v65
                            v62.ils.loc = v64.locDots
                            v65 = v62.ils
                            dispatch = if not v64.gsUsable then 906 else 905
                        else
                            v67 = v64.gsDots
                            dispatch = if v67 then 907 else 906
                        end
                    elseif dispatch < 907 then
                        v67 = nil
                        dispatch = 907
                    else
                        v65.gs = v67
                        v62.ils.locPegged = v64.locPegged
                        v62.ils.gsPegged = v64.gsPegged
                        v65 = v62.ils
                        dispatch = if not v64.number then 911 else 908
                    end
                elseif dispatch < 910 then
                    if dispatch < 909 then
                        v68 = tostring(v64.number)
                        v69 = v64.side
                        dispatch = if v69 then 910 else 909
                    else
                        v69 = ""
                        dispatch = 910
                    end
                elseif dispatch < 911 then
                    v67 = v68 .. v69
                    dispatch = if v67 then 912 else 911
                else
                    v67 = nil
                    dispatch = 912
                end
            elseif dispatch < 942 then
                if dispatch < 927 then
                    if dispatch < 919 then
                        if dispatch < 915 then
                            if dispatch < 913 then
                                v65.rwy = v67
                                v65 = v62.ils
                                dispatch = if not v64.distance then 914 else 913
                            elseif dispatch < 914 then
                                v67 = v64.distance / v58
                                dispatch = if v67 then 915 else 914
                            else
                                v67 = nil
                                dispatch = 915
                            end
                        elseif dispatch < 917 then
                            if dispatch < 916 then
                                v65.dist = v67
                            else
                                v62.ils = nil
                            end

                            dispatch = 917
                        elseif dispatch < 918 then
                            debug.profileend()

                            v63 = u4540
                            v65 = (u4111:GetMaxRPM()) * u7860.ENGINE_MAX_RPM
                            dispatch = if not u4111:IsTurboprop() then 919 else 918
                        else
                            v68 = u4111:GetNgFraction()
                            dispatch = if v68 then 922 else 919
                        end
                    elseif dispatch < 923 then
                        if dispatch < 921 then
                            if dispatch < 920 then
                                dispatch = if not u4111:IsPropDriven() then 921 else 920
                            else
                                v68 = u4111:GetMaxRPM()
                                dispatch = if v68 then 922 else 921
                            end
                        elseif dispatch < 922 then
                            v68 = u4111:GetN2Fraction()
                            dispatch = 922
                        else
                            v67 = v68 * u7860.ENGINE_MAX_RPM
                            v68 = u7860.ENGINE_MAX_RPM
                            v69 = u5817.throttle
                            v70 = u5817.verticalSpeed
                            v71 = Magnitude_3
                            v72 = v55
                            v73 = v52
                            v74 = v33
                            v75 = v1
                            dispatch = if not u4111:IsPropDriven() then 924 else 923
                        end
                    elseif dispatch < 925 then
                        if dispatch < 924 then
                            v76 = u4111:GetOutputFraction()
                            dispatch = if v76 then 925 else 924
                        else
                            v76 = nil
                            dispatch = 925
                        end
                    elseif dispatch < 926 then
                        v78 = u4111:IsCombusting()
                        dispatch = if v78 then 927 else 926
                    else
                        v78 = u4111:IsStarting()
                        dispatch = 927
                    end
                elseif dispatch < 934 then
                    if dispatch < 930 then
                        if dispatch < 928 then
                            v63:Update(v65, v67, v68, v69, v70, v71, v72, v73, v74, v75, v76, v78, (u4111:GetEngineStates(u4540.engineStatesBuf)))

                            dispatch = if not u4035._dbg then 929 else 928
                        elseif dispatch < 929 then
                            v58 = u4035._dbg.gNow
                            dispatch = if v58 then 930 else 929
                        else
                            v58 = 1
                            dispatch = 930
                        end
                    elseif dispatch < 932 then
                        if dispatch < 931 then
                            v63 = u4540
                            v65 = u0.mouseController
                            dispatch = if not v65 then 934 else 931
                        else
                            dispatch = if u0.mouseController._cockpit == true then 933 else 932
                        end
                    else
                        v65 = not (dispatch < 933)
                        dispatch = 934
                    end
                elseif dispatch < 938 then
                    if dispatch < 936 then
                        if dispatch < 935 then
                            v63:SetFirstPerson(v65)

                            v63 = u4540
                            v70 = u7860.G_LIMIT_PITCH
                            dispatch = if v70 then 936 else 935
                        else
                            v70 = 6
                            dispatch = 936
                        end
                    elseif dispatch < 937 then
                        v63:UpdateAirflow(v1, v20, v19, v58, v70)

                        dispatch = if not u4540.UpdateMechanical then 944 else 937
                    else
                        v63 = u4540
                        v65 = v1
                        dispatch = if not HasReverse then 939 else 938
                    end
                elseif dispatch < 940 then
                    if dispatch < 939 then
                        v67 = u5653
                        dispatch = if v67 then 940 else 939
                    else
                        v67 = 0
                        dispatch = 940
                    end
                elseif dispatch < 941 then
                    v68 = u5521
                    v69 = u4111:GetN1Fraction()
                    v70 = u4111:GetMaxRPM()
                    dispatch = if not u4481.GetDeployFraction then 942 else 941
                else
                    v71 = u4481:GetDeployFraction()
                    dispatch = if v71 then 943 else 942
                end
            elseif dispatch < 957 then
                if dispatch < 949 then
                    if dispatch < 945 then
                        if dispatch < 943 then
                            v71 = nil
                            dispatch = 943
                        elseif dispatch < 944 then
                            v63:UpdateMechanical(v65, v67, v68, v69, v70, v71, u5249)

                            dispatch = 944
                        else
                            v57 = u5817._contrail
                            dispatch = if v57 then 946 else 945
                        end
                    elseif dispatch < 947 then
                        if dispatch < 946 then
                            v57 = {}
                            dispatch = 946
                        else
                            u5817._contrail = v57
                            v57.tasMS = v13
                            v57.loadFactor = v58
                            v64 = u7860.KG_PER_MASS_UNIT
                            dispatch = if v64 then 948 else 947
                        end
                    elseif dispatch < 948 then
                        v64 = 21.952
                        dispatch = 948
                    else
                        v57.massKg = Mass * v64
                        v57.altitudeM = Y / u7860.STUDS_PER_METER
                        v57.flaps = u4021:GetFlaps() or 0

                        u4657:Update(v1)

                        v56 = not v50
                        dispatch = if v56 then 954 else 949
                    end
                elseif dispatch < 953 then
                    if dispatch < 951 then
                        dispatch = if dispatch < 950 then
                            if not u5083 then 954 else 950
                        else
                            if not u5083.IsOnRunway then 954 else 951
                    elseif dispatch < 952 then
                        dispatch = if u5083:IsOnRunway(a2.Position, (u4021:GetSpanStation())) ~= nil then
                            953
                        else
                            952
                    else
                        v56 = false
                        dispatch = 954
                    end
                elseif dispatch < 955 then
                    if dispatch < 954 then
                        v56 = true
                        dispatch = 954
                    else
                        u4716:Update(
                            v1,
                            u4111:IsRunning(),
                            u5817.throttle,
                            (u4111:GetMaxRPM()) * u7860.ENGINE_MAX_RPM,
                            v56,
                            {
                                gearDown = u5817.gearDown,
                                altitudeFt = a2.Position.Y / u7860.STUDS_PER_METER * 3.28084,
                            }
                        )

                        v56 = {}
                        table.insert(v56, (FlightMode.name((u4035:GetFlightMode()))))

                        dispatch = if not u4079:HoldsSpeed() then 956 else 955
                    end
                elseif dispatch < 956 then
                    table.insert(v56, "AT")

                    dispatch = 956
                else
                    dispatch = if not u5817.autoland:IsActive() then 960 else 957
                end
            elseif dispatch < 964 then
                if dispatch < 960 then
                    if dispatch < 958 then
                        v65 = u5817.autoland.status.mode
                        dispatch = if v65 then 959 else 958
                    elseif dispatch < 959 then
                        v65 = "LAND"
                        dispatch = 959
                    else
                        table.insert(v56, v65)

                        dispatch = 960
                    end
                elseif dispatch < 962 then
                    if dispatch < 961 then
                        dispatch = if not (u5249 > 0.01) then 962 else 961
                    else
                        table.insert(v56, (string.format("FLAP %.0f%%", u5249 * 100)))

                        dispatch = 962
                    end
                elseif dispatch < 963 then
                    dispatch = if not u4716:IsNavLightsEnabled() then 964 else 963
                else
                    table.insert(v56, "NAV")

                    dispatch = 964
                end
            elseif dispatch < 968 then
                if dispatch < 966 then
                    if dispatch < 965 then
                        dispatch = if not u4716:IsStrobesEnabled() then 966 else 965
                    else
                        table.insert(v56, "STRB")

                        dispatch = 966
                    end
                elseif dispatch < 967 then
                    dispatch = if not u4716:IsLandingLightsEnabled() then 968 else 967
                else
                    table.insert(v56, "LAND")

                    dispatch = 968
                end
            elseif not (dispatch < 970) then
                if not (dispatch < 971) then
                    v63.Text = v64
                    return
                end

                v64 = ""
                dispatch = 971
            elseif dispatch < 969 then
                v63 = u6279
                dispatch = if not (#v56 > 0) then 970 else 969
            else
                v64 = table.concat(v56, "   ")
                dispatch = if v64 then 971 else 970
            end
        end
    end

    local u3785 = os.clock()

    CC:NewConnection(
        "controllers",
        "plane",
        RunService.PreSimulation:Connect(function(a1) -- Line: 3404; upvalues: u3785 (ref), update (val)
            u3785 = os.clock()
            debug.profilebegin("Plane.update")
            update(a1)
            debug.profileend()
        end),
        true
    )

    local v71 = RunService
    pcall(RunService.UnbindFromRenderStep, v71, "PlaneHiRender")

    RunService:BindToRenderStep(
        "PlaneHiRender",
        Enum.RenderPriority.Camera.Value - 3,
        function(a1)
            -- Line: 3412
            -- upvalues: a2 (val), u3785 (ref), u0 (upval), u5817 (val), u4815 (val), u5249 (ref), propRPMOf (val)
            -- upvalues: u4598 (val), u7530 (val), u4775 (val)
            if a2:IsDescendantOf(workspace) and not (1 < os.clock() - u3785) then
                debug.profilebegin("Plane.render")

                local v1 = math.clamp(a1 or 0, 0, 0.1)

                if u5817._cmdP then
                    u4815:Update(u5817._cmdP, u5817._cmdR, u5817._cmdY, u5249, propRPMOf, v1)
                end

                u4815:Render()

                if u0.cameraShake and u5817._vneFraction and v1 > 0 then
                    u0.cameraShake:UpdateHeadInertia(a2, v1)
                    u0.cameraShake:UpdateExternalSway(a2, v1, u5817._vneFraction)
                end

                if u5817._contrail and v1 > 0 then
                    u4598:Update(v1, u5817._contrail)
                end

                local CFrame_2 = a2.CFrame
                local LookVector = CFrame_2.LookVector
                u7530.pitch = math.deg((math.asin((math.clamp(LookVector.Y, -1, 1)))))
                u7530.bank = math.deg((math.atan2(-CFrame_2.RightVector.Y, CFrame_2.UpVector.Y)))
                u7530.heading = (math.deg((math.atan2(LookVector.X, -LookVector.Z)))
                    + 360)
                    % 360

                if u7530.fpv then
                    local v2 = CFrame_2:VectorToObjectSpace(a2.AssemblyLinearVelocity)

                    if v2.Z < 0 then
                        u7530.fpv = Vector2.new(math.deg((math.atan2(v2.X, -v2.Z))), (math.deg((math.atan2(v2.Y, -v2.Z)))))
                    end
                end

                u4775:Render()
                debug.profileend()

                return
            end

            warn(("[PlaneHi] stopping: %s"):format(if not a2:IsDescendantOf(workspace) then "aircraft removed" else "update stopped"))
            u0:Stop()
        end
    )

    function u0._teardown()
        -- Line: 3451
        -- upvalues: UnattendedEngine (upval), a2 (val), u4111 (val), CC (upval), RunService (upval), u5946 (val)
        -- upvalues: u2682 (ref), u5817 (val), a2 (val), u0 (upval), u2455 (val), u4540 (val), u4598 (val), u4657 (val)
        -- upvalues: u5903 (ref), u5115 (ref), u5083 (val), u5051 (val), u4815 (val), u4481 (val), ScreenGui (val)
        -- upvalues: u4775 (val), u4347 (val), flightdeck (upval), u4021 (val), u4229 (val)
        pcall(function() -- Line: 3453; upvalues: UnattendedEngine (upval), a2 (upval), u4111 (upval)
            UnattendedEngine.push(a2.Parent, u4111:GetIdleBurnRate(), true)
        end)

        CC:TerminateDirConnections("controllers")

        local v1 = RunService
        pcall(RunService.UnbindFromRenderStep, v1, "PlaneHiRender")

        for i, v in ipairs(u5946) do
            v:Disconnect()
        end

        table.clear(u5946)

        if u2682 then
            u2682:Disconnect()

            u2682 = nil
        end

        if u5817.autoland then
            pcall(u5817.autoland.Destroy, u5817.autoland)
        end

        if u5817.surgeFx and u5817.surgeFx.Destroy then
            pcall(u5817.surgeFx.Destroy, u5817.surgeFx)
        end

        local AeroForce = a2:FindFirstChild("AeroForce")

        if AeroForce then
            AeroForce.Force = Vector3.new(0, 0, 0)
        end

        local AeroTorque = a2:FindFirstChild("AeroTorque")

        if AeroTorque then
            AeroTorque.Torque = Vector3.new(0, 0, 0)
        end

        local forces = a2:FindFirstChild("forces")

        if forces then
            for i2, i3 in ipairs(forces:GetChildren()) do
                if i3:IsA("VectorForce") then
                    i3.Force = Vector3.new(0, 0, 0)
                end

                if i3:IsA("Torque") then
                    i3.Torque = Vector3.new(0, 0, 0)
                end

                if i3:IsA("AngularVelocity") then
                    i3.AngularVelocity = Vector3.new(0, 0, 0)
                end
            end
        end

        local ThrustForce = a2:FindFirstChild("ThrustForce")

        if ThrustForce then
            ThrustForce.Force = Vector3.new(0, 0, 0)
        end

        if u0._netRep then
            pcall(u0._netRep.Destroy, u0._netRep)
        end

        u4111:SetOn(false)

        if u2455.Value then
            u2455.Value = false
        end

        u4540:Cleanup()
        u4598:Destroy()
        u4657:Destroy()

        if not u5903 then
            if u5115 then
                u5115:Destroy()
            end

            u5083:Destroy()
            u5051:Destroy()
            u4815:Destroy()

            if u4481.Destroy then
                pcall(u4481.Destroy, u4481)
            end
        end

        if ScreenGui then
            ScreenGui:Destroy()
        end

        u4775:Destroy()
        u4347:Destroy()
        flightdeck.detach(a2.Parent)

        local _shared = shared
        local _shared_2 = shared
        _shared.cyclePlaneLaw = nil
        _shared_2.planeLaw = nil

        u4021:Destroy()
        u4229:Destroy()

        if u0.cameraShake then
            u0.cameraShake:Destroy()

            u0.cameraShake = nil
        end

        if u0.mouseController then
            u0.mouseController:Stop()

            u0.mouseController = nil
        end
    end
end

function u0.Stop(a1) -- Line: 3520; upvalues: u0 (val), CC (val), RunService (val), CrashCam (val)
    u0._gen = (u0._gen or 0) + 1
    local _teardown = u0._teardown
    u0._teardown = nil
    u0.crash = nil
    u0.stopWreckAero = nil

    if _teardown then
        local success, err = pcall(_teardown)

        if not success then
            warn("[PlaneHi] Stop: " .. tostring(err))
        end
    end

    CC:TerminateDirConnections("controllers")
    pcall(RunService.UnbindFromRenderStep, RunService, "PlaneHiRender")
    CrashCam.stop()

    if u0._crashConn then
        u0._crashConn:Disconnect()

        u0._crashConn = nil
    end
end

return u0