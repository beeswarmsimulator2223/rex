-- Script path: game:GetService("CorePackages").Packages._Index.Dash.Dash.collectArray
-- Decompile time: 0.96 ms

require(script.Parent.Types)

local insert = table.insert

return function(a1, a2) -- Line: 18; upvalues: insert (val); types: a1: table, a2: function
    local v1
    local v2 = {}

    for i, j in a1 do
        v1 = a2(i, j)

        if v1 ~= nil then
            insert(v2, v1)
        end
    end

    return v2
end