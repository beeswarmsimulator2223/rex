-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Hooks.useConversationSearchListProps
-- Decompile time: 16.66 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Cryo = require(Parent.Cryo)
local DateTime = require(Parent.Time).DateTime
local React = require(Parent.React)
local SignalsExperimental = require(Parent.SignalsExperimental)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useStore = require(Parent.RoactUtils).Hooks.RoactRodux.useStore
local RoactPaginator = require(AppChat.SocialLibraries).RoactPaginator
local ConversationRoduxSeed = require(AppChat.Utils.ConversationRoduxSeed)
local GetConversationStore = require(AppChat.Stores.GetConversationStore)
local GetConversationViewModelStore = require(AppChat.Stores.GetConversationViewModelStore)
local ReceivedConversation = require(AppChat.Conversations.Actions.ReceivedConversation)
local fetchLatestConversationDetails = require(AppChat.Conversations.Thunks.fetchLatestConversationDetails)
local getConversationTimestamp = require(AppChat.Utils.getConversationTimestamp)
local getConversationTitle = require(AppChat.Conversations.getConversationTitle)
local getLastMessageContent = require(AppChat.Conversations.getLastMessageContent)
local getOtherParticipants = require(AppChat.Conversations.getOtherParticipants)
local searchIntroducedConversationIds = require(AppChat.Stores.searchIntroducedConversationIds)
local useConversationSearch = require(AppChat.Hooks.useConversationSearch)
local useChatSearchResultsTelemetry = require(AppChat.Hooks.useChatSearchResultsTelemetry)
local FFlagAppChatSearchSessionTelemetry = require(AppChat.Flags.FFlagAppChatSearchSessionTelemetry)
local FFlagAppChatDerivedConversationLatestActivity = require(AppChat.Flags.FFlagAppChatDerivedConversationLatestActivity)
local u93 = {}
local u94 = {}

local function toLuaDateTime(a1) -- Line: 32; upvalues: DateTime (val)
    if typeof(a1) == "DateTime" then
        return DateTime.fromUnixTimestamp(a1.UnixTimestamp)
    end

    if type(a1) == "table" and typeof(a1.dateTime) == "DateTime" then
        return a1
    end

    return nil
end

local function getInboxRowFields(a1)
    -- Line: 43
    -- upvalues: GetConversationStore (val), GetConversationViewModelStore (val), DateTime (val)
    -- types: a1: string
    if GetConversationStore(false).getConversation(a1, false) == nil then
        return nil, nil
    end

    local v1 = GetConversationViewModelStore(false)
    local v2 = v1.getUnixTime(a1)(false)

    return if v2 == nil then nil else DateTime.fromUnixTimestamp(v2), v1.getSubtitle(a1)(false)
end

local function buildSearchItemList(a1, a2, a3)
    -- Line: 57
    -- upvalues: Cryo (val), getOtherParticipants (val), DateTime (val), getLastMessageContent (val)
    -- upvalues: FFlagAppChatDerivedConversationLatestActivity (val), getInboxRowFields (val)
    -- upvalues: getConversationTitle (val), getConversationTimestamp (val)
    -- types: a1: table, a2: string?, a3: boolean
    local join, lastUpdated, v1, v2, v3, v4, v5
    local v6 = {}
    local v7 = nil
    local v8 = nil

    for i, j in a1, v7, v8 do
        if j.otherParticipants ~= nil then
            v5 = j
        else
            join = Cryo.Dictionary.join
            v2 = {otherParticipants = getOtherParticipants(j, a2)}
            v5 = join(j, v2)
        end

        if v9 or v5.conversationType ~= "MultiUserConversation" then
            lastUpdated = v5.lastUpdated
            v1 = if typeof(lastUpdated) == "DateTime" then
                DateTime.fromUnixTimestamp(lastUpdated.UnixTimestamp)
            else
                if type(lastUpdated) ~= "table" then
                    nil
                else
                    if typeof(lastUpdated.dateTime) ~= "DateTime" then nil else lastUpdated
            v2 = getLastMessageContent(v5) or ""

            if FFlagAppChatDerivedConversationLatestActivity then
                v3, v4 = getInboxRowFields(v5.id)
                v1 = v3 or v1
                v2 = v4 or v2
            end

            table.insert(
                v6,
                (Cryo.Dictionary.join(
                    v5,
                    {
                        isSearchResult = true,
                        title = getConversationTitle(v5),
                        lastMessageContent = v2,
                        shortRelativeTime = v1 and getConversationTimestamp(v1),
                        longRelativeTime = v1 and v1:GetLongRelativeTime(),
                        unixTime = v1 and v1:GetUnixTimestamp(),
                    }
                ))
            )
        end
    end

    return v6
