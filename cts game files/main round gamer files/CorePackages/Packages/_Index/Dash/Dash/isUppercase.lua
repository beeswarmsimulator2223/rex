-- Script path: game:GetService("CorePackages").Packages._Index.Dash.Dash.isUppercase
-- Decompile time: 0.73 ms

local assertEqual = require(script.Parent.assertEqual)
return function(a1) -- Line: 15; upvalues: assertEqual (val); types: a1: string
    assertEqual(#a1 > 0, true, "Attempted to call Dash.isUppercase with an empty string")

    local v1 = a1:sub(1, 1)

    return v1 == v1:upper()
end