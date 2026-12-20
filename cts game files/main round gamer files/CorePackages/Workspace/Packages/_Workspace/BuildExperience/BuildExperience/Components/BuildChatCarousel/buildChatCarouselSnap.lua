-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.BuildChatCarousel.buildChatCarouselSnap
-- Decompile time: 3.00 ms

local u0 = {FLICK_VELOCITY = 500, MIN_FLICK_DISTANCE = 10, EDGE_RESISTANCE = 0.3}

function u0.offsetForIndex(a1, a2, a3) -- Line: 14; types: a1: number, a2: number, a3: number
    return (1 - a1) * (a2 + a3)
end

function u0.clampIndex(a1, a2) -- Line: 18; types: a1: number, a2: number
    if a2 <= 0 then
        return 1
    end

    return (math.clamp(a1, 1, a2))
end

function u0.nearestIndexForOffset(a1, a2, a3)
    -- Line: 26
    -- upvalues: u0 (val)
    -- types: a1: number, a2: number, a3: number
    if a2 <= 0 then
        return 1
    end

    return u0.clampIndex(math.round(-a1 / a2) + 1, a3)
end

function u0.resolveSnapIndex(a1, a2, a3, a4, a5, a6)
    -- Line: 39
    -- upvalues: u0 (val)
    -- types: a1: number, a2: number, a3: number, a4: number, a5: number, a6: number?
    local v1 = if a6 == nil then a2 else a6
    local v2 = 0
    local v3 = math.abs(a3)

    if v3 >= 500 then
        v3 = math.abs(v1)

        if not (v3 >= 10) then
            if a4 > 0 then
                v3 = math.abs(a2)

                if a4 / 2 <= v3 then
                    v2 = if not (a2 < 0) then -1 else 1
                end
            end
        elseif 0 < a3 * v1 then
            v2 = if not (a3 < 0) then -1 else 1
        end
    elseif a4 > 0 then
        v3 = math.abs(a2)

        if a4 / 2 <= v3 then
            v2 = if not (a2 < 0) then -1 else 1
        end
    end

    return u0.clampIndex(a1 + v2, a5)
end

function u0.applyEdgeResistance(a1, a2, a3) -- Line: 60; types: a1: number, a2: number, a3: number
    local v1 = false

    if a2 <= 1 then
        v1 = a1 > 0
    end

    local v2 = false

    if a3 <= a2 then
        v2 = a1 < 0
    end

    if not v1 and not v2 then
        return a1
    end

    return a1 * 0.3
end

return u0