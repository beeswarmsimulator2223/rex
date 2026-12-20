-- Script path: game:GetService("ReplicatedStorage").PlaneHi.AeroLaws
-- Decompile time: 16.81 ms

local u0 = {}
local u1 = {{1.05, 0.78}, {1.4, 0.62}, {2, 0.52}}
u0.LEGACY_WAVE_PEAK_CD0 = 3.2

function u0.smoothstep(a1, a2, a3) -- Line: 67
    if not (a2 <= a1) then
        local v1 = math.clamp((a3 - a1) / (a2 - a1), 0, 1)
        return v1 * v1 * (3 - v1 * 2)
    end

    if a2 <= a3 then
        return 1
    end

    return 0
end

local function helmbold(a1, a2, a3) -- Line: 76
    return 6.283185307179586 * a1
        / (math.sqrt(4 + a1 * a1 * ((math.max(a2, 0)) + a3) / 0.9025) + 2)
end

function u0.mdd(a1, a2) -- Line: 82
    local cosL = a1.cosL
    return a1.korn / cosL - a1.tc / (cosL * cosL)
        - (math.abs(a2 or 0)) / (10 * cosL * cosL * cosL)
end

function u0.geometry(a1) -- Line: 93; upvalues: u0 (val)
    local v1 = {
        AR = math.max(a1.AR or 6, 0.5),
        sweepDeg = math.abs(a1.sweepDeg or 0),
    }
    local v2 = math.rad((math.min(v1.sweepDeg, 70)))
    v1.cosL = math.cos(v2)
    v1.tan2 = math.tan(v2) ^ 2
    v1.tc = a1.tc or 0.12
    v1.korn = a1.korn or 0.87
    v1.mdd0 = math.clamp(u0.mdd(v1, 0), 0.3, 0.98)
    v1.mcr0 = v1.mdd0 - 0.1077217345015942
    local AR = v1.AR
    v1.cla0 = 6.283185307179586 * AR
        / (math.sqrt(4 + AR * AR * (1 + v1.tan2) / 0.9025) + 2)
    local AR_2 = v1.AR
    local v3 = 1 - v1.mdd0 * v1.mdd0
    v1.claFreeze = 6.283185307179586 * AR_2
        / (math.sqrt(4 + AR_2 * AR_2 * ((math.max(v3, 0)) + v1.tan2) / 0.9025)
            + 2)
    v1.mSup = math.sqrt(1 + 1 / (v1.AR * v1.AR))
    v1.cdwPeak = a1.cdwPeak or 0.032

    return v1
end

function u0.liftSlope(a1, a2) -- Line: 116
    local v1 = math.max(a2 or 0, 0)

    if v1 <= a1.mdd0 then
        local AR = a1.AR
        local v2 = 1 - v1 * v1
        local tan2 = a1.tan2

        return 6.283185307179586 * AR
            / (math.sqrt(4 + AR * AR * ((math.max(v2, 0)) + tan2) / 0.9025) + 2)
    end

    if v1 <= a1.mSup then
        return a1.claFreeze
    end

    local v3 = math.sqrt(v1 * v1 - 1)

    return (math.min(a1.claFreeze, 4 / v3 - 2 / (a1.AR * v3 * v3)))
end

function u0.liftSlopeRatio(a1, a2) -- Line: 126; upvalues: u0 (val)
    return (u0.liftSlope(a1, a2)) / a1.cla0
end

function u0.shockCLmaxFactor(a1, a2) -- Line: 131; upvalues: u1 (val)
    local v1 = a2 or 0

    if v1 <= a1.mcr0 then
        return 1
    end

    local mcr0 = a1.mcr0
    local v2 = 1

    for i, v in ipairs(u1) do
        if v1 <= v[1] then
            return v2 + (v[2] - v2) * (v1 - mcr0) / (v[1] - mcr0)
        end

        mcr0 = v[1]
        v2 = v[2]
    end

    return v2
end

function u0.transonic(a1, a2) -- Line: 146
    return (math.clamp(((a2 or 0) - a1.mcr0) / (1.05 - a1.mcr0), 0, 1))
end

function u0.waveDragCD(a1, a2, a3) -- Line: 156; upvalues: u0 (val)
    local v1 = a2 or 0

    if v1 <= 0.3 then
        return 0
    end

    local v2 = math.clamp(u0.mdd(a1, a3), 0.3, 0.98)
    local v3 = v2 - 0.1077217345015942

    if v1 <= v3 then
        return 0
    end

    local cdwPeak = a1.cdwPeak
    local v4 = math.min(0.0026930433625398558, cdwPeak)

    if v1 <= v2 then
        return (math.min(20 * (v1 - v3) ^ 4, cdwPeak))
    end

    if not (v1 < 1.05) then
        if v1 <= 1.2 then
            return cdwPeak
        end

        return cdwPeak
            * math.max(1 - 0.386 * (v1 - 1.2) ^ 0.57 * (1 - 3.141592653589793 * a1.sweepDeg ^ 0.77 / 100), 0.3)
    end

    v3 = 1.05 - v2
    local v5 = (v1 - v2) / v3
    local v6 = math.min(v3 * 0.1, (math.max(cdwPeak - v4, 0)) * 3)
    local v7 = v5 * v5
    local v8 = v5 * v5 * v5

    return (math.max((2 * v8 - 3 * v7 + 1) * v4 + (v8 - 2 * v7 + v5) * v6 + (-2 * v8 + 3 * v7) * cdwPeak, 0))
