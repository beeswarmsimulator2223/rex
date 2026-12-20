-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.HeliControls.LandingGear.GroundSurface
-- Decompile time: 16.58 ms

local v1, v2, v3, v4, v5
local u168 = {PAVED_MU_PEAK = 0.8, PAVED_MU_SLIDE = 0.6, PAVED_CRR = 0.015, TYRE_PRESSURE_PA = 300000}
local u199 = {
    paved = {
        crr = 0.015,
        crrWet = 0.015,
        muPeak = 0.8,
        muSlide = 0.6,
        muPeakWet = 0.5,
        muSlideWet = 0.35,
        iso = 0,
        rho = 0,
        sinkRef = 0,
        sinkN = 1,
        wetSoft = 0,
        antiskid = 1,
        paved = true,
    },
    cobble = {
        crr = 0.02,
        crrWet = 0.02,
        muPeak = 0.7,
        muSlide = 0.55,
        muPeakWet = 0.45,
        muSlideWet = 0.35,
        iso = 6.4e-05,
        rho = 0,
        sinkRef = 0,
        sinkN = 1,
        wetSoft = 0,
        antiskid = 0.95,
    },
    rock = {
        crr = 0.025,
        crrWet = 0.025,
        muPeak = 0.7,
        muSlide = 0.55,
        muPeakWet = 0.45,
        muSlideWet = 0.35,
        iso = 0.002048,
        rho = 0,
        sinkRef = 0,
        sinkN = 1,
        wetSoft = 0,
        antiskid = 0.9,
    },
    grass = {
        crr = 0.03,
        crrWet = 0.04,
        muPeak = 0.4,
        muSlide = 0.3,
        muPeakWet = 0.25,
        muSlideWet = 0.2,
        iso = 0.000512,
        rho = 1500,
        sinkRef = 0.0004,
        sinkN = 0.8,
        wetSoft = 1.5,
        antiskid = 0.85,
    },
    longgrass = {
        crr = 0.06,
        crrWet = 0.07,
        muPeak = 0.35,
        muSlide = 0.25,
        muPeakWet = 0.22,
        muSlideWet = 0.18,
        iso = 0.001024,
        rho = 1500,
        sinkRef = 0.0015,
        sinkN = 0.8,
        wetSoft = 1,
        antiskid = 0.85,
    },
    dirt = {
        crr = 0.02,
        crrWet = 0.03,
        muPeak = 0.45,
        muSlide = 0.35,
        muPeakWet = 0.25,
        muSlideWet = 0.2,
        iso = 0.000512,
        rho = 1600,
        sinkRef = 0.0006,
        sinkN = 0.7,
        wetSoft = 4,
        antiskid = 0.85,
    },
    gravel = {
        crr = 0.025,
        crrWet = 0.025,
        muPeak = 0.45,
        muSlide = 0.35,
        muPeakWet = 0.4,
        muSlideWet = 0.3,
        iso = 0.000256,
        rho = 1800,
        sinkRef = 0.0008,
        sinkN = 1,
        wetSoft = 0.3,
        antiskid = 0.8,
    },
    sand = {
        crr = 0.08,
        crrWet = 0.08,
        muPeak = 0.3,
        muSlide = 0.3,
        muPeakWet = 0.35,
        muSlideWet = 0.32,
        iso = 0.000256,
        rho = 1600,
        sinkRef = 0.025,
        sinkN = 1.1,
        wetSoft = -0.4,
        antiskid = 0.75,
    },
    mud = {
        crr = 0.06,
        crrWet = 0.06,
        muPeak = 0.2,
        muSlide = 0.15,
        muPeakWet = 0.2,
        muSlideWet = 0.15,
        iso = 0.001024,
        rho = 1700,
        sinkRef = 0.03,
        sinkN = 0.5,
        wetSoft = 0,
        antiskid = 0.75,
    },
    snow = {
        crr = 0.03,
        crrWet = 0.04,
        muPeak = 0.25,
        muSlide = 0.2,
        muPeakWet = 0.15,
        muSlideWet = 0.12,
        iso = 0.000128,
        rho = 400,
        sinkRef = 0.01,
        sinkN = 1.6,
        wetSoft = 0.5,
        antiskid = 0.75,
    },
    ice = {
        crr = 0.015,
        crrWet = 0.015,
        muPeak = 0.1,
        muSlide = 0.05,
        muPeakWet = 0.05,
        muSlideWet = 0.03,
        iso = 1.6e-05,
        rho = 0,
        sinkRef = 0,
        sinkN = 1,
        wetSoft = 0,
        antiskid = 0.65,
    },
    water = {
        crr = 0.02,
        crrWet = 0.02,
        muPeak = 0.1,
        muSlide = 0.05,
        muPeakWet = 0.1,
        muSlideWet = 0.05,
        iso = 0,
        rho = 1000,
        sinkRef = 0.06,
        sinkN = 1,
        wetSoft = 0,
        antiskid = 0.6,
    },
}

