-- Script path: game:GetService("CorePackages").Packages._Index.Dash.Dash.groupBy
-- Decompile time: 1.32 ms

require(script.Parent.Types)

local insert = table.insert

return function(a1, a2) -- Line: 17; upvalues: insert (val); types: a1: table
    local v1
    local v2 = {}
    local v3 = nil
    local v4 = nil
    local v5 = a2

    for i, j in a1, v3, v4 do
        v1 = if typeof(v5) ~= "function" then j[v5] else v5(j, i)

        if v1 ~= nil then
            if v2[v1] == nil then
                v2[v1] = {j}
            else
                insert(v2[v1], j)
            end
        end
    end

    return v2
end