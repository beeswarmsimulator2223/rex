-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.ConversationList.SuggestedUsers.useSuggestedUserRowSize
-- Decompile time: 1.27 ms

local FriendsChat = script:FindFirstAncestor("FriendsChat")
local Parent = FriendsChat.Parent
local UserList = require(Parent.UserList)
local useChatWindowWidth = require(Parent.ExpChatIntegration.useChatWindowWidth)
local FIntFriendsChatSuggestedUsersXSmallRowChatWidth = require(FriendsChat.Flags.FIntFriendsChatSuggestedUsersXSmallRowChatWidth)
local RowSize = UserList.Enums.RowSize

return function()
    -- Line: 15
    -- upvalues: useChatWindowWidth (val), FIntFriendsChatSuggestedUsersXSmallRowChatWidth (val), RowSize (val)
    local v1 = useChatWindowWidth()

    if v1 ~= nil and v1 < FIntFriendsChatSuggestedUsersXSmallRowChatWidth then
        return RowSize.XSmall
    end

    return RowSize.Small
end