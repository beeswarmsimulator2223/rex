-- Script path: game:GetService("CorePackages").Packages._Index.llama.llama.List.sort
-- Decompile time: 0.52 ms

local copy = require(script.Parent.copy)
return function(a1, a2) -- Line: 4; upvalues: copy (val)
    local v1 = type(a1)
    local v2 = "expected a table for first argument, got " .. v1

    assert(v1 == "table", v2)

    local v3 = copy(a1)
    table.sort(v3, a2)

    return v3
end