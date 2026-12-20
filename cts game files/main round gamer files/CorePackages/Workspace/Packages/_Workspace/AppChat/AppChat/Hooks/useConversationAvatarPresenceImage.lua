-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Hooks.useConversationAvatarPresenceImage
-- Decompile time: 1.91 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local useGetPresenceByUserId = require(Parent.FriendsCommon).Hooks.useGetPresenceByUserId
local userPresenceUtils = require(AppChat.Users.userPresenceUtils)

return function(a1) -- Line: 7; upvalues: useGetPresenceByUserId (val), userPresenceUtils (val); types: a1: string?
    return userPresenceUtils.getUserDisplayPresence((useGetPresenceByUserId(a1))).image
end