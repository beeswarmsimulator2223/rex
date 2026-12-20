-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.luaUtils.arrayContains
-- Decompile time: 0.55 ms

local deepEqual = require(script.Parent.deepEqual)
local deepContains = require(script.Parent.deepContains)

return function(a1, a2, a3) -- Line: 4; upvalues: deepContains (val), deepEqual (val)
    local v1, v2 = a3, a2

    for i, v in ipairs(a1) do
        if not v1 then
            if deepEqual(v, v2) then
                return true
            end
        elseif deepContains(v, v2) then
            return true
        end
    end

    return false
end