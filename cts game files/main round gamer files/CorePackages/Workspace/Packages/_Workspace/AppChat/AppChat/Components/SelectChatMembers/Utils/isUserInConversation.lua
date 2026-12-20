-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.SelectChatMembers.Utils.isUserInConversation
-- Decompile time: 0.58 ms

return function(a1, a2) -- Line: 1
    for k, v in pairs(a2.participants) do
        if a1 == v then
            return true
        end
    end

    return false
end