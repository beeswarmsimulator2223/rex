-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Stores.GetConversationSearchDataHydration
-- Decompile time: 9.07 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local DataHydration = require(Parent.DataHydration)
local AppChatNetworking = require(Parent.AppChatNetworking)
local Signals = require(Parent.Signals)
local SignalsExperimental = require(Parent.SignalsExperimental)
local u25 = (require(AppChat.Logger)):new(script.Name)
local ConversationChannels = require(AppChat.Models.ConversationChannels)
local ingestConversationListPage = require(AppChat.Stores.Ingestion.ingestConversationListPage)
local getResponseBody = require(AppChat.Stores.Ingestion.getResponseBody)
local GetConversationStore = require(AppChat.Stores.GetConversationStore)
local searchIntroducedConversationIds = require(AppChat.Stores.searchIntroducedConversationIds)
local createDataCache = DataHydration.createDataCache
local createDataResolver = DataHydration.createDataResolver

local function isEmptyQuery(a1) -- Line: 43; types: a1: string?
    local v1 = true

    if a1 ~= nil then
        v1 = a1 == ""
    end

    return v1
end

local function getPageId(a1, a2) -- Line: 47; types: a1: string, a2: string?
    return (("%*\000%*"):format(a1, if a2 == nil then "__initial__" else if a2 ~= "" then a2 else "__initial__"))
end

local function supersedesStoredFriendPlaceholder(a1, a2) -- Line: 55; upvalues: ConversationChannels (val)
    if a2.source == ConversationChannels.Source.Channels
        and a2.type == ConversationChannels.Type.OneToOne
        and a2.participant_user_ids ~= nil then
        return a1.getConversation(ConversationChannels.getFriendConversationId(a2.participant_user_ids), false)
            ~= nil
    end

    return false
end

local function collectSearchOnlyIds(a1, a2)
    -- Line: 75
    -- upvalues: ConversationChannels (val), searchIntroducedConversationIds (val)
    local v1 = {}

    if a2 ~= nil and a2.conversations ~= nil then
        local v2
        local v3 = nil
        local v4 = nil
        local v5 = a1

        for i, j in a2.conversations, v3, v4 do
            if j ~= nil and j.status ~= "failed" then
                v2 = ConversationChannels.getConversationId(j)

                if not (if j.source ~= ConversationChannels.Source.Channels
                    or j.type ~= ConversationChannels.Type.OneToOne then
                    false
                else
                    if j.participant_user_ids ~= nil then
                        v5.getConversation(ConversationChannels.getFriendConversationId(j.participant_user_ids), false)
                            ~= nil
                    else
                        false) then
                    if v5.getConversation(v2, false) == nil
                        or searchIntroducedConversationIds.has(v2) then
                        table.insert(v1, v2)
                    end
                end
            end
        end

        return v1
    end

    return v1
end

local function getOrderedMatchedIds(a1) -- Line: 104; upvalues: ConversationChannels (val)
    local v1 = {}

    if a1 ~= nil and a1.conversations ~= nil then
        local v2
        local v3 = {}

        for i, j in a1.conversations do
            if j ~= nil and j.status ~= "failed" then
                v2 = ConversationChannels.getConversationId(j)

                if not v3[v2] then
                    v3[v2] = true
                    table.insert(v1, v2)
                end
            end
        end

        return v1
    end

    return v1
end

