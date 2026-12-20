-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.ConversationList.SuggestedUsers.useSuggestedUserItems
-- Decompile time: 16.00 ms

local FriendsChat = script:FindFirstAncestor("FriendsChat")
local Parent = FriendsChat.Parent
local React = require(Parent.React)
local DataHydration = require(Parent.DataHydration)
local Localization = require(Parent.Localization)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local ConversationListTrailingItems = require(Parent.AppChat.ConversationListTrailingItems)

require(script.Parent.SuggestedUserTypes)

local useFriendRequestSuggestions = require(script.Parent.useFriendRequestSuggestions)
local useInServerSuggestions = require(script.Parent.useInServerSuggestions)
local useIsUnderFriendCountThreshold = require(script.Parent.useIsUnderFriendCountThreshold)
local FIntFriendsChatSuggestedUsersFriendRequestCap = require(FriendsChat.Flags.FIntFriendsChatSuggestedUsersFriendRequestCap)
local FIntFriendsChatSuggestedUsersInServerCap = require(FriendsChat.Flags.FIntFriendsChatSuggestedUsersInServerCap)
local useLocalization = Localization.Hooks.useLocalization
local u55 = {sectionHeader = "Feature.AddFriends.Heading.AddFriends"}
local u56 = {skipFetch = true}
local u59 = table.freeze({})

local function isSameUserIdSet(a1, a2) -- Line: 50; types: a1: table, a2: table
    for i in a1 do
        if not a2[i] then
            return false
        end
    end

    for j in a2 do
        if not a1[j] then
            return false
        end
    end

    return true
end

local function useFriendUserIds(a1)
    -- Line: 64
    -- upvalues: React (val), DataHydration (val), Signals (val), u56 (val), isSameUserIdSet (val), SignalsReact (val)
    -- types: a1: table
    return SignalsReact.useSignalState(
        (React.useMemo(
            function()
                -- Line: 67
                -- upvalues: DataHydration (upval), Signals (upval), a1 (val), u56 (upval), isSameUserIdSet (upval)
                local u4 = DataHydration.Friends.FriendsStore.get()
                return Signals.createComputed(
                    function(a1_2) -- Line: 69; upvalues: a1 (upval), u4 (val), u56 (upval)
                        local v1 = {}

                        for i, j in a1 do
                            if (u4.GetFriendshipStatus(j, u56).data(a1_2))
                                == Enum.FriendStatus.Friend then
                                v1[j] = true
                            end
                        end

                        return v1
                    end,
                    isSameUserIdSet
                )
            end,
            {(table.concat(a1, ","))}
        ))
    )
end

local function useUserIdsSeenSinceMount(a1) -- Line: 83; upvalues: React (val); types: a1: table
    local v1 = React.useRef({})
    local v2 = React.useRef({})
    local v3 = false
    local v4 = a1

    for i, j in v4 do
        if not v1.current[j] then
            v1.current[j] = true
            v3 = true
        end
    end

    if v3 then
        v4 = {}

        for k in v1.current do
            table.insert(v4, k)
        end

        table.sort(v4)

        v2.current = v4
    end

    return v2.current
end

local function getSortedUserIds(a1) -- Line: 104; types: a1: table
    local v1 = {}
    local v2 = nil
    local v3 = nil

    for i, j in a1, v2, v3 do
        for k, n in j do
            v1[n.userId] = true
        end
    end

    local v4 = {}

    for m in v1 do
        table.insert(v4, m)
    end

    table.sort(v4)

    return v4
end

local function keepShownItemsInPlace(a1, a2, a3, a4) -- Line: 119; types: a1: table, a2: table, a3: table, a4: number?
    local v1
    local v2 = a4 or (1 / 0)
    local v3 = {}

    for i, j in a1 do
        v3[j.userId] = j
    end

    local v4 = {}
    local v5 = {}
    local v6 = 0
    local v7 = nil
    local v8 = nil
    local v9, v10 = a1, a3

    for k, n in a2, v7, v8 do
        v1 = v3[n.userId]

        if not v1 then
            if v10[n.userId] then
                table.insert(v4, n)

                v5[n.userId] = true
            end
        elseif v6 < v2 then
            v6 = v6 + 1
            table.insert(v4, v1)

            v5[n.userId] = true
        elseif v10[n.userId] then
            table.insert(v4, n)

            v5[n.userId] = true
        end
    end

    for m, i5 in v9 do
        if v2 <= v6 then
            break
        end

        if not v5[i5.userId] then
            v6 = v6 + 1
            table.insert(v4, i5)
        end
    end

    return v4
end

local function toSourceItems(a1) -- Line: 156; types: a1: table
    local v1 = {}

    for i, j in a1 do
        table.insert(
            v1,
            {userId = j}
        )
    end

    return v1
end

