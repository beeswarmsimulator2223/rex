-- Script path: game:GetService("ReplicatedStorage").PlaneHi.WindProfile
-- Decompile time: 2.41 ms

local u0 = {GRADIENT_HEIGHT_M = 500}

function u0.frictionVelocity(a1) -- Line: 114
    return math.max(a1 or 0, 0) * 0.04114732740652697
end

function u0.speedFraction(a1) -- Line: 122
    local v1 = math.max(a1 or 0, 2)

    if v1 >= 500 then
        return 1
    end

    return (math.clamp(math.log(v1 / 0.03) / 9.721165995742174, 0, 1))
end

function u0.windAt(a1, a2, a3) -- Line: 140; upvalues: u0 (val)
    if a1.Magnitude < 1e-06 then
        return a1
    end

    return a1 * u0.speedFraction((a2 or 0) / a3)
end

function u0.sigmas(a1, a2) -- Line: 153
    local v1 = math.max(a2 or 0, 0)
    local v2 = math.max(v1 < 500 and (1 - v1 / 500) ^ 0.75 or 0, 0.15)

    return a1 * 2.5 * v2, a1 * 1.9 * v2, a1 * 1.3 * v2
end

function u0.lengthScales(a1) -- Line: 181
    local v1 = math.max(a1 or 0, 2) / 0.3048

    if v1 >= 1750 then
        return 533.4, 533.4
    end

    return math.min(v1 / (v1 * 0.000823 + 0.177) ^ 1.2, 1750) * 0.3048, math.min(v1, 1750) * 0.3048
end

function u0.convectiveScale(a1) -- Line: 220
    local v1 = (a1 or 25) - 5

    if v1 <= 0 then
        return 0
    end

    return (v1 / 20) ^ 0.3333333333333333
end

return u0