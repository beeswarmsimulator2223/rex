-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList.Components.Presentation.PlayerBadge
-- Decompile time: 2.11 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local useTokens = require(Parent.Foundation).Hooks.useTokens
local PlayerIconInfoStore = (require(Parent.PlayerIconInfoStore)).PlayerIconInfoStore
local getPlayerBadgeIcon = require(Parent_2.Common.getPlayerBadgeIcon)
local LayoutValuesContext = require(Parent_2.Common.LayoutValuesContext)
local PlayerListIcon = require(Parent_2.Common.PlayerListIcon)
local PlayerRelationshipStore = require(Parent_2.Common.PlayerRelationshipStore)

return React.memo(function(a1)
    -- Line: 17
    -- upvalues: React (val), LayoutValuesContext (val), useTokens (val), SignalsReact (val), PlayerIconInfoStore (val)
    -- upvalues: PlayerRelationshipStore (val), getPlayerBadgeIcon (val), PlayerListIcon (val)
    -- types: a1: table
    return React.createElement(
        PlayerListIcon,
        {
            icon = getPlayerBadgeIcon(React.useContext(LayoutValuesContext), a1.player, SignalsReact.useSignalState(PlayerIconInfoStore.getPlayerIconInfoReactive(a1.player.UserId)), (SignalsReact.useSignalState(PlayerRelationshipStore.getPlayerRelationshipReactive(a1.player.UserId)))),
            size = (useTokens()).Size.Size_400,
            layoutOrder = a1.layoutOrder,
        }
    )
end)