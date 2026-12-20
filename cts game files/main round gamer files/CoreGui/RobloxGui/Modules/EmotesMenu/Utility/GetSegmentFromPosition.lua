-- Script path: game:GetService("CoreGui").RobloxGui.Modules.EmotesMenu.Utility.GetSegmentFromPosition
-- Decompile time: 1.99 ms

local Parent = script.Parent.Parent
local Constants = require(Parent.Constants)

return function(a1) -- Line: 6; upvalues: Constants (val)
    local v1 = math.deg((math.atan2(a1.X, a1.Y)))

    if v1 < 0 then
        v1 = v1 + 360
    end

    local v2 = 360 / Constants.EmotesPerPage
    v1 = v1 + (math.ceil(v2 / 2))
    local v3 = math.ceil((math.ceil((math.fmod(v1, 360)) / v2)) + (Constants.SegmentsStartRotation + 90) / v2)

    if Constants.EmotesPerPage < v3 then
        return v3 - Constants.EmotesPerPage
    end

    if v3 < 1 then
        v3 = v3 + Constants.EmotesPerPage
    end

    return v3
end