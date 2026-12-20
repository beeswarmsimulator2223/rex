-- Script path: game:GetService("CorePackages").Packages._Index.Dash.Dash.Symbol
-- Decompile time: 0.84 ms

local Parent = script.Parent
local v1 = require(Parent.class)(
    "Symbol",
    function(a1) -- Line: 20; types: a1: string
        return {name = a1}
    end
)

function v1.toString(a1) -- Line: 26
    return ("Symbol(%s)"):format(a1.name)
end

return v1