return Signals.createComputed(function()
    -- Line: 128
    -- upvalues: createDataCache (val), GetConversationStore (val), Signals (val), createDataResolver (val), u25 (val)
    -- upvalues: AppChatNetworking (val), getResponseBody (val), collectSearchOnlyIds (val), SignalsExperimental (val)
    -- upvalues: ingestConversationListPage (val), searchIntroducedConversationIds (val), getOrderedMatchedIds (val)
    local v1 = createDataCache(30)
    local u5 = GetConversationStore(false)
    local u6 = {}
    local u7 = 0
    local u11, u12 = Signals.createSignal(0)
    local u13 = {}
    local fetchPage = nil
    local u19 = createDataResolver({
        supportsMultiGet = false,
        queueProcessDelaySec = 0,
        replaceItems = true,
        cache = v1,
        logError = function(a1) -- Line: 150; upvalues: u25 (upval)
            u25:warning((("Failed to fetch AppChat conversation search page: %*"):format((tostring(a1)))))
        end,
        fetchFn = function(a1)
            -- Line: 153
            -- upvalues: u6 (ref), u7 (ref), u13 (ref), u11 (val), AppChatNetworking (upval), getResponseBody (upval)
            -- upvalues: collectSearchOnlyIds (upval), u5 (val), SignalsExperimental (upval)
            -- upvalues: ingestConversationListPage (upval), searchIntroducedConversationIds (upval)
            -- upvalues: getOrderedMatchedIds (upval), fetchPage (ref)
            -- types: a1: string
            local v1 = u6[a1]
            local query = if v1 == nil then "" else v1.query
            local cursor = if v1 == nil then nil else v1.cursor
            local placement = if v1 == nil then nil else v1.placement
            local u11_2 = u7
            u13[a1] = (u11(false))

            return (AppChatNetworking.http.SearchConversations(nil, query, cursor, nil, placement)):andThen(function(a1_2)
                -- Line: 162
                -- upvalues: u11_2 (val), u7 (upval), getResponseBody (upval), collectSearchOnlyIds (upval), u5 (upval)
                -- upvalues: SignalsExperimental (upval), ingestConversationListPage (upval)
                -- upvalues: searchIntroducedConversationIds (upval), getOrderedMatchedIds (upval), u13 (upval)
                -- upvalues: a1 (val), u11 (upval), fetchPage (upval), query (val), cursor (val), placement (val)
                if u11_2 ~= u7 then
                    return {matchedConversationIds = {}}
                end

                local u7_2 = getResponseBody(a1_2)
                local u11_3 = collectSearchOnlyIds(u5, u7_2)

                SignalsExperimental.batch(function()
                    -- Line: 180
                    -- upvalues: ingestConversationListPage (upval), u5 (upval), u7_2 (val), u11_3 (val)
                    -- upvalues: searchIntroducedConversationIds (upval)
                    ingestConversationListPage.ingestConversationResponses(u5, u7_2)

                    for i, j in u11_3 do
                        searchIntroducedConversationIds.add(j)
                    end
                end)

                local v1 = getOrderedMatchedIds(u7_2)
                local next_cursor = if u7_2 == nil then nil else u7_2.next_cursor

                if u13[a1] ~= u11(false) then
                    task.defer(function()
                        -- Line: 195
                        -- upvalues: u11_2 (upval), u7 (upval), fetchPage (upval), query (upval), cursor (upval)
                        -- upvalues: placement (upval)
                        if u11_2 == u7 then
                            fetchPage(query, cursor, placement)
                        end
                    end)
                end

                local v2 = {matchedConversationIds = v1}
                v2.nextCursor = if next_cursor == nil then
                    nil
                else
                    if next_cursor ~= "" then next_cursor else nil

                return v2
            end)
        end,
    })

    function fetchPage(a1, a2, a3)
        -- Line: 210
        -- upvalues: u6 (ref), u19 (val), u13 (ref), u11 (val)
        -- types: a1: string, a2: string?, a3: string?
        local v1 = true

        if a1 ~= nil then
            v1 = a1 == ""
        end

        if v1 then
            return nil
        end

        local u21 = ("%*\000%*"):format(a1, if a2 == nil then "__initial__" else if a2 ~= "" then a2 else "__initial__")
        u6[u21] = {query = a1, cursor = a2, placement = a3}

        return u19.getAndFetchItem(
            u21,
            function() -- Line: 221; upvalues: u13 (upval), u21 (val), u11 (upval)
                return u13[u21] ~= u11(false)
            end
        )
    end

    u5.addClearListener(function()
        -- Line: 230
        -- upvalues: u7 (ref), u6 (ref), u13 (ref), searchIntroducedConversationIds (upval), u19 (val)
        u7 = u7 + 1
        u6 = {}
        u13 = {}

        searchIntroducedConversationIds.clear()
        u19.clear()
    end)

    return {
        fetchPage = fetchPage,
        getInvalidationGeneration = u11,
        invalidate = function() -- Line: 226; upvalues: u12 (val), u11 (val)
            u12(u11(false) + 1)
        end,
    }
end)