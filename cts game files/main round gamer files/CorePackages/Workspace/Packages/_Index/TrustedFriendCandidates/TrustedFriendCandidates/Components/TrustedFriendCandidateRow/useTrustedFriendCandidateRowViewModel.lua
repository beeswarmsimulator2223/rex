-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TrustedFriendCandidates.TrustedFriendCandidates.Components.TrustedFriendCandidateRow.useTrustedFriendCandidateRowViewModel
-- Decompile time: 72.53 ms

local TrustedFriendCandidates = script:FindFirstAncestor("TrustedFriendCandidates")
local Parent = TrustedFriendCandidates.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local DataHydration = require(Parent.DataHydration)
local ProfileInsightsStore = require(Parent.DataHydration.ProfileInsights).ProfileInsightsStore
local UserList = require(Parent.UserList)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useGetPresenceByUserId = require(Parent.FriendsCommon).Hooks.useGetPresenceByUserId
local ContextualInfoTypes = require(Parent.SocialCommon).Enums.ContextualInfoTypes
local EventNames = require(TrustedFriendCandidates.Analytics.EventNames)
local fireAnalyticsEvent = require(TrustedFriendCandidates.Analytics.fireAnalyticsEvent)

require(TrustedFriendCandidates.Analytics.useFireRowSeenEvent)

local getCandidateContextText = require(script.Parent.getCandidateContextText)
local readCandidateProfileInsight = require(script.Parent.readCandidateProfileInsight)
local FFlagFriendsLandingRefreshKeepsFilter = (require(Parent.SharedFlags)).FFlagFriendsLandingRefreshKeepsFilter
local DataStatus = DataHydration.DataStatus
local TrustedConnectionStatus = DataHydration.TrustedConnections.TrustedConnectionsEnums.TrustedConnectionStatus
local TrustedConnectionsStore = DataHydration.TrustedConnections.TrustedConnectionsStore
local ButtonTypes = UserList.Enums.ButtonTypes
local u72 = {contextualInfo = true}

local function noop() -- Line: 50
end

