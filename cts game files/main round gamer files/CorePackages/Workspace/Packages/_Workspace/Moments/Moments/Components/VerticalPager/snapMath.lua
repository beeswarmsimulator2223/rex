-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.VerticalPager.snapMath
-- Decompile time: 4.70 ms

local u0 = {}

function u0.advanceCriticalDampedSpring(a1, a2, a3, a4, a5)
    -- Line: 25
    -- types: a1: number, a2: number, a3: number, a4: number, a5: number
    local v1 = 6.283185307179586 * a5
    local v2 = a1 - a3
    local v3 = v1 * a4
    local v4 = math.exp(-v3)
    local v5 = a2 + v1 * v2
    local v6 = (v2 + v5 * a4) * v4
    local v7 = (a2 - v5 * v3) * v4

    return a3 + v6, v7
end

function u0.offsetForIndex(a1, a2) -- Line: 45; types: a1: number, a2: number
    return (a1 - 1) * a2
end

function u0.clampIndex(a1, a2) -- Line: 50; types: a1: number, a2: number
    if a2 <= 0 then
        return 1
    end

    return (math.clamp(a1, 1, a2))
end

function u0.projectSnapOffset(a1, a2, a3) -- Line: 62; types: a1: number, a2: number, a3: number
    return a1 - a2 * a3
end

function u0.resolveSnapIndex(a1, a2, a3, a4, a5)
    -- Line: 77
    -- upvalues: u0 (val)
    -- types: a1: number, a2: number, a3: number, a4: number, a5: number
    if not (a4 <= 0) and not (a3 <= 0) then
        local v1 = a1 / a3
        local v2 = u0.projectSnapOffset(a1, a2, a5) - a1
        local v3 = a3 * 0.5

        return u0.clampIndex(if not (v3 < v2) then if not (v2 < -v3) then math.round(v1) + 1 else math.ceil(v1) else math.floor(v1) + 2, a4)
    end

    return 1
end

function u0.getVisibleWindow(a1, a2, a3) -- Line: 109; upvalues: u0 (val); types: a1: number, a2: number, a3: number
    if a3 <= 0 then
        return {startIndex = 1, endIndex = 0}
    end

    local v1 = u0.clampIndex(a1, a3)

    return {
        startIndex = math.max(1, v1 - a2),
        endIndex = math.min(a3, v1 + a2),
    }
end

function u0.reindexAfterRemoval(a1, a2, a3)
    -- Line: 130
    -- upvalues: u0 (val)
    -- types: a1: number, a2: number, a3: number
    if a3 <= 0 then
        return 1
    end

    if a2 < a1 then
        return u0.clampIndex(a1 - 1, a3)
    end

    return u0.clampIndex(a1, a3)
end

function u0.neighborForRemoval(a1, a2) -- Line: 145; types: a1: number, a2: number
    if a1 < a2 then
        return a1 + 1
    end

    return a1 - 1
end

function u0.nearestIndexForOffset(a1, a2, a3)
    -- Line: 155
    -- upvalues: u0 (val)
    -- types: a1: number, a2: number, a3: number
    if a3 <= 0 or a2 <= 0 then
        return 1
    end

    return u0.clampIndex(math.round(a1 / a2) + 1, a3)
end

function u0.resolveSettleIndex(a1, a2, a3, a4, a5, a6)
    -- Line: 178
    -- upvalues: u0 (val)
    -- types: a1: number, a2: number, a3: number, a4: number, a5: number, a6: number?
    if not (a4 <= 0) and not (a3 <= 0) then
        local v1
        local v2 = (a2 - u0.offsetForIndex(a1, a3)) / a3
        local v3 = a1

        if a5 < v2 then
            v1 = math.max(1, (math.round(v2)))

            if a6 ~= nil then
                v1 = math.min(v1, a6)
            end

            v3 = a1 + v1
        elseif v2 < -a5 then
            v1 = math.min(-1, (math.round(v2)))

            if a6 ~= nil then
                v1 = math.max(v1, -a6)
            end

            v3 = a1 + v1
        end

        return u0.clampIndex(v3, a4)
    end

    return u0.clampIndex(a1, a4)
end

return u0