-- Script path: game:GetService("CorePackages").Packages._Index.llama.llama.List.splice
-- Decompile time: 1.35 ms

return function(a1, a2, a3, ...) -- Line: 2
    local v1
    local v2 = type(a1)
    local v3 = "expected a table for first argument, got " .. v2

    assert(v2 == "table", v3)

    local v4 = type(a2)
    v3 = false

    if v4 == "number" then
        v3 = a2 % 1 == 0
    end

    assert(v3, "expected an integer for second argument, got " .. v4)

    local v5 = type(a3)
    local v6 = false

    if v5 == "number" then
        v6 = a3 % 1 == 0
    end

    assert(v6, "expected an integer for third argument, got " .. v5)
    assert(a2 <= a3, "start index must be less than or equal to end index")

    v3 = {}
    v6 = 1
    local v7 = #a1
    local v8 = math.max(a2, 1)

    math.min(v8, v7)

    for i = 1, v7 do
        v1 = i

        if v1 ~= v8 then
            v3[v6] = a1[v1]
            v6 = v6 + 1
        else
            for j = 1, (select("#", ...)) do
                v3[v6] = (select(j, ...))
                v6 = v6 + 1
            end
        end
    end

    return v3
end