-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.SwipeableToast.swipeMath
-- Decompile time: 2.87 ms

local Constants = require(script.Parent.Constants)
local u5 = {}

function u5.createLayout(a1, a2, a3, a4)
    -- Line: 31
    -- upvalues: Constants (val)
    -- types: a1: number, a2: number, a3: number, a4: number
    local PULL_CANVAS_RANGE = Constants.PULL_CANVAS_RANGE
    return {
        restTop = a3,
        restLeft = math.floor((a1 - a2) / 2),
        width = a2,
        cardHeight = a4,
        rest = PULL_CANVAS_RANGE,
        exit = PULL_CANVAS_RANGE + a3 + a4 + Constants.EXIT_MARGIN,
    }
end

function u5.offsetForCanvas(a1, a2) -- Line: 44; upvalues: Constants (val); types: a1: number, a2: table
    if a2.rest <= a1 then
        return a2.rest - a1
    end

    local v1 = a2.rest - a1
    local PULL_LIMIT = Constants.PULL_LIMIT

    return PULL_LIMIT * (1 - 1 / (1 + Constants.PULL_RESISTANCE * v1 / PULL_LIMIT))
end

function u5.canvasForOffset(a1, a2) -- Line: 54; upvalues: Constants (val); types: a1: number, a2: table
    if a1 <= 0 then
        return a2.rest - a1
    end

    return a2.rest
        - a1
            / (Constants.PULL_RESISTANCE * (1 - (math.min(a1 / Constants.PULL_LIMIT, 0.999))))
end

function u5.offsetSlope(a1, a2) -- Line: 64; upvalues: Constants (val); types: a1: number, a2: table
    if a2.rest <= a1 then
        return 1
    end

    local v1 = 1 + Constants.PULL_RESISTANCE * (a2.rest - a1) / Constants.PULL_LIMIT

    return Constants.PULL_RESISTANCE / (v1 * v1)
end

function u5.cardCanvasPosition(a1, a2, a3)
    -- Line: 78
    -- upvalues: u5 (val)
    -- types: a1: number, a2: boolean, a3: table
    local v1 = a1 + u5.offsetForCanvas(a1, a3)

    if a2 then
        return a3.restLeft, v1 + a3.restTop
    end

    return 0, v1
end

function u5.resolveRelease(a1, a2, a3)
    -- Line: 90
    -- upvalues: Constants (val)
    -- types: a1: number, a2: number, a3: number
    if a1 + a2 * Constants.THROW_SENSITIVITY <= -a3 * Constants.DISMISS_FRACTION then
        return "dismiss"
    end

    return "rest"
end

function u5.isOffscreen(a1, a2) -- Line: 99; upvalues: u5 (val); types: a1: number, a2: table
    return a2.restTop + u5.offsetForCanvas(a1, a2) + a2.cardHeight <= 0
end

return u5