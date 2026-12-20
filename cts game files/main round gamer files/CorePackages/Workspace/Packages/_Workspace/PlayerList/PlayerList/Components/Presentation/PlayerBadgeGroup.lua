-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList.Components.Presentation.PlayerBadgeGroup
-- Decompile time: 1.28 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local View = (require(Parent.Foundation)).View
local PlayerBadge = require(Parent_2.Components.Presentation.PlayerBadge)
local PlayerVerifiedBadge = require(Parent_2.Components.Presentation.PlayerVerifiedBadge)

return React.memo(function(a1)
    -- Line: 14
    -- upvalues: React (val), View (val), PlayerBadge (val), PlayerVerifiedBadge (val)
    -- types: a1: table
    return React.createElement(
        View,
        {tag = "row align-y-center gap-xsmall auto-xy", LayoutOrder = a1.layoutOrder},
        {
            Badge = React.createElement(
                PlayerBadge,
                {layoutOrder = 1, player = a1.player}
            ),
            VerifiedBadge = React.createElement(
                PlayerVerifiedBadge,
                {layoutOrder = 2, player = a1.player}
            ),
        }
    )
end)