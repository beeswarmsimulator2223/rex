-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.ConversationList.SuggestedUsers.showSuggestedUserToast
-- Decompile time: 0.92 ms

local Parent = (script:FindFirstAncestor("FriendsChat")).Parent
local NotificationModalsManager = require(Parent.NotificationModalsManager)

return function(a1, a2) -- Line: 6; upvalues: NotificationModalsManager (val); types: a1: string, a2: boolean
    if not a2 then
        return
    end

    NotificationModalsManager.SetUIBloxToast({toastTitle = a1, sequenceNumber = DateTime.now().UnixTimestampMillis})
end