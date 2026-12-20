-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Stores.GetChatModerationStatusDataHydration
-- Decompile time: 14.40 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Players = game:GetService("Players")
local AppChatNetworking = require(Parent.AppChatNetworking)
local DataHydration = require(Parent.DataHydration)

require(Parent.LuauPolyfill)

local Promise = require(Parent.Promise)
local u30 = (require(AppChat.Logger)):new(script.Name)
local getResponseBody = require(AppChat.Stores.Ingestion.getResponseBody)
local serializeChatTimeoutRange = require(AppChat.Utils.serializeChatTimeoutRange)
local FFlagAppChatReactiveFeatureRestrictions = (require(Parent.SharedFlags)).FFlagAppChatReactiveFeatureRestrictions
local u44 = {status = "none"}

local function getLocalPlayerUserId() -- Line: 52; upvalues: Players (val)
    local UserId = if not Players.LocalPlayer then nil else Players.LocalPlayer.UserId

    if UserId ~= nil and UserId > 0 then
        return UserId
    end

    return nil
end

local function toTimeoutStatus(a1) -- Line: 57; upvalues: serializeChatTimeoutRange (val)
    local v1 = serializeChatTimeoutRange(a1)
    return {
        status = "active",
        endTimestamp = v1.endTimestamp,
        decisionEventId = a1.decision_event_id,
        duration = v1.duration or 0,
        requiresAcknowledgement = v1.requiresAcknowledgement,
    }
end

local function mapResponseToStatuses(a1, a2)
    -- Line: 68
    -- upvalues: getResponseBody (val), serializeChatTimeoutRange (val), u44 (val)
    -- types: a2: table
    local v1, v2
    local v3 = getResponseBody(a1)

    if not a2.includeUser then
        v1 = nil
    elseif not v3 or not v3.user_timeout_range then
        v1 = u44
    else
        local user_timeout_range = v3.user_timeout_range
        v2 = serializeChatTimeoutRange(user_timeout_range)
        v1 = {
            status = "active",
            endTimestamp = v2.endTimestamp,
            decisionEventId = user_timeout_range.decision_event_id,
            duration = v2.duration or 0,
            requiresAcknowledgement = v2.requiresAcknowledgement,
        }
    end

    local v4 = {}
    v2 = {}

    for i, j in a2.conversationIds do
        v2[j] = true
        v4[j] = u44
    end

    if v3 and v3.conversation_timeout_ranges then
        local id, timeout_range, v5

        for k, n in v3.conversation_timeout_ranges do
            if v2[n.id] then
                id = n.id
                timeout_range = n.timeout_range
                v5 = serializeChatTimeoutRange(timeout_range)
                v4[id] = {
                    status = "active",
                    endTimestamp = v5.endTimestamp,
                    decisionEventId = timeout_range.decision_event_id,
                    duration = v5.duration or 0,
                    requiresAcknowledgement = v5.requiresAcknowledgement,
                }
            end
        end
    end

    return v1, v4
end

