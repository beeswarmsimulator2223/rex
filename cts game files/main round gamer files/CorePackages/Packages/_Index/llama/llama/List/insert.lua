-- Script path: game:GetService("CorePackages").Packages._Index.llama.llama.List.insert
-- Decompile time: 1.73 ms

return function(a1, a2, ...) -- Line: 2
    local v1 = type(a1)
    local v2 = "expected a table for first argument, got " .. v1

    assert(v1 == "table", v2)

    local v3 = #a1
    v2 = false

    if a2 >= 1 then
        v2 = a2 <= v3 + 1
    end

    assert(v2, "index must be in bounds of list")

    local v4 = {}
    v2 = 1
    local v5, v6 = a2, a1

    for i = 1, v3 do
        if i == v5 then
            for j = 1, (select("#", ...)) do
                v4[v2] = (select(j, ...))
                v2 = v2 + 1
            end
        end

        v4[v2] = v6[i]
        v2 = v2 + 1
    end

    return v4
end