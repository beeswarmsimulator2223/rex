-- Script path: game:GetService("CorePackages").Packages._Index.llama.llama.Dictionary.flip
-- Decompile time: 0.47 ms

return function(a1) -- Line: 2
    local v1 = type(a1)
    local v2 = "expected a table for first argument, got " .. v1

    assert(v1 == "table", v2)

    local v3 = {}

    for k, v in pairs(a1) do
        v3[v] = k
    end

    return v3
end