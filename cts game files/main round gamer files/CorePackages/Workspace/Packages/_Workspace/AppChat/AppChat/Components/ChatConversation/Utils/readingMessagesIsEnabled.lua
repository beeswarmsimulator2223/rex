-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.Utils.readingMessagesIsEnabled
-- Decompile time: 0.59 ms

return function(a1) -- Line: 1
    if not a1 then
        return false
    end

    return a1.getScreenProps("isVisible", false) or not a1.getScreenProps("wideMode", false)
end