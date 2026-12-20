-- Script path: game:GetService("ReplicatedStorage").PlaneHi.AircraftSpec
-- Decompile time: 354.08 ms

local fmt
local u0 = {GAME_FUEL_TIME_SCALE = 8}
local RigConversion = require((game:GetService("ReplicatedStorage")):WaitForChild("RigConversion"))
local CleanRigging = RigConversion.Scales.CleanRigging
local u15 = {
    light_single = {
        persona = "ga",
        stall = "gentle",
        alpha0 = -3,
        vh = 0.7,
        vv = 0.04,
        cd0w = 0.013,
        crew = 90,
        fine = 6,
        flapDCL = 0.5,
        flapCD = 0.035,
        flapShift = 3,
        retract = false,
        tc = 0.15,
        korn = 0.87,
        sweep = 0,
        ewd = 2,
        clmax = {1.3, 2},
        ws = {45, 130},
        radii = {0.2, 0.32, 0.33},
        g = {3.8, -1.52},
    },
    light_twin = {
        persona = "ga",
        stall = "moderate",
        alpha0 = -2.5,
        vh = 0.8,
        vv = 0.07,
        cd0w = 0.012,
        crew = 90,
        fine = 7,
        flapDCL = 0.45,
        flapCD = 0.03,
        flapShift = 3,
        retract = true,
        tc = 0.15,
        korn = 0.87,
        sweep = 0,
        ewd = 2,
        clmax = {1.1, 2},
        ws = {90, 200},
        radii = {0.37, 0.27, 0.46},
        g = {3.8, -1.52},
    },
    turboprop = {
        persona = "ga",
        stall = "moderate",
        alpha0 = -3,
        vh = 0.9,
        vv = 0.08,
        cd0w = 0.012,
        crew = 180,
        fine = 7,
        flapDCL = 0.7,
        flapCD = 0.04,
        flapShift = 4,
        retract = true,
        tc = 0.15,
        korn = 0.87,
        sweep = 0,
        ewd = 2,
        clmax = {1.3, 2},
        ws = {120, 300},
        radii = {0.3, 0.36, 0.44},
        g = {3.1, -1.24},
    },
    uav_longwing = {
        persona = "ga",
        stall = "sharp",
        alpha0 = -4,
        vh = 0.45,
        vv = 0.03,
        cd0w = 0.011,
        crew = 0,
        fine = 9,
        flapDCL = 0.3,
        flapCD = 0.02,
        flapShift = 2,
        retract = false,
        tc = 0.14,
        korn = 0.87,
        sweep = 0,
        ewd = 2,
        clmax = {1.3, 2.1},
        ws = {40, 120},
        radii = {0.28, 0.32, 0.4},
        g = {3.8, -1.5},
    },
    glider = {
        persona = "ga",
        stall = "moderate",
        alpha0 = -4,
        vh = 0.5,
        vv = 0.02,
        cd0w = 0.008,
        crew = 90,
        fine = 10,
        flapDCL = 0.3,
        flapCD = 0.02,
        flapShift = 2,
        retract = false,
        tc = 0.14,
        korn = 0.87,
        sweep = 0,
        ewd = 2,
        clmax = {1.2, 1.8},
        ws = {25, 60},
        radii = {0.28, 0.3, 0.38},
        g = {5.3, -2.65},
    },
    bizjet = {
        persona = "airliner",
        stall = "sharp",
        alpha0 = -2,
        vh = 0.75,
        vv = 0.08,
        cd0w = 0.01,
        crew = 180,
        fine = 8,
        flapDCL = 0.7,
        flapCD = 0.035,
        flapShift = 3,
        retract = true,
        reverser = true,
        tsfc = 46,
        tc = 0.11,
        korn = 0.95,
        sweep = 25,
        ewd = 2,
        clmax = {1.2, 1.8},
        ws = {250, 500},
        radii = {0.29, 0.31, 0.42},
        g = {2.5, -1},
    },
    airliner = {
        persona = "airliner",
        stall = "moderate",
        alpha0 = -2.5,
        vh = 1,
        vv = 0.09,
        cd0w = 0.011,
        crew = 180,
        fine = 10,
        flapDCL = 1.1,
        flapCD = 0.05,
        flapShift = 4,
        retract = true,
        reverser = true,
        tsfc = 36,
        tc = 0.11,
        korn = 0.95,
        sweep = 25,
        ewd = 2,
        clmax = {1.2, 1.7},
        ws = {400, 750},
        radii = {0.31, 0.36, 0.47},
        g = {2.5, -1},
    },
    trainer_jet = {
        persona = "fighter",
        stall = "moderate",
        alpha0 = -1.5,
        vh = 0.5,
        vv = 0.06,
        cd0w = 0.011,
        crew = 180,
        fine = 8,
        flapDCL = 0.5,
        flapCD = 0.03,
        flapShift = 3,
        retract = true,
        reverser = false,
        tsfc = 70,
        tc = 0.1,
        korn = 0.87,
        sweep = 10,
        ewd = 1.8,
        clmax = {1, 1.8},
        ws = {200, 450},
        radii = {0.27, 0.35, 0.45},
        g = {7, -3},
    },
    fighter = {
        persona = "fighter",
        stall = "moderate",
        alpha0 = -1,
        vh = 0.4,
        vv = 0.07,
        cd0w = 0.01,
        crew = 100,
        fine = 8,
        flapDCL = 0.35,
        flapCD = 0.025,
        flapShift = 2,
        retract = true,
        reverser = false,
        tsfc = 84,
        tc = 0.05,
        korn = 0.87,
        sweep = 30,
        ewd = 1.4,
        clmax = {0.9, 1.8},
        ws = {250, 700},
        radii = {0.25, 0.4, 0.52},
        g = {7.5, -3},
    },
    fighter_lex = {
        persona = "fighter",
        stall = "fighter_lex",
        alpha0 = -1,
        vh = 0.4,
        vv = 0.07,
        cd0w = 0.01,
        crew = 100,
        fine = 8,
        flapDCL = 0.35,
        flapCD = 0.025,
        flapShift = 2,
        retract = true,
        reverser = false,
        tsfc = 84,
        stallAlpha = 35,
        tc = 0.05,
        korn = 0.87,
        sweep = 20,
        ewd = 1.4,
        clmax = {1.2, 2.2},
        ws = {250, 700},
        radii = {0.25, 0.47, 0.58},
        g = {7.5, -3},
    },
}
local u156 = {
    piston = {flat = "prop", sfc = 0.27, fuelKgL = 0.72, rpm = 2700},
    turboprop = {flat = "prop", sfc = 0.33, fuelKgL = 0.8, rpm = 2000},
    jet = {flat = "jet", sfcAB = 194, fuelKgL = 0.8},
}
local u160 = {
    gentle = {{3, 0.93}, {7, 0.8}, {12, 0.66}},
    moderate = {{2.5, 0.86}, {6, 0.72}, {11, 0.6}},
    sharp = {{1.5, 0.74}, {5, 0.62}, {10, 0.55}},
    fighter_lex = {{8, 0.93}, {18, 0.78}, {30, 0.6}},
}
local u201 = {
    CS_FULL_SPEED = 12,
    CS_RAMP_UP = 12,
    CS_RAMP_DOWN = 14,
    PITCH_CLAMP = 1,
    ROLL_CLAMP = 1,
    YAW_CLAMP = 1,
    MANUAL_PITCH_GAIN = 1,
    MANUAL_ROLL_GAIN = 1,
    MANUAL_YAW_GAIN = 1,
    COORD_RUDDER_GAIN = 0.1,
    MOUSE_SENSITIVITY = 0.4,
    MOUSE_CURVE = 1.35,
    BASE_PITCH_GAIN = 1,
    BASE_ROLL_GAIN = 1,
    GAIN_MULT = 1,
    MOUSE_PITCH_GAIN_MULTIPLIER = 1,
    MOUSE_ROLL_GAIN_MULTIPLIER = 1,
    YOKE_PITCH_SCALE = 1,
    YOKE_SENSITIVITY = 1,
    YOKE_COORD_GAIN = 0.6,
    YOKE_RETURN_SPEED = 0,
    MOUSE_AIM_ENABLED = true,
    AUTO_LEVEL_STRENGTH = 1.5,
    MAX_ANG_ACCEL = 8,
    INCIDENCE_CLAMP = 0.45,
    RATE_REF_MIN_SPEED = 30,
    STALL_STATIC_MULT = 0.25,
    STALL_DROP_BIAS = 0.04,
    SPIN_FULL_DEPTH = 12,
    FUSELAGE_CRITICAL_THRESHOLD = 0.2,
    ENGINE_MAX_RPM = 200,
    CAMERA_SMOOTH_SPEED = 5,
    NORMAL_FOV = 40,
    ZOOM_FOV = 20,
    ZOOM_SPEED = 4,
    FIRST_PERSON_KEY = Enum.KeyCode.V,
    COCKPIT_VIEW_FOV = 40,
    SURFACE_ELEVATOR_DEG = 25,
    SURFACE_AILERON_DEG = 20,
    SURFACE_RUDDER_DEG = 25,
}
local u242 = {AIM_DEADZONE_DEG = 0.05, AIM_KEY_ROLL_RATE = 3, AIM_ROLL_RELEASE_STOP = 0.6, CS_BLOWDOWN_ELEV = 2}
local u243 = {
    {aoa = -90, cl = 0},
    {aoa = -25, cl = -0.8},
    {aoa = 0, cl = 0},
    {aoa = 25, cl = 0.8},
    {aoa = 90, cl = 0},
}
u0.DEAD_KEYS = {
    "PROP_PITCH_SPEED",
    "STALL_CONTROL_AUTHORITY",
    "STALL_AUTHORITY_MIN",
    "STALL_AILERON_AUTHORITY",
    "ENGINE_AB_HEAT_MULT",
    "STALL_ELEVATOR_AUTHORITY",
    "STALL_ELEVATOR_RECOVERY",
    "SPIN_YAW_COUPLING",
    "FLAPS_PITCH_MOMENT",
    "FLAPS_MOMENT_REF_SPEED",
    "TURN_SPEED_PITCH",
    "TURN_SPEED_ROLL",
    "TURN_SPEED_YAW",
    "STEERING_CURVE",
    "ANGULAR_DRAG_PITCH",
    "ANGULAR_DRAG_ROLL",
    "ANGULAR_DRAG_YAW",
    "G_LIMIT",
    "FLIGHT_MODEL",
    "COLLECTIVE_MAX",
    "COLLECTIVE_MIN",
    "COLLECTIVE_RATE",
    "CYCLIC_AUTHORITY",
    "CYCLIC_DAMPING",
    "CYCLIC_TILT_ANGLE",
    "GRAVITY",
    "STUDS_PER_METER",
    "KG_PER_MASS_UNIT",
}
local u278 = {
    Identity = {class = "string", name = "string", based_on = "string"},
    Geometry = {
        wingspan_m = "number",
        wing_area_m2 = "number",
        length_m = "number",
        sweep_deg = "number",
        taper_ratio = "number",
        dihedral_deg = "number",
        htail_area_m2 = "number",
        vtail_area_m2 = "number",
        tail_type = "string",
        fuselage_diameter_m = "number",
        max_cross_section_m2 = "number",
    },
    Mass = {
        empty_kg = "number",
        mtow_kg = "number",
        fuel_capacity_l = "number",
        crew_kg = "number",
        payload_kg = "number",
        static_margin_m = "number",
        static_margin_net_pct = "number",
        static_margin_pct_mac = "number",
        radii_of_gyration = "table",
    },
    Performance = {
        stall_clean_kt = "number",
        stall_landing_kt = "number",
        max_level_kt = "number",
        max_level_alt_m = "number",
        vne_kt = "number",
        ceiling_m = "number",
        g_max = "number",
        g_min = "number",
        cl_max_clean = "number",
        stall_alpha_deg = "number",
        stall_character = "string",
    },
    Powerplant = {
        type = "string",
        count = "number",
        power_hp = "number",
        power_kw = "number",
        thrust_kn = "number",
        afterburner_kn = "number",
        prop_diameter_m = "number",
        prop_rpm = "number",
        prop_constant_speed = "boolean",
        critical_altitude_m = "number",
        rotation = "string",
        sfc = "number",
        fuel_burn_scale = "number",
    },
    Systems = {
        flaps = "table",
        spoilers = "table",
        speedbrake = "table",
        thrust_reverser = "boolean",
        anti_skid = "boolean",
        retractable_gear = "boolean",
    },
    Controls = {
        elevator_deg = "number",
        aileron_deg = "number",
        rudder_deg = "number",
        personality = "string",
        bank_limit_deg = "number",
        fbw_default = "string",
        mouse_curve = "number",
        actuator_rate_dps = "number",
        roll_pb2v = "number",
    },
    View = {camera_offset_m = "table", cockpit_fov = "number"},
    Advanced = {
        lift_curve = "table",
        derivatives = "table",
        fuselage_cda_m2 = "table",
        wing_cd0 = "number",
        overrides = "table",
    },
}
local u288 = {
    {"Identity", "class"},
    {"Geometry", "wingspan_m"},
    {"Geometry", "wing_area_m2"},
    {"Geometry", "length_m"},
    {"Mass", "empty_kg"},
    {"Mass", "mtow_kg"},
    {"Mass", "fuel_capacity_l"},
    {"Performance", "stall_clean_kt"},
    {"Performance", "stall_landing_kt"},
    {"Performance", "max_level_kt"},
    {"Performance", "vne_kt"},
    {"Performance", "ceiling_m"},
    {"Performance", "g_max"},
    {"Performance", "g_min"},
    {"Powerplant", "type"},
    {"Powerplant", "count"},
}

local function levenshtein(a1, a2) -- Line: 202
    local v1, v2, v3, v4, v5
    local v6 = #a1
    local v7 = #a2
    local v8 = {}

    for i = 0, v7 do
        v8[i] = i
    end

    for j = 1, v6 do
        v5 = {[0] = j}

        for k = 1, v7 do
            v1 = if (a1:sub(j, j)) ~= a2:sub(k, k) then 1 else 0
            v2 = v8[k] + 1
            v3 = v5[k - 1] + 1
            v4 = v8[k - 1] + v1
            v5[k] = (math.min(v2, v3, v4))
        end

        v8 = v5
    end

    return v8[v7]
end

