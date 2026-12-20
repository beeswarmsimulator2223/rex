-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.MessageReactions.getViewerEmoteId
-- Decompile time: 0.78 ms

local AppChat = script:FindFirstAncestor("AppChat")
local GetMessageReactionsViewModelStore = require(AppChat.Stores.GetMessageReactionsViewModelStore)

return function(a1) -- Line: 8; upvalues: GetMessageReactionsViewModelStore (val); types: a1: string
    for i, j in GetMessageReactionsViewModelStore(false).getDisplayReactions(a1)(false) do
        if j.has_user_reacted then
            return j.emote_id
        end
    end

    return nil
end