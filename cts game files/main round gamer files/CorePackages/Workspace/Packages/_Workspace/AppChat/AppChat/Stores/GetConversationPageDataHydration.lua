-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Stores.GetConversationPageDataHydration
-- Decompile time: 4.35 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local DataHydration = require(Parent.DataHydration)
local AppChatNetworking = require(Parent.AppChatNetworking)
local u19 = (require(AppChat.Logger)):new(script.Name)
local ingestConversationListPage = require(AppChat.Stores.Ingestion.ingestConversationListPage)
local GetConversationStore = require(AppChat.Stores.GetConversationStore)
local createDataCache = DataHydration.createDataCache
local createDataResolver = DataHydration.createDataResolver

local function getPageId(a1) -- Line: 28; types: a1: string?
    if a1 ~= nil and a1 ~= "" then
        return a1
    end

    return "__initial__"
end

local function getCursorFromPageId(a1) -- Line: 32; types: a1: string
    if a1 == "__initial__" then
        return nil
    end

    return a1
end

local function isInitialCursor(a1) -- Line: 36; types: a1: string?
    local v1 = true

    if a1 ~= nil then
        v1 = a1 == ""
    end

    return v1
end

return ((function()
    -- Line: 40
    -- upvalues: createDataCache (val), GetConversationStore (val), createDataResolver (val), u19 (val)
    -- upvalues: ingestConversationListPage (val), AppChatNetworking (val)
    local v1 = createDataCache(60)
    local u5 = GetConversationStore(false)
    local u10 = createDataResolver({
        supportsMultiGet = false,
        queueProcessDelaySec = 0,
        replaceItems = true,
        cache = v1,
        logError = function(a1) -- Line: 48; upvalues: u19 (upval), ingestConversationListPage (upval), u5 (val)
            u19:warning((("Failed to fetch AppChat conversation list page: %*"):format((tostring(a1)))))
            ingestConversationListPage.ingestFailure(u5, a1)
        end,
        fetchFn = function(a1)
            -- Line: 52
            -- upvalues: AppChatNetworking (upval), ingestConversationListPage (upval), u5 (val)
            -- types: a1: string
            local u2 = if a1 ~= "__initial__" then a1 else nil
            return (AppChatNetworking.http.GetUserConversations(nil, u2)):andThen(function(a1)
                -- Line: 55
                -- upvalues: ingestConversationListPage (upval), u5 (upval), u2 (val)
                local v1 = ingestConversationListPage.ingestSuccess(u5, u2, a1)
                return {
                    cursor = u2,
                    nextCursor = v1.nextCursor,
                    conversationCount = v1.conversationCount,
                }
            end)
        end,
    })

    u5.addClearListener(function() -- Line: 83; upvalues: u10 (val)
        u10.clear()
    end)

    return {
        fetchPage = function(a1)
            -- Line: 67
            -- upvalues: u5 (val), u10 (val), ingestConversationListPage (upval)
            -- types: a1: string?
            local v1 = if a1 == nil then "__initial__" else if a1 ~= "" then a1 else "__initial__"
            local v2 = u5.getListStatus(false)

            if v2.isFetchingConversations == true then
                return u10.getCachedItem(v1)
            end

            local v3 = true

            if a1 ~= nil then
                v3 = a1 == ""
            end

            if not v3 and v2.isExhausted == true then
                return u10.getCachedItem(v1)
            end

            ingestConversationListPage.beginFetch(u5, a1)

            return u10.fetchItem(v1)
        end,
        clear = function() -- Line: 89; upvalues: u10 (val)
            u10.clear()
        end,
    }
end)())