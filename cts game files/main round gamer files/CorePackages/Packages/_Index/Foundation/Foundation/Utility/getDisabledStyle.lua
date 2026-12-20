-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.getDisabledStyle
-- Decompile time: 1.09 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Constants = require(Foundation.Constants)

require(Foundation.Components.Types)

return function(a1, a2) -- Line: 6; upvalues: Constants (val); types: a2: boolean?
    if not a2 then
        return a1
    end

    return {
        Color3 = a1.Color3,
        Transparency = 1 - (1 - (a1.Transparency or 0)) * Constants.DISABLED_TRANSPARENCY,
    }
end