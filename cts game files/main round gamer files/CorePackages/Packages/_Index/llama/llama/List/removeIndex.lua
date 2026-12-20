-- Script path: game:GetService("CorePackages").Packages._Index.llama.llama.List.removeIndex
-- Decompile time: 0.97 ms

local toSet = require(script.Parent.toSet)
return function(a1, ...) -- Line: 4; upvalues: toSet (val)
    local v1 = type(a1)
    local v2 = "expected a table for first argument, got " .. v1

    assert(v1 == "table", v2)

    local v3 = {}
    local v4 = toSet({...})
    v2 = 1
    local v5 = #a1

    for i = 1, v5 do
        if not v4[i] then
            v3[v2] = a1[i]
            v2 = v2 + 1
        end
    end

    return v3
end