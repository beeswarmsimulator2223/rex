-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Stores.GetConversationListStore.createConversationListStore
-- Decompile time: 11.85 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Signals = require(Parent.Signals)

require(AppChat.Stores.GetConversationStore.createConversationStore)
require(AppChat.Stores.GetConversationViewModelStore.createConversationViewModelStore)

local getConversationIds = require(AppChat.Utils.getConversationIds)
local searchIntroducedConversationIds = require(AppChat.Stores.searchIntroducedConversationIds)
local FFlagAppChatAnyServerSideConversationSearch = require(AppChat.Flags.FFlagAppChatAnyServerSideConversationSearch)
local FFlagAppChatDerivedConversationLatestActivity = require(AppChat.Flags.FFlagAppChatDerivedConversationLatestActivity)

local function getLastUpdatedUnixTime(a1) -- Line: 30
    local lastUpdated = a1.lastUpdated

    if lastUpdated == nil then
        return nil
    end

    if typeof(lastUpdated) == "DateTime" then
        return lastUpdated.UnixTimestamp
    end

    if type(lastUpdated) == "table" and lastUpdated.GetUnixTimestamp ~= nil then
        return lastUpdated:GetUnixTimestamp()
    end

    return nil
end

local function compareConversations(a1, a2, a3, a4) -- Line: 44; types: a3: number?, a4: number?
    if a3 ~= nil and a4 ~= nil then
        return a4 < a3
    end

    if a3 == nil and a4 == nil then
        return (string.lower(a1.title or "")) < string.lower(a2.title or "")
    end

    return a3 ~= nil
end

local function compareByServerLastUpdated(a1, a2) -- Line: 58
    local lastUpdated = a1.lastUpdated
    local UnixTimestamp = if lastUpdated ~= nil then
        if typeof(lastUpdated) ~= "DateTime" then
            if type(lastUpdated) ~= "table" then
                nil
            else
                if lastUpdated.GetUnixTimestamp == nil then nil else lastUpdated:GetUnixTimestamp()
        else
            lastUpdated.UnixTimestamp
    else
        nil
    local lastUpdated_2 = a2.lastUpdated
    local UnixTimestamp_2 = if lastUpdated_2 ~= nil then
        if typeof(lastUpdated_2) ~= "DateTime" then
            if type(lastUpdated_2) ~= "table" then
                nil
            else
                if lastUpdated_2.GetUnixTimestamp == nil then nil else lastUpdated_2:GetUnixTimestamp()
        else
            lastUpdated_2.UnixTimestamp
    else
        nil

    if UnixTimestamp ~= nil and UnixTimestamp_2 ~= nil then
        return UnixTimestamp_2 < UnixTimestamp
    end

    if UnixTimestamp == nil and UnixTimestamp_2 == nil then
        return (string.lower(a1.title or "")) < string.lower(a2.title or "")
    end

    return UnixTimestamp ~= nil
end

local function sortByLatestActivity(a1, a2, a3) -- Line: 63; types: a1: table
    local u3 = {}

    for i, j in a1 do
        u3[j.id] = (a2.getUnixTime(j.id)(a3))
    end

    table.sort(
        a1,
        function(a1, a2) -- Line: 72; upvalues: u3 (val)
            local v1 = u3[a1.id]
            local v2 = u3[a2.id]

            if v1 ~= nil and v2 ~= nil then
                return v2 < v1
            end

            if v1 == nil and v2 == nil then
                return (string.lower(a1.title or "")) < string.lower(a2.title or "")
            end

            return v1 ~= nil
        end
    )
end

local function containsAllFrozenConversations(a1, a2) -- Line: 77; types: a1: table, a2: table
    for i, j in a2 do
        if table.find(a1, j) == nil then
            return false
        end
    end

    return true
end

local function excludeSearchIntroduced(a1)
    -- Line: 86
    -- upvalues: searchIntroducedConversationIds (val)
    -- types: a1: table
    local v1 = {}

    for i, j in a1 do
        if not searchIntroducedConversationIds.has(j.id) then
            table.insert(v1, j)
        end
    end

    return v1
end

local function getSortedConversations(a1, a2, a3)
    -- Line: 96
    -- upvalues: FFlagAppChatAnyServerSideConversationSearch (val), excludeSearchIntroduced (val)
    -- upvalues: FFlagAppChatDerivedConversationLatestActivity (val), sortByLatestActivity (val)
    -- upvalues: compareByServerLastUpdated (val)
    local v1 = a1.getConversations(a3)

    if FFlagAppChatAnyServerSideConversationSearch then
        v1 = excludeSearchIntroduced(v1)
    end

    if FFlagAppChatDerivedConversationLatestActivity then
        sortByLatestActivity(v1, a2, a3)
        return v1
    end

    table.sort(v1, compareByServerLastUpdated)

    return v1
end

return function(a1, a2)
    -- Line: 114
    -- upvalues: Signals (val), FFlagAppChatAnyServerSideConversationSearch (val), excludeSearchIntroduced (val)
    -- upvalues: FFlagAppChatDerivedConversationLatestActivity (val), sortByLatestActivity (val)
    -- upvalues: compareByServerLastUpdated (val), getConversationIds (val), containsAllFrozenConversations (val)
    local u2 = nil
    local u6, u7 = Signals.createSignal(false)

    a1.addClearListener(function() -- Line: 121; upvalues: u2 (ref), u7 (val)
        u2 = nil
        u7(false)
    end)

    local function getOrderedConversationIds(a1_2)
        -- Line: 126
        -- upvalues: a1 (val), a2 (val), FFlagAppChatAnyServerSideConversationSearch (upval)
        -- upvalues: excludeSearchIntroduced (upval), FFlagAppChatDerivedConversationLatestActivity (upval)
        -- upvalues: sortByLatestActivity (upval), compareByServerLastUpdated (upval), getConversationIds (upval)
        -- upvalues: u6 (val), u2 (ref), containsAllFrozenConversations (upval)
        local v1 = a1.getConversations(a1_2)

        if FFlagAppChatAnyServerSideConversationSearch then
            v1 = excludeSearchIntroduced(v1)
        end

        if not FFlagAppChatDerivedConversationLatestActivity then
            table.sort(v1, compareByServerLastUpdated)
        else
            sortByLatestActivity(v1, a2, a1_2)
        end

        local v2 = getConversationIds(v1)

        if u6(a1_2) == true and u2 ~= nil then
            if #v2 == 0 then
                u2 = nil
                return {}
            end

            if containsAllFrozenConversations(v2, u2) then
                return u2
            end

            u2 = v2

            return v2
        end

        u2 = v2

        return v2
    end

    return {
        getOrderedConversationIds = getOrderedConversationIds,
        getConversations = function(a1_2) -- Line: 147; upvalues: getOrderedConversationIds (val), a1 (val)
            local v1
            local v2 = {}

            for i, j in getOrderedConversationIds(a1_2) do
                v1 = a1.getConversation(j, a1_2)

                if v1 ~= nil then
                    table.insert(v2, v1)
                end
            end

            return v2
        end,
        getListStatus = function(a1_2) -- Line: 158; upvalues: a1 (val)
            return a1.getListStatus(a1_2)
        end,
        setLatestMessagesFetching = function(a1) -- Line: 162; upvalues: u7 (val); types: a1: boolean
            u7(a1)
        end,
    }
end