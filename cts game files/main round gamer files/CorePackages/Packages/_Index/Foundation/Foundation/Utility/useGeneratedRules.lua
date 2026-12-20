-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.useGeneratedRules
-- Decompile time: 0.96 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)

require(Foundation.Enums.ColorMode)
require(Foundation.Enums.Device)
require(Foundation.Enums.ThemeName)

local getGeneratedRules = require(Foundation.Utility.getGeneratedRules)

return function(a1, a2, a3) -- Line: 14; upvalues: React (val), getGeneratedRules (val)
    return React.useMemo(
        function() -- Line: 15; upvalues: getGeneratedRules (upval), a1 (val), a2 (val), a3 (val)
            return getGeneratedRules(a1, a2, a3)
        end,
        {a1, a2, a3}
    )
end