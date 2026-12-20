-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Utils.getConversationSendEligibilityStatus
-- Decompile time: 3.32 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local DataHydration = require(Parent.DataHydration)

require(Parent.Signals)

local ConversationChannels = require(AppChat.Models.ConversationChannels)
require(AppChat.Stores.GetChatModerationStatusDataHydration)
require(AppChat.Stores.GetConversationStore)

local useIsUserPending = require(AppChat.Hooks.useIsUserPending)
local getEffectiveChatTimeoutDetails = require(AppChat.Utils.getEffectiveChatTimeoutDetails)
local getUserSendEligibilityStatus = require(AppChat.Utils.getUserSendEligibilityStatus)
local toTimeoutEntry = require(AppChat.Utils.toTimeoutEntry)

local function isConversationPending(a1) -- Line: 33; upvalues: ConversationChannels (val), useIsUserPending (val)
    return a1.participantPendingStatus == ConversationChannels.UserPendingStatus.Pending
        or useIsUserPending(a1)
end

return function(a1)
    -- Line: 38
    -- upvalues: ConversationChannels (val), useIsUserPending (val), getUserSendEligibilityStatus (val)
    -- upvalues: DataHydration (val), getEffectiveChatTimeoutDetails (val), toTimeoutEntry (val)
    -- types: a1: table
    local conversation = a1.conversation

    if not a1.isAvailable then
        return "ineligible"
    end

    if not a1.isGroupChatEnabled and conversation.conversationType == "MultiUserConversation" then
        return "ineligible"
    end

    if conversation.participantPendingStatus == ConversationChannels.UserPendingStatus.Pending
        or useIsUserPending(conversation) then
        return "ineligible"
    end

    local v1 = getUserSendEligibilityStatus({
        currentTimestamp = a1.currentTimestamp,
        isAvailable = a1.isAvailable,
        scope = a1.scope,
    })

    if v1 ~= "eligible" then
        return v1
    end

    if conversation.source == "friends" then
        return "eligible"
    end

    local v2 = a1.timeoutStore.getConversationStatus(conversation.id)
    local v3 = v2.status(a1.scope)

    if not a1.allowConversationStatusLoading and v3 == DataHydration.DataStatus.NotReady then
        return "loading"
    end

    if v3 ~= DataHydration.DataStatus.Failed
        and getEffectiveChatTimeoutDetails(nil, toTimeoutEntry(v2.data(a1.scope)), nil, a1.currentTimestamp).isTimedOut then
        return "ineligible"
    end

    return "eligible"
end