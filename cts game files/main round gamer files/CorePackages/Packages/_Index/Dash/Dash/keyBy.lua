-- Script path: game:GetService("CorePackages").Packages._Index.Dash.Dash.keyBy
-- Decompile time: 0.55 ms

local collect = require(script.Parent.collect)
return function(a1, a2) -- Line: 15; upvalues: collect (val); types: a1: table
    return collect(
        a1,
        function(a1, a2_2) -- Line: 16; upvalues: a2 (val)
            return if typeof(a2) ~= "function" then a2_2[a2] else a2(a2_2, a1), a2_2
        end
    )
end