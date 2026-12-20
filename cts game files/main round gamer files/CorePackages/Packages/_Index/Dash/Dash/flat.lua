-- Script path: game:GetService("CorePackages").Packages._Index.Dash.Dash.flat
-- Decompile time: 0.52 ms

local Parent = script.Parent
local append = require(Parent.append)
local forEach = require(Parent.forEach)

return function(a1) -- Line: 14; upvalues: forEach (val), append (val); types: a1: table
    local u1 = {}
    forEach(
        a1,
        function(a1) -- Line: 16; upvalues: append (upval), u1 (val); types: a1: table
            append(u1, a1)
        end
    )

    return u1
end