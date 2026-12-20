-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.ConversationList.SuggestedUsers.SuggestedUserTypes
-- Decompile time: 0.55 ms

local Parent = script:FindFirstAncestor("FriendsChat").Parent
require(Parent.AppChat.ConversationListTrailingItems)
require(Parent.DataHydration.FriendsRequests)

local UserList = require(Parent.UserList)
local RowLayoutMode = UserList.Enums.RowLayoutMode
local RowSize = UserList.Enums.RowSize

return {}