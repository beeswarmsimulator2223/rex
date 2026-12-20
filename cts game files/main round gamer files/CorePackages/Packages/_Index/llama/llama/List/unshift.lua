-- Script path: game:GetService("CorePackages").Packages._Index.llama.llama.List.unshift
-- Decompile time: 1.03 ms

return function(a1, ...) -- Line: 2
    local v1 = type(a1)
    local v2 = "expected a table for first argument, got " .. v1

    assert(v1 == "table", v2)

    local v3 = select("#", ...)
    local v4 = {}

    for i = 1, v3 do
        v4[i] = (select(i, ...))
    end

    v2 = #a1

    for j = 1, v2 do
        v4[v3 + j] = a1[j]
    end

    return v4
end