return function(a1)
    -- Line: 52
    -- upvalues: React (val), FFlagFriendsLandingRefreshKeepsFilter (val), readCandidateProfileInsight (val)
    -- upvalues: ProfileInsightsStore (val), SignalsReact (val), TrustedConnectionsStore (val)
    -- upvalues: useGetPresenceByUserId (val), useLocalization (val), getCandidateContextText (val)
    -- upvalues: ContextualInfoTypes (val), DataStatus (val), TrustedConnectionStatus (val), ButtonTypes (val)
    -- upvalues: fireAnalyticsEvent (val), EventNames (val), noop (val), u72 (val)
    -- types: a1: table
    local id = a1.entity.id
    local onAddPress = a1.onAddPress
    local onAcceptPress = a1.onAcceptPress
    local v1 = {id}
    local v2 = React.useMemo(
        function()
            -- Line: 58
            -- upvalues: FFlagFriendsLandingRefreshKeepsFilter (upval), readCandidateProfileInsight (upval), id (val)
            -- upvalues: ProfileInsightsStore (upval)
            if FFlagFriendsLandingRefreshKeepsFilter then
                return readCandidateProfileInsight(id)
            end

            return ProfileInsightsStore.get().GetProfileInsight(
                id,
                {rankingStrategy = "tf_candidates"}
            )
        end,
        v1
    )
    local u14 = SignalsReact.useSignalState(v2.data)
    v1 = SignalsReact.useSignalState(v2.status)
    local v3 = TrustedConnectionsStore.get().getStatus(id)
    local u28 = SignalsReact.useSignalState(v3.data)
    local v4 = SignalsReact.useSignalState(v3.status)
    local v5 = useGetPresenceByUserId(id)
    local v6 = useLocalization({
        singularMutualConnection = "Feature.Friends.Label.MutualFriendTitle",
        fromQrCode = "Feature.Friends.Description.FromQrCode",
        fromContacts = "Feature.Friends.Description.FromContacts",
        fromSearch = "Feature.PlayerSearchResults.Label.FromSearch",
        mutualConnections = {
            "Feature.Friends.Label.MutualFriendsTitle",
            numConnections = if not u14 then 0 else if not u14.mutualFriends then 0 else #u14.mutualFriends,
        },
    })
    local singularMutualConnection = v6.singularMutualConnection
    local mutualConnections = v6.mutualConnections
    local fromQrCode = v6.fromQrCode
    local fromContacts = v6.fromContacts
    local fromSearch = v6.fromSearch
    local v7 = {u14, singularMutualConnection, mutualConnections, fromQrCode, fromContacts, fromSearch}
    local u63, u64 = React.useMemo(
        function()
            -- Line: 91
            -- upvalues: getCandidateContextText (upval), u14 (val), singularMutualConnection (val)
            -- upvalues: mutualConnections (val), fromQrCode (val), fromContacts (val), fromSearch (val)
            return getCandidateContextText(
                u14,
                {
                    singularMutualConnection = singularMutualConnection,
                    mutualConnections = mutualConnections,
                    fromQrCode = fromQrCode,
                    fromContacts = fromContacts,
                    fromSearch = fromSearch,
                }
            )
        end,
        v7
    )
    local v8 = {u63}
    v7 = React.useMemo(
        function() -- Line: 100; upvalues: u63 (val)
            if u63 then
                return {text = u63}
            end

            return nil
        end,
        v8
    )
    local absolutePosition = a1.absolutePosition
    local v9 = {id, absolutePosition, u14, u64, u28}
    local u87 = React.useMemo(
        function()
            -- Line: 105
            -- upvalues: id (val), absolutePosition (val), u64 (val), ContextualInfoTypes (upval), u14 (val), u28 (val)
            local v1 = {targetUserId = id, absolutePosition = absolutePosition, contextType = u64}
            v1.friendRequestOriginSource = if u64 ~= ContextualInfoTypes.FriendRequestOrigin then
                nil
            else
                if not u14 then nil else u14.friendRequestOriginSource
            v1.candidateState = u28

            return v1
        end,
        v9
    )
    local u98 = false

    if v1 ~= DataStatus.NotReady then
        u98 = v4 ~= DataStatus.NotReady
    end

    local onAnalyticsInfo = a1.onAnalyticsInfo
    local v10 = {onAnalyticsInfo, u87, u98}

    React.useEffect(
        function() -- Line: 120; upvalues: onAnalyticsInfo (val), u87 (val), u98 (val)
            onAnalyticsInfo(u87, u98)
        end,
        v10
    )

    v10 = {id, u28, onAddPress, onAcceptPress, u87}

    return {
        primaryCta = React.useMemo(
            function()
                -- Line: 124
                -- upvalues: u28 (val), TrustedConnectionStatus (upval), ButtonTypes (upval), fireAnalyticsEvent (upval)
                -- upvalues: EventNames (upval), u87 (val), onAcceptPress (val), id (val), noop (upval)
                -- upvalues: onAddPress (val), TrustedConnectionsStore (upval)
                if u28 == TrustedConnectionStatus.RequestReceived then
                    return {
                        type = ButtonTypes.Accept,
                        onActivated = function()
                            -- Line: 128
                            -- upvalues: fireAnalyticsEvent (upval), EventNames (upval), u87 (upval)
                            -- upvalues: onAcceptPress (upval), id (upval)
                            fireAnalyticsEvent(EventNames.AcceptClicked, u87)
                            onAcceptPress(id)
                        end,
                    }
                end

                if u28 == TrustedConnectionStatus.RequestSent then
                    return {isDisabled = true, type = ButtonTypes.Pending, onActivated = noop}
                end

                if u28 == nil then
                    return {
                        isDisabled = true,
                        isLoading = true,
                        type = ButtonTypes.Add,
                        onActivated = noop,
                    }
                end

                return {
                    type = ButtonTypes.Add,
                    onActivated = function()
                        -- Line: 151
                        -- upvalues: fireAnalyticsEvent (upval), EventNames (upval), u87 (upval), onAddPress (upval)
                        -- upvalues: id (upval), TrustedConnectionsStore (upval)
                        fireAnalyticsEvent(EventNames.AddClicked, u87)

                        onAddPress(
                            id,
                            function() -- Line: 153; upvalues: TrustedConnectionsStore (upval), id (upval)
                                TrustedConnectionsStore.get().refetchStatus(id)
                            end
                        )
                    end,
                }
            end,
            v10
        ),
        contextualInfo = v7,
        loadingState = if v1 ~= DataStatus.NotReady then nil else u72,
        presence = if not v5 then nil else v5.userPresenceType,
    }
end