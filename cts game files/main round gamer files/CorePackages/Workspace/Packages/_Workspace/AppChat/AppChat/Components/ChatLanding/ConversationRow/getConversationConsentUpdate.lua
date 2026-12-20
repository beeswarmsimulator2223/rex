-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatLanding.ConversationRow.getConversationConsentUpdate
-- Decompile time: 1.01 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Constants = require(AppChat.Constants)
local ConversationChannels = require(AppChat.Models.ConversationChannels)
local u12 = {}
u12[Constants.OptInVariant.OsaContextCard] = {
    field = "osaAcknowledgementStatus",
    value = ConversationChannels.OsaAcknowledgementStatus.Acknowledged,
}
u12[Constants.OptInVariant.ChatOptInInfoCard] = {
    field = "userOptedIntoChatMessages",
    value = ConversationChannels.UserOptedIntoChatMessagesStatus.OptedIn,
}

return function(a1) -- Line: 29; upvalues: u12 (val); types: a1: string?
    if a1 == nil then
        return nil
    end

    return u12[a1]
end