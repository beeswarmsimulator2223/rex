-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Stores.Ingestion.buildConversationMessageFromApi
-- Decompile time: 1.32 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent

require(Parent.AppChatNetworking)

local GetFFlagEnableSocialCards = (require(Parent.SharedFlags)).GetFFlagEnableSocialCards
require(AppChat.MessageData.Types)

return function(a1, a2) -- Line: 22; upvalues: GetFFlagEnableSocialCards (val); types: a2: string
    local v1 = {
        id = a1.id,
        type = a1.type,
        content = a1.content,
        created_at = a1.created_at,
        sender_user_id = a1.sender_user_id,
        moderation_type = a1.moderation_type,
        visibility = a1.visibility,
        preview_content = a1.preview_content,
    }
    local content_to_display = a1.content_to_display or a1.content
    v1.content_to_display = content_to_display
    v1.replies_to = a1.replies_to
    v1.cards = if not GetFFlagEnableSocialCards() then nil else a1.cards
    v1.filtered_for_receivers = a1.filtered_for_receivers
    v1.is_previewable = a1.is_previewable
    v1.conversationId = a2
    v1.stableKey = a1.id

    return v1
end