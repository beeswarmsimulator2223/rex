-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SnapScroll.SnapScroll.snapMath
-- Decompile time: 2.97 ms

local SnapScroll = script:FindFirstAncestor("SnapScroll")
local FFlagSnapScrollInputImprovements = require(SnapScroll.Flags.FFlagSnapScrollInputImprovements)
local u9 = {}
u9.DEFAULT_RELEASE_CONFIG = table.freeze({flickVelocity = 400, distanceFraction = 0.25})

function u9.clampIndex(a1, a2) -- Line: 32; types: a1: number, a2: number
    if a2 < 1 then
        return 1
    end

    return (math.clamp(math.round(a1), 1, a2))
end

function u9.offsetForIndex(a1, a2) -- Line: 39; types: a1: number, a2: number
    return (a1 - 1) * a2
end

function u9.resolveReleaseIndex(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 57
    -- upvalues: u9 (val), FFlagSnapScrollInputImprovements (val)
    -- types: a1: number, a2: number, a3: number, a4: number, a5: number, a6: table?, a7: number?, a8: boolean?
    if not (a4 <= 0) and not (a5 < 1) then
        local v1
        local DEFAULT_RELEASE_CONFIG = a6 or u9.DEFAULT_RELEASE_CONFIG
        local v2 = a1 / a4
        local v3 = math.round(v2)

        if (math.abs(a1 - v3 * a4)) < 0.5 then
            v2 = v3
        end

        local v4 = 0
        local v5 = math.abs(a3)

        if not (DEFAULT_RELEASE_CONFIG.flickVelocity <= v5) then
            v5 = a2 - a1
            v1 = math.abs(v5)

            if a4 * DEFAULT_RELEASE_CONFIG.distanceFraction <= v1 then
                v4 = if not (v5 > 0) then -1 else 1
            end
        else
            v4 = if not (a3 > 0) then -1 else 1
        end

        v5 = if not (v4 > 0) then
            if not (v4 < 0) then v3 + 1 else math.ceil(v2)
        else
            math.floor(v2) + 2

        if FFlagSnapScrollInputImprovements and a7 and v4 ~= 0 then
            v1 = (a7 - 1 - v2) * v4

            if v1 > 0 then
                if a8 == true or v1 <= 1 then
                    v5 = a7 + v4
                end
            end
        end

        return u9.clampIndex(v5, a5)
    end

    return 1
end

function u9.stepSpring(a1, a2, a3, a4, a5)
    -- Line: 108
    -- types: a1: number, a2: number, a3: number, a4: number, a5: number
    local v1 = 6.283185307179586 * a5
    local v2 = a1 - a3
    local v3 = math.exp(-v1 * a4)
    local v4 = a2 + v1 * v2
    local v5 = (v2 + v4 * a4) * v3
    local v6 = (a2 - v4 * v1 * a4) * v3

    return a3 + v5, v6
end

function u9.isSettled(a1, a2, a3) -- Line: 125; types: a1: number, a2: number, a3: number
    local v1 = false

    if (math.abs(a1 - a3)) < 0.5 then
        v1 = (math.abs(a2)) < 1
    end

    return v1
end

return u9