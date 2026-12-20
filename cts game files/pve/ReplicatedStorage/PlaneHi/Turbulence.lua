-- Script path: game:GetService("ReplicatedStorage").PlaneHi.Turbulence
-- Decompile time: 21.99 ms

local WindProfile = require(script.Parent.WindProfile)
local u5 = {}
u5.__index = u5

local function fbm(a1, a2, a3) -- Line: 167
    return (math.clamp(((math.noise(a1 % 256, a2 % 256, a3 % 256)) + 0.5 * (math.noise(a1 * 2.17 % 256, a2 * 2.17 % 256, a3 * 2.17 % 256))) / 0.2954, -3, 3))
end

local function ladder(a1, a2) -- Line: 199
    local v1 = math.log(math.max(a1, a2) / a2, 2)
    local v2 = math.floor(v1)
    local v3 = (v1 - v2) * 3.141592653589793 * 0.5
    v1 = a2 * 2 ^ v2

    return 1 / v1, 0.5 / v1, (math.cos(v3)), (math.sin(v3)), v2 * 61.7
end

local function ladderFbm(a1, a2, a3, a4, a5, a6, a7, a8, a9) -- Line: 208
    local v1 = a1 * a5
    local v2 = a2 * a5
    local v3 = a3 * a5 + a4 + a9
    local v4 = math.clamp(((math.noise(v1 % 256, v2 % 256, v3 % 256)) + 0.5 * (math.noise(v1 * 2.17 % 256, v2 * 2.17 % 256, v3 * 2.17 % 256))) / 0.2954, -3, 3)
        * a7
    v2 = a1 * a6
    v3 = a2 * a6
    local v5 = a3 * a6 + a4 + a9 + 61.7

    return v4
        + math.clamp(((math.noise(v2 % 256, v3 % 256, v5 % 256)) + 0.5 * (math.noise(v2 * 2.17 % 256, v3 * 2.17 % 256, v5 * 2.17 % 256))) / 0.2954, -3, 3)
            * a8
end

local u9 = 1

local function readTurbScale() -- Line: 237; upvalues: u9 (ref)
    local Attribute = workspace:GetAttribute("turbulence_scale")
    u9 = not (type(Attribute) ~= "number") and Attribute >= 0 and Attribute or 1
end

local Attribute = workspace:GetAttribute("turbulence_scale")
u9 = not (type(Attribute) ~= "number") and Attribute >= 0 and Attribute or 1

;(workspace:GetAttributeChangedSignal("turbulence_scale")):Connect(readTurbScale)

function u5.new(a1) -- Line: 245; upvalues: u5 (val)
    local v1 = setmetatable(
        {},
        u5
    )
    v1.config = a1
    v1.enabled = a1.TURBULENCE_ENABLED ~= false
    v1.studsPerMeter = a1.STUDS_PER_METER or 3.57
    v1.evolveRate = a1.TURB_EVOLVE_RATE or 0.05
    v1.spanGain = a1.TURB_SPAN_GAIN or 1
    v1.dAlphaClamp = a1.TURB_DALPHA_CLAMP or 0.12
    v1.rollScale = (a1.TURB_ROLL_LENGTH or 18) * v1.studsPerMeter
    v1.lastGust = Vector3.new(0, 0, 0)
    v1.lastSigmaMps = 0
    v1.lastSplit = 0

    return v1
end

function u5.GetIntensity(a1) -- Line: 280
    return a1.lastSigmaMps
end

function u5.GetGust(a1) -- Line: 284
    return a1.lastGust
end

function u5.GetSpanSplit(a1) -- Line: 288
    return a1.lastSplit
end

