-- Script path: game:GetService("CorePackages").Packages._Index.llama.llama.Dictionary.set
-- Decompile time: 0.81 ms

local copy = require(script.Parent.copy)
return function(a1, a2, a3) -- Line: 4; upvalues: copy (val)
    local v1 = type(a1)
    local v2 = "expected a table for first argument, got " .. v1

    assert(v1 == "table", v2)
    assert(a2 ~= nil, "expected second argument to be anything but nil, got nil")

    local v3 = copy(a1)
    v3[a2] = a3

    return v3
end