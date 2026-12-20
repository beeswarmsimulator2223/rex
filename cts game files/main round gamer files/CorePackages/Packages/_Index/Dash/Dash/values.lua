-- Script path: game:GetService("CorePackages").Packages._Index.Dash.Dash.values
-- Decompile time: 0.53 ms

require(script.Parent.Types)

local insert = table.insert

return function(a1) -- Line: 14; upvalues: insert (val); types: a1: table
    local v1 = {}

    for i, j in a1 do
        insert(v1, j)
    end

    return v1
end