function u5.Sample(a1, a2, a3, a4, a5, a6, a7, a8, a9) -- Line: 310; upvalues: u9 (ref), WindProfile (val)
    debug.profilebegin("Turbulence:Sample")

    a1.lastGust = Vector3.new(0, 0, 0)
    a1.lastSplit = 0
    a1.lastSigmaMps = 0
    a1._field = nil

    if not a1.enabled then
        debug.profileend()
        return Vector3.new(0, 0, 0), 0
    end

    local v1 = a8 and a4 + a8 or a4
    local Magnitude = v1.Magnitude
    local v2 = (a9 or 0) * a1.studsPerMeter * u9

    if Magnitude < 0.001 and v2 <= 0 then
        debug.profileend()
        return Vector3.new(0, 0, 0), 0
    end

    local v3 = (a5 or 0) / a1.studsPerMeter
    local v4, v5, v6 = WindProfile.sigmas((WindProfile.frictionVelocity(Magnitude)) * u9, v3)

    if v2 > 0 then
        local v7 = v2 * 0.8
        v4 = math.sqrt(v4 * v4 + v2 * v2)
        v5 = math.sqrt(v5 * v5 + v2 * v2)
        v6 = math.sqrt(v6 * v6 + v7 * v7)
    end

    if v4 < 0.0001 then
        debug.profileend()
        return Vector3.new(0, 0, 0), 0
    end

    a1.lastSigmaMps = v4 / a1.studsPerMeter
    local v8, v9 = WindProfile.lengthScales(v3)
    v3 = v8 * a1.studsPerMeter
    v8 = workspace:GetServerTimeNow() - 1787000000
    v2 = workspace:GetAttribute("wind_steady_studs")
    local v10 = not (typeof(v2) ~= "Vector3") and v2 or a4
    local X = v10.X
    local Y = v10.Y
    local Z = v10.Z
    v2 = a2.X - X * v8
    v10 = a2.Y - Y * v8
    local v11 = a2.Z - Z * v8
    local v12 = v8 * a1.evolveRate
    local v13 = 10 * a1.studsPerMeter
    local v14 = math.log(math.max(v3, v13) / v13, 2)
    local v15 = math.floor(v14)
    local v16 = (v14 - v15) * 3.141592653589793 * 0.5
    v14 = v13 * 2 ^ v15
    local v17 = 1 / v14
    local v18 = 0.5 / v14
    local v19 = math.cos(v16)
    local v20 = math.sin(v16)
    local v21 = v15 * 61.7
    v13 = 0 + v12
    v16 = v2 * v17
    local v22 = v10 * v17
    local v23 = v11 * v17 + v13 + v21
    v14 = math.clamp(((math.noise(v16 % 256, v22 % 256, v23 % 256)) + 0.5 * (math.noise(v16 * 2.17 % 256, v22 * 2.17 % 256, v23 * 2.17 % 256))) / 0.2954, -3, 3)
        * v19
    v22 = v2 * v18
    v23 = v10 * v18
    local v24 = v11 * v18 + v13 + v21 + 61.7
    v3 = v14
        + math.clamp(((math.noise(v22 % 256, v23 % 256, v24 % 256)) + 0.5 * (math.noise(v22 * 2.17 % 256, v23 * 2.17 % 256, v24 * 2.17 % 256))) / 0.2954, -3, 3)
            * v20
    v14 = 137.31 + v12
    v22 = v2 * v17
    v23 = v10 * v17
    v24 = v11 * v17 + v14 + v21
    v15 = math.clamp(((math.noise(v22 % 256, v23 % 256, v24 % 256)) + 0.5 * (math.noise(v22 * 2.17 % 256, v23 * 2.17 % 256, v24 * 2.17 % 256))) / 0.2954, -3, 3)
        * v19
    v23 = v2 * v18
    v24 = v10 * v18
    local v25 = v11 * v18 + v14 + v21 + 61.7
    v13 = v15
        + math.clamp(((math.noise(v23 % 256, v24 % 256, v25 % 256)) + 0.5 * (math.noise(v23 * 2.17 % 256, v24 * 2.17 % 256, v25 * 2.17 % 256))) / 0.2954, -3, 3)
            * v20
    v14 = Vector3.new(v1.X, 0, v1.Z)
    local Unit = 0.001 < v14.Magnitude and v14.Unit or Vector3.new(1, 0, 0)
    v14 = Unit:Cross((Vector3.new(0, 1, 0)))
    v14 = 0.001 < v14.Magnitude and v14.Unit or Vector3.new(1, 0, 0)
    v15 = math.min(1, (a1.rollScale / (math.max(v9 * a1.studsPerMeter, 0.001))) ^ 0.3333333333333333)
    v9 = a3 * (a7 or 11.5)
    v16 = 1 / a1.rollScale
    v23 = (v2 - v9.X) * v16
    v24 = (v10 - v9.Y) * v16
    v25 = (v11 - v9.Z) * v16 + 613.09 + v12
    v22 = math.clamp(((math.noise(v23 % 256, v24 % 256, v25 % 256)) + 0.5 * (math.noise(v23 * 2.17 % 256, v24 * 2.17 % 256, v25 * 2.17 % 256))) / 0.2954, -3, 3)
    v24 = (v2 + v9.X) * v16
    v25 = (v10 + v9.Y) * v16
    local v26 = (v11 + v9.Z) * v16 + 613.09 + v12
    v23 = math.clamp(((math.noise(v24 % 256, v25 % 256, v26 % 256)) + 0.5 * (math.noise(v24 * 2.17 % 256, v25 * 2.17 % 256, v26 * 2.17 % 256))) / 0.2954, -3, 3)
    v11 = (v22 + v23) * 0.5
    v9 = Unit * (v3 * v4) + v14 * (v13 * v5) + Vector3.new(0, 1, 0) * (v11 * v6)
    v13 = math.max(a6 or 0, 1)
    v11 = math.clamp((v22 - v23) * 0.5 * v6 * v15 * a1.spanGain / v13, -a1.dAlphaClamp, a1.dAlphaClamp)
    a1.lastGust = v9
    a1.lastSplit = v11
    a1._field = {
        advX = X * v8,
        advY = Y * v8,
        advZ = Z * v8,
        drift = v12,
        invR = v16,
        invA = v17,
        invB = v18,
        wA = v19,
        wB = v20,
        offA = v21,
        sigmaU = v4,
        sigmaV = v5,
        sigmaW = v6,
        alongDir = Unit,
        acrossDir = v14,
    }

    debug.profileend()

    return v9, v11
