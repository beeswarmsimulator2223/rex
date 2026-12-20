-- Script path: game:GetService("CorePackages").Packages._Index.llama.llama.List.toSet
-- Decompile time: 0.51 ms

return function(a1) -- Line: 2
    local v1 = type(a1)
    local v2 = "expected a table for first argument, got " .. v1

    assert(v1 == "table", v2)

    local v3 = {}
    local v4 = #a1

    for i = 1, v4 do
        v3[a1[i]] = true
    end

    return v3
end