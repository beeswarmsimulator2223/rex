-- Script path: game:GetService("CorePackages").Packages._Index.llama.llama.Dictionary.removeValue
-- Decompile time: 0.64 ms

local toSet = require(script.Parent.Parent.List.toSet)
return function(a1, ...) -- Line: 4; upvalues: toSet (val)
    local v1 = type(a1)
    local v2 = "expected a table for first argument, got " .. v1

    assert(v1 == "table", v2)

    local v3 = toSet({...})
    local v4 = {}

    for k, v in pairs(a1) do
        if not v3[v] then
            v4[k] = v
        end
    end

    return v4
end