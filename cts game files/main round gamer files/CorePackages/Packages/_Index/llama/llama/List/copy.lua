-- Script path: game:GetService("CorePackages").Packages._Index.llama.llama.List.copy
-- Decompile time: 0.88 ms

return function(a1) -- Line: 2
    local v1 = type(a1)
    local v2 = "expected a table for first argument, got " .. v1

    assert(v1 == "table", v2)

    local v3 = {}
    local v4 = #a1

    for i = 1, v4 do
        v3[i] = a1[i]
    end

    return v3
end