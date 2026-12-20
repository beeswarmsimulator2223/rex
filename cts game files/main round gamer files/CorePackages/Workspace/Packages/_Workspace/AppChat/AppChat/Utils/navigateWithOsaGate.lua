-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Utils.navigateWithOsaGate
-- Decompile time: 6.32 ms

local HttpService = game:GetService("HttpService")
local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local SharedFlags = require(Parent.SharedFlags)
local Constants = require(AppChat.Constants)
local GetOverlayStore = require(AppChat.Stores.GetOverlayStore)
local OverlayTypes = require(AppChat.Stores.GetOverlayStore.OverlayTypes)
local Logger = require(AppChat.Logger)
local fetchLatestConversationDetails = require(AppChat.Conversations.Thunks.fetchLatestConversationDetails)
local shouldShowOSAForConversation = require(AppChat.Utils.shouldShowOSAForConversation)
local shouldShowU13ChatOptInForConversation = require(AppChat.Utils.shouldShowU13ChatOptInForConversation)
local RemovedConversation = require(AppChat.Conversations.Actions.RemovedConversation)
local ReceivedConversation = require(AppChat.Conversations.Actions.ReceivedConversation)
local GetConversationStore = require(AppChat.Stores.GetConversationStore)
local Conversation = require(AppChat.Models.Conversation)
local ConversationRoduxSeed = require(AppChat.Utils.ConversationRoduxSeed)
local isFriendsPlaceholderConversation = ConversationRoduxSeed.isFriendsPlaceholderConversation
local FFlagAppChatShowOSAOnPageEntry = SharedFlags.FFlagAppChatShowOSAOnPageEntry
local FFlagAppChatRefreshHistoryOnPush = SharedFlags.FFlagAppChatRefreshHistoryOnPush

local function evaluateAndShowGate(a1, a2, a3)
    -- Line: 35
    -- upvalues: FFlagAppChatRefreshHistoryOnPush (val), shouldShowU13ChatOptInForConversation (val), Conversation (val)
    -- upvalues: Constants (val), shouldShowOSAForConversation (val), GetOverlayStore (val), Logger (val)
    -- upvalues: OverlayTypes (val), HttpService (val), RemovedConversation (val)
    -- types: a1: table, a3: function?
    local conversationId = a1.conversationId
    local dispatch = a1.dispatch
    local onAccepted = if not FFlagAppChatRefreshHistoryOnPush then
        a1.onAccepted
    else
        if not a3 then
            a1.onAccepted
        else
            function() -- Line: 39; upvalues: a1 (val), a3 (val)
                a1.onAccepted()
                a3()
            end
    local onDeclined = a1.onDeclined
    local ChatOptInInfoCard = nil
    local v1 = shouldShowU13ChatOptInForConversation(a2)

    if v1 and a1.requireMultiUserForU13 then
        v1 = a2 and a2.conversationType == Conversation.Type.MULTI_USER_CONVERSATION
    end

    if v1 then
        ChatOptInInfoCard = Constants.OptInVariant.ChatOptInInfoCard
    elseif shouldShowOSAForConversation(a2) then
        ChatOptInInfoCard = Constants.OptInVariant.OsaContextCard
    end

    if not ChatOptInInfoCard then
        onAccepted()
        return
    end

    local u50 = GetOverlayStore(false)
    Logger:debug("[OSA Gate] Showing overlay variant={} for conversation {}", ChatOptInInfoCard, conversationId)

    u50.showOverlay(
        OverlayTypes.GroupOSADialog,
        {
            conversationId = conversationId,
            impressionId = HttpService:GenerateGUID(false),
            modalVariant = ChatOptInInfoCard,
            onJoin = function() -- Line: 68; upvalues: u50 (val), onAccepted (val)
                u50.dismissOverlay()
                onAccepted()
            end,
            onDecline = function()
                -- Line: 72
                -- upvalues: conversationId (val), a2 (val), Conversation (upval), dispatch (val)
                -- upvalues: RemovedConversation (upval), u50 (val), onDeclined (val)
                if conversationId
                    and a2
                    and a2.conversationType == Conversation.Type.MULTI_USER_CONVERSATION then
                    dispatch(RemovedConversation(conversationId))
                end

                u50.dismissOverlay()

                if onDeclined then
                    onDeclined()
                end
            end,
            onClose = function() -- Line: 85; upvalues: onDeclined (val)
                if onDeclined then
                    onDeclined()
                end
            end,
        }
    )
