-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.TestMatchers.toBeNaN
-- Decompile time: 0.53 ms

local Number = require(script.Parent.Parent.Parent.LuauPolyfill).Number
return function(a1) -- Line: 17; upvalues: Number (val)
    local v1 = Number.isNaN(a1)

    if v1 then
        return {pass = v1}
    end

    return {
        pass = false,
        message = ("expected: NaN (number), got: \"%s\" (%s) instead"):format(tostring(a1), (typeof(a1))),
    }
end