end

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 103
    -- upvalues: useConversationSearch (val), useDispatch (val), useStore (val), React (val), GetConversationStore (val)
    -- upvalues: searchIntroducedConversationIds (val), SignalsExperimental (val), ReceivedConversation (val)
    -- upvalues: ConversationRoduxSeed (val), fetchLatestConversationDetails (val), u93 (val), buildSearchItemList (val)
    -- upvalues: FFlagAppChatSearchSessionTelemetry (val), useChatSearchResultsTelemetry (val), u94 (val)
    -- upvalues: RoactPaginator (val)
    -- types: a1: string?, a2: boolean, a3: string?, a4: boolean, a5: function?, a6: string?
    local u10 = useConversationSearch(a1, a2, a6)
    local u12 = useDispatch()
    local u14 = useStore()
    local v1 = {u12, a5, u14}
    local v2 = React.useCallback(
        function(a1)
            -- Line: 120
            -- upvalues: GetConversationStore (upval), u14 (val), searchIntroducedConversationIds (upval)
            -- upvalues: SignalsExperimental (upval), u12 (val), ReceivedConversation (upval)
            -- upvalues: ConversationRoduxSeed (upval), fetchLatestConversationDetails (upval), a5 (val)
            -- types: a1: string
            local u7 = GetConversationStore(false).getConversation(a1, false)
            local v1 = u14:getState()
            local u17 = false

            if u7 ~= nil then
                u17 = v1.ChatAppReducer.Conversations[a1] == nil
            end

            if u17 or searchIntroducedConversationIds.has(a1) then
                SignalsExperimental.batch(function()
                    -- Line: 130
                    -- upvalues: u17 (val), u12 (upval), ReceivedConversation (upval), ConversationRoduxSeed (upval)
                    -- upvalues: u7 (val), searchIntroducedConversationIds (upval), a1 (val)
                    if u17 then
                        u12(ReceivedConversation(ConversationRoduxSeed.normalizeStoreConversationForRodux(u7)))
                    end

                    searchIntroducedConversationIds.remove(a1)
                end)

                if not ConversationRoduxSeed.isFriendsPlaceholderConversationId(a1) then
                    u12(fetchLatestConversationDetails(a1))
                end
            end

            if a5 ~= nil then
                a5(a1)
            end
        end,
        v1
    )
    local useMemo = React.useMemo
    local v3 = {u10.isActive, u10.items, a4, a3}
    local v4 = useMemo(
        function() -- Line: 151; upvalues: u10 (val), u93 (upval), buildSearchItemList (upval), a3 (val), a4 (val)
            if not u10.isActive then
                return u93
            end

            return (buildSearchItemList(u10.items, a3, a4))
        end,
        v3
    )

    if FFlagAppChatSearchSessionTelemetry then
        useChatSearchResultsTelemetry(u10, #v4)
    end

    if not u10.isActive then
        return false, u94
    end

    v3 = {
        itemList = v4,
        conversationsIsFetching = u10.isFetching,
        isSearchAwaitingResults = u10.isAwaitingResults,
        oldestConversationIsFetched = u10.nextCursor == nil,
    }

    v3[RoactPaginator.loadNext] = function() -- Line: 177; upvalues: u10 (val)
        u10.loadNext()
    end

    v3.isSearchActive = true
    v3.navigateToConversation = v2

    return true, v3
end