end

function u0.searsHaackDQ(a1, a2, a3) -- Line: 182
    if a1 and a2 and not (a2 <= 0) then
        return 14.137166941154069 * (a1 / a2) ^ 2 * (a3 or 1.6)
    end

    return nil
end

function u0.acShift(a1, a2) -- Line: 191
    local v1
    local v2 = a2 or 0

    if v2 <= a1.mcr0 then
        return 0
    end

    if not (v2 < a1.mSup) then
        local v3 = math.sqrt(v2 * v2 - 1)
        v1 = 0.25 * (1 - 1 / (2 * a1.AR * v3))
    else
        local v4
        local mcr0 = a1.mcr0
        local mSup = a1.mSup

        if not (mSup <= mcr0) then
            local v5 = math.clamp((v2 - mcr0) / (mSup - mcr0), 0, 1)
            v4 = v5 * v5 * (3 - v5 * 2)
        else
            v4 = if not (mSup <= v2) then 0 else 1
        end

        v1 = 0.125 * v4
    end

    return v1 * a1.cosL
end

u0.SUCTION_HI = 0.95
u0.SUCTION_LO = 0.2
u0.SUCTION_FROM = 15
u0.SUCTION_TO = 60

function u0.inducedK(a1, a2, a3, a4, a5) -- Line: 212; upvalues: u0 (val)
    local v1 = math.max(a1 or 6, 0.5)
    local v2 = a5

    if not v2 then
        local v3
        local SUCTION_HI = u0.SUCTION_HI
        local v4 = u0.SUCTION_HI - u0.SUCTION_LO
        local SUCTION_FROM = u0.SUCTION_FROM
        local SUCTION_TO = u0.SUCTION_TO
        local v5 = math.abs(a4 or 0)

        if not (SUCTION_TO <= SUCTION_FROM) then
            local v6 = math.clamp((v5 - SUCTION_FROM) / (SUCTION_TO - SUCTION_FROM), 0, 1)
            v3 = v6 * v6 * (3 - v6 * 2)
        else
            v3 = if not (SUCTION_TO <= v5) then 0 else 1
        end

        v2 = SUCTION_HI - v4 * v3
    end

    return v2 * (a2 or 1.25) / (3.141592653589793 * v1)
        + (1 - v2) / math.max(a3 or 6.283185307179586, 0.5)
end

function u0.suctionShare(a1, a2) -- Line: 225
    local v1
    local WING_LE_SUCTION = a1 and a1.WING_LE_SUCTION

    if type(WING_LE_SUCTION) ~= "number" then
        return nil
    end

    local WING_LE_SUCTION_CL = a1.WING_LE_SUCTION_CL

    if type(WING_LE_SUCTION_CL) ~= "table" then
        return WING_LE_SUCTION
    end

    local v2 = WING_LE_SUCTION_CL[1]
    local v3 = WING_LE_SUCTION_CL[2]
    local v4 = math.abs(a2 or 0)

    if not (v3 <= v2) then
        local v5 = math.clamp((v4 - v2) / (v3 - v2), 0, 1)
        v1 = v5 * v5 * (3 - v5 * 2)
    else
        v1 = if not (v3 <= v4) then 0 else 1
    end

    return WING_LE_SUCTION * (1 - v1)
end

function u0.inducedMult(a1, a2, a3, a4) -- Line: 240; upvalues: u0 (val)
    local v1 = a2 or 0

    if not (v1 <= a1.mdd0) and a3 and not (a3 <= 0) then
        local v2
        local mdd0 = a1.mdd0

        if not (mdd0 >= 1.2) then
            local v3 = math.clamp((v1 - mdd0) / (1.2 - mdd0), 0, 1)
            v2 = v3 * v3 * (3 - v3 * 2)
        else
            v2 = if not (v1 >= 1.2) then 0 else 1
        end

        return 1
            + v2
                * (math.max(1 / (math.max((a4 or a1.cla0) * u0.liftSlopeRatio(a1, v1), 0.5)) / a3, 1)
                    - 1)
    end

    return 1
end

function u0.viscosity(a1) -- Line: 250
    local v1 = math.max(a1 or 288.15, 100)
    return 1.716e-05 * (v1 / 273.15) ^ 1.5 * 383.54999999999995 / (v1 + 110.4)
end

function u0.reynolds(a1, a2, a3, a4) -- Line: 256; upvalues: u0 (val)
    return (a1 or 1.225) * math.abs(a2 or 0) * (a3 or 1) / u0.viscosity(a4)
end

function u0.skinFriction(a1, a2) -- Line: 263
    return 0.455 / math.log10((math.max(a1 or 100000, 100000))) ^ 2.58
        / (1 + 0.144 * (a2 or 0) ^ 2) ^ 0.65
end

return u0