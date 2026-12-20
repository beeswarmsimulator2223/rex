-- Script path: game:GetService("CorePackages").Packages._Index.Number.Number.isSafeInteger
-- Decompile time: 0.68 ms

local isInteger = require(script.Parent.isInteger)
local MAX_SAFE_INTEGER = require(script.Parent.MAX_SAFE_INTEGER)

return function(a1) -- Line: 20; upvalues: isInteger (val), MAX_SAFE_INTEGER (val)
    return isInteger(a1) and (math.abs(a1)) <= MAX_SAFE_INTEGER
end