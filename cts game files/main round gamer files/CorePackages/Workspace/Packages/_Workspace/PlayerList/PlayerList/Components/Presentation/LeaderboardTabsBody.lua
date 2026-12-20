-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList.Components.Presentation.LeaderboardTabsBody
-- Decompile time: 3.20 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)

require(Parent.Signals)

local SignalsReact = require(Parent.SignalsReact)
local PlayerListVisibilityStore = require(Parent_2.Common.PlayerListVisibilityStore)
local LeaderboardTabs = require(Parent_2.Components.Presentation.LeaderboardTabs)
local PlatformLeaderboardView = require(Parent_2.Components.Presentation.PlatformLeaderboardView)

return React.memo(function(a1)
    -- Line: 32
    -- upvalues: PlayerListVisibilityStore (val), SignalsReact (val), React (val), PlatformLeaderboardView (val)
    -- upvalues: LeaderboardTabs (val)
    -- types: a1: table
    local v1 = SignalsReact.useSignalState(a1.getEffectiveVisible or PlayerListVisibilityStore.getEffectiveVisible)
    local v2 = true

    if a1.activeTabId ~= "server" then
        v2 = not v1
    end

    return React.createElement(
        React.Fragment,
        nil,
        {
            LeaderboardTabs = React.createElement(
                LeaderboardTabs,
                {
                    activeTabId = a1.activeTabId,
                    onActivated = a1.onActivated,
                    onPlatformTabsUnavailable = a1.onPlatformTabsUnavailable,
                    layoutOrder = a1.tabsLayoutOrder or 3,
                }
            ),
            LeaderboardBody = if not v2 then
                React.createElement(
                    PlatformLeaderboardView,
                    {
                        tab = if a1.activeTabId ~= "friends" then "Global" else "Friends",
                        layoutOrder = a1.bodyLayoutOrder or 4,
                    }
                )
            else
                a1.serverBody,
        }
    )
end)