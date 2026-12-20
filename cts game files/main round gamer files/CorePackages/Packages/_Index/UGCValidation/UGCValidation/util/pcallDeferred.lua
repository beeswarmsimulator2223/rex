-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.pcallDeferred
-- Decompile time: 0.39 ms

local Parent = script.Parent.Parent
require(Parent.util.Types)

local tryYield = require(Parent.util.tryYield)

return function(a1, a2) -- Line: 11; upvalues: tryYield (val); types: a1: function
    tryYield(a2)
    return pcall(a1)
end