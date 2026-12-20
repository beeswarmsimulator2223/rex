-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Utils.toTimeoutEntry
-- Decompile time: 0.85 ms

local AppChat = script:FindFirstAncestor("AppChat")
require(AppChat.Stores.GetChatModerationStatusDataHydration)
require(AppChat.Utils.serializeChatTimeoutRange)

return function(a1) -- Line: 9
    if a1 ~= nil and a1.status == "active" then
        return {
            endTimestamp = a1.endTimestamp,
            decisionEventId = a1.decisionEventId,
            duration = a1.duration,
            requiresAcknowledgement = a1.requiresAcknowledgement,
        }
    end

    return nil
end