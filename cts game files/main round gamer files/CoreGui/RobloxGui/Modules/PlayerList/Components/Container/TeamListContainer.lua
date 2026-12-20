-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.Components.Container.TeamListContainer
-- Decompile time: 2.86 ms

local CorePackages = game:GetService("CorePackages")
local Parent_3 = script.Parent.Parent.Parent
local React = require(CorePackages.Packages.React)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local PlayerList = require(CorePackages.Workspace.Packages.PlayerList)
local LeaderboardStore = require(CorePackages.Workspace.Packages.LeaderboardStore)

require(CorePackages.Workspace.Packages.PlayerIconInfoStore)

local useLeaderboardStore = PlayerList.Hooks.useLeaderboardStore
local TeamListView = require(Parent_3.Components.PresentationCommon.TeamListView)

return React.memo(
    RoactRodux.connect(function(a1) -- Line: 113
        return {
            isSmallTouchDevice = a1.displayOptions.isSmallTouchDevice,
            isDirectionalPreferred = a1.displayOptions.isTenFootInterface,
            playerIconInfo = a1.playerIconInfo,
            playerRelationship = a1.playerRelationship,
        }
    end)(function(a1)
        -- Line: 55
        -- upvalues: useLeaderboardStore (val), SignalsReact (val), React (val), LeaderboardStore (val)
        -- upvalues: TeamListView (val)
        -- types: a1: table
        local v1
        local u9 = SignalsReact.useSignalState(((useLeaderboardStore()).getTeamList()).getCount)
        local u15 = SignalsReact.useSignalState(a1.teamData.players.getCount)
        local v2 = SignalsReact.useSignalBinding(a1.teamData.order)
        local useMemo = React.useMemo
        local v3 = {u9, u15, a1.teamData.name}
        local v4 = useMemo(
            function() -- Line: 65; upvalues: a1 (val), LeaderboardStore (upval), u9 (val), u15 (val)
                if (a1.teamData.name(false)) == LeaderboardStore.SpecialNeutralTeamName
                    and (u9 == 1 or u15 == 0) then
                    return false
                end

                return true
            end,
            v3
        )
        local useMemo_2 = React.useMemo
        local v5 = {a1.registerTeamInstance, a1.teamId, a1.teamData}
        v1, v3 = useMemo_2(
            function() -- Line: 78; upvalues: a1 (val)
                if a1.registerTeamInstance and a1.teamId then
                    local v1 = a1.registerTeamInstance(a1.teamId, a1.teamData.order)
                    return v1.registerPlayerInstance, v1.unregisterPlayerInstance
                end

                return nil, nil
            end,
            v5
        )
        local useEffect = React.useEffect
        local v6 = {a1.unregisterTeamInstance, a1.teamId}

        useEffect(
            function() -- Line: 87; upvalues: a1 (val)
                return function() -- Line: 88; upvalues: a1 (upval)
                    if a1.unregisterTeamInstance and a1.teamId then
                        a1.unregisterTeamInstance(a1.teamId)
                    end
                end
            end,
            v6
        )

        return React.createElement(
            TeamListView,
            {
                layoutOrder = v2,
                showTeamEntry = v4,
                teamPlayersCount = u15,
                entrySizeX = a1.entrySizeX,
                teamData = a1.teamData,
                playerIconInfos = a1.playerIconInfos,
                playerRelationships = a1.playerRelationships,
                setDropDownPlayerDimensionY = a1.setDropDownPlayerDimensionY,
                registerPlayerInstance = v1,
                unregisterPlayerInstance = v3,
                setSelectedPlayerId = a1.setSelectedPlayerId,
                isSmallTouchDevice = a1.isSmallTouchDevice,
                isDirectionalPreferred = a1.isDirectionalPreferred,
            }
        )
    end)
)