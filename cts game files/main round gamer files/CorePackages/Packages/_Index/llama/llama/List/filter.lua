-- Script path: game:GetService("CorePackages").Packages._Index.llama.llama.List.filter
-- Decompile time: 0.63 ms

return function(a1, a2) -- Line: 2
    local v1 = type(a1)
    local v2 = "expected a table for first argument, got " .. v1

    assert(v1 == "table", v2)

    local v3 = type(a2)
    local v4 = "expected a function for second argument, got " .. v3

    assert(v3 == "function", v4)

    local v5 = {}
    v2 = 1
    v4 = #a1
    local v6, v7 = a2, a1

    for i = 1, v4 do
        if v6(v7[i], i) then
            v5[v2] = v7[i]
            v2 = v2 + 1
        end
    end

    return v5
end