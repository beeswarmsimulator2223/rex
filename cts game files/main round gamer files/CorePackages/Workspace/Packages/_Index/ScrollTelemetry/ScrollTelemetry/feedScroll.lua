-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ScrollTelemetry.ScrollTelemetry.feedScroll
-- Decompile time: 1.76 ms

local Parent = script:FindFirstAncestor("ScrollTelemetry").Parent
local ArgCheck = require(Parent.ArgCheck)
local Cryo = require(Parent.Cryo)
local t = require(Parent.t)
local mutedError = require(Parent.Loggers).mutedError
local u33 = t.strictInterface({
    distance = t.number,
    screenSizeX = t.number,
    screenSizeY = t.number,
    scrollAreaSize = t.number,
    scrollDepth = t.optional(t.number),
    startDepth = t.optional(t.number),
    startPos = t.number,
    scrollDuration = t.number,
})
local u53 = t.strictInterface({
    distance = t.number,
    screenSizeX = t.number,
    screenSizeY = t.number,
    scrollAreaSize = t.number,
    scrollDepth = t.optional(t.number),
    startDepth = t.optional(t.number),
    startPos = t.number,
    scrollDuration = t.number,
    sortPos = t.number,
    gameSetTypeId = t.string,
    gameSetTargetId = t.optional(t.number),
})

return function(a1, a2, a3, a4)
    -- Line: 33
    -- upvalues: ArgCheck (val), u33 (val), u53 (val), mutedError (val), Cryo (val)
    ArgCheck.isType(a2, "string", "eventContext")

    local v1 = "unknown"
    local v2 = nil

    if a3 == Enum.ScrollingDirection.Y then
        v1 = "vertical"
        v2 = u33
    elseif a3 == Enum.ScrollingDirection.X then
        v1 = "horizontal"
        v2 = u53
    elseif a3 == Enum.ScrollingDirection.XY then
        mutedError((("Direction %* is an unsupported option for feedScroll event"):format(a3.Name)))
    end

    if not v2 then
        mutedError((("Missing interface for unknown direction %* to type check feedScroll event parameters"):format(a3.Name)))
    else
        local v3, v4 = v2(a4)

        if not v3 then
            mutedError(v4)
        end
    end

    a1:sendEventDeferred(
        a2,
        "feedScroll",
        (Cryo.Dictionary.join(
            a4,
            {direction = v1}
        ))
    )
end