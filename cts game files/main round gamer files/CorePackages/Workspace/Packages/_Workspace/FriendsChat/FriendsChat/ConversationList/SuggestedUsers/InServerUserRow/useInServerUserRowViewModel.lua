-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.ConversationList.SuggestedUsers.InServerUserRow.useInServerUserRowViewModel
-- Decompile time: 10.15 ms

local FriendsChat = script:FindFirstAncestor("FriendsChat")
local Parent = FriendsChat.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local DataHydration = require(Parent.DataHydration)
local ProfileInsights = require(Parent.DataHydration.ProfileInsights)
local FriendRequests = require(Parent.FriendRequests)
local FriendsHydrationReact = require(Parent.FriendsHydrationReact)
local Localization = require(Parent.Localization)
local UserList = require(Parent.UserList)
local FFlagFriendsChatSuggestedUsersCtaAnalytics = require(FriendsChat.Flags.FFlagFriendsChatSuggestedUsersCtaAnalytics)

require(FriendsChat.ConversationList.SuggestedUsers.SuggestedUserTypes)

local showSuggestedUserToast = require(FriendsChat.ConversationList.SuggestedUsers.showSuggestedUserToast)
local useFriendChatCta = require(FriendsChat.ConversationList.SuggestedUsers.useFriendChatCta)
local useSuggestedUserRowSize = require(FriendsChat.ConversationList.SuggestedUsers.useSuggestedUserRowSize)
local FFlagFriendsChatSuggestedUsersXSmallRows = require(FriendsChat.Flags.FFlagFriendsChatSuggestedUsersXSmallRows)
local useLocalization = Localization.Hooks.useLocalization
local ClientCtaActions = UserList.Enums.ClientCtaActions
local ContextInfoTypes = UserList.Enums.ContextInfoTypes
local RowLayoutMode = UserList.Enums.RowLayoutMode
local RowSize = UserList.Enums.RowSize
local DataStatus = DataHydration.DataStatus
local FriendshipOriginSourceType = DataHydration.Friends.Enums.FriendshipOriginSourceType
local u76 = {subpage = "SuggestedUsers_inserver", surface = UserList.Enums.CtaSurfaces.FriendsChat}
local u80 = {skipFetch = true}
local u81 = {rankingStrategy = "tc_info_boost"}
local u82 = {
    inThisServer = "Feature.PrivateServers.Label.InThisServer",
    startChatting = "Feature.Chat.Label.StartChatting",
}
local u85 = Signals.createComputed(function() -- Line: 49
    return nil
end)
local u86 = {}
u86[Enum.FriendStatus.NotFriend] = ClientCtaActions.RequestFriendship
u86[Enum.FriendStatus.FriendRequestSent] = ClientCtaActions.PendingFriendRequest
u86[Enum.FriendStatus.FriendRequestReceived] = ClientCtaActions.AcceptFriendRequest

local function useInServerContextualInfo(a1, a2, a3, a4)
    -- Line: 64
    -- upvalues: React (val), ProfileInsights (val), u81 (val), SignalsReact (val), u85 (val), DataStatus (val)
    -- upvalues: ContextInfoTypes (val)
    -- types: a1: string, a2: boolean, a4: string
    local v1 = {a1, a2}
    local v2 = React.useMemo(
        function() -- Line: 70; upvalues: a2 (val), ProfileInsights (upval), a1 (val), u81 (upval)
            if a2 then
                return (ProfileInsights.ProfileInsightsStore.get().GetProfileInsight(a1, u81))
            end

            return nil
        end,
        v1
    )
    local v3 = SignalsReact.useSignalState(if not v2 then u85 else v2.data)
    v1 = SignalsReact.useSignalState(if not v2 then u85 else v2.status)
    local u29 = if not v3 then 0 else #v3.mutualFriends
    local u35 = a3 == Enum.FriendStatus.FriendRequestReceived
    local v4 = true

    if a3 ~= Enum.FriendStatus.NotFriend then
        v4 = a3 == Enum.FriendStatus.FriendRequestSent
    end

    local u48 = v1 == DataStatus.NotReady
    local v5 = {u29, u48, u35}
    local v6 = React.useMemo(
        function() -- Line: 87; upvalues: u29 (val), ContextInfoTypes (upval), u48 (val), u35 (val)
            if u29 > 0 then
                return {type = ContextInfoTypes.MutualFriends, mutualFriendsCount = u29}
            end

            if u48 then
                return {type = ContextInfoTypes.Loading}
            end

            if u35 then
                return {type = ContextInfoTypes.OffNetworkFriendRequest}
            end

            return nil
        end,
        v5
    )
    local u74 = if not v4 then nil else if u29 ~= 0 then nil else if u48 then nil else a4
    local v7 = {u74}

    return v6,
        (React.useMemo(
            function() -- Line: 103; upvalues: u74 (val)
                if u74 then
                    return {text = u74}
                end

                return nil
            end,
            v7
        ))