end

function u5.GustAt(a1, a2) -- Line: 506
    local _field = a1._field

    if not _field then
        return (Vector3.new(0, 0, 0))
    end

    local v1 = a2.X - _field.advX
    local v2 = a2.Y - _field.advY
    local v3 = a2.Z - _field.advZ
    local v4 = 0 + _field.drift
    local invA = _field.invA
    local invB = _field.invB
    local wA = _field.wA
    local wB = _field.wB
    local offA = _field.offA
    local v5 = v1 * invA
    local v6 = v2 * invA
    local v7 = v3 * invA + v4 + offA
    local v8 = math.clamp(((math.noise(v5 % 256, v6 % 256, v7 % 256)) + 0.5 * (math.noise(v5 * 2.17 % 256, v6 * 2.17 % 256, v7 * 2.17 % 256))) / 0.2954, -3, 3)
        * wA
    v6 = v1 * invB
    v7 = v2 * invB
    local v9 = v3 * invB + v4 + offA + 61.7
    local v10 = v8
        + math.clamp(((math.noise(v6 % 256, v7 % 256, v9 % 256)) + 0.5 * (math.noise(v6 * 2.17 % 256, v7 * 2.17 % 256, v9 * 2.17 % 256))) / 0.2954, -3, 3)
            * wB
    local v11 = 137.31 + _field.drift
    local invA_2 = _field.invA
    local invB_2 = _field.invB
    local wA_2 = _field.wA
    local wB_2 = _field.wB
    local offA_2 = _field.offA
    v6 = v1 * invA_2
    v7 = v2 * invA_2
    v9 = v3 * invA_2 + v11 + offA_2
    local v12 = math.clamp(((math.noise(v6 % 256, v7 % 256, v9 % 256)) + 0.5 * (math.noise(v6 * 2.17 % 256, v7 * 2.17 % 256, v9 * 2.17 % 256))) / 0.2954, -3, 3)
        * wA_2
    v7 = v1 * invB_2
    v9 = v2 * invB_2
    local v13 = v3 * invB_2 + v11 + offA_2 + 61.7
    v4 = v12
        + math.clamp(((math.noise(v7 % 256, v9 % 256, v13 % 256)) + 0.5 * (math.noise(v7 * 2.17 % 256, v9 * 2.17 % 256, v13 * 2.17 % 256))) / 0.2954, -3, 3)
            * wB_2
    local v14 = v1 * _field.invR
    local v15 = v2 * _field.invR
    local v16 = v3 * _field.invR + 613.09 + _field.drift
    v11 = math.clamp(((math.noise(v14 % 256, v15 % 256, v16 % 256)) + 0.5 * (math.noise(v14 * 2.17 % 256, v15 * 2.17 % 256, v16 * 2.17 % 256))) / 0.2954, -3, 3)

    return _field.alongDir * (v10 * _field.sigmaU)
        + _field.acrossDir * (v4 * _field.sigmaV)
        + Vector3.new(0, 1, 0) * (v11 * _field.sigmaW)
end

return u5