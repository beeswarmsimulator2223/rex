-- Script path: game:GetService("CorePackages").Packages._Index.llama.llama.Dictionary.map
-- Decompile time: 0.96 ms

return function(a1, a2) -- Line: 2
    local v1, v2
    local v3 = type(a1)
    local v4 = "expected a table for first argument, got " .. v3

    assert(v3 == "table", v4)

    local v5 = type(a2)
    local v6 = "expected a function for second argument, got " .. v5

    assert(v5 == "function", v6)

    local v7 = {}

    for k, v in pairs(a1) do
        v1, v2 = a2(v, k)
        v7[v2 or k] = v1
    end

    return v7
end