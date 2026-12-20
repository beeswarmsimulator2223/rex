-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Content.ExperienceDetails.ExperienceDetailsConnectionsPlayedTextRow
-- Decompile time: 28.84 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local Players = game:GetService("Players")
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local DataHydration = require(Parent.DataHydration)
local SignalsReact = require(Parent.SignalsReact)
local RoactUtils = require(Parent.RoactUtils)
local gameConnectionsPlayedChipClicked = require(Parent.DiscoveryAnalytics).Events.gameConnectionsPlayedChipClicked
local SduiTextAccessoryRow = require(Parent.SduiSharedContent).SduiTextAccessoryRow
local AvatarGroupType = Foundation.Enums.AvatarGroupType
local InputSize = Foundation.Enums.InputSize
local AppPage = require(Parent.RobloxAppEnums).AppPage
local Game = DataHydration.Game
local useTokens = Foundation.Hooks.useTokens
local useLocalization = Localization.Hooks.useLocalization
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useDeviceType = require(Parent.RobloxAppHooks).useDeviceType
local DeviceType = require(Parent.RobloxAppEnums).DeviceType
local NavigateDown = require(Parent.NavigationRodux).Thunks.NavigateDown
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands

return React.memo(function(a1)
    -- Line: 52
    -- upvalues: useTokens (val), useDispatch (val), useDeviceType (val), DeviceType (val), Game (val)
    -- upvalues: SignalsReact (val), useLocalization (val), React (val), Players (val)
    -- upvalues: gameConnectionsPlayedChipClicked (val), AppPage (val), FFlagSignalsNavP3Dispatch (val)
    -- upvalues: NavigationCommands (val), NavigateDown (val), AvatarGroupType (val), InputSize (val)
    -- upvalues: SduiTextAccessoryRow (val)
    -- types: a1: table
    local layoutOrder = a1.layoutOrder
    local universeId = a1.universeId
    local name = a1.name
    local u5 = useTokens()
    local u7 = useDispatch()
    local v1 = useDeviceType() == DeviceType.Phone
    local v2 = SignalsReact.useSignalState((Game.getConnectionsPlayedStore(false)).getConnectionsPlayed(universeId).data)
    local v3 = SignalsReact.useSignalState(Game.getGameInfoStore(false).getAndFetchGameInfo(universeId).data)
    local userIds = if not v2 then {} else v2.userIds
    local totalCount = if not v2 then #userIds else v2.totalCount
    local u63 = useLocalization({
        connectionsRecentlyPlayed = {"Feature.Friends.Label.FriendsRecentlyPlayed", numberOfConnections = totalCount},
        connectionRecentlyPlayed = {"Feature.Friends.Label.FriendRecentlyPlayed"},
        playedByUserAndOthersPlural = {
            "Feature.Friends.Label.PlayedByUserAndOthers.FriendsRename",
            name = name or "",
            numOfOthers = totalCount - 1,
        },
        playedByUserAndOneOther = {"Feature.Friends.Label.PlayedByUserAndOneOther.FriendsRename", name = name or ""},
        playedByUser = {"Feature.Friends.Label.PlayedByUser", name = name or ""},
    })
    local playedByUser = if not name then
        if totalCount ~= 1 then u63.connectionsRecentlyPlayed else u63.connectionRecentlyPlayed
    else
        if name == "" then
            if totalCount ~= 1 then u63.connectionsRecentlyPlayed else u63.connectionRecentlyPlayed
        else
            if totalCount ~= 1 then
                if totalCount ~= 2 then
                    u63.playedByUserAndOthersPlural
                else
                    u63.playedByUserAndOneOther
            else
                u63.playedByUser
    local rootPlaceId = v3

    if rootPlaceId then
        rootPlaceId = v3.rootPlaceId
    end

    local useCallback = React.useCallback
    local v4 = {u7, universeId, rootPlaceId, userIds, totalCount, u63, Players.LocalPlayer}
    local v5 = useCallback(
        function()
            -- Line: 118
            -- upvalues: rootPlaceId (val), Players (upval), gameConnectionsPlayedChipClicked (upval), universeId (val)
            -- upvalues: totalCount (val), AppPage (upval), userIds (val), u63 (val), FFlagSignalsNavP3Dispatch (upval)
            -- upvalues: NavigationCommands (upval), u7 (val), NavigateDown (upval)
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
                u63.connectionsRecentlyPlayed
            else
                u63.connectionRecentlyPlayed
            v2.title = connectionRecentlyPlayed
            v1.extraProps = v2

            if FFlagSignalsNavP3Dispatch then
                NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
                return
            end

            u7(NavigateDown(v1))
        end,
        v4
    )
    local v6 = {userIds}
    local u116 = React.useMemo(
        function() -- Line: 147; upvalues: userIds (val)
            return {table.unpack(userIds, 1, (math.min(2, #userIds)))}
        end,
        v6
    )
    local Surface_100 = if not v1 then
        u5.Color.Surface.Surface_0
    else
        u5.Color.Surface.Surface_100
    local v7 = {u116, Surface_100}
    v6 = React.useMemo(
        function() -- Line: 153; upvalues: u116 (val), AvatarGroupType (upval), InputSize (upval), Surface_100 (val)
            return {
                type = "AvatarGroup",
                max = 2,
                avatars = u116,
                groupType = AvatarGroupType.Stacked,
                size = InputSize.XSmall,
                backplateStyle = Surface_100,
            }
        end,
        v7
    )
    local v8 = {u5}
    local v9 = React.useMemo(
        function() -- Line: 164; upvalues: u5 (val)
            return {FontSize = u5.FontSize.FontSize_300}
        end,
        v8
    )

    if totalCount == 0 then
        return nil
    end

    return React.createElement(
        SduiTextAccessoryRow,
        {
            testId = "--experience-details-connections-played-text-row",
            text = playedByUser,
            leading = v6,
            gap = u5.Gap.Small,
            fontStyle = v9,
            onActivated = v5,
            layoutOrder = layoutOrder,
        }
    )
end)