for k, v in pairs(u199) do
    v.name = k
    v5 = 0 < v.sinkRef
    v.soft = v5
    v1 = #k * 17.31
    v.seed = (v1 + string.byte(k, 1) * 0.713) % 97 + 0.5
end

u168.CLASSES = u199
local u32 = {
    [Enum.Material.Asphalt] = "paved",
    [Enum.Material.Concrete] = "paved",
    [Enum.Material.Pavement] = "paved",
    [Enum.Material.Slate] = "paved",
    [Enum.Material.SmoothPlastic] = "paved",
    [Enum.Material.Plastic] = "paved",
    [Enum.Material.Metal] = "paved",
    [Enum.Material.DiamondPlate] = "paved",
    [Enum.Material.CorrodedMetal] = "paved",
    [Enum.Material.Wood] = "paved",
    [Enum.Material.WoodPlanks] = "paved",
    [Enum.Material.Marble] = "paved",
    [Enum.Material.Granite] = "paved",
    [Enum.Material.Brick] = "cobble",
    [Enum.Material.Cobblestone] = "cobble",
    [Enum.Material.Grass] = "grass",
    [Enum.Material.LeafyGrass] = "longgrass",
    [Enum.Material.Ground] = "dirt",
    [Enum.Material.Salt] = "dirt",
    [Enum.Material.Pebble] = "gravel",
    [Enum.Material.Sand] = "sand",
    [Enum.Material.Mud] = "mud",
    [Enum.Material.Snow] = "snow",
    [Enum.Material.Ice] = "ice",
    [Enum.Material.Glacier] = "ice",
    [Enum.Material.Rock] = "rock",
    [Enum.Material.Basalt] = "rock",
    [Enum.Material.Sandstone] = "rock",
    [Enum.Material.Limestone] = "rock",
    [Enum.Material.CrackedLava] = "rock",
}
u168.BY_MATERIAL = u32
local u93 = {
    asphalt = "paved",
    concrete = "paved",
    pavement = "paved",
    runway = "paved",
    tarmac = "paved",
    turf = "grass",
    shortgrass = "grass",
    long_grass = "longgrass",
    tallgrass = "longgrass",
    ground = "dirt",
    soil = "dirt",
    earth = "dirt",
    pebble = "gravel",
    stones = "gravel",
    beach = "sand",
    slush = "snow",
    brick = "cobble",
    cobblestone = "cobble",
}
local u97 = setmetatable(
    {},
    {__mode = "k"}
)

local function resolveName(a1) -- Line: 158; upvalues: u93 (val), u199 (val)
    if type(a1) ~= "string" then
        return nil
    end

    local v1 = string.lower(a1)
    v1 = u93[v1] or v1

    return u199[v1] and v1 or nil
end

local function overrideFor(a1) -- Line: 165; upvalues: u97 (val), u93 (val), u199 (val)
    local Attribute, v1, v2
    local v3 = u97[a1]

    if v3 ~= nil then
        return v3
    end

    v3 = false
    local Parent = a1

    while Parent do
        if Parent == game or Parent == workspace then
            break
        end

        Attribute = Parent:GetAttribute("surface")

        if type(Attribute) == "string" then
            v2 = string.lower(Attribute)
            v2 = u93[v2] or v2
            v1 = u199[v2] and v2 or nil
        else
            v1 = nil
        end

        if v1 then
            v3 = v1
            break
        end

        Parent = Parent.Parent
    end

    u97[a1] = v3

    return v3
end

function u168.classify(a1, a2) -- Line: 179; upvalues: overrideFor (val), u32 (val), u199 (val)
    return u199[a1 and overrideFor(a1) or u32[a2] or "paved"]
end

function u168.get(a1) -- Line: 185; upvalues: u199 (val), u93 (val)
    local v1
    local v2 = a1

    if type(v2) == "string" then
        v2 = string.lower(v2)
        v2 = u93[v2] or v2
        v1 = u199[v2] and v2 or nil
    else
        v1 = nil
    end

    return u199[v1 or "paved"]
end

local u102 = nil

local function octaveNorm() -- Line: 190; upvalues: u102 (ref)
    local v1, v2, v3

    if u102 then
        return u102
    end

    local v4 = Random.new(8608)
    local v5 = 0

    for i = 1, 4096 do
        v1 = v4:NextNumber(-500, 500)
        v2 = v4:NextNumber(-500, 500)
        v3 = math.noise(v1 + 0.37, v2 + 0.61, 11.3)
        v5 = v5 + v3 * v3
    end

    u102 = 1 / math.max(math.sqrt(v5 / 4096), 0.0001)

    return u102
