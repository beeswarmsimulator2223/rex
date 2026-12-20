-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DictationCore.DictationCore.UI.CountdownRing
-- Decompile time: 0.92 ms

local Parent = script:FindFirstAncestor("DictationCore").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

local function toPercent(a1) -- Line: 11; types: a1: number
    return math.clamp(a1, 0, 1) * 100
end

return React.memo(function(a1)
    -- Line: 15
    -- upvalues: React (val), toPercent (val), Foundation (val)
    -- types: a1: table
    return React.createElement(
        Foundation.Progress,
        {
            tag = "position-center-center anchor-center-center",
            ZIndex = 2,
            shape = Foundation.Enums.ProgressShape.Circle,
            size = Foundation.Enums.ProgressSize.Medium,
            value = React.useMemo(
                function() -- Line: 16; upvalues: a1 (val), toPercent (upval)
                    return a1.countdownProgress:map(toPercent)
                end,
                {a1.countdownProgress}
            ),
        }
    )
end)