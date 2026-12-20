-- Script path: game:GetService("CorePackages").Packages._Index.llama.llama.List.flatMap
-- Decompile time: 1.08 ms

local flatMap

function flatMap(a1, a2) -- Line: 2; upvalues: flatMap (val)
    local v1, v2
    local v3 = type(a1)
    local v4 = "expected a table for first argument, got " .. v3

    assert(v3 == "table", v4)

    local v5 = type(a2)
    local v6 = "expected a function for second argument, got " .. v5

    assert(v5 == "function", v6)

    local v7 = {}
    v4 = 1
    v6 = #a1
    local v8, v9 = a1, a2

    for i = 1, v6 do
        v1 = v8[i]

        if type(v1) ~= "table" then
            v2 = v9(v8[i], i)

            if v2 ~= nil then
                v7[v4] = v2
                v4 = v4 + 1
            end
        else
            v2 = flatMap(v8[i], v9)
            v1 = #v2

            for j = 1, v1 do
                v7[v4] = v2[j]
                v4 = v4 + 1
            end
        end
    end

    return v7
end

return flatMap