end

for k2, i in pairs(u199) do
    i.octaves = {}
    v2 = 0
    v3 = 16

    if 0 < i.iso then
        while 0.999999999 <= v3 / 2 do
            v4 = i.iso * 0.1 * 0.1 * v3 / 2 * 2 * 2
            table.insert(
                i.octaves,
                {lambda = v3, sigma = math.sqrt(v4)}
            )

            v2 = v2 + v4
            v3 = v3 / 2
        end
    end

    i.rms = math.sqrt(v2)
    v4 = 0 < i.rms
    i.rough = v4
end

function u168.height(a1, a2, a3, a4) -- Line: 218; upvalues: octaveNorm (val)
    local v1

    if not a1.rough then
        return 0
    end

    local v2 = 0
    local seed = a1.seed

    for i, v in ipairs(a1.octaves) do
        v1 = 1 / v.lambda
        v2 = v2 + v.sigma * math.noise(a2 * v1 + 0.37, a3 * v1 + 0.61, seed)
    end

    return v2 * octaveNorm() * (a4 or 1)
end

function u168.displacementCrr(a1, a2, a3, a4, a5) -- Line: 228; upvalues: u168 (val)
    if not (a3 <= 0) then
        local v1 = a1.rho or 0

        if not (v1 <= 0) then
            v1 = math.max(a4, 0.1) * 0.9
            local v2 = 0.5 * a1.rho * a2 * a2 * 0.75 * a3

            return v2 / (math.max(a5 or u168.TYRE_PRESSURE_PA, 50000) * v1)
        end
    end

    return 0
end

function u168.sinkDepth(a1, a2, a3, a4) -- Line: 235
    if a1.soft and not (a2 <= 0) then
        return (math.min(a1.sinkRef * math.max(1 + a1.wetSoft * (a3 or 0), 0.1) * a2 ^ (1 / a1.sinkN), 0.35 * a4))
    end

    return 0
end

function u168.sinkCrr(a1, a2, a3) -- Line: 242
    if a1 <= 0 then
        return 0
    end

    local v1 = math.clamp(a3 or 1, 0.2, 2.5)

    return math.sqrt(a1 / ((math.max(a2, 0.1)) * 2)) * 3 / ((v1 + 1) * (3 - v1))
end

function u168.props(a1, a2) -- Line: 248
    local u7 = math.clamp(a2 or 0, 0, 1)

    local function mix(a1, a2) -- Line: 250; upvalues: u7 (ref)
        return a1 + (a2 - a1) * u7
    end

    local muPeak = a1.muPeak
    local v1 = muPeak + (a1.muPeakWet - muPeak) * u7
    local muSlide = a1.muSlide
    local v2 = muSlide + (a1.muSlideWet - muSlide) * u7
    local crr = a1.crr

    return v1, v2, crr + (a1.crrWet - crr) * u7
end

local u123 = nil
local u124 = false

local function sampleRain(a1) -- Line: 256; upvalues: u124 (ref), u123 (ref)
    if not u124 then
        u124 = true
        local skies = game:GetService("ReplicatedStorage"):FindFirstChild("skies")

        if skies then
            local success, err = pcall(require, skies)

            if success then
                u123 = err
            end
        end
    end

    if not u123 then
        return 0
    end

    local success_2, err_2 = pcall(u123.sample, a1)

    if success_2 and type(err_2) == "table" and type(err_2.rain) == "number" then
        return (math.clamp(err_2.rain, 0, 1))
    end

    return 0
end

local u126 = {}
u126.__index = u126

function u168.newWetness() -- Line: 277; upvalues: u126 (val)
    return (setmetatable(
        {rain = 0, polled = (-1 / 0)},
        u126
    ))
end

function u126.step(a1, a2, a3) -- Line: 281; upvalues: sampleRain (val)
    local Attribute = workspace:GetAttribute("ground_wetness")

    if type(Attribute) == "number" then
        a1.w = math.clamp(Attribute, 0, 1)
        return a1.w
    end

    local v1 = os.clock()

    if 1 <= v1 - a1.polled then
        a1.polled = v1
        a1.rain = sampleRain(a3)
    end

    if a1.w == nil then
        a1.w = a1.rain
    end

    local w = a1.w
    v1 = if not (0.02 < a1.rain) then
        w - w * (1 - math.exp(-a2 / 900))
    else
        w + (1 - w) * (1 - math.exp(-a2 * a1.rain / 60))
    a1.w = v1

    return v1
end

return u168