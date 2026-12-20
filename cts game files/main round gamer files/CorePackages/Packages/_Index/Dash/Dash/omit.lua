-- Script path: game:GetService("CorePackages").Packages._Index.Dash.Dash.omit
-- Decompile time: 1.06 ms

local Parent = script.Parent
local collectSet = require(Parent.collectSet)
local forEach = require(Parent.forEach)

require(Parent.Types)

return function(a1, a2) -- Line: 16; upvalues: collectSet (val), forEach (val); types: a1: table, a2: table
    local u2 = {}
    local u5 = collectSet(a2)

    forEach(
        a1,
        function(a1_2, a2) -- Line: 19; upvalues: u5 (val), u2 (val), a1 (val)
            if not u5[a2] then
                u2[a2] = a1[a2]
            end
        end
    )

    return u2
end