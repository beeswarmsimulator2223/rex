-- Script path: game:GetService("CorePackages").Packages._Index.llama.llama.List.pop
-- Decompile time: 0.81 ms

return function(a1, a2) -- Line: 2
    local v1 = type(a1)
    local v2 = "expected a table for first argument, got " .. v1

    assert(v1 == "table", v2)

    local v3 = a2 or 1
    local v4 = type(v3)
    v2 = false

    if v4 == "number" then
        v2 = v3 % 1 == 0
    end

    assert(v2, "expected an integer for second argument, got " .. v4)

    local v5 = {}
    v2 = #a1 - v3

    for i = 1, v2 do
        v5[i] = a1[i]
    end

    return v5
end