local function suggest(a1, a2) -- Line: 217; upvalues: levenshtein (val)
    local v1
    local v2 = nil
    local v3 = nil
    local v4 = a1

    for i, v in ipairs(a2) do
        v1 = levenshtein(v4:lower(), v:lower())

        if not v3 or v1 < v3 then
            v2 = v
            v3 = v1
        end
    end

    if v3 and v3 <= math.max(2, (math.floor(#v4 / 3))) then
        return v2
    end

    return nil
end

local function keysOf(a1) -- Line: 227
    local v1 = {}

    for k in pairs(a1) do
        table.insert(v1, k)
    end

    table.sort(v1)

    return v1
end

local function r(a1, a2) -- Line: 234
    local v1 = 10 ^ (a2 or 2)
    return math.floor(a1 * v1 + 0.5) / v1
end

local atmos = require((game:GetService("ReplicatedStorage")):WaitForChild("atmos"))

local function isa(a1) -- Line: 238; upvalues: atmos (val)
    return atmos.isa(a1)
end

local AeroLaws = require(script.Parent:WaitForChild("AeroLaws"))
local JetDrive = require(script.Parent:WaitForChild("JetDrive"))

local function pairsAt(a1, a2) -- Line: 248
    local v1, v2

    if a2 <= a1[1][1] then
        return a1[1][2]
    end

    local v3 = #a1 - 1

    for i = 1, v3 do
        v1 = a1[i]
        v2 = a1[i + 1]

        if a2 <= v2[1] then
            return v1[2] + (v2[2] - v1[2]) * (a2 - v1[1]) / (v2[1] - v1[1])
        end
    end

    return a1[#a1][2]
end

local function speedCurveAt(a1, a2) -- Line: 256; upvalues: pairsAt (val)
    if type(a1) == "table" and not (#a1 < 2) then
        local v1 = {}

        for i, v in ipairs(a1) do
            table.insert(
                v1,
                {v.speed, v.mult}
            )
        end

        return (pairsAt(v1, a2))
    end

    return 1
end

local function sampleCurve(a1, a2) -- Line: 262; upvalues: pairsAt (val)
    local v1 = {}

    for i, v in ipairs(a1) do
        table.insert(
            v1,
            {v.aoa, v.cl}
        )
    end

    return (pairsAt(v1, a2))
end

local function curvePeak(a1) -- Line: 267
    local aoa = nil
    local cl = (-1 / 0)

    for i, v in ipairs(a1) do
        if 0 < v.aoa and cl < v.cl then
            aoa = v.aoa
            cl = v.cl
        end
    end

    return aoa, cl
end

local u373 = {Aileron = "Ailerons", Wing = "Wings"}

local function findHull(a1) -- Line: 283
    if typeof(a1) == "string" then
        local _game = game

        for i in a1:gmatch("[^%.]+") do
            _game = _game and _game:FindFirstChild(i)
        end

        a1 = _game
    end

    if typeof(a1) ~= "Instance" then
        return nil
    end

    if a1.Name == "HullNode" then
        return a1
    end

    return a1:FindFirstChild("HullNode", true)
end

function u0.measureRig(a1) -- Line: 294; upvalues: RigConversion (val), u373 (val)
    local Attribute, Density, Name, tanks, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10
    local Parent = a1.Parent
    local v11 = RigConversion.RigStudsPerMeter(Parent)
    local v12 = game:GetService("RunService"):IsRunning()
        and Parent:GetAttribute(RigConversion.RIG_SCALE_ATTRIBUTE) ~= nil
    local v13 = v12 and RigConversion.WorldStudsPerMeter() or v11
    v12 = 1000 / v13 ^ 3
    local CFrame = a1.CFrame
    local v14 = {spmNow = v13, rigSpm = v11}
    v14.counts = {}
    v14.tanks = {}
    v14.parts = {}
    local v15 = (1 / 0)
    local v16 = (-1 / 0)
    local v17 = (1 / 0)
    local v18 = (-1 / 0)
    v11 = 0

    for i, v in ipairs(Parent:GetDescendants()) do
        if v:IsA("BasePart") then
            Name = u373[v.Name] or v.Name
            v14.counts[Name] = (v14.counts[Name] or 0) + 1
            v2 = CFrame:PointToObjectSpace(v.Position)
            v3 = CFrame:VectorToObjectSpace(v.CFrame.RightVector)
            v4 = CFrame:VectorToObjectSpace(v.CFrame.UpVector)
            v5 = CFrame:VectorToObjectSpace(v.CFrame.LookVector)
            v6 = v.Size / 2
            v7 = (math.abs(v3.X)) * v6.X + (math.abs(v4.X)) * v6.Y
                + (math.abs(v5.X)) * v6.Z
            v8 = (math.abs(v3.Z)) * v6.X + (math.abs(v4.Z)) * v6.Y
                + (math.abs(v5.Z)) * v6.Z

            if Name == "Wings" or Name == "Ailerons" then
                v15 = math.min(v15, v2.X - v7)
                v16 = math.max(v16, v2.X + v7)
            end

            if v.Transparency < 1 then
                v17 = math.min(v17, v2.Z - v8)
                v18 = math.max(v18, v2.Z + v8)
            end

            if Name == "Prop" then
                v11 = math.max(v11, v.Size.X, v.Size.Y, v.Size.Z)
            end

            v8 = true

            if Name ~= "Fuel Tank" then
                v8 = v:GetAttribute("fuel_litres") ~= nil
            end

            if v8 then
                tanks = v14.tanks
                v10 = {part = v}
                Attribute = v:GetAttribute("orig") or v:GetAttribute("fuel_litres")
                v10.litres = Attribute

                table.insert(tanks, v10)
            elseif not v.Massless then
                Density = v.CurrentPhysicalProperties.Density
                v6 = v:GetAttribute("auth_density") or Density
                v9 = v:GetMass() * v12
                v1 = v9 * (Density > 0 and v6 / Density or 1)

                table.insert(
                    v14.parts,
                    {
                        part = v,
                        kg = v1,
                        payload = v:GetAttribute("payload") ~= nil,
                        b = v2 / v13,
                        s = v.Size / v13,
                        ax = v3,
                        ay = v4,
                        az = v5,
                    }
                )
            end
        end
    end

    v14.spanM = v15 < v16 and (v16 - v15) / v13 or nil
    v14.lengthM = v17 < v18 and (v18 - v17) / v13 or nil
    v14.engineParts = math.max(v14.counts.Engine or 1, 1)
    v14.propDiaM = v11 > 0 and v11 / v13 or nil
    v14.dryKg = 0

    for i2, i3 in ipairs(v14.parts) do
        if not i3.payload then
            v14.dryKg = v14.dryKg + i3.kg
        end
    end

    return v14
end

local function rigInertia(a1, a2, a3, a4) -- Line: 344
    local kg_7, part, s, v1, v2, v3, v4
    local v5 = 0 < a1.dryKg and a2 / a1.dryKg or 1
    local v6 = {}

    for i, v in ipairs(a1.parts) do
        v1 = {}
        kg_7 = v.payload and v.kg or v.kg * v5
        v1.kg = kg_7
        v1.b = v.b
        v1.s = v.s
        v1.ax = v.ax
        v1.ay = v.ay
        v1.az = v.az

        table.insert(v6, v1)
    end

    local CFrame = a4.CFrame

    for i2, i3 in ipairs(a1.tanks) do
        part = i3.part
        table.insert(
            v6,
            {
                kg = (i3.litres or 0) * a3,
                b = (CFrame:PointToObjectSpace(part.Position)) / a1.spmNow,
                s = part.Size / a1.spmNow,
                ax = CFrame:VectorToObjectSpace(part.CFrame.RightVector),
                ay = CFrame:VectorToObjectSpace(part.CFrame.UpVector),
                az = CFrame:VectorToObjectSpace(part.CFrame.LookVector),
            }
        )
    end

    local v7 = 0
    local v8 = Vector3.new(0, 0, 0)

    for i4, j in ipairs(v6) do
        v7 = v7 + j.kg
        v8 = v8 + j.b * j.kg
    end

    if v7 <= 0 then
        return nil
    end

    v8 = v8 / v7
    local v9 = 0
    local v10 = 0
    local v11 = 0

    for i5, k in ipairs(v6) do
        v5 = k.b - v8
        v9 = v9 + k.kg * (v5.Y * v5.Y + v5.Z * v5.Z)
        v10 = v10 + k.kg * (v5.X * v5.X + v5.Z * v5.Z)
        v11 = v11 + k.kg * (v5.X * v5.X + v5.Y * v5.Y)
        s = k.s
        v2 = k.kg * (s.Y ^ 2 + s.Z ^ 2) / 12
        v3 = k.kg * (s.X ^ 2 + s.Z ^ 2) / 12
        v4 = k.kg * (s.X ^ 2 + s.Y ^ 2) / 12
        v9 = v9
            + (v2 * k.ax.X ^ 2 + v3 * k.ay.X ^ 2
                + v4 * k.az.X ^ 2)
        v10 = v10
            + (v2 * k.ax.Y ^ 2 + v3 * k.ay.Y ^ 2
                + v4 * k.az.Y ^ 2)
        v11 = v11
            + (v2 * k.ax.Z ^ 2 + v3 * k.ay.Z ^ 2
                + v4 * k.az.Z ^ 2)
    end

    return {
        pitch = v9,
        yaw = v10,
        roll = v11,
        mass = v7,
        com = v8,
    }
end

local function liftSlopeDeg(a1, a2, a3, a4) -- Line: 380
    local v1 = math.tan((math.rad(a2 or 0)))
    return 6.283185307179586 * a1
        / (math.sqrt(4 + a1 * a1 / 0.9025 * (v1 * v1 + 1)) + 2)
        * math.max(1.07 * (1 + a3 / a4) ^ 2 * math.clamp(1 - a3 / a4, 0.6, 1) * 0.98, 1)
        * 3.141592653589793
        / 180
end

local function genLiftCurve(a1, a2, a3, a4, a5, a6) -- Line: 392; upvalues: u160 (val)
    local aoa, v1, v2, v3
    local u6 = {}

    local function add(a1, a2) -- Line: 394; upvalues: u6 (val)
        table.insert(
            u6,
            {
                aoa = math.floor(a1 * 10 + 0.5) / 10,
                cl = math.floor(a2 * 1000 + 0.5) / 1000,
            }
        )
    end

    local function flat(a1) -- Line: 395
        return math.sin((math.rad(a1)) * 2) * 0.65
    end

    local function top(a1_2, a2_2, a3) -- Line: 396; upvalues: a2 (val), a1 (val)
        local v1
        local v2 = math.max(2 * (a1_2 * (a3 - a2) - a2_2 / a1), 1)
        local v3 = a1 / (v2 * 2)
        local v4 = {}
        local _ipairs = ipairs

        for i, v in _ipairs(
            v2 > 8 and {1, 0.75, 0.5, 0.25, 0} or {1, 0.5, 0}
        ) do
            v1 = v2 * v
            table.insert(
                v4,
                {a3 - a1_2 * v1, a1_2 * (a2_2 - v3 * v1 * v1)}
            )
        end

        return v4
    end

    local v4 = a6 * a3
    local v5 = a2 - v4 / a1 - 2

    table.insert(
        u6,
        {aoa = -90, cl = 0}
    )

    if -45 < v5 - 12 then
        table.insert(
            u6,
            {aoa = -45, cl = math.floor(-649.5) / 1000}
        )
    end

    local v6 = v5 - 10
    local v7 = -(math.max(0.62 * v4, (math.sin((math.rad(-(v5 - 10))) * 2)) * 0.65))

    table.insert(
        u6,
        {
            aoa = math.floor(v6 * 10 + 0.5) / 10,
            cl = math.floor(v7 * 1000 + 0.5) / 1000,
        }
    )

    v6 = v5 - 4
    v7 = -(math.max(0.78 * v4, (math.sin((math.rad(-(v5 - 4))) * 2)) * 0.65))
    local v8 = {
        aoa = math.floor(v6 * 10 + 0.5) / 10,
        cl = math.floor(v7 * 1000 + 0.5) / 1000,
    }

    table.insert(u6, v8)

    for i = #top(-1, v4, v5), 1, -1 do
        v1 = top(-1, v4, v5)[i]
        v8 = v1[1]
        v2 = v1[2]

        table.insert(
            u6,
            {
                aoa = math.floor(v8 * 10 + 0.5) / 10,
                cl = math.floor(v2 * 1000 + 0.5) / 1000,
            }
        )
    end

    table.insert(
        u6,
        {aoa = math.floor(a2 * 10 + 0.5) / 10, cl = 0}
    )

    if a2 < -0.05 then
        table.insert(
            u6,
            {aoa = 0, cl = math.floor(-a2 * a1 * 1000 + 0.5) / 1000}
        )
    end

    for i2, v in ipairs((top(1, a3, a4))) do
        if 0.05 < v[1] then
            v2 = v[1]
            v3 = v[2]

            table.insert(
                u6,
                {
                    aoa = math.floor(v2 * 10 + 0.5) / 10,
                    cl = math.floor(v3 * 1000 + 0.5) / 1000,
                }
            )
        end
    end

    v5 = a4
    local _ipairs = ipairs
    local moderate = u160[a5] or u160.moderate

    for i3, j in _ipairs(moderate) do
        v4 = a4 + j[1]

        if v4 < 88 then
            v2 = math.max(j[2] * a3, (math.sin((math.rad(v4)) * 2)) * 0.65)
            table.insert(
                u6,
                {
                    aoa = math.floor(v4 * 10 + 0.5) / 10,
                    cl = math.floor(v2 * 1000 + 0.5) / 1000,
                }
            )

            v5 = v4
        end
    end

    if v5 < 40 then
        table.insert(
            u6,
            {aoa = 45, cl = math.floor(650.5) / 1000}
        )
    elseif v5 < 70 then
        v6 = math.min(v5 + 12, 75)
        v7 = (math.sin((math.rad((math.min(v5 + 12, 75)))) * 2)) * 0.65

        table.insert(
            u6,
            {
                aoa = math.floor(v6 * 10 + 0.5) / 10,
                cl = math.floor(v7 * 1000 + 0.5) / 1000,
            }
        )
    end

    table.insert(
        u6,
        {aoa = 90, cl = 0}
    )

    table.sort(
        u6,
        function(a1, a2) -- Line: 424
            return a1.aoa < a2.aoa
        end
    )

    v5 = {}

    for i4, k in ipairs(u6) do
        if #v5 == 0 then
            table.insert(v5, k)
        else
            aoa = k.aoa

            if v5[#v5].aoa + 0.05 < aoa then
                table.insert(v5, k)
            end
        end
    end

    return v5
end

local function propEta(a1) -- Line: 434
    local v1 = a1 / 1.25

    if v1 <= 1 then
        return 0.85 * v1 * (2 - v1)
    end

    local v2 = (v1 - 1) / 1.2

    return (math.max(0.85 * (1 - v2 * v2), 0.2125))
end

local function powerLapse(a1, a2) -- Line: 443
    if a2 then
        if a2 <= a1 then
            return 1
        end

        a1 = a1 / a2
    end

    return (math.clamp((a1 - 0.117) / 0.883, 0, 1.2))
end

function u0.validate(a1) -- Line: 454; upvalues: keysOf (val), u278 (val), suggest (val), u15 (val), u156 (val)
    local v1, v2, v3, v4, v5
    local u333 = {}

    local function w(a1, ...) -- Line: 456; upvalues: u333 (val)
        table.insert(u333, (a1:format(...)))
    end

    local v6 = keysOf(u278)
    local v7 = a1

    for k, v in pairs(a1) do
        if k ~= "schema" then
            if u278[k] == nil then
                v5 = suggest(tostring(k), v6)
                w("unknown section '%s'%s -- it is ignored", tostring(k), v5 and " (did you mean '" .. v5 .. "'?)" or "")
            elseif type(v) == "table" then
                v5 = keysOf(u278[k])

                for k2, i in pairs(v) do
                    v1 = u278[k][k2]

                    if v1 == nil then
                        v2 = suggest(tostring(k2), v5)
                        v3 = tostring(k2)
                        v4 = v2 and " (did you mean '" .. v2 .. "'?)" or ""

                        w("%s.%s is not a field%s -- it is ignored", k, v3, v4)
                    elseif type(i) ~= v1 then
                        if v1 ~= "table" or typeof(i) ~= "Vector3" then
                            w("%s.%s should be a %s, got %s", k, k2, v1, (type(i)))
                        end
                    end
                end
            end
        end
    end

    local Identity = v7.Identity or {}

    if Identity.class and not u15[Identity.class] then
        local v8 = suggest(Identity.class, (keysOf(u15)))
        w("Identity.class '%s' is not a class%s; using light_single", Identity.class, v8 and " (did you mean '" .. v8 .. "'?)" or "")
    end

    local Powerplant = v7.Powerplant or {}

    if Powerplant.type and not u156[Powerplant.type] then
        w("Powerplant.type '%s' is not piston / turboprop / jet", (tostring(Powerplant.type)))
    end

    local Geometry = v7.Geometry or {}
    local Mass = v7.Mass or {}
    local Performance = v7.Performance or {}

    if Geometry.wingspan_m and Geometry.wing_area_m2 then
        local v9 = Geometry.wingspan_m ^ 2 / Geometry.wing_area_m2

        if v9 < 2.5 or v9 > 40 then
            w("aspect ratio %.1f (span^2/area) is implausible -- check wingspan_m and wing_area_m2", v9)
        end
    end

    if Mass.empty_kg and Mass.mtow_kg and Mass.mtow_kg <= Mass.empty_kg then
        w("Mass.empty_kg %.0f is not below mtow_kg %.0f", Mass.empty_kg, Mass.mtow_kg)
    end

    if Performance.stall_clean_kt
        and Performance.stall_landing_kt
        and Performance.stall_clean_kt < Performance.stall_landing_kt then
        w("stall_landing_kt %.0f is above stall_clean_kt %.0f -- flaps should LOWER the stall speed", Performance.stall_landing_kt, Performance.stall_clean_kt)
    end

    if Performance.vne_kt
        and Performance.max_level_kt
        and Performance.vne_kt < Performance.max_level_kt * 0.95
        and (Performance.max_level_alt_m or 0) < 1000 then
        w("vne_kt %.0f is below max_level_kt %.0f", Performance.vne_kt, Performance.max_level_kt)
    end

    if Performance.g_min and 0 < Performance.g_min then
        w("Performance.g_min should be negative (e.g. -1.5), got %s", (tostring(Performance.g_min)))
    end

    if Powerplant.type == "jet" then
        if Powerplant.power_hp or Powerplant.power_kw then
            w("Powerplant.power_hp on a jet is ignored -- give thrust_kn")
        end
    end

    if Powerplant.type and Powerplant.type ~= "jet" and Powerplant.thrust_kn then
        w("Powerplant.thrust_kn on a propeller engine is ignored -- give power_hp")
    end

    if Powerplant.power_hp and Powerplant.power_kw then
        w("Powerplant has both power_hp and power_kw -- power_hp is used, delete power_kw")
    end

    return u333
end

function u0.toConfig(a1, a2)
    -- Line: 510
    -- upvalues: findHull (val), u0 (val), u15 (val), u156 (val), u288 (val), CleanRigging (val), AeroLaws (val)
    -- upvalues: liftSlopeDeg (val), u160 (val), curvePeak (val), genLiftCurve (val), u243 (val), sampleCurve (val)
    -- upvalues: atmos (val), JetDrive (val), speedCurveAt (val), rigInertia (val), u201 (val), u242 (val)
    local cl_max_clean, count, empty_kg, flapDCL, fuel_capacity_l, g_max, g_min, length_m, lift_curve, mtow_kg,
        stall_alpha_deg, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20,
        v21, v22, vne_kt, wing_area_m2, wingspan_m
    local v23 = findHull(a2)
    local u3863 = {}
    local u3869 = {}
    local u4155 = {}
    u4155.warnings = u0.validate(a1)
    u4155.src = u3869
    u4155.notes = {}

    local function warnf(a1, ...) -- Line: 514; upvalues: u4155 (val)
        table.insert(u4155.warnings, (a1:format(...)))
    end

    local function put(a1, a2, a3) -- Line: 515; upvalues: u3863 (val), u3869 (val)
        if a2 ~= nil then
            u3863[a1] = a2
            u3869[a1] = a3
        end
    end

    local Identity = a1.Identity or {}
    local Geometry = a1.Geometry or {}
    local Mass = a1.Mass or {}
    local Performance = a1.Performance or {}
    local Powerplant = a1.Powerplant or {}
    local Systems = a1.Systems or {}
    local Controls = a1.Controls or {}
    local View = a1.View or {}
    local Advanced = a1.Advanced or {}
    local class = u15[Identity.class] and Identity.class or "light_single"
    local v24 = u15[class]
    local piston = u156[Powerplant.type] or u156.piston
    local v25 = piston.flat == "jet"
    local name = Identity.name or Identity.based_on
    u4155.class = class
    u4155.name = name
    local u3269 = {}

    for i, v in ipairs(u288) do
        u3269[v[1] .. "." .. v[2]] = true
    end

    local function get(a1, a2, a3, a4, a5, a6) -- Line: 531; upvalues: u3269 (val), warnf (val)
        if a2[a3] ~= nil then
            return a2[a3], "A"
        end

        if u3269[a1 .. "." .. a3] and a4 ~= nil then
            warnf("%s.%s is missing -- using %s (%s)", a1, a3, tostring(type(a4) == "number" and math.floor(a4 * 100 + 0.5) / 100 or a4), a5 or "class default")
        end

        return a4, a6 or "C"
    end

    local v26 = v23 and u0.measureRig(v23)
    u4155.rig = v26
    local v27 = v26 and v26.spanM and math.floor(v26.spanM * 100 + 0.5) / 100 or 10
    local v28 = if not v26 then "placeholder, no rig" else "measured off the rig"

    if Geometry.wingspan_m == nil then
        if u3269["Geometry.wingspan_m"] and v27 ~= nil then
            warnf("%s.%s is missing -- using %s (%s)", "Geometry", "wingspan_m", tostring(type(v27) == "number" and math.floor(v27 * 100 + 0.5) / 100 or v27), v28 or "class default")
        end

        wingspan_m = v27
        v1 = "D"
    else
        wingspan_m = Geometry.wingspan_m
        v1 = "A"
    end

    local v29 = wingspan_m * wingspan_m / 8

    if Geometry.wing_area_m2 == nil then
        if u3269["Geometry.wing_area_m2"] and v29 ~= nil then
            warnf("%s.%s is missing -- using %s (%s)", "Geometry", "wing_area_m2", tostring(type(v29) == "number" and math.floor(v29 * 100 + 0.5) / 100 or v29), "span^2 / 8")
        end

        wing_area_m2 = v29
        v28 = "D"
    else
        wing_area_m2 = Geometry.wing_area_m2
        v28 = "A"
    end

    local v30 = v26 and v26.lengthM and math.floor(v26.lengthM * 100 + 0.5) / 100
        or 0.75 * wingspan_m
    local v31 = if not v26 then "0.75 x span" else "measured off the rig"

    if Geometry.length_m == nil then
        if u3269["Geometry.length_m"] and v30 ~= nil then
            warnf("%s.%s is missing -- using %s (%s)", "Geometry", "length_m", tostring(type(v30) == "number" and math.floor(v30 * 100 + 0.5) / 100 or v30), v31 or "class default")
        end

        length_m = v30
    else
        length_m = Geometry.length_m
    end

    v30 = wingspan_m * wingspan_m / wing_area_m2
    v31 = Geometry.taper_ratio or 0.6
    local v32 = 0.6666666666666666 * (2 * wing_area_m2 / (wingspan_m * (1 + v31)))
        * (1 + v31 + v31 * v31)
        / (1 + v31)
    local fuselage_diameter_m = Geometry.fuselage_diameter_m or length_m / v24.fine

    if wingspan_m ~= nil then
        u3863.WING_SPAN_M = wingspan_m
        u3869.WING_SPAN_M = v1
    end

    if wing_area_m2 ~= nil then
        u3863.WING_AREA_M2 = wing_area_m2
        u3869.WING_AREA_M2 = v28
    end

    local v33 = 0.424 * wingspan_m / 2 * CleanRigging

    if v33 ~= nil then
        u3863.WING_SPAN_STATION = v33
        u3869.WING_SPAN_STATION = "D"
    end

    if Geometry.dihedral_deg then
        local dihedral_deg = Geometry.dihedral_deg

        if dihedral_deg ~= nil then
            u3863.DIHEDRAL_DEG = dihedral_deg
            u3869.DIHEDRAL_DEG = "A"
        end
    end

    if Geometry.fuselage_diameter_m then
        local fuselage_diameter_m_2 = Geometry.fuselage_diameter_m

        if fuselage_diameter_m_2 ~= nil then
            u3863.FUSELAGE_DIAMETER_M = fuselage_diameter_m_2
            u3869.FUSELAGE_DIAMETER_M = "A"
        end
    end

    u4155.AR = v30
    u4155.MAC = v32
    local sweep_deg = Geometry.sweep_deg
    local v34 = "A"

    if sweep_deg == nil then
        sweep_deg = v24.sweep or 0
        v34 = "C"
    end

    if sweep_deg ~= nil then
        u3863.WING_SWEEP_DEG = sweep_deg
        u3869.WING_SWEEP_DEG = v34
    end

    local v35 = v24.tc or 0.12

    if v35 ~= nil then
        u3863.WING_THICKNESS = v35
        u3869.WING_THICKNESS = "C"
    end

    v35 = v24.korn or 0.87

    if v35 ~= nil then
        u3863.WING_KORN = v35
        u3869.WING_KORN = "C"
    end

    local max_cross_section_m2 = Geometry.max_cross_section_m2
        or 3.141592653589793 * fuselage_diameter_m * fuselage_diameter_m / 4
    v28 = AeroLaws.searsHaackDQ(max_cross_section_m2, length_m, v24.ewd or 2)
    v35 = v28 and math.floor(v28 * 1000 + 0.5) / 1000
    local v36 = if Geometry.max_cross_section_m2 then
        "D"
    else
        if not Geometry.fuselage_diameter_m then "C" else "D"

    if v35 ~= nil then
        u3863.WAVE_DRAG_DQ_M2 = v35
        u3869.WAVE_DRAG_DQ_M2 = v36
    end

    local u9181 = AeroLaws.geometry({
        AR = v30,
        sweepDeg = sweep_deg,
        tc = v24.tc or 0.12,
        korn = v24.korn or 0.87,
        cdwPeak = (v28 or 0) / wing_area_m2,
    })
    local mcr0 = u9181.mcr0
    local mdd0 = u9181.mdd0
    u4155.mcrit = mcr0
    u4155.mdd = mdd0

    if v26 and v26.spanM then
        u4155.scale = v26.spanM / wingspan_m

        if 0.1 < (math.abs(u4155.scale - 1)) then
            warnf("rig span %.2f m is x%.2f the spec wingspan %.2f m -- the mesh is a different size from the aircraft it claims to be (aero uses the spec; moment arms use the mesh)", v26.spanM, u4155.scale, wingspan_m)
        end

        if v26.lengthM then
            v28 = v26.lengthM / length_m

            if 0.1 < (math.abs(v28 / u4155.scale - 1)) then
                warnf("rig proportions disagree with the spec: length x%.2f but span x%.2f (rig %.1f m long vs length_m %.1f)", v28, u4155.scale, v26.lengthM, length_m)
            end
        end
    end

    v35 = wing_area_m2 * (v24.ws[1] + v24.ws[2]) / 2

    if Mass.mtow_kg == nil then
        if u3269["Mass.mtow_kg"] and v35 ~= nil then
            warnf("%s.%s is missing -- using %s (%s)", "Mass", "mtow_kg", tostring(type(v35) == "number" and math.floor(v35 * 100 + 0.5) / 100 or v35), "class wing loading x area")
        end

        mtow_kg = v35
    else
        mtow_kg = Mass.mtow_kg
    end

    local v37 = 0.62 * mtow_kg

    if Mass.empty_kg == nil then
        if u3269["Mass.empty_kg"] and v37 ~= nil then
            warnf("%s.%s is missing -- using %s (%s)", "Mass", "empty_kg", tostring(type(v37) == "number" and math.floor(v37 * 100 + 0.5) / 100 or v37), "0.62 x mtow")
        end

        empty_kg = v37
        v36 = "D"
    else
        empty_kg = Mass.empty_kg
        v36 = "A"
    end

    local fuelKgL = piston.fuelKgL
    local v38 = 0.18 * mtow_kg / fuelKgL

    if Mass.fuel_capacity_l == nil then
        if u3269["Mass.fuel_capacity_l"] and v38 ~= nil then
            warnf("%s.%s is missing -- using %s (%s)", "Mass", "fuel_capacity_l", tostring(type(v38) == "number" and math.floor(v38 * 100 + 0.5) / 100 or v38), "18% of mtow")
        end

        fuel_capacity_l = v38
    else
        fuel_capacity_l = Mass.fuel_capacity_l
    end

    local crew_kg = Mass.crew_kg or v24.crew
    local v39 = Mass.payload_kg or 0
    local v40 = empty_kg + crew_kg + v39
    local v41 = math.floor(v40 * 1 + 0.5) / 1
    local v42 = if v36 ~= "A" then "C" else "D"

    if v41 ~= nil then
        u3863.AIRCRAFT_MASS_KG = v41
        u3869.AIRCRAFT_MASS_KG = v42
    end

    if v39 ~= nil then
        u3863.PAYLOAD_KG = v39
        u3869.PAYLOAD_KG = "A"
    end

    if fuelKgL ~= nil then
        u3863.FUEL_KG_PER_LITRE = fuelKgL
        u3869.FUEL_KG_PER_LITRE = "C"
    end

    v36 = v26 and #v26.tanks or 0

    if v36 > 0 then
        v41 = math.floor(fuel_capacity_l / v36 * 1 + 0.5) / 1

        if v41 ~= nil then
            u3863.DEFAULT_FUEL_LITRES = v41
            u3869.DEFAULT_FUEL_LITRES = "D"
        end
    end

    u4155.dry = v40
    u4155.mtow = mtow_kg
    u4155.fuelL = fuel_capacity_l
    v41 = v40 + fuel_capacity_l * fuelKgL

    if mtow_kg * 1.02 < v41 then
        warnf("empty %.0f + crew %.0f + payload %.0f + full fuel %.0f kg = %.0f kg is over mtow_kg %.0f", empty_kg, crew_kg, v39, fuel_capacity_l * fuelKgL, v40 + fuel_capacity_l * fuelKgL, mtow_kg)
    end

    v39 = 0

    if v26 then
        local litres

        for i2, i3 in ipairs(v26.tanks) do
            litres = i3.litres or fuel_capacity_l / math.max(v36, 1)
            v39 = v39 + litres
        end
    end

    u4155.rigFuelL = v39

    if v36 > 0 then
        v41 = math.abs(v39 - fuel_capacity_l)

        if 0.15 * fuel_capacity_l < v41 then
            warnf("the rig's Fuel Tank parts hold %.0f L (their fuel_litres attributes win at spawn), the spec says %.0f L -- spawn mass %.0f kg vs %.0f kg planned", v39, fuel_capacity_l, v40 + v39 * fuelKgL, v40 + fuel_capacity_l * fuelKgL)
        end
    end

    v39 = mtow_kg / wing_area_m2

    if v39 < v24.ws[1] * 0.8 or v24.ws[2] * 1.25 < v39 then
        warnf("wing loading %.0f kg/m^2 is outside the %s band %d-%d", v39, class, v24.ws[1], v24.ws[2])
    end

    local stall_clean_kt = Performance.stall_clean_kt
    v42 = "A"

    if Performance.cl_max_clean then
        v3 = "A"
        stall_clean_kt = math.sqrt(2 * mtow_kg * 9.80665 / (1.225 * wing_area_m2 * Performance.cl_max_clean))
            / 0.514444
        v42 = "D"
    elseif stall_clean_kt then
        cl_max_clean = 2 * mtow_kg * 9.80665 / (1.225 * wing_area_m2 * (stall_clean_kt * 0.514444) ^ 2)
        v3 = "D"
    else
        cl_max_clean = (v24.clmax[1] + v24.clmax[2]) / 2
        warnf("Performance.stall_clean_kt is missing -- using CLmax %.2f (class middle), Vs %.0f kt", cl_max_clean, math.sqrt(2 * mtow_kg * 9.80665 / (1.225 * wing_area_m2 * cl_max_clean)) / 0.514444)

        v3 = "C"
        v42 = "D"
    end

    if cl_max_clean < v24.clmax[1] or v24.clmax[2] < cl_max_clean then
        warnf("clean CLmax %.2f (from %.0f kt at %.0f kg) is outside the %s band %.1f-%.1f -- check stall_clean_kt / mtow_kg / wing_area_m2", cl_max_clean, stall_clean_kt, mtow_kg, class, v24.clmax[1], v24.clmax[2])
    end

    local stall_landing_kt = Performance.stall_landing_kt

    if not stall_landing_kt then
        flapDCL = v24.flapDCL
        v4 = "C"
        stall_landing_kt = stall_clean_kt * math.sqrt(cl_max_clean / (cl_max_clean + flapDCL))

        if Performance.stall_landing_kt == nil then
            if Systems.flaps == nil or 0 < (Systems.flaps.notches or 1) then
                warnf("Performance.stall_landing_kt is missing -- using the %s flap gain dCL %.2f (Vs0 ~%.0f kt)", class, flapDCL, stall_landing_kt)
            end
        end
    else
        flapDCL = 2 * mtow_kg * 9.80665 / (1.225 * wing_area_m2 * (stall_landing_kt * 0.514444) ^ 2)
            - cl_max_clean
        v4 = "D"

        if flapDCL < 0 then
            flapDCL = 0
        end
    end

    v38 = liftSlopeDeg(v30, Geometry.sweep_deg, fuselage_diameter_m, wingspan_m)
    local alpha0 = v24.alpha0

    if Performance.max_level_kt and 0 < Performance.max_level_kt then
        alpha0 = math.max(alpha0, -(2 * mtow_kg * 9.80665 / (1.225 * wing_area_m2 * (Performance.max_level_kt * 0.514444) ^ 2)) / v38)
    end

    u4155.alpha0 = alpha0

    if Performance.stall_alpha_deg then
        stall_alpha_deg = Performance.stall_alpha_deg
        v5 = "A"
    elseif not v24.stallAlpha then
        stall_alpha_deg = alpha0 + cl_max_clean / v38 + 2
        v5 = "D"
    else
        stall_alpha_deg = v24.stallAlpha
        v5 = "C"
    end

    if stall_alpha_deg - alpha0 - cl_max_clean / v38 < 0.5 then
        warnf("stall_alpha_deg %.1f is too early for CLmax %.2f -- lift slope raised to %.3f /deg to meet it", stall_alpha_deg, cl_max_clean, cl_max_clean / (stall_alpha_deg - alpha0 - 1))
    end

    local stall_character = Performance.stall_character or v24.stall

    if not u160[stall_character] then
        warnf("stall_character '%s' is not gentle / moderate / sharp / fighter_lex -- using %s", stall_character, v24.stall)

        stall_character = v24.stall
    end

    if not Advanced.lift_curve then
        lift_curve = genLiftCurve(v38, alpha0, cl_max_clean, stall_alpha_deg, stall_character, if class:find("fighter") then 0.8 else if class ~= "trainer_jet" then 0.65 else 0.8)
        v6 = "D"
    else
        lift_curve = Advanced.lift_curve
        v6 = "A"
        v7, v8 = curvePeak(lift_curve)
        stall_alpha_deg = v7
        v5 = v8
        _, v8 = curvePeak(lift_curve)
        cl_max_clean = v8
        v3 = "A"
    end

    v7 = {LIFT_CURVE = lift_curve, RUDDER_LIFT_CURVE = u243}

    if v7 ~= nil then
        u3863.PROFILES = v7
        u3869.PROFILES = v6
    end

    v7 = math.floor(stall_alpha_deg * 10 + 0.5) / 10

    if v7 ~= nil then
        u3863.STALL_ANGLE = v7
        u3869.STALL_ANGLE = v5
    end

    v7 = math.floor((stall_alpha_deg - 4) * 10 + 0.5) / 10

    if v7 ~= nil then
        u3863.STALL_RECOVERY_ANGLE = v7
        u3869.STALL_RECOVERY_ANGLE = v5
    end

    local stall_shift_deg = Systems.flaps and Systems.flaps.stall_shift_deg
        or v24.flapShift

    if stall_shift_deg ~= nil then
        u3863.FLAPS_STALL_SHIFT = stall_shift_deg
        u3869.FLAPS_STALL_SHIFT = "C"
    end

    v7 = math.floor((flapDCL + cl_max_clean - (sampleCurve(lift_curve, stall_alpha_deg - stall_shift_deg))) * 1000 + 0.5)
        / 1000

    if v7 ~= nil then
        u3863.FLAPS_LIFT_BONUS = v7
        u3869.FLAPS_LIFT_BONUS = v4
    end

    u4155.clmax = cl_max_clean
    u4155.alphaS = stall_alpha_deg
    u4155.a = v38
    u4155.vs1 = stall_clean_kt
    u4155.vs0 = stall_landing_kt
    u4155.dCLflap = flapDCL
    u4155.tags = {clmax = v3, alphaS = v5, vs1 = v42}
    local max_level_kt_2 = Performance.max_level_kt or stall_clean_kt * 3
    v7 = max_level_kt_2 * 1.15

    if Performance.vne_kt == nil then
        if u3269["Performance.vne_kt"] and v7 ~= nil then
            warnf("%s.%s is missing -- using %s (%s)", "Performance", "vne_kt", tostring(type(v7) == "number" and math.floor(v7 * 100 + 0.5) / 100 or v7), "1.15 x max level")
        end

        vne_kt = v7
    else
        vne_kt = Performance.vne_kt
    end

    v7 = if not Performance.vne_kt then "D" else "A"

    if vne_kt ~= nil then
        u3863.VNE_KNOTS = vne_kt
        u3869.VNE_KNOTS = v7
    end

    v7 = v24.g[1]

    if Performance.g_max == nil then
        if u3269["Performance.g_max"] and v7 ~= nil then
            warnf("%s.%s is missing -- using %s (%s)", "Performance", "g_max", tostring(type(v7) == "number" and math.floor(v7 * 100 + 0.5) / 100 or v7), "class default")
        end

        g_max = v7
    else
        g_max = Performance.g_max
    end

    v7 = v24.g[2]

    if Performance.g_min == nil then
        if u3269["Performance.g_min"] and v7 ~= nil then
            warnf("%s.%s is missing -- using %s (%s)", "Performance", "g_min", tostring(type(v7) == "number" and math.floor(v7 * 100 + 0.5) / 100 or v7), "class default")
        end

        g_min = v7
    else
        g_min = Performance.g_min
    end

    v7 = if not Performance.g_max then "C" else "A"

    if g_max ~= nil then
        u3863.G_LIMIT_PITCH = g_max
        u3869.G_LIMIT_PITCH = v7
    end

    v7 = if not Performance.g_min then "C" else "A"

    if g_min ~= nil then
        u3863.G_LIMIT_NEG = g_min
        u3869.G_LIMIT_NEG = v7
    end

    if Performance.ceiling_m ~= nil then
        local ceiling_m = Performance.ceiling_m
    elseif u3269["Performance.ceiling_m"] then
        warnf("%s.%s is missing -- using %s (%s)", "Performance", "ceiling_m", tostring(5000), "not used by the flight model; ISA atmosphere")
    end

    if Powerplant.count == nil then
        if u3269["Powerplant.count"] then
            warnf("%s.%s is missing -- using %s (%s)", "Powerplant", "count", tostring(1), "class default")
        end

        count = 1
    else
        count = Powerplant.count
    end

    local engineParts = v26 and v26.engineParts or count
    local flat = piston.flat
    v8 = if not Powerplant.type then "C" else "A"

    if flat ~= nil then
        u3863.ENGINE_TYPE = flat
        u3869.ENGINE_TYPE = v8
    end

    local u3039 = nil
    local u2968 = Powerplant.type == "turboprop"
    local u3022 = 1.3

    if u2968 then
        u3863.PROP_TURBINE = true
        u3869.PROP_TURBINE = "C"

        if Systems.thrust_reverser ~= false then
            u3863.PROP_REVERSE = true
            u3869.PROP_REVERSE = "C"
        end

        if Powerplant.critical_altitude_m then
            u3022 = atmos.isa(Powerplant.critical_altitude_m) ^ -0.75
            v10 = u3022
            v9 = math.floor(v10 * 1000 + 0.5) / 1000

            if v9 ~= nil then
                u3863.TURBINE_THERMO = v9
                u3869.TURBINE_THERMO = "D"
            end
        end
    elseif Powerplant.critical_altitude_m then
        u3039 = atmos.isa(Powerplant.critical_altitude_m)
        v10 = u3039
        v9 = math.floor(v10 * 1000 + 0.5) / 1000

        if v9 ~= nil then
            u3863.PROP_TURBO_DENSITY = v9
            u3869.PROP_TURBO_DENSITY = "D"
        end
    end

    local v43 = (Powerplant.fuel_burn_scale or 1) * u0.GAME_FUEL_TIME_SCALE
    local prop_diameter_m = Powerplant.prop_diameter_m

    if not prop_diameter_m then
        if not v26 then
            prop_diameter_m = 1.9
        else
            prop_diameter_m = v26.propDiaM

            if not prop_diameter_m then
                prop_diameter_m = 1.9
            end
        end
    end

    local prop_rpm = Powerplant.prop_rpm

    if not prop_rpm then
        prop_rpm = piston.rpm

        if not prop_rpm then
            prop_rpm = 2700
        end
    end

    if not v25 then
        local power_kw

        if not Powerplant.power_hp then
            v10 = mtow_kg * 0.12 / count

            if Powerplant.power_kw == nil then
                if u3269["Powerplant.power_kw"] and v10 ~= nil then
                    warnf("%s.%s is missing -- using %s (%s)", "Powerplant", "power_kw", tostring(type(v10) == "number" and math.floor(v10 * 100 + 0.5) / 100 or v10), "0.12 kW/kg")
                end

                power_kw = v10
            else
                power_kw = Powerplant.power_kw
            end
        else
            power_kw = Powerplant.power_hp * 0.745699872

            if not power_kw then
                v10 = mtow_kg * 0.12 / count

                if Powerplant.power_kw == nil then
                    if u3269["Powerplant.power_kw"] and v10 ~= nil then
                        warnf("%s.%s is missing -- using %s (%s)", "Powerplant", "power_kw", tostring(type(v10) == "number" and math.floor(v10 * 100 + 0.5) / 100 or v10), "0.12 kW/kg")
                    end

                    power_kw = v10
                else
                    power_kw = Powerplant.power_kw
                end
            end
        end

        v10 = math.floor(power_kw * count / engineParts * 10 + 0.5) / 10

        if v10 ~= nil then
            u3863.ENGINE_POWER_KW = v10
            u3869.ENGINE_POWER_KW = "D"
        end

        v10 = if not Powerplant.prop_rpm then "C" else "A"

        if prop_rpm ~= nil then
            u3863.PROP_RPM_MAX = prop_rpm
            u3869.PROP_RPM_MAX = v10
        end

        if Powerplant.prop_diameter_m then
            local prop_diameter_m_2 = Powerplant.prop_diameter_m

            if prop_diameter_m_2 ~= nil then
                u3863.PROP_DIAMETER_M = prop_diameter_m_2
                u3869.PROP_DIAMETER_M = "A"
            end
        end

        if Powerplant.prop_constant_speed == false then
            u3863.PROP_GOVERNOR = false
            u3869.PROP_GOVERNOR = "A"
        end

        if Powerplant.rotation then
            v10 = if Powerplant.rotation ~= "ccw" then 1 else -1

            if v10 ~= nil then
                u3863.PROP_DIRECTION = v10
                u3869.PROP_DIRECTION = "A"
            end
        end

        local sfc_2 = Powerplant.sfc or piston.sfc
        v10 = math.floor(sfc_2 * power_kw * count / 3600 / fuelKgL / engineParts * v43 * 10000 + 0.5)
            / 10000
        v11 = if not Powerplant.sfc then "C" else "D"

        if v10 ~= nil then
            u3863.FUEL_BURN_RATE = v10
            u3869.FUEL_BURN_RATE = v11
        end

        if Systems.thrust_reverser == false then
            u3863.THRUST_REVERSER = false
            u3869.THRUST_REVERSER = "A"
        end

        function v9(a1, a2)
            -- Line: 774
            -- upvalues: prop_rpm (val), prop_diameter_m (val), u2968 (val), u3022 (ref), u3039 (ref), power_kw (val)
            -- upvalues: count (val)
            local v1, v2, v3, v4
            local v5 = a1 / (prop_rpm / 60 * prop_diameter_m)

            if not u2968 then
                v2 = a2
                v3 = u3039

                if not v3 then
                    v1 = math.clamp((v2 - 0.117) / 0.883, 0, 1.2)
                elseif not (v3 <= v2) then
                    v2 = v2 / v3
                    v1 = math.clamp((v2 - 0.117) / 0.883, 0, 1.2)
                else
                    v1 = 1
                end
            else
                v1 = math.min(1, u3022 * a2 ^ 0.75)

                if not v1 then
                    v2 = a2
                    v3 = u3039

                    if not v3 then
                        v1 = math.clamp((v2 - 0.117) / 0.883, 0, 1.2)
                    elseif not (v3 <= v2) then
                        v2 = v2 / v3
                        v1 = math.clamp((v2 - 0.117) / 0.883, 0, 1.2)
                    else
                        v1 = 1
                    end
                end
            end

            local v6 = v5 / 1.25

            if not (v6 <= 1) then
                local v7 = (v6 - 1) / 1.2
                v4 = math.max(0.85 * (1 - v7 * v7), 0.2125)
            else
                v4 = 0.85 * v6 * (2 - v6)
            end

            return v4 * power_kw * count * 1000 * v1 / math.max(a1, 1)
        end

        u4155.pw = power_kw * count / mtow_kg * 1000
    else
        local JET_THROTTLE_RATIO, thrust_kn, u3367
        v10 = mtow_kg * 9.80665 * 0.4 / 1000 / count

        if Powerplant.thrust_kn == nil then
            if u3269["Powerplant.thrust_kn"] and v10 ~= nil then
                warnf("%s.%s is missing -- using %s (%s)", "Powerplant", "thrust_kn", tostring(type(v10) == "number" and math.floor(v10 * 100 + 0.5) / 100 or v10), "T/W 0.4")
            end

            thrust_kn = v10
        else
            thrust_kn = Powerplant.thrust_kn
        end

        v10 = math.floor(thrust_kn * count / engineParts * 100 + 0.5) / 100

        if v10 ~= nil then
            u3863.ENGINE_THRUST_KN = v10
            u3869.ENGINE_THRUST_KN = "D"
        end

        if not Powerplant.afterburner_kn then
            u3367 = nil
        else
            u3367 = Powerplant.afterburner_kn / thrust_kn

            if not u3367 then
                u3367 = nil
            end
        end

        if u3367 then
            v10 = math.floor(u3367 * 1000 + 0.5) / 1000

            if v10 ~= nil then
                u3863.AB_THRUST_MULT = v10
                u3869.AB_THRUST_MULT = "D"
            end
        end

        local sfc = Powerplant.sfc or v24.tsfc or 70
        v10 = math.floor(sfc * thrust_kn * count / 3600 / fuelKgL / engineParts * v43 * 10000 + 0.5)
            / 10000
        v11 = if not Powerplant.sfc then "C" else "D"

        if v10 ~= nil then
            u3863.FUEL_BURN_RATE = v10
            u3869.FUEL_BURN_RATE = v11
        end

        if u3367 then
            v10 = math.floor(piston.sfcAB * u3367 / sfc * 100 + 0.5) / 100

            if v10 ~= nil then
                u3863.AB_FUEL_MULT = v10
                u3869.AB_FUEL_MULT = "D"
            end
        end

        local thrust_reverser = Systems.thrust_reverser

        if thrust_reverser == nil then
            thrust_reverser = v24.reverser
        end

        if thrust_reverser == false then
            v10 = if Systems.thrust_reverser == nil then "C" else "A"
            u3863.THRUST_REVERSER = false
            u3869.THRUST_REVERSER = v10
        end

        local u3607 = if u3367 then
            "low_bypass"
        else
            if v24.persona ~= "fighter" then "high_bypass" else "low_bypass"

        if u3607 ~= nil then
            u3863.JET_KIND = u3607
            u3869.JET_KIND = "D"
        end

        if not Advanced.overrides then
            JET_THROTTLE_RATIO = JetDrive.defaultThrottleRatio(u3607)
        else
            JET_THROTTLE_RATIO = Advanced.overrides.JET_THROTTLE_RATIO

            if not JET_THROTTLE_RATIO then
                JET_THROTTLE_RATIO = JetDrive.defaultThrottleRatio(u3607)
            end
        end

        function v9(a1, a2, a3, a4)
            -- Line: 753
            -- upvalues: JetDrive (upval), u3607 (val), JET_THROTTLE_RATIO (val), thrust_kn (val), count (val)
            -- upvalues: u3367 (val)
            local v1 = a4 or 288.15
            local v2 = v1 / 288.15
            local v3 = a1 / math.sqrt(401.87 * v1)
            local v4, v5 = JetDrive.thrustLapse(u3607, v3, v2, a2 * v2, JET_THROTTLE_RATIO)
            v3 = thrust_kn * count * 1000

            if a3 and u3367 then
                return v3 * u3367 * v5
            end

            return v3 * v4
        end

        u4155.tw = thrust_kn * count * 1000 * (u3367 or 1) / (mtow_kg * 9.80665)
    end

    local wing_cd0 = Advanced.wing_cd0 or v24.cd0w
    v10 = if not Advanced.wing_cd0 then "C" else "A"

    if wing_cd0 ~= nil then
        u3863.WING_CD0 = wing_cd0
        u3869.WING_CD0 = v10
    end

    local retractable_gear = Systems.retractable_gear

    if retractable_gear == nil then
        retractable_gear = v24.retract
    end

    u4155.thrustAt = v9
    u4155.retract = retractable_gear
    local DRAG_CURVE = nil

    if v23 and v23:FindFirstChild("Config") then
        v35 = v23.Config:FindFirstChild("Profiles")

        if v35 and v35:IsA("ModuleScript") then
            local success, err = pcall(require, v35)

            if success and type(err) == "table" then
                DRAG_CURVE = err.DRAG_CURVE
            end
        end
    end

    local v44 = {}
    local _pairs = pairs
    local fuselage_cda_m2 = Advanced.fuselage_cda_m2 or {}

    for k, j in _pairs(fuselage_cda_m2) do
        v44[k] = j
    end

    v25 = 3.141592653589793 * fuselage_diameter_m * fuselage_diameter_m / 4
    local v45 = if not v44.FRONT then "D" else "A"
    local v46 = Performance.max_level_kt

    if not v46 and not v44.FRONT then
        warnf("Performance.max_level_kt is missing -- fuselage drag comes from its size, not solved from the top speed")
    end

    if v44.FRONT then
        if not v44.FRONT then
            v44.FRONT = 0.15 * v25
            v45 = "C"
        end
    elseif v46 then
        local v47 = v46 * 0.514444
        v14, v15 = atmos.isa(Performance.max_level_alt_m or 0)
        v11 = v14
        v12 = v15
        v13 = 0.6125 * v11 * v47 * v47
        local u4710 = mtow_kg * 9.80665 / (v13 * wing_area_m2)
        local u4864 = v47 / math.sqrt(401.87 * v12)
        v16 = AeroLaws.inducedK(v30, 1.25, v38 * 180 / 3.141592653589793, sweep_deg, AeroLaws.suctionShare(Advanced.overrides, u4710))
        v17 = v13 * wing_area_m2 * u4710 * u4710 * v16
            * AeroLaws.inducedMult(u9181, u4864, v16, v38 * 180 / 3.141592653589793)
        v16 = v9(v47, v11, true, v12)
        v12 = v13 * wing_area_m2 * AeroLaws.waveDragCD(u9181, u4864, u4710)
        local u4717 = speedCurveAt(DRAG_CURVE, v47)
        v47 = if not retractable_gear then 1 else 0.75
        v18 = ((v16 - v17 - v12) / v13 - wing_cd0 * wing_area_m2 * v47 * u4717) / u4717
        v19 = 0.05 * v25
        local v48 = 1.2 * v25

        if v12 > 0 then
            local cdwPeak, v49, v50, v51, v52, v53, v54, v55

            if not Advanced.overrides then
                v20 = math.clamp(0.021 * wing_area_m2 - wing_cd0 * wing_area_m2 * v47, v19, v48)

                if v20 < v18 then
                    v21 = ((v16 - v17) / v13 - wing_cd0 * wing_area_m2 * v47 * u4717) / u4717
                        - v20
                    cdwPeak = u9181.cdwPeak

                    function v49(a1)
                        -- Line: 832
                        -- upvalues: u9181 (val), wing_area_m2 (val), AeroLaws (upval), u4864 (val), u4710 (val)
                        -- upvalues: u4717 (val), cdwPeak (val)
                        u9181.cdwPeak = a1
                        local v1 = wing_area_m2 * AeroLaws.waveDragCD(u9181, u4864, u4710)
                            / u4717
                        u9181.cdwPeak = cdwPeak

                        return v1
                    end

                    v22 = cdwPeak
                    v50 = cdwPeak * 4
                    v51 = v50
                    u9181.cdwPeak = v50
                    v52 = wing_area_m2 * (AeroLaws.waveDragCD(u9181, u4864, u4710)) / u4717
                    u9181.cdwPeak = cdwPeak

                    if v21 < v52 then
                        for k2 = 1, 40 do
                            v54 = (v22 + v50) / 2
                            u9181.cdwPeak = v54
                            v55 = wing_area_m2 * (AeroLaws.waveDragCD(u9181, u4864, u4710)) / u4717
                            u9181.cdwPeak = cdwPeak

                            if not (v55 < v21) then
                                v50 = v54
                            else
                                v22 = v54
                            end
                        end

                        v51 = (v22 + v50) / 2
                    end

                    u9181.cdwPeak = v51
                    v53 = wing_area_m2 * (AeroLaws.waveDragCD(u9181, u4864, u4710)) / u4717
                    u9181.cdwPeak = cdwPeak
                    v12 = v13 * v53 * u4717
                    u9181.cdwPeak = v51
                    v52 = math.floor(v51 * wing_area_m2 * 1000 + 0.5) / 1000

                    if v52 ~= nil then
                        u3863.WAVE_DRAG_DQ_M2 = v52
                        u3869.WAVE_DRAG_DQ_M2 = "D"
                    end

                    v18 = ((v16 - v17 - v12) / v13 - wing_cd0 * wing_area_m2 * v47 * u4717)
                        / u4717
                end
            elseif not Advanced.overrides.WAVE_DRAG_DQ_M2 then
                v20 = math.clamp(0.021 * wing_area_m2 - wing_cd0 * wing_area_m2 * v47, v19, v48)

                if v20 < v18 then
                    v21 = ((v16 - v17) / v13 - wing_cd0 * wing_area_m2 * v47 * u4717) / u4717
                        - v20
                    cdwPeak = u9181.cdwPeak

                    function v49(a1)
                        -- Line: 832
                        -- upvalues: u9181 (val), wing_area_m2 (val), AeroLaws (upval), u4864 (val), u4710 (val)
                        -- upvalues: u4717 (val), cdwPeak (val)
                        u9181.cdwPeak = a1
                        local v1 = wing_area_m2 * AeroLaws.waveDragCD(u9181, u4864, u4710)
                            / u4717
                        u9181.cdwPeak = cdwPeak

                        return v1
                    end

                    v22 = cdwPeak
                    v50 = cdwPeak * 4
                    v51 = v50
                    u9181.cdwPeak = v50
                    v52 = wing_area_m2 * (AeroLaws.waveDragCD(u9181, u4864, u4710)) / u4717
                    u9181.cdwPeak = cdwPeak

                    if v21 < v52 then
                        for n = 1, 40 do
                            v54 = (v22 + v50) / 2
                            u9181.cdwPeak = v54
                            v55 = wing_area_m2 * (AeroLaws.waveDragCD(u9181, u4864, u4710)) / u4717
                            u9181.cdwPeak = cdwPeak

                            if not (v55 < v21) then
                                v50 = v54
                            else
                                v22 = v54
                            end
                        end

                        v51 = (v22 + v50) / 2
                    end

                    u9181.cdwPeak = v51
                    v53 = wing_area_m2 * (AeroLaws.waveDragCD(u9181, u4864, u4710)) / u4717
                    u9181.cdwPeak = cdwPeak
                    v12 = v13 * v53 * u4717
                    u9181.cdwPeak = v51
                    v52 = math.floor(v51 * wing_area_m2 * 1000 + 0.5) / 1000

                    if v52 ~= nil then
                        u3863.WAVE_DRAG_DQ_M2 = v52
                        u3869.WAVE_DRAG_DQ_M2 = "D"
                    end

                    v18 = ((v16 - v17 - v12) / v13 - wing_cd0 * wing_area_m2 * v47 * u4717)
                        / u4717
                end
            end
        end

        if v18 < v19 then
            warnf("max_level_kt %.0f needs a fuselage drag area of %.2f m^2, below the %.2f floor for this body -- the engine model cannot reach that speed here; using %.2f (the aircraft will top out lower)", v46, v18, v19, v19)

            v18 = v19
        elseif v48 < v18 then
            warnf("max_level_kt %.0f leaves %.2f m^2 of fuselage drag area, above the %.2f ceiling for this body -- is the power/thrust too high? using %.2f", v46, v18, v48, v48)

            v18 = v48
        end

        v44.FRONT = v18
        u4155.cd0 = (wing_cd0 * wing_area_m2 + v18) / wing_area_m2
        u4155.solve = ("V %.0f kt  M%.2f  T %.1f kN  Dind %.1f kN  Dwave %.1f kN"):format(v46, u4864, v16 / 1000, v17 / 1000, v12 / 1000)
    elseif not v44.FRONT then
        v44.FRONT = 0.15 * v25
        v45 = "C"
    end

    v11 = Performance.max_level_alt_m or 0
    v12 = v46 and v46 * 0.514444

    if not v12 then
        v11 = 0
        v15 = Performance.vne_kt or 200
        v12 = 0.6 * v15 * 0.514444
    end

    v16, v17 = atmos.isa(v11)
    v14 = v17
    v15 = AeroLaws.reynolds
    v16 = 1.225 * v16
    v11 = v15(v16, v12, wing_area_m2 / wingspan_m, v14)
    v13 = v12 / math.sqrt(401.87 * v14)
    v15 = math.floor(v11 + 0.5)

    if v15 ~= nil then
        u3863.REYNOLDS_REF = v15
        u3869.REYNOLDS_REF = "D"
    end

    v15 = math.floor(v13 * 1000 + 0.5) / 1000

    if v15 ~= nil then
        u3863.REYNOLDS_REF_MACH = v15
        u3869.REYNOLDS_REF_MACH = "D"
    end

    v14 = AeroLaws.skinFriction(v11, v13)
    v15 = v44.REAR or 1.25 * v44.FRONT
    v44.REAR = v15
    v15 = v44.LEFT or 0.75 * length_m * fuselage_diameter_m
    v44.LEFT = v15
    v15 = v44.RIGHT or v44.LEFT
    v44.RIGHT = v15
    v15 = v44.TOP or 0.9 * length_m * fuselage_diameter_m
    v44.TOP = v15
    v15 = v44.BOTTOM or v44.TOP
    v44.BOTTOM = v15

    for k3, m in pairs(v44) do
        v21 = m * 1000 + 0.5
        v44[k3] = math.floor(v21) / 1000
    end

    v15 = if not Advanced.fuselage_cda_m2 then "D" else if v45 ~= "A" then "D" else "A"

    if v44 ~= nil then
        u3863.FUSELAGE_CDA_M2 = v44
        u3869.FUSELAGE_CDA_M2 = v15
    end

    v15 = u4155.cd0 or (wing_cd0 * wing_area_m2 + v44.FRONT) / wing_area_m2
    u4155.cd0 = v15
    v18, v19 = atmos.isa(Performance.max_level_alt_m or 0)
    v15 = v18
    v16 = v19
    v13 = if not retractable_gear then 1 else 0.75
    v17 = nil
    v12 = AeroLaws.inducedK(v30, 1.25, v38 * 180 / 3.141592653589793, sweep_deg, AeroLaws.suctionShare(Advanced.overrides, 0))

    for i5 = 700, 15, -1 do
        v11 = 0.6125 * v15 * i5 * i5
        v2 = mtow_kg * 9.80665 / (v11 * wing_area_m2)
        v21 = 401.87 * v16
        v25 = i5 / math.sqrt(v21)
        v45 = speedCurveAt(DRAG_CURVE, i5)
        v20 = AeroLaws.skinFriction(AeroLaws.reynolds(1.225 * v15, i5, wing_area_m2 / wingspan_m, v16), v25)
            / v14

        if v11 * (wing_cd0 * wing_area_m2 * v13 * v20 * v45 + v44.FRONT * v20 * v45)
            + v11 * wing_area_m2 * AeroLaws.waveDragCD(u9181, v25, v2)
            + v11 * wing_area_m2 * v2 * v2
                * AeroLaws.inducedK(v30, 1.25, v38 * 180 / 3.141592653589793, sweep_deg, AeroLaws.suctionShare(Advanced.overrides, v2))
                * AeroLaws.inducedMult(u9181, v25, v12, v38 * 180 / 3.141592653589793)
            <= v9(i5, v15, true, v16) then
            v17 = i5
            break
        end
    end

    v18 = v17 and v17 / 0.514444
    u4155.vmaxPred = v18

    if v46 and v17 then
        v18 = math.abs(v17 / 0.514444 - v46)

        if 0.08 * v46 < v18 then
            warnf("with this drag and engine the model tops out near %.0f kt at %.0f m, not the spec's %.0f kt", v17 / 0.514444, Performance.max_level_alt_m or 0, v46)
        end
    end

    v14 = Systems.flaps and Systems.flaps.drag_cd or v24.flapCD
    v15 = math.floor(v14 / wing_cd0 * 100 + 0.5) / 100

    if v15 ~= nil then
        u3863.FLAPS_DRAG = v15
        u3869.FLAPS_DRAG = "C"
    end

    if Systems.spoilers and Systems.spoilers.cd then
        v15 = Systems.spoilers.cd

        if v15 ~= nil then
            u3863.SPOILER_CD = v15
            u3869.SPOILER_CD = "A"
        end
    end

    if Systems.speedbrake and Systems.speedbrake.drag then
        v15 = Systems.speedbrake.drag

        if v15 ~= nil then
            u3863.AIRBRAKE_DRAG = v15
            u3869.AIRBRAKE_DRAG = "A"
        end
    end

    if Systems.anti_skid ~= nil then
        v15 = Systems.anti_skid

        if v15 ~= nil then
            u3863.ANTISKID = v15
            u3869.ANTISKID = "A"
        end
    end

    v14 = 0.45 * length_m
    v15 = Geometry.htail_area_m2
        or math.floor(v24.vh * wing_area_m2 * v32 / v14 * 100 + 0.5) / 100
    v16 = if not Geometry.htail_area_m2 then "D" else "A"

    if v15 ~= nil then
        u3863.TAIL_AREA_M2 = v15
        u3869.TAIL_AREA_M2 = v16
    end

    v15 = Geometry.vtail_area_m2
        or math.floor(v24.vv * wing_area_m2 * wingspan_m / v14 * 100 + 0.5) / 100
    v16 = if not Geometry.vtail_area_m2 then "D" else "A"

    if v15 ~= nil then
        u3863.FIN_AREA_M2 = v15
        u3869.FIN_AREA_M2 = v16
    end

    if Mass.static_margin_net_pct then
        v15 = Mass.static_margin_net_pct

        if v15 ~= nil then
            u3863.STATIC_MARGIN_NET_PCT = v15
            u3869.STATIC_MARGIN_NET_PCT = "A"
        end
    end

    if Mass.static_margin_m then
        v15 = Mass.static_margin_m * CleanRigging

        if v15 ~= nil then
            u3863.STATIC_MARGIN = v15
            u3869.STATIC_MARGIN = "A"
        end
    elseif Mass.static_margin_pct_mac then
        v15 = Mass.static_margin_pct_mac / 100 * (wing_area_m2 / wingspan_m) * CleanRigging

        if v15 ~= nil then
            u3863.STATIC_MARGIN = v15
            u3869.STATIC_MARGIN = "A"
        end

        warnf("Mass.static_margin_pct_mac is the old field -- write static_margin_m = %.3f instead (metres aft of the CG)", Mass.static_margin_pct_mac / 100 * (wing_area_m2 / wingspan_m))
    end

    v14 = Mass.radii_of_gyration or v24.radii

    if not v26 then
        warnf("no rig to measure -- INERTIA_* left at CONFIG_DEFAULTS")
    else
        v15 = #v26.parts

        if not (v15 > 0) then
            warnf("no rig to measure -- INERTIA_* left at CONFIG_DEFAULTS")
        else
            v10 = rigInertia(v26, v40, fuelKgL, v23)

            if v10 then
                v9 = v10.mass
                local v56 = {
                    roll = v9 * (v14[1] * wingspan_m / 2) ^ 2,
                    pitch = v9 * (v14[2] * length_m / 2) ^ 2,
                    yaw = v9 * (v14[3] * (wingspan_m + length_m) / 4) ^ 2,
                }
                v15 = math.max(v56.roll, v56.pitch) * 1.02
                v16 = v56.roll + v56.pitch

                if v56.yaw < v15 or v16 < v56.yaw then
                    v56.yaw = math.clamp(v56.yaw, math.min(v15, v16), v16)
                end

                v16 = if not Mass.radii_of_gyration then "D" else "A"
                v17 = math.floor(v56.roll / v10.roll * 100 + 0.5) / 100

                if v17 ~= nil then
                    u3863.INERTIA_ROLL = v17
                    u3869.INERTIA_ROLL = v16
                end

                v17 = math.floor(v56.pitch / v10.pitch * 100 + 0.5) / 100

                if v17 ~= nil then
                    u3863.INERTIA_PITCH = v17
                    u3869.INERTIA_PITCH = v16
                end

                v17 = math.floor(v56.yaw / v10.yaw * 100 + 0.5) / 100

                if v17 ~= nil then
                    u3863.INERTIA_YAW = v17
                    u3869.INERTIA_YAW = v16
                end

                u4155.inertia = {target = v56, rig = v10}
            end
        end
    end

    v15 = Controls.personality or v24.persona
    v16 = if not Controls.personality then "C" else "A"

    if v15 ~= nil then
        u3863.AIM_PERSONALITY = v15
        u3869.AIM_PERSONALITY = v16
    end

    v14 = v38 * 180 / 3.141592653589793
    v43 = wing_area_m2 / wingspan_m
    v40 = Mass.static_margin_m
        or Mass.static_margin_pct_mac and Mass.static_margin_pct_mac / 100 * v43

    if v40 and v40 > 0 then
        v15 = math.floor((math.clamp(0.72 * v14 * v40 / v43, 0.08, 0.88)) * 1000 + 0.5)
            / 1000

        if v15 ~= nil then
            u3863.CM_ELEV = v15
            u3869.CM_ELEV = "D"
        end
    end

    v43 = math.clamp(v31, 0, 1)
    v40 = 0.16666666666666666 * (v43 * 2 + 1) / (v43 + 1)
    v43 = 2 * v14 * v40 * v40 + 0.1125
    v14 = Controls.roll_pb2v or (if not (mtow_kg > 60000) then 0.09 else 0.07)
    v15 = math.floor(v14 * v43 * 10000 + 0.5) / 10000
    v16 = if not Controls.roll_pb2v then "D" else "A"

    if v15 ~= nil then
        u3863.CL_AIL = v15
        u3869.CL_AIL = v16
    end

    v15 = if not Controls.roll_pb2v then "D" else "A"

    if v14 ~= nil then
        u3863.ROLL_PB2V = v14
        u3869.ROLL_PB2V = v15
    end

    u3863.INDI_G_TRIM_ROLL = 1
    u3869.INDI_G_TRIM_ROLL = "D"
    u3863.INDI_G_TRIM_PITCH = 1
    u3869.INDI_G_TRIM_PITCH = "D"

    if Controls.bank_limit_deg then
        v15 = Controls.bank_limit_deg

        if v15 ~= nil then
            u3863.AIM_BANK_LIMIT_DEG = v15
            u3869.AIM_BANK_LIMIT_DEG = "A"
        end
    end

    if Controls.fbw_default then
        v38 = {manual = 0, envelope = 1, fbw = 2}
        v37 = v38[Controls.fbw_default]

        if v37 == nil then
            warnf("Controls.fbw_default '%s' is not manual / envelope / fbw", Controls.fbw_default)
        elseif v37 ~= nil then
            u3863.FLIGHT_MODE_DEFAULT = v37
            u3869.FLIGHT_MODE_DEFAULT = "A"
        end
    end

    v33 = Systems.flaps or {}
    v15 = v33.notches or 3
    v16 = if not v33.notches then "C" else "A"

    if v15 ~= nil then
        u3863.FLAP_NOTCHES = v15
        u3869.FLAP_NOTCHES = v16
    end

    v15 = v33.max_deg or 40
    v16 = if not v33.max_deg then "C" else "A"

    if v15 ~= nil then
        u3863.SURFACE_FLAP_DEG = v15
        u3869.SURFACE_FLAP_DEG = v16
    end

    v15 = math.floor(1 / (v33.rate_s or 3) * 1000 + 0.5) / 1000
    v16 = if not v33.rate_s then "C" else "A"

    if v15 ~= nil then
        u3863.FLAP_RATE = v15
        u3869.FLAP_RATE = v16
    end

    for k4, i6 in pairs(u201) do
        if i6 ~= nil then
            u3863[k4] = i6
            u3869[k4] = "C"
        end
    end

    for k5, i7 in pairs(u242) do
        if i7 ~= nil then
            u3863[k5] = i7
            u3869[k5] = "C"
        end
    end

    if Controls.elevator_deg then
        v15 = Controls.elevator_deg

        if v15 ~= nil then
            u3863.SURFACE_ELEVATOR_DEG = v15
            u3869.SURFACE_ELEVATOR_DEG = "A"
        end
    end

    if Controls.aileron_deg then
        v15 = Controls.aileron_deg

        if v15 ~= nil then
            u3863.SURFACE_AILERON_DEG = v15
            u3869.SURFACE_AILERON_DEG = "A"
        end
    end

    if Controls.rudder_deg then
        v15 = Controls.rudder_deg

        if v15 ~= nil then
            u3863.SURFACE_RUDDER_DEG = v15
            u3869.SURFACE_RUDDER_DEG = "A"
        end
    end

    if Controls.mouse_curve then
        v15 = Controls.mouse_curve

        if v15 ~= nil then
            u3863.MOUSE_CURVE = v15
            u3869.MOUSE_CURVE = "A"
        end
    end

    v15 = Controls.actuator_rate_dps
    v16 = "A"

    if not v15 then
        v15 = if v24.persona ~= "fighter" then if v24.persona ~= "airliner" then 90 else 45 else 70

        if mtow_kg > 60000 then
            v15 = math.min(v15, 35)
        end

        v16 = "D"
    end

    v18 = Controls.elevator_deg or 25
    v19 = Controls.aileron_deg or 20
    v19 = v15 / (math.max(v18, v19)) * 100 + 0.5
    v32 = math.floor(v19) / 100

    if v32 ~= nil then
        u3863.CS_MAX_SLEW = v32
        u3869.CS_MAX_SLEW = v16
    end

    if v32 ~= nil then
        u3863.INDI_AUTH = v32
        u3869.INDI_AUTH = v16
    end

    u4155.actuator = v15
    v31 = View.camera_offset_m

    if not v31 then
        v15 = (Vector3.new(0, 0.35 * length_m, 2.3 * length_m)) * CleanRigging
            * (u4155.scale or 1)

        if v15 ~= nil then
            u3863.CAMERA_OFFSET = v15
            u3869.CAMERA_OFFSET = "D"
        end
    else
        v15 = (not (typeof(v31) ~= "Vector3") and v31
            or Vector3.new(v31[1] or v31.x or 0, v31[2] or v31.up or 0, v31[3] or v31.back or 0))
            * CleanRigging

        if v15 ~= nil then
            u3863.CAMERA_OFFSET = v15
            u3869.CAMERA_OFFSET = "A"
        end
    end

    if View.cockpit_fov then
        v15 = View.cockpit_fov

        if v15 ~= nil then
            u3863.COCKPIT_VIEW_FOV = v15
            u3869.COCKPIT_VIEW_FOV = "A"
        end
    end

    v15 = pairs
    v16 = Advanced.derivatives or {}

    for k6, i8 in v15(v16) do
        if i8 ~= nil then
            u3863[k6] = i8
            u3869[k6] = "A"
        end
    end

    u4155.overrides = {}
    v15 = pairs
    v16 = Advanced.overrides or {}

    for k7, i9 in v15(v16) do
        if i9 ~= nil then
            u3863[k7] = i9
            u3869[k7] = "O"
        end

        v20 = u4155.overrides
        v22 = tostring(i9)

        table.insert(v20, (("%s=%s"):format(k7, v22)))
    end

    table.sort(u4155.overrides)

    u3863.SPEC_SCHEMA = 2

    return u3863, u4155
end

function u0.summary(a1, a2, a3) -- Line: 1058
    local function v1(a1) -- Line: 1059; upvalues: a2 (val)
        return a2.src[a1] or "-"
    end

    local tags = a2.tags or {}
    local v2 = not (a1.ENGINE_TYPE ~= "jet") and ("T/W %.2f D"):format(a2.tw or 0)
        or ("P/W %.0f W/kg D"):format(a2.pw or 0)
    local class = a2.class

    return ("[PlaneHi] Spec v2 <- %s (%s%s): scale x%.2f D | S %.1f m2 %s  b %.1f m %s  AR %.1f D | dry %.0f kg %s  mtow %.0f | CLmax %.2f %s @ %.1f deg %s  Vs %.0f/%.0f kt %s | CD0 %.4f %s  Vmax %.0f kt D | Mcr %.2f Mdd %.2f sweep %.0f %s wave %.2f m2 %s | %s | I r/p/y %.2f/%.2f/%.2f %s | fuel %.3f L/s/part %s | (A authored, D derived, C class default)"):format(a3 or "?", class, a2.name and ", " .. a2.name or "", a2.scale or 1, a1.WING_AREA_M2, a2.src.WING_AREA_M2 or "-", a1.WING_SPAN_M, a2.src.WING_SPAN_M or "-", a2.AR or 0, a1.AIRCRAFT_MASS_KG, a2.src.AIRCRAFT_MASS_KG or "-", a2.mtow or 0, a2.clmax or 0, tags.clmax or "-", a2.alphaS or 0, tags.alphaS or "-", a2.vs1 or 0, a2.vs0 or 0, tags.vs1 or "-", a2.cd0 or 0, a2.src.FUSELAGE_CDA_M2 or "-", a2.vmaxPred or 0, a2.mcrit or 0, a2.mdd or 0, a1.WING_SWEEP_DEG or 0, a2.src.WING_SWEEP_DEG or "-", a1.WAVE_DRAG_DQ_M2 or 0, a2.src.WAVE_DRAG_DQ_M2 or "-", v2, a1.INERTIA_ROLL or 0, a1.INERTIA_PITCH or 0, a1.INERTIA_YAW or 0, a2.src.INERTIA_ROLL or "-", a1.FUEL_BURN_RATE or 0, a2.src.FUEL_BURN_RATE or "-")
end

function u0.printReport(a1, a2, a3) -- Line: 1076; upvalues: u0 (val)
    print(u0.summary(a1, a2, a3))

    if #a2.overrides > 0 then
        print("[PlaneHi]   spec overrides (verbatim flat keys): " .. table.concat(a2.overrides, "  "))
    end

    for i, v in ipairs(a2.warnings) do
        warn("[PlaneHi] spec: " .. v)
    end
end

function u0.deadKeyLine(a1, a2) -- Line: 1085; upvalues: u0 (val)
    if type(a1) ~= "table" then
        return nil
    end

    local v1 = {}

    for i, v in ipairs(u0.DEAD_KEYS) do
        if a1[v] ~= nil then
            table.insert(v1, v)
        end
    end

    if #v1 == 0 then
        return nil
    end

    return ("[PlaneHi] %s is a legacy flat Config; %d key(s) nothing reads (or init overwrites) -- delete them or convert with AircraftSpec.fromLegacy: %s"):format(a2 or "Config", #v1, (table.concat(v1, ", ")))
end

function u0.Resolve(a1, a2, a3) -- Line: 1095; upvalues: u0 (val)
    local v1

    if type(a1) == "table" and a1.schema == 2 then
        local v2
        v1, v2 = u0.toConfig(a1, a2)

        u0.printReport(v1, v2, a3)

        return v1, v2
    end

    v1 = u0.deadKeyLine(a1, a3)

    if v1 then
        warn(v1)
    end

    return a1
end

function u0.fromLegacy(a1, a2) -- Line: 1109; upvalues: curvePeak (val), CleanRigging (val), u0 (val), u201 (val)
    local X, Y, Z, v1, v2, v3, v4, v5, v6, v7
    local u991 = {}

    local function line(a1, ...) -- Line: 1111; upvalues: u991 (val)
        table.insert(u991, 0 < (select("#", ...)) and a1:format(...) or a1)
    end

    local function num(a1) -- Line: 1112
        if a1 == nil then
            return "nil"
        end

        return (tostring((math.floor(a1 * 1000 + 0.5)) / 1000))
    end

    local v8 = a1.ENGINE_TYPE == "jet"
    local v9 = nil
    local PROFILES = a1.PROFILES and a1.PROFILES.LIFT_CURVE

    if PROFILES then
        _, v7 = curvePeak(PROFILES)
        v9 = v7
    end

    line("-- v2 spec generated from the legacy Config of %s. Fill every TODO from published data.", a2 or "?")
    line("return {")
    line("\tschema = 2,")
    line("\tIdentity = { class = %q, name = %q },   -- TODO: check class", if not v8 then "light_single" else if not a1.AB_THRUST_MULT then "bizjet" else "fighter", a2 or "?")

    local WING_SPAN_M = a1.WING_SPAN_M
    local WING_AREA_M2 = a1.WING_AREA_M2
    local v10 = if WING_AREA_M2 ~= nil then
        tostring((math.floor(WING_AREA_M2 * 1000 + 0.5)) / 1000)
    else
        "nil"

    line("\tGeometry = { wingspan_m = %s, wing_area_m2 = %s, length_m = nil,   -- TODO length_m", if WING_SPAN_M ~= nil then tostring((math.floor(WING_SPAN_M * 1000 + 0.5)) / 1000) else "nil", v10)

    local TAIL_AREA_M2 = a1.TAIL_AREA_M2
    local FIN_AREA_M2 = a1.FIN_AREA_M2
    v10 = if FIN_AREA_M2 ~= nil then
        tostring((math.floor(FIN_AREA_M2 * 1000 + 0.5)) / 1000)
    else
        "nil"

    line("\t\thtail_area_m2 = %s, vtail_area_m2 = %s },", if TAIL_AREA_M2 ~= nil then tostring((math.floor(TAIL_AREA_M2 * 1000 + 0.5)) / 1000) else "nil", v10)

    local STATIC_MARGIN = a1.STATIC_MARGIN

    if a1.WING_AREA_M2 and a1.WING_SPAN_M then
        local v11 = a1.WING_AREA_M2 / a1.WING_SPAN_M
    end

    local AIRCRAFT_MASS_KG = a1.AIRCRAFT_MASS_KG
    line("\tMass = { empty_kg = %s, mtow_kg = nil, fuel_capacity_l = nil,   -- TODO (empty_kg was AIRCRAFT_MASS_KG, the dry mass)", if AIRCRAFT_MASS_KG ~= nil then tostring((math.floor(AIRCRAFT_MASS_KG * 1000 + 0.5)) / 1000) else "nil")

    if not STATIC_MARGIN then
        v10 = "nil"
    else
        v1 = STATIC_MARGIN / CleanRigging
        v10 = (if v1 ~= nil then tostring((math.floor(v1 * 1000 + 0.5)) / 1000) else "nil")
            or "nil"
    end

    line("\t\tstatic_margin_m = %s },   -- metres the neutral point sits aft of the CG", v10)
    line("\tPerformance = { stall_clean_kt = nil, stall_landing_kt = nil, max_level_kt = nil,   -- TODO")

    local VNE_KNOTS = a1.VNE_KNOTS
    local G_LIMIT_PITCH = a1.G_LIMIT_PITCH
    v1 = if G_LIMIT_PITCH ~= nil then
        tostring((math.floor(G_LIMIT_PITCH * 1000 + 0.5)) / 1000)
    else
        "nil"
    local G_LIMIT_NEG = a1.G_LIMIT_NEG
    local v12 = if G_LIMIT_NEG ~= nil then
        tostring((math.floor(G_LIMIT_NEG * 1000 + 0.5)) / 1000)
    else
        "nil"

    line("\t\tvne_kt = %s, ceiling_m = nil, g_max = %s, g_min = %s,", if VNE_KNOTS ~= nil then tostring((math.floor(VNE_KNOTS * 1000 + 0.5)) / 1000) else "nil", v1, v12)
    line("\t\tcl_max_clean = %s },   -- from the old lift curve's peak; delete once stall speeds are in", if v9 ~= nil then tostring((math.floor(v9 * 1000 + 0.5)) / 1000) else "nil")

    if not v8 then
        local PROP_TURBO_DENSITY = a1.PROP_TURBO_DENSITY
            and (1 - a1.PROP_TURBO_DENSITY ^ 0.23496792687798118) / 2.2558e-05
        local ENGINE_POWER_KW = a1.ENGINE_POWER_KW
            and math.floor(a1.ENGINE_POWER_KW / 0.745699872 * 1 + 0.5) / 1
        local PROP_RPM_MAX = a1.PROP_RPM_MAX
        v1 = if PROP_RPM_MAX ~= nil then
            tostring((math.floor(PROP_RPM_MAX * 1000 + 0.5)) / 1000)
        else
            "nil"

        if not PROP_TURBO_DENSITY then
            v12 = ""
        else
            v4 = math.floor(PROP_TURBO_DENSITY * 0.1 + 0.5) / 0.1
            v12 = ", critical_altitude_m = "
                .. (if v4 ~= nil then tostring((math.floor(v4 * 1000 + 0.5)) / 1000) else "nil")
                or ""
        end

        line("\tPowerplant = { type = \"piston\", count = 1, power_hp = %s, prop_rpm = %s%s },   -- TODO type/count (was per Engine part)", if ENGINE_POWER_KW ~= nil then tostring((math.floor(ENGINE_POWER_KW * 1000 + 0.5)) / 1000) else "nil", v1, v12)
    else
        local ENGINE_THRUST_KN = a1.ENGINE_THRUST_KN

        if not a1.ENGINE_THRUST_KN or not a1.AB_THRUST_MULT then
            v1 = "nil"
        else
            v12 = a1.ENGINE_THRUST_KN * a1.AB_THRUST_MULT
            v1 = (if v12 ~= nil then tostring((math.floor(v12 * 1000 + 0.5)) / 1000) else "nil")
                or "nil"
        end

        line("\tPowerplant = { type = \"jet\", count = 1, thrust_kn = %s, afterburner_kn = %s },   -- TODO count (was per Engine part)", if ENGINE_THRUST_KN ~= nil then tostring((math.floor(ENGINE_THRUST_KN * 1000 + 0.5)) / 1000) else "nil", v1)
    end

    local FLAP_NOTCHES = a1.FLAP_NOTCHES
    local SURFACE_FLAP_DEG = a1.SURFACE_FLAP_DEG
    v1 = if SURFACE_FLAP_DEG ~= nil then
        tostring((math.floor(SURFACE_FLAP_DEG * 1000 + 0.5)) / 1000)
    else
        "nil"

    if not a1.FLAP_RATE then
        v12 = "nil"
    else
        v2 = 1 / a1.FLAP_RATE
        v12 = (if v2 ~= nil then tostring((math.floor(v2 * 1000 + 0.5)) / 1000) else "nil")
            or "nil"
    end

    line("\tSystems = { flaps = { notches = %s, max_deg = %s, rate_s = %s }%s },", if FLAP_NOTCHES ~= nil then tostring((math.floor(FLAP_NOTCHES * 1000 + 0.5)) / 1000) else "nil", v1, v12, if a1.THRUST_REVERSER ~= false then "" else ", thrust_reverser = false")

    v10 = a1.AIM_PERSONALITY and ("%q"):format(a1.AIM_PERSONALITY) or "nil"
    local AIM_BANK_LIMIT_DEG = a1.AIM_BANK_LIMIT_DEG
    local MOUSE_CURVE = a1.MOUSE_CURVE
    v12 = if MOUSE_CURVE ~= nil then
        tostring((math.floor(MOUSE_CURVE * 1000 + 0.5)) / 1000)
    else
        "nil"

    line("\tControls = { personality = %s, bank_limit_deg = %s, mouse_curve = %s },", v10, if AIM_BANK_LIMIT_DEG ~= nil then tostring((math.floor(AIM_BANK_LIMIT_DEG * 1000 + 0.5)) / 1000) else "nil", v12)

    local CAMERA_OFFSET = a1.CAMERA_OFFSET

    if typeof(CAMERA_OFFSET) ~= "Vector3" then
        v10 = "nil"
    else
        v2 = CAMERA_OFFSET.X / CleanRigging
        v12 = if v2 ~= nil then tostring((math.floor(v2 * 1000 + 0.5)) / 1000) else "nil"
        v3 = CAMERA_OFFSET.Y / CleanRigging
        v2 = if v3 ~= nil then tostring((math.floor(v3 * 1000 + 0.5)) / 1000) else "nil"
        v4 = CAMERA_OFFSET.Z / CleanRigging
        v10 = ("{ %s, %s, %s }"):format(v12, v2, if v4 ~= nil then tostring((math.floor(v4 * 1000 + 0.5)) / 1000) else "nil")
            or "nil"
    end

    local COCKPIT_VIEW_FOV = a1.COCKPIT_VIEW_FOV
    line("\tView = { camera_offset_m = %s, cockpit_fov = %s },", v10, if COCKPIT_VIEW_FOV ~= nil then tostring((math.floor(COCKPIT_VIEW_FOV * 1000 + 0.5)) / 1000) else "nil")
    line("\tAdvanced = {")

    if a1.WING_CD0 then
        local WING_CD0 = a1.WING_CD0
        line("\t\twing_cd0 = %s,", if WING_CD0 ~= nil then tostring((math.floor(WING_CD0 * 1000 + 0.5)) / 1000) else "nil")
    end

    if type(a1.FUSELAGE_CDA_M2) == "table" then
        local FUSELAGE_CDA_M2_2 = a1.FUSELAGE_CDA_M2
        local REAR = FUSELAGE_CDA_M2_2.REAR
        local LEFT = FUSELAGE_CDA_M2_2.LEFT
        v1 = if LEFT ~= nil then tostring((math.floor(LEFT * 1000 + 0.5)) / 1000) else "nil"
        local RIGHT = FUSELAGE_CDA_M2_2.RIGHT
        v12 = if RIGHT ~= nil then tostring((math.floor(RIGHT * 1000 + 0.5)) / 1000) else "nil"
        local TOP = FUSELAGE_CDA_M2_2.TOP
        v2 = if TOP ~= nil then tostring((math.floor(TOP * 1000 + 0.5)) / 1000) else "nil"
        local BOTTOM = FUSELAGE_CDA_M2_2.BOTTOM
        v3 = if BOTTOM ~= nil then tostring((math.floor(BOTTOM * 1000 + 0.5)) / 1000) else "nil"
        local FRONT = FUSELAGE_CDA_M2_2.FRONT
        v4 = if FRONT ~= nil then tostring((math.floor(FRONT * 1000 + 0.5)) / 1000) else "nil"

        line("\t\tfuselage_cda_m2 = { REAR = %s, LEFT = %s, RIGHT = %s, TOP = %s, BOTTOM = %s },   -- FRONT (%s) is solved from max_level_kt", if REAR ~= nil then tostring((math.floor(REAR * 1000 + 0.5)) / 1000) else "nil", v1, v12, v2, v3, v4)
    end

    v9 = {}
    v9.WING_SPAN_M = 1
    v9.WING_AREA_M2 = 1
    v9.TAIL_AREA_M2 = 1
    v9.FIN_AREA_M2 = 1
    v9.AIRCRAFT_MASS_KG = 1
    v9.STATIC_MARGIN = 1
    v9.VNE_KNOTS = 1
    v9.G_LIMIT_PITCH = 1
    v9.G_LIMIT_NEG = 1
    v9.ENGINE_TYPE = 1
    v9.ENGINE_THRUST_KN = 1
    v9.AB_THRUST_MULT = 1
    v9.ENGINE_POWER_KW = 1
    v9.PROP_RPM_MAX = 1
    v9.PROP_TURBO_DENSITY = 1
    v9.FLAP_NOTCHES = 1
    v9.SURFACE_FLAP_DEG = 1
    v9.FLAP_RATE = 1
    v9.THRUST_REVERSER = 1
    v9.AIM_PERSONALITY = 1
    v9.AIM_BANK_LIMIT_DEG = 1
    v9.MOUSE_CURVE = 1
    v9.CAMERA_OFFSET = 1
    v9.COCKPIT_VIEW_FOV = 1
    v9.WING_CD0 = 1
    v9.FUSELAGE_CDA_M2 = 1
    v9.PROFILES = 1
    v9.METERS_PER_SECOND_TO_KNOTS = 1
    v9.THRUST_OFFSET = 1
    v9.DIHEDRAL_DEG = 1
    v9.WING_SPAN_STATION = 1
    v9.STALL_ANGLE = 1
    v9.STALL_RECOVERY_ANGLE = 1
    v9.FUEL_BURN_RATE = 1
    v9.FLAPS_LIFT_BONUS = 1
    v9.FLAPS_STALL_SHIFT = 1
    v9.FLAPS_DRAG = 1
    v8 = {}

    for i, v in ipairs(u0.DEAD_KEYS) do
        v8[v] = true
    end

    v7 = {
        AB_DETENT = 0.9,
        AB_DETENT_HOLD_TIME = 0.6,
        CS_MIN_SPEED = 0,
        ENGINE_COOL_RATE = 0.3,
        ENGINE_CRITICAL_TEMP = 1150,
        ENGINE_HEAT_RATE = 85,
        ENGINE_MAX_TEMP = 950,
        G_LIMIT_FADE = 0.25,
        MIN_AERO_SPEED = 2.2,
        RATE_HAT_CLAMP = 0.5,
        RUDDER_ASPECT_RATIO = 3,
        RUDDER_BETA_LIMIT = 18,
        SPIN_AUTOROTATION = 0,
        SPIN_DALPHA_CLAMP = 0.5,
        SPIN_DRAG_YAW_GAIN = 1,
        SPIN_TAIL_FADE = 0.75,
        STALL_BREAK_RANGE = 4,
        STALL_PITCH_BREAK = 0,
        STALL_WING_DROP = 0.15,
        THROTTLE_RATE = 0.5,
        WING_INDUCED_DRAG_FACTOR = 1.25,
        WING_STRIKE_SPEED = 7,
    }
    local v13 = {}

    for k, i2 in pairs(a1) do
        if not v9[k]
            and not v8[k]
            and u201[k] ~= i2
            and v7[k] ~= i2
            and type(i2) ~= "table" then
            if typeof(i2) ~= "Vector3" then
                v4 = not (type(i2) ~= "string") and ("%q"):format(i2) or tostring(i2)
            else
                X = i2.X
                v5 = if X ~= nil then tostring((math.floor(X * 1000 + 0.5)) / 1000) else "nil"
                Y = i2.Y
                v6 = if Y ~= nil then tostring((math.floor(Y * 1000 + 0.5)) / 1000) else "nil"
                Z = i2.Z
                v4 = ("Vector3.new(%s, %s, %s)"):format(v5, v6, if Z ~= nil then tostring((math.floor(Z * 1000 + 0.5)) / 1000) else "nil")
                    or not (type(i2) ~= "string") and ("%q"):format(i2) or tostring(i2)
            end

            table.insert(v13, (("%s = %s"):format(k, v4)))
        end
    end

    table.sort(v13)

    if #v13 > 0 then
        line("\t\toverrides = {   -- kept verbatim; delete what the derivations now cover (INERTIA_* especially)")

        for i3, j in ipairs(v13) do
            line("\t\t\t%s,", j)
        end

        line("\t\t},")
    end

    line("\t},")
    line("}")

    return table.concat(u991, "\n")
end

local function lambK(a1) -- Line: 1195
    local v1 = math.max(a1, 1.01)
    local v2 = math.sqrt(1 - 1 / (v1 * v1))
    local v3 = math.log((v2 + 1) / (1 - v2))
    local v4 = (1 - v2 * v2) * 2 / v2 ^ 3 * (v3 * 0.5 - v2)
    local v5 = 1 / (v2 * v2) - (1 - v2 * v2) / (v2 ^ 3 * 2) * v3

    return v4 / (2 - v4), v5 / (2 - v5)
end

local function bodyGeometry(a1, a2, a3, a4) -- Line: 1203; upvalues: lambK (val)
    local CFrame_2, Z, v1, v2, v3, v4, v5, v6
    local CFrame = a1.CFrame
    local v7 = {}
    local v8 = (1 / 0)
    local v9 = (-1 / 0)
    local _ipairs = ipairs
    local v10 = a2 or {}
    local v11, v12 = a3, a4

    for i, v in _ipairs(v10) do
        if v.Name == "Fuselage" then
            v1 = Vector3.new(1, 1, 1) * (1 / 0)
            v2 = Vector3.new(-1, -1, -1) * (1 / 0)
            v3 = v.Size / 2

            for i2, i3 in ipairs({-1, 1}) do
                for i4, j in ipairs({-1, 1}) do
                    for i5, k in ipairs({-1, 1}) do
                        CFrame_2 = v.CFrame
                        v5 = i3 * v3.X
                        v6 = j * v3.Y
                        Z = v3.Z
                        v4 = CFrame:PointToObjectSpace((CFrame_2:PointToWorldSpace((Vector3.new(v5, v6, k * Z)))))
                        v1 = v1:Min(v4)
                        v2 = v2:Max(v4)
                    end
                end
            end

            table.insert(
                v7,
                {lo = v1, hi = v2}
            )

            v8 = math.min(v8, v1.Z)
            v9 = math.max(v9, v2.Z)
        end
    end

    local v13 = v9 - v8

    if #v7 ~= 0 and not (v13 <= 0.1) then
        local v14, v15, v16, v17
        v10 = 0
        local v18 = {}

        for n = 0, 59 do
            v9 = v8 + (n + 0.5) * v13 / 60
            v2 = (1 / 0)
            v3 = (-1 / 0)
            v14 = (1 / 0)
            v15 = (-1 / 0)

            for i6, m in ipairs(v7) do
                if m.lo.Z <= v9 and v9 <= m.hi.Z then
                    v2 = math.min(v2, m.lo.X)
                    v3 = math.max(v3, m.hi.X)
                    v14 = math.min(v14, m.lo.Y)
                    v15 = math.max(v15, m.hi.Y)
                end
            end

            if v2 < v3 and v14 < v15 then
                v16 = 0.7853981633974483 * (v3 - v2) * (v15 - v14)
                v10 = math.max(v10, v16)
                v18[#v18 + 1] = {z = v9, S = v16}
            end
        end

        local v19 = 0
        local v20 = 0
        local S = 0

        for i7, i52 in ipairs(v18) do
            v17 = i52.S - S

            if v17 < 0 then
                break
            end

            v19 = v19 + v17
            v20 = v20 + v17 * i52.z
            S = i52.S
        end

        v1 = math.sqrt(v10 * 4 / 3.141592653589793)

        if v11 and v1 > 0 then
            v18 = (v11 * v12 / v1) ^ 2
            v19 = v19 * v18
            v20 = v20 * v18
            v1 = v11 * v12
        end

        v2, v3 = lambK(v13 / v1)
        v14 = {}
        v14.diameter = v1
        v14.fineness = v13 / v1
        v14.k1 = v2
        v14.k2 = v3
        v14.sFore = v19
        v14.zFore = v19 > 0 and v20 / v19 or v8

        return v14
    end

    return nil
end

function u0.staticMargins(a1, a2, a3) -- Line: 1250; upvalues: CleanRigging (val), u373 (val), bodyGeometry (val)
    local rig = a3.rig

    if rig and a3.inertia and a3.inertia.rig.com then
        local Parent = not (not script.Parent or not script.Parent:FindFirstChild("Wings"))
            and script.Parent
            or (game:GetService("ReplicatedStorage")):FindFirstChild("PlaneHi")
        local success, err_3 = pcall(require, (Parent:FindFirstChild("Wings")))
        local success_2, err = pcall(require, (Parent:FindFirstChild("Fuselage")))

        if success and success_2 then
            local Name, v1
            local spmNow = rig.spmNow
            local u220 = {}

            for k, v in pairs(a2) do
                u220[k] = v
            end

            u220.STUDS_PER_METER = spmNow
            u220.WING_AREA = a2.WING_AREA_M2 * spmNow * spmNow
            u220.WING_SPAN = a2.WING_SPAN_M * spmNow
            u220.WING_CHORD = u220.WING_AREA / u220.WING_SPAN
            u220.WING_ASPECT_RATIO = a2.WING_SPAN_M ^ 2 / a2.WING_AREA_M2
            u220.LIFT_POWER = 0.0006125000000000001 * u220.WING_AREA
            local TAIL_AREA_M2 = a2.TAIL_AREA_M2 and a2.TAIL_AREA_M2 * spmNow * spmNow
            u220.TAIL_AREA = TAIL_AREA_M2
            u220.RUDDER_POWER = 0.0006125000000000001 * (a2.FIN_AREA_M2 or 1) * spmNow * spmNow
            u220.WING_PARASITE_DRAG = 0.0006125000000000001 * (a2.WING_CD0 or 0.01)
            u220.WING_INDUCED_DRAG_FACTOR = u220.WING_INDUCED_DRAG_FACTOR or 1.25
            u220.WING_GROUND_EFFECT_HEIGHT = 28 * spmNow / CleanRigging
            u220.WING_GROUND_EFFECT_BONUS = 0.25
            local u199 = {}

            for i, i2 in ipairs(a1.Parent:GetDescendants()) do
                if i2:IsA("BasePart") then
                    Name = u373[i2.Name] or i2.Name
                    v1 = u199[Name] or {}
                    u199[Name] = v1

                    table.insert(u199[Name], i2)
                end
            end

            local success_3, err_2 = pcall(err_3.new, a1, u220, u199)

            if not success_3 then
                return nil, "Wings.new: " .. tostring(err_2)
            end

            local u141 = {}
            local success_4, err_4 = pcall(function()
                -- Line: 1284
                -- upvalues: a3 (val), spmNow (val), u199 (val), a1 (val), u220 (val), a2 (val), err_2 (val)
                -- upvalues: CleanRigging (upval), u141 (val), err (val), bodyGeometry (upval)
                local v1, v2
                local v3 = a3.inertia.rig.com * spmNow
                local v4 = Vector3.new(0, 0, 0)
                local _ipairs = ipairs
                local Wings = u199.Wings or {}

                for i, v in _ipairs(Wings) do
                    v4 = v4 + a1.CFrame:PointToObjectSpace((v:GetPivot()).Position)
                end

                local Wings_2 = u199.Wings or {}
                v4 = v4 / math.max(#Wings_2, 1)
                local WING_CHORD = u220.WING_CHORD
                local v5 = v4.Z - 0.25 * WING_CHORD

                if not a2.STATIC_MARGIN then
                    if a2.STATIC_MARGIN then
                        v5 = v3.Z + a2.STATIC_MARGIN * spmNow / CleanRigging
                    end
                elseif err_2:HasTailplane() then
                    v1, v2 = err_2:TailPowerForNeutralPoint(v5, v3.Z + a2.STATIC_MARGIN * spmNow / CleanRigging)

                    if v1 then
                        err_2:SetTailPower(v1)

                        v5 = v2
                    end
                elseif a2.STATIC_MARGIN then
                    v5 = v3.Z + a2.STATIC_MARGIN * spmNow / CleanRigging
                end

                v4 = err_2:GetNeutralPoint(v5)
                u141.without = 100 * (v4 - v3.Z) / WING_CHORD

                if not err_2:HasTailplane() then
                    v5 = 0
                else
                    v1 = err_2:_tailPower()
                    v5 = v1
                        * (1
                            - (err_2._dEpsdAlpha and err_2:_dEpsdAlpha()
                                or u220.TAIL_DOWNWASH or 0.35))
                        or 0
                end

                v1 = (err_2.liftPower + v5) * (err_2.liftSlope or 6.283185307179586)
                v5 = {}

                for k, i2 in pairs(u220) do
                    v5[k] = i2
                end

                if not v5.FUSELAGE_DIAMETER_M then
                    v5.FUSELAGE_MOMENT = true
                end

                v2 = err.new(a1, v5, u199)
                local v6 = bodyGeometry(a1, u199.Fuselage, a2.FUSELAGE_DIAMETER_M, spmNow)
                local GetBodyGeometry = v2.GetBodyGeometry and v2:GetBodyGeometry()

                if GetBodyGeometry
                    and v6
                    and 0.5 < (math.abs(GetBodyGeometry.zFore - v6.zFore)) then
                    u141.liveZForeBug = ("live Fuselage puts the forebody centroid at %.1f studs, the geometry says %.1f (FUSELAGE_DIAMETER_M rescale does not scale its first moment)"):format(GetBodyGeometry.zFore, v6.zFore)
                end

                u141.fuselageLive = v2.GetBodyGeometry ~= nil

                if v6 and v1 > 0 then
                    local v7 = (v6.k2 - v6.k1) * 0.0012250000000000002 * v6.sFore

                    if v5.FUSELAGE_BODY_FORCE == false then
                        u141.with = u141.without
                            + 100 * v7 * (v6.zFore - v3.Z) / v1 / WING_CHORD
                    else
                        u141.with = u141.without
                            + 100 * v7 * (v6.zFore - v4) / (v1 + v7) / WING_CHORD
                    end

                    u141.diameter = v6.diameter / spmNow
                    u141.fineness = v6.fineness
                end

                if v2.Destroy then
                    v2:Destroy()
                end
            end)

            if err_2.Destroy then
                err_2:Destroy()
            end

            local _ipairs = ipairs
            local _touchConns = err_2._touchConns or {}

            for i3, j in _ipairs(_touchConns) do
                j:Disconnect()
            end

            if not success_4 then
                return nil, (tostring(err_4))
            end

            return u141
        end

        return nil, "Wings/Fuselage did not load"
    end

    return nil, "no rig"
end

local u391 = {
    "AIRCRAFT_MASS_KG",
    "INERTIA_PITCH",
    "INERTIA_YAW",
    "INERTIA_ROLL",
    "STALL_ANGLE",
    "FLAPS_LIFT_BONUS",
    "FLAPS_DRAG",
    "WING_CD0",
    "ENGINE_POWER_KW",
    "ENGINE_THRUST_KN",
    "AB_THRUST_MULT",
    "FUEL_BURN_RATE",
    "VNE_KNOTS",
    "G_LIMIT_PITCH",
    "G_LIMIT_NEG",
    "TAIL_AREA_M2",
    "FIN_AREA_M2",
    "STATIC_MARGIN",
    "WING_SPAN_STATION",
    "AIM_PERSONALITY",
    "SURFACE_ELEVATOR_DEG",
    "MOUSE_CURVE",
}

function fmt(a1) -- Line: 1341; upvalues: keysOf (val), fmt (val)
    local v1

    if type(a1) == "number" then
        return (tostring((math.floor(a1 * 10000 + 0.5)) / 10000))
    end

    if typeof(a1) == "Vector3" then
        return ("(%s, %s, %s)"):format(math.floor(a1.X * 100 + 0.5) / 100, math.floor(a1.Y * 100 + 0.5) / 100, (math.floor(a1.Z * 100 + 0.5)) / 100)
    end

    if type(a1) ~= "table" then
        return (tostring(a1))
    end

    local v2 = {}

    for i, v in ipairs((keysOf(a1))) do
        v1 = a1[v]

        if type(v1) ~= "table" then
            if type(v1) ~= "table" then
                table.insert(v2, (tostring(v)) .. "=" .. (fmt(v1)))
            else
                table.insert(v2, (tostring(v)) .. "=" .. "{" .. #v1 .. " pts}")
            end
        elseif v1.aoa then
            table.insert(v2, (("%s:%s"):format(v1.aoa, v1.cl)))
        elseif type(v1) ~= "table" then
            table.insert(v2, (tostring(v)) .. "=" .. (fmt(v1)))
        else
            table.insert(v2, (tostring(v)) .. "=" .. "{" .. #v1 .. " pts}")
        end
    end

    return "{" .. (table.concat(v2, " ")) .. "}"
end

function u0.Preview(a1, a2)
    -- Line: 1357
    -- upvalues: findHull (val), u0 (val), keysOf (val), fmt (val), curvePeak (val), u391 (val)
    local v1, v2, v3, v4, v5
    local v6 = findHull(a1)

    if not v6 then
        warn("[AircraftSpec] Preview: no HullNode under " .. tostring(a1))
        return
    end

    local Config = v6:FindFirstChild("Config") and v6.Config:FindFirstChild("Config")

    if not Config then
        warn("[AircraftSpec] Preview: no HullNode.Config.Config")
        return
    end

    local Name = v6.Parent.Name
    local success, err = pcall(require, (Config:Clone()))

    if not success then
        warn("[AircraftSpec] Preview: Config does not load: " .. tostring(err))
        return
    end

    local v7 = {}

    if err.schema ~= 2 then
        table.insert(v7, u0.deadKeyLine(err, Name) or Name .. ": legacy flat Config, no dead keys")
        table.insert(v7, (u0.fromLegacy(err, Name)))
        print(table.concat(v7, "\n"))

        return err
    end

    local v8, v9 = u0.toConfig(err, v6)

    for i, v in ipairs((keysOf(v8))) do
        v4 = fmt(v8[v])
        v5 = v9.src[v]

        table.insert(v7, (("  %-28s %s  [%s]"):format(v, v4, v5 or "-")))
    end

    table.insert(v7, (u0.summary(v8, v9, Name)))

    if v9.solve then
        table.insert(v7, "  drag solve at max level: " .. v9.solve)
    end

    if v9.inertia then
        local target = v9.inertia.target
        local rig = v9.inertia.rig

        table.insert(v7, (("  inertia kg m2  target r/p/y %.0f/%.0f/%.0f  rig %.0f/%.0f/%.0f  at %.0f kg (rig fuel %.0f L)"):format(target.roll, target.pitch, target.yaw, rig.roll, rig.pitch, rig.yaw, rig.mass, v9.rigFuelL or 0)))
    end

    if v9.rig then
        table.insert(v7, (("  rig: span %.2f m, length %.2f m, authored dry %.0f kg, %d Engine part(s), prop %.2f m, %d tank(s)"):format(v9.rig.spanM or 0, v9.rig.lengthM or 0, v9.rig.dryKg, v9.rig.engineParts, v9.rig.propDiaM or 0, #v9.rig.tanks)))
    end

    local v10, v11 = u0.staticMargins(v6, v8, v9)

    if not v10 then
        table.insert(v7, "  static margin: not computed (" .. (tostring(v11)) .. ")")
    else
        local without = v10.without
        v2 = v10.with and ("%+.1f%%"):format(v10.with) or "n/a"

        if not v10.diameter then
            v3 = ""
        else
            local diameter = v10.diameter
            local fineness = v10.fineness
            v3 = (" (body %.2f m, fineness %.1f%s)"):format(diameter, fineness, if not v8.FUSELAGE_DIAMETER_M then ", boxes as drawn -- FUSELAGE_DIAMETER_M unset so it is OFF in flight" else "")
                or ""
        end

        table.insert(v7, (("  static margin (game's neutral-point path): %+.1f%% MAC without the fuselage moment, %s with it%s"):format(without, v2, v3)))

        if v10.liveZForeBug then
            table.insert(v7, "  NOTE: " .. v10.liveZForeBug)
        end

        if not v10.fuselageLive then
            table.insert(v7, "  (this place's Fuselage.luau has no slender-body moment yet: 'with' is what it WOULD be)")
        end

        if v10.with and v10.with < 5 and v8.FUSELAGE_DIAMETER_M then
            table.insert(v7, "  WARNING: with the fuselage moment the margin is below +5% MAC -- consider leaving fuselage_diameter_m unset")
        end
    end

    for i2, i3 in ipairs(v9.warnings) do
        table.insert(v7, "  WARNING: " .. i3)
    end

    if a2 then
        v1 = a2
    else
        v11 = (game:GetService("ServerStorage")):FindFirstChild("PlaneHi_ConfigBackup_PREV2_2026-09-30")
        v10 = v11 and v11:FindFirstChild(Name)

        if not v10 or not v10:IsA("ModuleScript") then
            v1 = a2
        else
            local success_2, err_2 = pcall(require, (v10:Clone()))
            v1 = if not success_2 then a2 else err_2
        end
    end

    if type(v1) == "table" then
        local v12, v13, v14, v15
        table.insert(v7, "  old -> new:")

        local PROFILES = v1.PROFILES and v1.PROFILES.LIFT_CURVE

        if PROFILES then
            local v16, v17 = curvePeak(PROFILES)
            table.insert(v7, (("    CLmax %.2f @ %s deg  ->  %.2f @ %.1f deg"):format(v17, tostring(v16), v9.clmax, v9.alphaS)))
        end

        for i4, j in ipairs(u391) do
            v2 = v1[j]
            v3 = v8[j]

            if v2 ~= nil or v3 ~= nil then
                v15 = ""

                if type(v2) == "number" and type(v3) == "number" and v2 ~= 0 and v3 ~= 0 then
                    v14 = v3 / v2

                    if v14 > 2 or v14 < 0.5 then
                        v15 = ("   <-- x%.2f"):format(v14)
                    end
                end

                v12 = fmt(v2)
                v13 = fmt(v3)

                table.insert(v7, (("    %-22s %s -> %s%s"):format(j, v12, v13, v15)))
            end
        end
    end

    print(table.concat(v7, "\n"))

    return v8, v9
end

return u0