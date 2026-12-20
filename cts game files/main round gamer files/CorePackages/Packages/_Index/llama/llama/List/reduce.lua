-- Script path: game:GetService("CorePackages").Packages._Index.llama.llama.List.reduce
-- Decompile time: 0.94 ms

return function(a1, a2, a3) -- Line: 2
    local v1 = type(a1)
    local v2 = "expected a table for first argument, got " .. v1

    assert(v1 == "table", v2)

    local v3 = type(a2)
    local v4 = "expected a function for second argument, got " .. v3

    assert(v3 == "function", v4)

    local v5 = a3

    if v5 == nil then
        v5 = a1[1]
    end

    v2 = if a3 ~= nil then 1 else 2
    v4 = #a1

    for i = v2, v4 do
        v5 = a2(v5, a1[i], i)
    end

    return v5
end