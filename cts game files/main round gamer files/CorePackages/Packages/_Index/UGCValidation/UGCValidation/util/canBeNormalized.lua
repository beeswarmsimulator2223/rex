-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.canBeNormalized
-- Decompile time: 0.51 ms

local Parent_2 = script.Parent.Parent
local floatEquals = require(Parent_2.util.floatEquals)

return function(a1) -- Line: 9; upvalues: floatEquals (val); types: a1: vector
    return not floatEquals(a1.X, 0)
        or not floatEquals(a1.Y, 0) or not floatEquals(a1.Z, 0)
end