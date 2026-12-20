-- Script path: game:GetService("CorePackages").Packages._Index.llama.llama.List.set
-- Decompile time: 1.02 ms

return function(a1, a2, a3) -- Line: 2
    local v1 = type(a1)
    local v2 = "expected a table for first argument, got " .. v1

    assert(v1 == "table", v2)

    local v3 = #a1
    assert(a2 <= v3, "index must be less than or equal to the list length")
    assert(a2 >= 1, "index must be greater than or equal to 1")

    local v4 = {}
    v2 = 1
    local v5, v6, v7 = a2, a3, a1

    for i = 1, v3 do
        if i ~= v5 then
            v4[v2] = v7[i]
        else
            v4[v2] = v6
        end

        v2 = v2 + 1
    end

    return v4
end