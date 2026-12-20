-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Conversations.parseNewConversationResponse
-- Decompile time: 1.92 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Promise = require(Parent.Promise)
local ConversationChannels = require(AppChat.Models.ConversationChannels)
local EventNames = require(AppChat.Analytics.EventNames)
local CreateConversationError = require(AppChat.Analytics.Enums.CreateConversationError)

return function(a1, a2, a3)
    -- Line: 18
    -- upvalues: Promise (val), ConversationChannels (val), CreateConversationError (val), EventNames (val)
    -- types: a3: string?
    if not a1 then
        return Promise.reject("No conversation returned.")
    end

    if a1.status == "failed" then
        return Promise.reject("Failed to create conversation.")
    end

    local v1 = ConversationChannels.fromChannelsApi(a1)

    if a2 then
        a2.fireAnalyticsEvent(
            EventNames.NewConversationCreated,
            {
                conversationId = v1.id,
                createConversationResult = if v1 then a1.status else CreateConversationError.InvalidResponse,
                participantsCount = #v1.participants,
                createdReason = a3 or "unknown",
            }
        )
    end

    return v1
end