end

return function(a1)
    -- Line: 110
    -- upvalues: FriendsHydrationReact (val), u80 (val), u86 (val), useLocalization (val), u82 (val)
    -- upvalues: useInServerContextualInfo (val), React (val), useFriendChatCta (val)
    -- upvalues: FFlagFriendsChatSuggestedUsersXSmallRows (val), useSuggestedUserRowSize (val), ClientCtaActions (val)
    -- upvalues: DataHydration (val), FriendRequests (val), FFlagFriendsChatSuggestedUsersCtaAnalytics (val), u76 (val)
    -- upvalues: RowLayoutMode (val), RowSize (val), showSuggestedUserToast (val), FriendshipOriginSourceType (val)
    -- types: a1: table
    local v1
    local userId = a1.userId
    local v2 = FriendsHydrationReact.useGetFriendshipStatus(userId, u80)
    local v3 = v2 == Enum.FriendStatus.Friend
    local v4 = if not v2 then nil else u86[v2]
    local v5 = useLocalization(u82)
    local v6, v7 = useInServerContextualInfo(userId, v4 ~= nil, v2, v5.inThisServer)
    local startChatting = v5.startChatting
    local v8 = {startChatting}
    local v9 = React.useMemo(
        function() -- Line: 122; upvalues: startChatting (val)
            return {text = startChatting}
        end,
        v8
    )
    v1, v8 = useFriendChatCta(userId, v3, a1.onConversationActivated)
    local v10 = if not FFlagFriendsChatSuggestedUsersXSmallRows then nil else useSuggestedUserRowSize()
    local v11 = {userId}
    local v12 = React.useCallback(
        function(a1)
            -- Line: 130
            -- upvalues: ClientCtaActions (upval), DataHydration (upval), userId (val), u80 (upval)
            -- upvalues: FriendRequests (upval)
            if a1 ~= ClientCtaActions.RequestFriendship then
                if a1 == ClientCtaActions.AcceptFriendRequest then
                    FriendRequests.removeAcceptedFriendRequest(userId)
                end

                return
            end

            local v1 = DataHydration.Friends.FriendsStore.get()
            local v2 = v1.GetFriendshipStatus(userId, u80).data(false)

            if v2 ~= nil and v2 ~= Enum.FriendStatus.NotFriend then
                return
            end

            v1.UpdateFriendshipStatus(userId, Enum.FriendStatus.FriendRequestSent)
        end,
        v11
    )

    if not v3 and v4 == nil then
        return nil
    end

    return {
        entityId = userId,
        analytics = if not FFlagFriendsChatSuggestedUsersCtaAnalytics then nil else u76,
        layoutMode = RowLayoutMode.Wide,
        rowSize = if not FFlagFriendsChatSuggestedUsersXSmallRows then RowSize.Small else v10,
        primaryClientAction = v4,
        primaryCta = if not v3 then nil else v1,
        onActivated = if not v3 then nil else v8,
        onClientActionSuccess = v12,
        contextualInfoSource = if not v3 then v6 else nil,
        contextualInfo = if not v3 then v7 else v9,
        showToast = showSuggestedUserToast,
        friendshipOriginSourceType = FriendshipOriginSourceType.InGame,
    }
end