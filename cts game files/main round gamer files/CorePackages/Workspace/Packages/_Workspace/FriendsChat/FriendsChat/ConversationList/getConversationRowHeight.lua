-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.ConversationList.getConversationRowHeight
-- Decompile time: 0.49 ms

return function(a1, a2, a3) -- Line: 1; types: a1: number, a2: number, a3: boolean
    return a1 + (if not a3 then 0 else a2 * 2)
end