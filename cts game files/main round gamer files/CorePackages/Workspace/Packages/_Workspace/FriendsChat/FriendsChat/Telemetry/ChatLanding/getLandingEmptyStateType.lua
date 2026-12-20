-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.Telemetry.ChatLanding.getLandingEmptyStateType
-- Decompile time: 0.59 ms

local Parent = (script:FindFirstAncestor("FriendsChat")).Parent
local EmptyStateType = require(Parent.AppChat.EmptyStateType)

return function(a1, a2) -- Line: 21; upvalues: EmptyStateType (val); types: a1: table, a2: boolean
    if a2 then
        return nil
    end

    if a1.shouldShowBlockingError then
        return EmptyStateType.ConversationsLoadErrorView
    end

    if not a1.shouldShowEmptyState then
        return nil
    end

    if a1.hasNoFriends then
        return EmptyStateType.NoFriendsView
    end

    return EmptyStateType.EmptyConversationList
end