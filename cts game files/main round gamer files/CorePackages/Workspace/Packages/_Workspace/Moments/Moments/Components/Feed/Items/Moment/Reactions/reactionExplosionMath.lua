-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.Moment.Reactions.reactionExplosionMath
-- Decompile time: 3.83 ms

local function clamp(a1, a2, a3) -- Line: 52; types: a1: number, a2: number, a3: number
    return (math.max(a2, (math.min(a3, a1))))
end

local function lerp(a1, a2, a3) -- Line: 56; types: a1: number, a2: number, a3: number
    return a1 + (a2 - a1) * a3
end

local function easeOutQuint(a1) -- Line: 60; types: a1: number
    return 1 - (1 - a1) ^ 5
end

local function easeOutQuad(a1) -- Line: 64; types: a1: number
    return 1 - (1 - a1) ^ 2
end

local function easeInQuad(a1) -- Line: 68; types: a1: number
    return a1 * a1
end

local function popScale(a1) -- Line: 73; types: a1: number
    if a1 <= 0 then
        return 0
    end

    if a1 < 0.15 then
        return (1 - (1 - a1 / 0.15) ^ 2) * 1.15 + 0
    end

    if a1 < 0.35 then
        return (a1 - 0.15) / 0.19999999999999998 * -0.1499999999999999 + 1.15
    end

    return 1
end

local function fadeTransparency(a1) -- Line: 85; types: a1: number
    if a1 <= 0.55 then
        return 0
    end

    local v1 = (a1 - 0.55) / 0.44999999999999996

    return (math.max(0, (math.min(1, v1 * v1))))
end

return {
    DURATION = 0.8,
    MAX_REACH = 110,
    REACH_MIN_FACTOR = 0.7,
    REACH_RANGE = 0.3,
    GRAVITY = 170,
    X_STRETCH = 1.4,
    Y_SQUASH_UP = 0.6,
    Y_STRETCH_DOWN = 1.5,
    ANGLE_JITTER = 0.5,
    SPIN_MIN = 90,
    SPIN_RANGE = 110,
    SIZE_MIN = 0.85,
    SIZE_RANGE = 0.3,
    MIN_PARTICLES = 12,
    MAX_PARTICLES = 16,
    FADE_START = 0.55,
    OVERSHOOT = 1.15,
    solveParticle = function(a1, a2) -- Line: 92; types: a1: number, a2: table
        local v1
        local v2 = math.max(0, (math.min(1, a1)))
        local v3 = a2.reach * (1 - (1 - v2) ^ 5)
        local v4 = v2 * 170 * v2
        local v5 = math.sin(a2.angle) * v3
        local v6 = if not (v5 >= 0) then 0.6 else 1.5
        local v7 = {
            x = math.cos(a2.angle) * v3 * 1.4,
            y = v5 * v6 + v4,
            rotation = a2.spin * v2,
        }
        local sizeScale = a2.sizeScale
        v7.scale = sizeScale
            * (if not (v2 <= 0) then
                if not (v2 < 0.15) then
                    if not (v2 < 0.35) then
                        1
                    else
                        (v2 - 0.15) / 0.19999999999999998 * -0.1499999999999999 + 1.15
                else
                    (1 - (1 - v2 / 0.15) ^ 2) * 1.15 + 0
            else
                0)

        if not (v2 <= 0.55) then
            local v8 = (v2 - 0.55) / 0.44999999999999996
            v1 = math.max(0, (math.min(1, v8 * v8)))
        else
            v1 = 0
        end

        v7.transparency = v1

        return v7
    end,
}