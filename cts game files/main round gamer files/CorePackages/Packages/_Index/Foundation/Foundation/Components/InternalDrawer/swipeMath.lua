-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InternalDrawer.swipeMath
-- Decompile time: 3.77 ms

local Foundation = script:FindFirstAncestor("Foundation")
local DragIntent = require(Foundation.Enums.DragIntent)
local InternalDrawerSide = require(Foundation.Enums.InternalDrawerSide)

local function resolveThreshold(a1, a2) -- Line: 75; types: a1: number?, a2: number
    if a1 == nil then
        return a2
    end

    return a1
end

return {
    DEFAULT_DISTANCE_FRACTION = 0.3,
    DEFAULT_VELOCITY_THRESHOLD = 400,
    classifyDrag = function(a1, a2, a3, a4)
        -- Line: 30
        -- upvalues: DragIntent (val)
        -- types: a1: number, a2: number, a3: number, a4: number?
        local v1 = math.abs(a1)
        local v2 = math.abs(a2)

        if a3 < v2 and v1 <= v2 then
            return DragIntent.Ignore
        end

        if v1 <= a3 then
            return DragIntent.Pending
        end

        if a4 ~= nil and a1 * a4 <= 0 then
            return DragIntent.Ignore
        end

        return DragIntent.Claim
    end,
    closeSign = function(a1) -- Line: 17; upvalues: InternalDrawerSide (val)
        return -(if a1 ~= InternalDrawerSide.Start then -1 else 1)
    end,
    distanceAlong = function(a1, a2, a3) -- Line: 21; types: a1: number, a2: number, a3: number
        return (math.max(0, (a3 - a2) * a1))
    end,
    freshVelocity = function(a1, a2, a3) -- Line: 45; types: a1: number, a2: number, a3: number
        if 0.1 < a3 - a2 then
            return 0
        end

        return a1
    end,
    openSign = function(a1) -- Line: 13; upvalues: InternalDrawerSide (val)
        if a1 == InternalDrawerSide.Start then
            return 1
        end

        return -1
    end,
    passedThreshold = function(a1, a2, a3, a4, a5) -- Line: 59; types: a1: number, a2: number, a3: number, a4: number, a5: number
        if a2 <= 0 then
            return false
        end

        if a5 <= a3 then
            return true
        end

        local v1 = false

        if a1 > 0 then
            v1 = a4 * a2 <= a1
        end

        return v1
    end,
    progress = function(a1, a2) -- Line: 52; types: a1: number, a2: number
        if a2 <= 0 then
            return 0
        end

        return (math.clamp(a1 / a2, 0, 1))
    end,
    resolveThresholds = function(a1) -- Line: 82; types: a1: table
        local distanceFraction = a1.distanceFraction
        local v1 = if distanceFraction ~= nil then distanceFraction else 0.3
        local velocityThreshold = a1.velocityThreshold

        if velocityThreshold == nil then
            return v1, 400
        end

        return v1, velocityThreshold
    end,
    shouldCommit = function(a1, a2, a3, a4, a5, a6)
        -- Line: 97
        -- types: a1: table, a2: number, a3: number, a4: number, a5: number, a6: number
        local v1 = math.max(0, (a1.lastX - a1.startX) * a2)
        local velocityX = a1.velocityX
        local v2 = (if not (0.1 < a6 - a1.lastTime) then velocityX else 0) * a2

        if a3 <= 0 then
            return false
        end

        if a5 <= v2 then
            return true
        end

        local v3 = false

        if v1 > 0 then
            v3 = a4 * a3 <= v1
        end

        return v3
    end,
    velocityAlong = function(a1, a2) -- Line: 25; types: a1: number, a2: number
        return a2 * a1
    end,
}