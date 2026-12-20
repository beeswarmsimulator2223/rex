-- Script path: game:GetService("CorePackages").Packages._Index.Dash.Dash.reverse
-- Decompile time: 0.71 ms

local insert = table.insert
return function(a1) -- Line: 9; upvalues: insert (val); types: a1: table
    local v1 = {}

    for i = #a1, 1, -1 do
        insert(v1, a1[i])
    end

    return v1
end