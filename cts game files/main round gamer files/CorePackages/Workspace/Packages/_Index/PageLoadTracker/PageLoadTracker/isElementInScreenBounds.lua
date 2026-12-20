-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PageLoadTracker.PageLoadTracker.isElementInScreenBounds
-- Decompile time: 2.95 ms

local PageLoadConfig = require(script.Parent.PageLoadConfig)

function isElementInScreenBounds(a1, a2, a3)
    -- Line: 3
    -- upvalues: PageLoadConfig (val)
    -- types: a1: userdata, a2: userdata, a3: number
    local AbsolutePosition = a1.AbsolutePosition
    local AbsoluteSize = a1.AbsoluteSize

    if not (AbsoluteSize.X <= 0) and not (AbsoluteSize.Y <= 0) then
        local X = AbsolutePosition.X
        local v1 = AbsolutePosition.X + AbsoluteSize.X
        local X_2 = a2.X
        local v2 = math.max(X, 0)
        local v3 = math.max(0, (math.min(v1, X_2)) - v2)
        local Y = AbsolutePosition.Y
        local v4 = AbsolutePosition.Y + AbsoluteSize.Y
        local Y_2 = a2.Y
        local v5 = math.max(Y, a3)
        local v6 = math.max(0, (math.min(v4, Y_2)) - v5)
        local v7 = AbsoluteSize.X * PageLoadConfig.SCREEN_BOUNDS.MIN_VISIBILITY_RATIO <= v3
        local v8 = AbsoluteSize.Y * PageLoadConfig.SCREEN_BOUNDS.MIN_VISIBILITY_RATIO <= v6

        return v7 and v8
    end

    return false
end

return isElementInScreenBounds