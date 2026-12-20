-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.TestMatchers.toArrayEqual
-- Decompile time: 1.37 ms

local deepEqual = require(script.Parent.Parent.luaUtils.deepEqual)
local deepContains = require(script.Parent.Parent.luaUtils.deepContains)

return function(a1, a2, a3) -- Line: 18; upvalues: deepContains (val), deepEqual (val)
    local v1, v2

    if not (#a1 == #a2) then
        return {
            pass = false,
            message = ("Expected array length %s / got length %s"):format(tostring(#a1), (tostring(#a2))),
        }
    end

    local v3 = #a1
    local v4, v5, v6 = a3, a1, a2

    for i = 1, v3 do
        if not v4 then
            v2, v1 = deepEqual(v5[i], v6[i])
        else
            v2, v1 = deepContains(v5[i], v6[i])
        end

        if not v2 then
            return {
                pass = false,
                message = (v1:gsub("{1}", (("{1}[%s]"):format((tostring(i)))))):gsub("{2}", (("{2}[%s]"):format((tostring(i))))),
            }
        end
    end

    return {pass = true, message = ""}
end