-- Script path: game:GetService("CorePackages").Packages._Index.Dash.Dash.frequencies
-- Decompile time: 0.61 ms

local Parent = script.Parent
require(Parent.Types)

local reduce = require(Parent.reduce)

return function(a1, a2) -- Line: 31; upvalues: reduce (val); types: a1: table, a2: function?
    return reduce(
        a1,
        function(a1, a2_2, a3) -- Line: 32; upvalues: a2 (val)
            local v1 = if not a2 then a2_2 else a2(a2_2, a3)

            if a1[v1] == nil then
                a1[v1] = 1
                return a1
            end

            a1[v1] = a1[v1] + 1

            return a1
        end,
        {}
    )
end