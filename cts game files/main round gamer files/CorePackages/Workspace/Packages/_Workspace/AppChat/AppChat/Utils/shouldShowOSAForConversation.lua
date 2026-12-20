-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Utils.shouldShowOSAForConversation
-- Decompile time: 1.06 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Conversation = require(AppChat.Models.Conversation)

return function(a1) -- Line: 4; upvalues: Conversation (val)
    if not a1 then
        return false
    end

    local v1 = false

    if a1.conversationType == Conversation.Type.MULTI_USER_CONVERSATION then
        v1 = a1.osaAcknowledgementStatus == Conversation.OsaAcknowledgementStatus.Unacknowledged
    end

    return v1
end