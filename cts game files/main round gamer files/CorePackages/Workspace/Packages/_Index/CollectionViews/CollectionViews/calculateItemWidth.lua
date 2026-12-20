-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CollectionViews.CollectionViews.calculateItemWidth
-- Decompile time: 0.62 ms

local Parent = (script:FindFirstAncestor("CollectionViews")).Parent
local ArgCheck = require(Parent.ArgCheck)

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 8
    -- upvalues: ArgCheck (val)
    -- types: a1: number, a2: number, a3: number, a4: number, a5: number, a6: number?
    if a1 <= 0 then
        return 0
    end

    ArgCheck.assert(a1 >= 1)

    return (math.max(1, (a4 - (a3 * 2 + (a6 or 0)) - a2 * (a1 - 1)) / (a1 + a5)))
end