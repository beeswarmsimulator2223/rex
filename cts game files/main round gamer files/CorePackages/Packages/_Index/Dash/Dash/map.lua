-- Script path: game:GetService("CorePackages").Packages._Index.Dash.Dash.map
-- Decompile time: 0.93 ms

local Parent = script.Parent
require(Parent.Types)

local assertEqual = require(Parent.assertEqual)

return function(a1, a2) -- Line: 20; upvalues: assertEqual (val); types: a1: table, a2: function
    local v1
    local v2 = {}
    local v3 = nil
    local v4 = nil

    for i, j in a1, v3, v4 do
        v1 = a2(j, i)
        assertEqual(v1 == nil, false, "Returned nil from a Dash.map handler")

        v2[i] = v1
    end

    return v2
end