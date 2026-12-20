-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.TestMatchers.toBeOneOf
-- Decompile time: 0.43 ms

local toArrayContains = require(script.Parent.toArrayContains)
return function(a1, a2) -- Line: 17; upvalues: toArrayContains (val)
    return toArrayContains(a2, a1)
end