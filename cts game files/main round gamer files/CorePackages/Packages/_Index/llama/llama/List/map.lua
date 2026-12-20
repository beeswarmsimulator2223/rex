-- Script path: game:GetService("CorePackages").Packages._Index.llama.llama.List.map
-- Decompile time: 1.09 ms

return function(a1, a2) -- Line: 2
    local v1
    local v2 = type(a1)
    local v3 = "expected a table for first argument, got " .. v2

    assert(v2 == "table", v3)

    local v4 = type(a2)
    local v5 = "expected a function for second argument, got " .. v4

    assert(v4 == "function", v5)

    local v6 = {}
    v3 = 1
    v5 = #a1
    local v7, v8 = a2, a1

    for i = 1, v5 do
        v1 = v7(v8[i], i)

        if v1 ~= nil then
            v6[v3] = v1
            v3 = v3 + 1
        end
    end

    return v6
end