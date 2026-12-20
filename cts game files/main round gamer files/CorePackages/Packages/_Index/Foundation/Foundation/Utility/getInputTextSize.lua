-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.getInputTextSize
-- Decompile time: 0.57 ms

local Foundation = script:FindFirstAncestor("Foundation")
local InputSize = require(Foundation.Enums.InputSize)
local InputLabelSize = require(Foundation.Enums.InputLabelSize)
local u13 = {}
u13[InputSize.Large] = InputLabelSize.Large
u13[InputSize.Medium] = InputLabelSize.Medium
u13[InputSize.Small] = InputLabelSize.Small
u13[InputSize.XSmall] = InputLabelSize.XSmall

return function(a1) -- Line: 19; upvalues: u13 (val)
    return u13[a1]
end