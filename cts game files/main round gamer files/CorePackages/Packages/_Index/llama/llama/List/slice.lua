-- Script path: game:GetService("CorePackages").Packages._Index.llama.llama.List.slice
-- Decompile time: 1.14 ms

return function(a1, a2, a3) -- Line: 2
    local v1 = type(a1)
    local v2 = "expected a table for first argument, got " .. v1

    assert(v1 == "table", v2)

    local v3 = #a1
    local v4 = a2 or 1
    local v5 = a3 or v3

    assert(v4 <= v5, "start index must be less than or equal to end index")

    local v6 = {}
    v2 = 1

    for i = (math.max(1, v4)), (math.min(v5, v3)) do
        v6[v2] = a1[i]
        v2 = v2 + 1
    end

    return v6
end