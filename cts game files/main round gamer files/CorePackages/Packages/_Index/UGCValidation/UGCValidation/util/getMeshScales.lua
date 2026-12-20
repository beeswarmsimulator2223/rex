-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.getMeshScales
-- Decompile time: 1.04 ms

local Parent = script.Parent.Parent
require(Parent.util.Types)

local getExpectedPartSize = require(Parent.util.getExpectedPartSize)

return function(a1, a2, a3) -- Line: 10; upvalues: getExpectedPartSize (val); types: a1: table, a2: function
    local v1, v2
    local v3 = {}

    for i, j in a1 do
        v2 = a2(j)
        v1 = getExpectedPartSize(v2, a3)
        v3[j] = v1 / getExpectedPartSize(v2, a3, true)
    end

    return v3
end