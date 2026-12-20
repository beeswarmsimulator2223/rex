-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CollectionViews.CollectionViews.Grid.calculateRelativeColumnGap
-- Decompile time: 0.69 ms

local Parent = (script:FindFirstAncestor("CollectionViews")).Parent
local ArgCheck = require(Parent.ArgCheck)

return function(a1, a2, a3, a4)
    -- Line: 8
    -- upvalues: ArgCheck (val)
    -- types: a1: number, a2: number, a3: number, a4: number
    if a1 < 2 then
        return 0
    end

    ArgCheck.assert(a1 >= 2)

    local v1 = a1 * a3 + (a1 - 1) * a2 + a4 * 2

    if v1 > 0 then
        return a2 / v1
    end

    return 0
end