end

local function getConversationFromStore(a1, a2) -- Line: 93; types: a1: function, a2: string
    local u2 = nil
    a1(function(a1) -- Line: 95; upvalues: u2 (ref), a2 (val)
        u2 = a1:getState().ChatAppReducer.Conversations[a2]
    end)

    return u2
end

local function seedConversationFromSignals(a1, a2)
    -- Line: 101
    -- upvalues: GetConversationStore (val), ConversationRoduxSeed (val), ReceivedConversation (val)
    -- types: a1: function, a2: string
    local v1 = GetConversationStore(false).getConversation(a2, false)

    if v1 == nil then
        return nil
    end

    local v2 = ConversationRoduxSeed.normalizeStoreConversationForRodux(v1)
    a1(ReceivedConversation(v2))

    return v2
end

return function(a1)
    -- Line: 112
    -- upvalues: FFlagAppChatShowOSAOnPageEntry (val), GetConversationStore (val), ConversationRoduxSeed (val)
    -- upvalues: ReceivedConversation (val), isFriendsPlaceholderConversation (val), evaluateAndShowGate (val)
    -- upvalues: fetchLatestConversationDetails (val), FFlagAppChatRefreshHistoryOnPush (val), Logger (val)
    -- types: a1: table
    local conversationId = a1.conversationId
    local dispatch = a1.dispatch
    local onAccepted = a1.onAccepted

    if not FFlagAppChatShowOSAOnPageEntry then
        onAccepted()
        return
    end

    if conversationId and conversationId ~= "" then
        local u7 = nil
        dispatch(function(a1) -- Line: 95; upvalues: u7 (ref), conversationId (val)
            u7 = a1:getState().ChatAppReducer.Conversations[conversationId]
        end)

        local v1 = u7

        if v1 == nil then
            local v2 = GetConversationStore(false).getConversation(conversationId, false)

            if v2 ~= nil then
                local v3 = ConversationRoduxSeed.normalizeStoreConversationForRodux(v2)
                dispatch(ReceivedConversation(v3))

                v1 = v3
            else
                v1 = nil
            end
        end

        if isFriendsPlaceholderConversation(conversationId, v1) then
            evaluateAndShowGate(a1, v1)
            return
        end

        ;((dispatch((fetchLatestConversationDetails(conversationId)))):andThen(function(a1_2)
            -- Line: 140
            -- upvalues: evaluateAndShowGate (upval), a1 (val), dispatch (val), conversationId (val)
            -- upvalues: FFlagAppChatRefreshHistoryOnPush (upval)
            local v1 = evaluateAndShowGate
            local u4 = conversationId
            local u5 = nil

            dispatch(function(a1) -- Line: 95; upvalues: u5 (ref), u4 (val)
                u5 = a1:getState().ChatAppReducer.Conversations[u4]
            end)

            local afterAcceptedWithDetails = if not FFlagAppChatRefreshHistoryOnPush then
                nil
            else
                if not a1_2 then nil else a1.afterAcceptedWithDetails
            v1(a1, u5, afterAcceptedWithDetails)
        end)):catch(function(a1_2) -- Line: 148; upvalues: Logger (upval), conversationId (val), a1 (val)
            Logger:warning("[OSA Gate] Error fetching conversation details for {}: {}", conversationId, (tostring(a1_2)))

            if a1.onError then
                a1.onError(a1_2)
            end
        end)

        return
    end

    onAccepted()
end