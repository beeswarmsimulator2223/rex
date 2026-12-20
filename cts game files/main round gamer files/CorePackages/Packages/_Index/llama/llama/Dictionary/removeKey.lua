-- Script path: game:GetService("CorePackages").Packages._Index.llama.llama.Dictionary.removeKey
-- Decompile time: 0.95 ms

local copy = require(script.Parent.copy)
return function(a1, ...) -- Line: 4; upvalues: copy (val)
    local v1 = type(a1)
    local v2 = "expected a table for first argument, got " .. v1

    assert(v1 == "table", v2)

    local v3 = copy(a1)

    for i = 1, (select("#", ...)) do
        v3[(select(i, ...))] = nil
    end

    return v3
end