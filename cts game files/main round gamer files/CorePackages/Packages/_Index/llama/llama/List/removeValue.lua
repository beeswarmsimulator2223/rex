-- Script path: game:GetService("CorePackages").Packages._Index.llama.llama.List.removeValue
-- Decompile time: 1.13 ms

local toSet = require(script.Parent.Parent.List.toSet)
return function(a1, ...) -- Line: 4; upvalues: toSet (val)
    local v1 = type(a1)
    local v2 = "expected a table for first argument, got " .. v1

    assert(v1 == "table", v2)

    local v3 = toSet({...})
    local v4 = {}
    v2 = 1
    local v5 = #a1
    local v6 = a1

    for i = 1, v5 do
        if not v3[v6[i]] then
            v4[v2] = v6[i]
            v2 = v2 + 1
        end
    end

    return v4
end