-- Script path: game:GetService("CorePackages").Packages._Index.Dash.Dash.union
-- Decompile time: 0.86 ms

local Parent = script.Parent
local None = require(Parent.None)

require(Parent.Types)

return function(a1, a2) -- Line: 14; upvalues: None (val); types: a1: table, a2: table
    local v1 = table.clone(a1)

    for i, j in a2 do
        if j ~= None then
            v1[i] = j
        else
            v1[i] = nil
        end
    end

    return v1
end