-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.TestMatchers.toEqual
-- Decompile time: 0.68 ms

local deepEqual = require(script.Parent.Parent.luaUtils.deepEqual)
return function(a1, a2) -- Line: 17; upvalues: deepEqual (val)
    local v1, v2 = deepEqual(a1, a2)
    return {
        pass = v1,
        message = if v1 then
            ("expected: not %s\nreceived:     %s"):format(tostring(a2), (tostring(a1)))
        else
            (v2:gsub("{1}", "received")):gsub("{2}", "expected"),
    }
end