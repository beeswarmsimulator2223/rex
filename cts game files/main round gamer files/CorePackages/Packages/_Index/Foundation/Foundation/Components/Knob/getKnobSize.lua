-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Knob.getKnobSize
-- Decompile time: 0.51 ms

local Foundation = script:FindFirstAncestor("Foundation")
local InputSize = require(Foundation.Enums.InputSize)

require(Foundation.Providers.Style.Tokens)

return function(a1, a2) -- Line: 9; upvalues: InputSize (val)
    local v1 = {}
    v1[InputSize.XSmall] = a1.Size.Size_300
    v1[InputSize.Small] = a1.Size.Size_400
    v1[InputSize.Medium] = a1.Size.Size_500
    v1[InputSize.Large] = a1.Size.Size_600
    local v2 = v1[a2]

    return UDim2.fromOffset(v2, v2)
end