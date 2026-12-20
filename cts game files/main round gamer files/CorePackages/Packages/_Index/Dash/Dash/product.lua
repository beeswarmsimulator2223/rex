-- Script path: game:GetService("CorePackages").Packages._Index.Dash.Dash.product
-- Decompile time: 1.14 ms

local reduce = require(script.Parent.reduce)
return function(a1) -- Line: 16; upvalues: reduce (val); types: a1: table
    return reduce(
        a1,
        function(a1, a2) -- Line: 17; types: a1: number
            return a1 * a2
        end,
        1
    )
end