-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Content.ExperienceDetails.ExperienceDetailsConnectionsPlayedChip
-- Decompile time: 8.14 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local Players = game:GetService("Players")
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local SignalsReact = require(Parent.SignalsReact)
local Game = require(Parent.DataHydration).Game
local SduiChip = require(Parent.SduiFoundation).SduiChip
local NavigateDown = require(Parent.NavigationRodux).Thunks.NavigateDown
local AppPage = require(Parent.RobloxAppEnums).AppPage
local gameConnectionsPlayedChipClicked = require(Parent.DiscoveryAnalytics).Events.gameConnectionsPlayedChipClicked
local AvatarGroupType = Foundation.Enums.AvatarGroupType
local useLocalization = Localization.Hooks.useLocalization
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands

return React.memo(function(a1)
    -- Line: 38
    -- upvalues: useDispatch (val), SignalsReact (val), Game (val), useLocalization (val), React (val), Players (val)
    -- upvalues: gameConnectionsPlayedChipClicked (val), AppPage (val), FFlagSignalsNavP3Dispatch (val)
    -- upvalues: NavigationCommands (val), NavigateDown (val), SduiChip (val), AvatarGroupType (val)
    -- types: a1: table
    local layoutOrder = a1.layoutOrder
    local universeId = a1.universeId
    local u4 = useDispatch()
    local v1 = SignalsReact.useSignalState(Game.getConnectionsPlayedStore(false).getConnectionsPlayed(universeId).data)
    local u26 = SignalsReact.useSignalState(Game.getGameInfoStore(false).getAndFetchGameInfo(universeId).data)
    local userIds = if not v1 then {} else v1.userIds
    local totalCount = if not v1 then 0 else v1.totalCount
    local u41 = useLocalization({
        connectionsPlayed = {"Feature.Friends.Label.FriendsPlayed", numberOfConnections = totalCount},
        connectionsRecentlyPlayed = {"Feature.Friends.Label.FriendsRecentlyPlayed", numberOfConnections = totalCount},
        connectionRecentlyPlayed = {"Feature.Friends.Label.FriendRecentlyPlayed"},
    })
    local useCallback = React.useCallback
    local v2 = {u4, universeId, u26, totalCount, u41, Players.LocalPlayer}
    local v3 = useCallback(
        function()
            -- Line: 66
            -- upvalues: u26 (val), Players (upval), gameConnectionsPlayedChipClicked (upval), universeId (val)
            -- upvalues: totalCount (val), AppPage (upval), userIds (val), u41 (val), FFlagSignalsNavP3Dispatch (upval)
            -- upvalues: NavigationCommands (upval), u4 (val), NavigateDown (upval)
            local rootPlaceId = u26 and u26.rootPlaceId

            if rootPlaceId then
                gameConnectionsPlayedChipClicked(
                    {
                        uid = tostring(Players.LocalPlayer and Players.LocalPlayer.UserId),
                        universeId = universeId,
                        placeId = tostring(rootPlaceId),
                        totalConnections = totalCount,
                    },
                    "ExperienceDetailsConnectionsPlayedChip"
                )
            end

            local v1 = {name = AppPage.SocialProofVerticalUserListSheet}
            local v2 = {userIds = userIds}
            local connectionRecentlyPlayed = if totalCount ~= 1 then
                u41.connectionsRecentlyPlayed
            else
                u41.connectionRecentlyPlayed
            v2.title = connectionRecentlyPlayed
            v1.extraProps = v2

            if FFlagSignalsNavP3Dispatch then
                NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
                return
            end

            u4(NavigateDown(v1))
        end,
        v2
    )

    if totalCount == 0 then
        return nil
    end

    local connectionsPlayed = u41.connectionsPlayed
    v2 = {}

    for i = 1, (math.min(2, #userIds)) do
        table.insert(v2, userIds[i])
    end

    return React.createElement(
        SduiChip,
        {
            text = connectionsPlayed,
            leading = {
                type = "AvatarGroup",
                props = {max = 2, avatars = v2, type = AvatarGroupType.Stacked},
            },
            onActivated = v3,
            layoutOrder = layoutOrder,
        }
    )
end)