-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PeopleReactView.PeopleReactView.Hooks.useCardWidth
-- Decompile time: 1.09 ms

local PeopleReactView = script:FindFirstAncestor("PeopleReactView")
local Parent = PeopleReactView.Parent
local React = require(Parent.React)
local calculateCardLayout = require(PeopleReactView.Utils.calculateCardLayout)

return function() -- Line: 8; upvalues: React (val), calculateCardLayout (val)
    local v1, u4 = React.useBinding(0)
    return v1,
        (React.useCallback(
            function(a1, a2, a3)
                -- Line: 12
                -- upvalues: calculateCardLayout (upval), u4 (val)
                -- types: a1: number, a2: number, a3: number
                local v1 = calculateCardLayout(a1, a2, a3)
                u4(v1)

                return v1
            end,
            {}
        ))
end