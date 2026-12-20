-- Script path: game:GetService("CorePackages").Packages._Index.Dash.Dash.splitOn
-- Decompile time: 1.57 ms

local insert = table.insert
return function(a1, a2) -- Line: 10; upvalues: insert (val); types: a1: string, a2: string
    local v1, v2, v3, v4
    local v5 = {}
    local v6 = {}
    local v7 = 1

    if not a2 then
        v1 = #a1

        for i = 1, v1 do
            insert(v5, a1:sub(i, i))
        end

        return v5
    end

    v1, v2 = a1:find(a2, v7)

    while v1 do
        insert(v6, a1:sub(v1, v2))
        insert(v5, a1:sub(v7, v1 - 1))

        v3, v4 = a1:find(a2, v2 + 1)
        v1 = v3
        v2 = v4
    end

    insert(v5, a1:sub(v7))

    return v5, v6
end