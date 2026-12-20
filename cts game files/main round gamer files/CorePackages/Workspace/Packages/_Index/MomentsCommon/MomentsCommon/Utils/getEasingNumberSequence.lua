-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Utils.getEasingNumberSequence
-- Decompile time: 1.14 ms

local TweenService = game:GetService("TweenService")

local function linearInterpolate(a1, a2, a3) -- Line: 3; types: a1: number, a2: number, a3: number
    return a1 + (a2 - a1) * a3
end

return function(a1, a2, a3, a4, a5)
    -- Line: 7
    -- upvalues: TweenService (val)
    -- types: a1: number, a2: number, a3: number
    local Value, v1, v2
    local v3 = {}

    for i = 0, a3 do
        v2 = i / a3
        Value = TweenService:GetValue(v2, a4, a5)
        v1 = a1 + (a2 - a1) * Value

        table.insert(v3, (NumberSequenceKeypoint.new(v2, v1)))
    end

    return v3
end