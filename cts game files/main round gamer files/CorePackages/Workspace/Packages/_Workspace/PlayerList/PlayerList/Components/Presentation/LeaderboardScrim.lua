-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList.Components.Presentation.LeaderboardScrim
-- Decompile time: 3.28 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local PlayerListVisibilityStore = require(Parent_2.Common.PlayerListVisibilityStore)
local PlayerContextualMenuStore = require(Parent_2.Common.PlayerContextualMenuStore)
local Constants = require(Parent_2.Common.Constants)
local u31 = {affordance = StateLayerAffordance.None}

local function LeaderboardScrimMobile()
    -- Line: 20
    -- upvalues: useTokens (val), SignalsReact (val), PlayerListVisibilityStore (val), React (val)
    -- upvalues: PlayerContextualMenuStore (val), View (val), u31 (val), Constants (val)
    return React.createElement(
        View,
        {
            tag = "size-full",
            ZIndex = 0,
            backgroundStyle = (useTokens()).Color.Common.Scrim,
            Visible = SignalsReact.useSignalBinding(PlayerListVisibilityStore.getEffectiveVisible),
            onActivated = React.useCallback(
                function() -- Line: 24; upvalues: PlayerContextualMenuStore (upval), PlayerListVisibilityStore (upval)
                    PlayerContextualMenuStore.closeContextMenu()
                    PlayerListVisibilityStore.setVisible(false)
                end,
                {}
            ),
            stateLayer = u31,
            selection = Constants.NOT_SELECTABLE,
        }
    )
end

return React.memo(function(a1) -- Line: 42; upvalues: React (val), LeaderboardScrimMobile (val); types: a1: table
    if not a1.isSmallTouchDevice then
        return nil
    end

    return React.createElement(LeaderboardScrimMobile)
end)