-- Script path: game:GetService("CorePackages").Packages._Index.llama.llama.List.reduceRight
-- Decompile time: 0.95 ms

return function(a1, a2, a3) -- Line: 2
    local v1 = type(a1)
    local v2 = "expected a table for first argument, got " .. v1

    assert(v1 == "table", v2)

    local v3 = type(a2)
    local v4 = "expected a function for second argument, got " .. v3

    assert(v3 == "function", v4)

    local v5 = #a1
    v2 = a3

    if v2 == nil then
        v2 = a1[v5]
    end

    for i = not (a3 ~= nil) and v5 - 1 or v5, 1, -1 do
        v2 = a2(v2, a1[i], i)
    end

    return v2
end