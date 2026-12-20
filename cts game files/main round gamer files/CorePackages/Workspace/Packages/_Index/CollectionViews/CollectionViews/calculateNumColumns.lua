-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CollectionViews.CollectionViews.calculateNumColumns
-- Decompile time: 0.72 ms

local Parent = (script:FindFirstAncestor("CollectionViews")).Parent
local ArgCheck = require(Parent.ArgCheck)

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 9
    -- upvalues: ArgCheck (val)
    -- types: a1: number, a2: number, a3: number, a4: number, a5: number, a6: boolean?
    ArgCheck.assert(a1 >= 1)
    ArgCheck.assert(a2 >= 0)

    local v1 = math.floor((a5 + a2) / (a1 + a2))

    if a6 then
        v1 = math.floor(v1 * 0.5) * 2
    end

    return (math.min(a4, (math.max(a3, v1))))
end