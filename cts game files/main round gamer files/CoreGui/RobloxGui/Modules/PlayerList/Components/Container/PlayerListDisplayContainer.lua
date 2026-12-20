-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.Components.Container.PlayerListDisplayContainer
-- Decompile time: 2.01 ms

local CorePackages = game:GetService("CorePackages")
local Parent = script.Parent.Parent.Parent
local React = require(CorePackages.Packages.React)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local PlayerList = require(CorePackages.Workspace.Packages.PlayerList)

require(CorePackages.Workspace.Packages.LeaderboardStore)

local useLeaderboardStore = PlayerList.Hooks.useLeaderboardStore
local PlayerListDisplayView = require(Parent.Components.PresentationCommon.PlayerListDisplayView)
local SetPlayerListVisibility = require(Parent.Actions.SetPlayerListVisibility)

local function PlayerListDisplayContainer(a1)
    -- Line: 44
    -- upvalues: useLeaderboardStore (val), SignalsReact (val), React (val), PlayerListDisplayView (val)
    -- types: a1: table
    local v1 = useLeaderboardStore()
    local v2 = v1.getGameStatsList()
    local v3 = v1.getTeamList()
    local v4 = SignalsReact.useSignalState(v2.getCount)
    local v5 = SignalsReact.useSignalState(v3.getCount)

    if v1 then
        return (React.createElement(
            React.Fragment,
            nil,
            React.createElement(
                PlayerListDisplayView,
                {
                    teamList = v3,
                    teamListCount = v5,
                    gameStatsCount = v4,
                    entrySizeX = a1.entrySize,
                    screenSizeY = a1.screenSizeY,
                    playerIconInfo = a1.playerIconInfo,
                    playerRelationship = a1.playerRelationship,
                    dropDownPlayer = a1.dropDownPlayer,
                    dropDownVisible = a1.dropDownVisible,
                    dismissPlayerList = a1.dismissPlayerList,
                    isVisible = a1.isVisible,
                    isMinimized = a1.isMinimized,
                    isSmallTouchDevice = a1.isSmallTouchDevice,
                    isDirectionalPreferred = a1.isDirectionalPreferred,
                    isUsingGamepad = a1.isUsingGamepad,
                }
            )
        ))
    end

    return nil
end

return React.memo(
    RoactRodux.connect(
        function(a1) -- Line: 91
            return {
                isMinimized = a1.displayOptions.isMinimized,
                isDirectionalPreferred = a1.displayOptions.isTenFootInterface,
                isUsingGamepad = a1.displayOptions.isUsingGamepad,
                isSmallTouchDevice = a1.displayOptions.isSmallTouchDevice,
                playerIconInfo = a1.playerIconInfo,
                playerRelationship = a1.playerRelationship,
                dropDownPlayer = a1.playerDropDown.selectedPlayer,
                dropDownVisible = a1.playerDropDown.isVisible,
            }
        end,
        function(a1) -- Line: 83; upvalues: SetPlayerListVisibility (val)
            return {
                dismissPlayerList = function() -- Line: 85; upvalues: a1 (val), SetPlayerListVisibility (upval)
                    return a1(SetPlayerListVisibility(false))
                end,
            }
        end
    )(function(a1)
        -- Line: 75
        -- upvalues: useLeaderboardStore (val), PlayerListDisplayContainer (val)
        -- types: a1: table
        if useLeaderboardStore() then
            return (PlayerListDisplayContainer(a1))
        end

        return nil
    end)
)