local function appendSuggestedUsers(a1, a2, a3, a4)
    -- Line: 164
    -- upvalues: ConversationListTrailingItems (val)
    -- types: a1: table, a2: table, a3: table
    local v1 = {}

    for i, j in a3 do
        if not a2[j.userId] then
            a2[j.userId] = true
            table.insert(v1, j)

            table.insert(
                a1,
                (ConversationListTrailingItems.suggestedUser({userId = j.userId, source = a4, request = j.request}))
            )
        end
    end

    return v1
end

return function(a1)
    -- Line: 188
    -- upvalues: useLocalization (val), u55 (val), useIsUnderFriendCountThreshold (val), React (val)
    -- upvalues: useFriendRequestSuggestions (val), FIntFriendsChatSuggestedUsersFriendRequestCap (val)
    -- upvalues: useUserIdsSeenSinceMount (val), useInServerSuggestions (val), toSourceItems (val)
    -- upvalues: useFriendUserIds (val), getSortedUserIds (val), u59 (val), ConversationListTrailingItems (val)
    -- upvalues: appendSuggestedUsers (val), keepShownItemsInPlace (val), FIntFriendsChatSuggestedUsersInServerCap (val)
    -- types: a1: table
    local v1 = useLocalization(u55)
    local v2 = useIsUnderFriendCountThreshold()
    local u9 = React.useRef(false)
    local v3 = u9.current or v2
    local u15 = useFriendRequestSuggestions(FIntFriendsChatSuggestedUsersFriendRequestCap, v3)
    local u18 = useUserIdsSeenSinceMount(u15.senderUserIds)
    local u22 = useInServerSuggestions(u18, v3)
    local useMemo = React.useMemo
    local v4 = {u22.userIds}
    local u28 = useMemo(
        function() -- Line: 198; upvalues: toSourceItems (upval), u22 (val)
            return (toSourceItems(u22.userIds))
        end,
        v4
    )
    local u34 = React.useRef({friendRequest = {}, inServer = {}})
    local u45 = useFriendUserIds(
        (getSortedUserIds({
            u34.current.friendRequest,
            u34.current.inServer,
            u15.items,
            u28,
        }))
    )
    local hasFetchedAllConversations = v3

    if hasFetchedAllConversations then
        hasFetchedAllConversations = a1.hasFetchedAllConversations

        if hasFetchedAllConversations then
            hasFetchedAllConversations = not a1.isSearchActive
        end
    end

    local isLoading = u15.isLoading

    if not isLoading then
        isLoading = u22.isLoading
    end

    local u59_2 = isLoading

    if u59_2 then
        u59_2 = not u9.current
    end

    local sectionHeader = v1.sectionHeader
    local v5 = {hasFetchedAllConversations, isLoading, u59_2, u15, u18, u28, u45, sectionHeader}
    local u95 = React.useMemo(
        function()
            -- Line: 216
            -- upvalues: hasFetchedAllConversations (val), u59 (upval), u59_2 (val)
            -- upvalues: ConversationListTrailingItems (upval), sectionHeader (val), isLoading (val), u34 (val)
            -- upvalues: appendSuggestedUsers (upval), keepShownItemsInPlace (upval), u15 (val), u45 (val), u18 (val)
            -- upvalues: u28 (val), FIntFriendsChatSuggestedUsersInServerCap (upval)
            if not hasFetchedAllConversations then
                return {items = u59}
            end

            if u59_2 then
                local v1 = {
                    ConversationListTrailingItems.sectionHeader("suggestedUsers", sectionHeader),
                }
                table.insert(v1, (ConversationListTrailingItems.suggestedUserPlaceholder(1)))
                table.insert(v1, (ConversationListTrailingItems.suggestedUserPlaceholder(2)))

                return {items = v1}
            end

            if isLoading then
                return {items = u59}
            end

            local current = u34.current
            local v2 = {}
            local v3 = {}
            local v4 = appendSuggestedUsers(v2, v3, keepShownItemsInPlace(u15.items, current.friendRequest, u45), "friendRequest")

            for i, j in u18 do
                v3[j] = true
            end

            local v5 = {
                friendRequest = v4,
                inServer = appendSuggestedUsers(v2, v3, keepShownItemsInPlace(u28, current.inServer, u45, FIntFriendsChatSuggestedUsersInServerCap), "inServer"),
            }

            if #v2 == 0 then
                return {items = u59, shown = v5}
            end

            table.insert(v2, 1, (ConversationListTrailingItems.sectionHeader("suggestedUsers", sectionHeader)))

            return {items = v2, shown = v5}
        end,
        v5
    )
    local v6 = {u95}

    React.useLayoutEffect(
        function() -- Line: 273; upvalues: u95 (val), u34 (val), u9 (val)
            local shown = u95.shown

            if shown == nil then
                return
            end

            u34.current = shown

            if #u95.items > 0 then
                u9.current = true
            end
        end,
        v6
    )

    local items = u95.items
    local u104 = false

    for i, j in items do
        if j.kind == "suggestedUser" and u45[j.userId] then
            u104 = true
            break
        end
    end

    return (React.useMemo(
        function() -- Line: 293; upvalues: items (val), u104 (ref)
            return {items = items, hasNewFriend = u104}
        end,
        {items, u104}
    ))
end