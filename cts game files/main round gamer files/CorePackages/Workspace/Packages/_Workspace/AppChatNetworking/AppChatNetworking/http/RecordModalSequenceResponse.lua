-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChatNetworking.AppChatNetworking.http.RecordModalSequenceResponse
-- Decompile time: 1.16 ms

local HttpService = game:GetService("HttpService")
local AppChatNetworking = script:FindFirstAncestor("AppChatNetworking")
local CHAT_PLATFORM_BASE_URL = require(AppChatNetworking.url.CHAT_PLATFORM_BASE_URL)
local default = require(AppChatNetworking.url.HttpRequest).default

require(AppChatNetworking.responses.SharedTypes)

return function(a1, a2)
    -- Line: 17
    -- upvalues: default (val), HttpService (val), CHAT_PLATFORM_BASE_URL (val)
    -- types: a2: table
    return (a1 or default)(
        ("%*/v1/record-modal-sequence-response"):format(CHAT_PLATFORM_BASE_URL),
        "POST",
        {
            maxRetryCount = 0,
            postBody = HttpService:JSONEncode({
                action_type = a2.actionType,
                modal_sequence = a2.modalSequence,
                modal_id = a2.modalId,
                modal_variant = a2.modalVariant,
                conversation_id = a2.conversationId,
                friend_id = a2.friendId,
            }),
        }
    )
end