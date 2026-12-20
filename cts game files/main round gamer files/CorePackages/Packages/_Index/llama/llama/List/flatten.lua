-- Script path: game:GetService("CorePackages").Packages._Index.llama.llama.List.flatten
-- Decompile time: 1.56 ms

local flatten

function flatten(a1) -- Line: 2; upvalues: flatten (val)
    local v1, v2
    local v3 = type(a1)
    local v4 = "expected a table for first argument, got " .. v3

    assert(v3 == "table", v4)

    local v5 = {}
    local v6 = 1
    v4 = #a1
    local v7 = a1

    for i = 1, v4 do
        v2 = v7[i]

        if type(v2) ~= "table" then
            v5[v6] = v7[i]
            v6 = v6 + 1
        else
            v1 = flatten(v7[i])
            v2 = #v1

            for j = 1, v2 do
                v5[v6] = v1[j]
                v6 = v6 + 1
            end
        end
    end

    return v5
end

return flatten