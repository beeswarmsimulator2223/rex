-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.Flags.FFlagFriendsChatEnforceInputCharacterLimit
-- Decompile time: 0.63 ms

local Parent = (script:FindFirstAncestor("FriendsChat")).Parent
local FFlagChatInputBarGuardInvalidUtf8 = (require(Parent.SharedFlags)).FFlagChatInputBarGuardInvalidUtf8

return game:DefineFastFlag("FriendsChatEnforceInputCharacterLimit2", false)
    and FFlagChatInputBarGuardInvalidUtf8