local function createChatModerationStatusDataHydrationStore()
    -- Line: 98
    -- upvalues: DataHydration (val), u30 (val), AppChatNetworking (val), mapResponseToStatuses (val), Players (val)
    -- upvalues: Promise (val), u44 (val), FFlagAppChatReactiveFeatureRestrictions (val)
    local u2 = DataHydration.createDataCache()
    local u5 = DataHydration.createDataCache()
    local u6 = 0
    local u7 = nil
    local u8 = {}
    local u14 = DataHydration.createDataResolver({
        supportsMultiGet = false,
        queueProcessDelaySec = 0,
        replaceItems = true,
        cache = u2,
        logError = function(a1) -- Line: 111; upvalues: u30 (upval)
            u30:warning((("Failed to fetch local-user chat moderation status: %*"):format((tostring(a1)))))
        end,
        fetchFn = function() -- Line: 114; upvalues: AppChatNetworking (upval), mapResponseToStatuses (upval)
            return (AppChatNetworking.http.GetChatModerationStatuses(nil, nil)):andThen(function(a1)
                -- Line: 115
                -- upvalues: mapResponseToStatuses (upval)
                return (mapResponseToStatuses(
                    a1,
                    {includeUser = true, conversationIds = {}}
                ))
            end)
        end,
    })
    local u20 = DataHydration.createDataResolver({
        queueProcessDelaySec = 0,
        replaceItems = true,
        cache = u5,
        logError = function(a1) -- Line: 129; upvalues: u30 (upval)
            u30:warning((("Failed to fetch conversation chat moderation status: %*"):format((tostring(a1)))))
        end,
        fetchFn = function(a1) -- Line: 132; upvalues: AppChatNetworking (upval), mapResponseToStatuses (upval)
            local u1 = {}

            for i in a1 do
                table.insert(u1, i)
            end

            return (AppChatNetworking.http.GetChatModerationStatuses(nil, u1)):andThen(function(a1)
                -- Line: 138
                -- upvalues: mapResponseToStatuses (upval), u1 (val)
                local v1
                _, v1 = mapResponseToStatuses(
                    a1,
                    {includeUser = false, conversationIds = u1}
                )

                return v1
            end)
        end,
    })

    local function releaseRefreshOwnership(a1, a2)
        -- Line: 158
        -- upvalues: u7 (ref), u8 (val)
        -- types: a1: number, a2: table
        if u7 == a1 then
            u7 = nil
        end

        for i, j in a2 do
            if u8[j] == a1 then
                u8[j] = nil
            end
        end
    end

    return {
        getUserStatus = function() -- Line: 216; upvalues: u14 (val)
            return u14.getAndFetchItem("__local_user__")
        end,
        getCachedUserStatus = function() -- Line: 219; upvalues: u2 (val)
            return u2.getItem("__local_user__")
        end,
        getConversationStatus = function(a1) -- Line: 222; upvalues: u20 (val); types: a1: string
            return u20.getAndFetchItem(a1)
        end,
        getCachedConversationStatus = function(a1) -- Line: 225; upvalues: u5 (val); types: a1: string
            return u5.getItem(a1)
        end,
        ingestResponse = function(a1, a2) -- Line: 148; upvalues: mapResponseToStatuses (upval), u2 (val), u5 (val); types: a2: table
            local v1, v2 = mapResponseToStatuses(a1, a2)

            if v1 then
                u2.replaceItem("__local_user__", v1)
            end

            if next(v2) then
                u5.replaceItems(v2)
            end
        end,
        refreshStatuses = function(a1)
            -- Line: 170
            -- upvalues: u6 (ref), u7 (ref), Players (upval), u8 (val), AppChatNetworking (upval)
            -- upvalues: mapResponseToStatuses (upval), u2 (val), u5 (val), Promise (upval)
            -- types: a1: table?
            u6 = u6 + 1
            u7 = u6
            local u4 = u6
            local UserId = if not Players.LocalPlayer then nil else Players.LocalPlayer.UserId
            local u14 = if UserId == nil then nil else if not (UserId > 0) then nil else UserId
            local u21 = if not a1 then {} else table.clone(a1)

            for i, j in u21 do
                u8[j] = u4
            end

            return ((AppChatNetworking.http.GetChatModerationStatuses(nil, a1)):andThen(function(a1)
                -- Line: 184
                -- upvalues: u14 (val), Players (upval), u21 (val), u8 (upval), u4 (val), u7 (upval)
                -- upvalues: mapResponseToStatuses (upval), u2 (upval), u5 (upval)
                local v1 = u14
                local UserId = if not Players.LocalPlayer then nil else Players.LocalPlayer.UserId
                local v2 = if UserId == nil then nil else if not (UserId > 0) then nil else UserId

                if v1 == v2 then
                    v1 = {}

                    for i, j in u21 do
                        if u8[j] == u4 then
                            table.insert(v1, j)
                        end
                    end

                    v2 = {includeUser = u7 == u4, conversationIds = v1}
                    local v3, v4 = mapResponseToStatuses(a1, v2)

                    if v3 then
                        u2.replaceItem("__local_user__", v3)
                    end

                    if next(v4) then
                        u5.replaceItems(v4)
                    end
                end

                return a1
            end)):andThen(
                function(a1) -- Line: 202; upvalues: u4 (val), u21 (val), u7 (upval), u8 (upval)
                    local v1 = u4

                    if u7 == v1 then
                        u7 = nil
                    end

                    for i, j in u21 do
                        if u8[j] == v1 then
                            u8[j] = nil
                        end
                    end

                    return a1
                end,
                function(a1) -- Line: 207; upvalues: u4 (val), u21 (val), u7 (upval), u8 (upval), Promise (upval)
                    local v1 = u4

                    if u7 == v1 then
                        u7 = nil
                    end

                    for i, j in u21 do
                        if u8[j] == v1 then
                            u8[j] = nil
                        end
                    end

                    return Promise.reject(a1)
                end
            )
        end,
        setConversationStatusNone = function(a1) -- Line: 230; upvalues: u5 (val), u44 (upval); types: a1: string
            u5.replaceItem(a1, u44)
        end,
        clear = function()
            -- Line: 233
            -- upvalues: FFlagAppChatReactiveFeatureRestrictions (upval), u7 (ref), u8 (val), u14 (val), u20 (val)
            if FFlagAppChatReactiveFeatureRestrictions then
                u7 = nil
                table.clear(u8)
            end

            u14.clear()
            u20.clear()
        end,
    }
end

local u49 = nil

return function(a1) -- Line: 246; upvalues: u49 (ref), createChatModerationStatusDataHydrationStore (val)
    local v1 = u49

    if v1 ~= nil then
        return v1
    end

    local v2 = createChatModerationStatusDataHydrationStore()
    u49 = v2

    return v2
end