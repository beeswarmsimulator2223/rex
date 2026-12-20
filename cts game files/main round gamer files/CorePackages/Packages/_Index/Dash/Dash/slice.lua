-- Script path: game:GetService("CorePackages").Packages._Index.Dash.Dash.slice
-- Decompile time: 1.05 ms

local insert = table.insert
return function(a1, a2, a3) -- Line: 19; upvalues: insert (val); types: a1: table, a2: number?, a3: number?
    local v1 = {}
    local v2 = a2 or 1
    local v3 = a3 or #a1

    if v2 < 0 then
        v2 = #a1 + v2
    end

    if v3 and v3 < 0 then
        v3 = #a1 + v3
    end

    for i = v2, v3 do
        insert(v1, a1[i])
    end

    return v1
end