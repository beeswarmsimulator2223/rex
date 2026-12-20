-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.openConversation
-- Decompile time: 1.37 ms

local FriendsChat = script:FindFirstAncestor("FriendsChat")
local Parent = FriendsChat.Parent

require(Parent.Promise)

local fetchConversationDetailsToSignals = require(Parent.AppChat.fetchConversationDetailsToSignals)
local GetConversationStore = require(Parent.AppChat.GetConversationStore)
local GetFriendsChatNavigationStore = require(FriendsChat.Stores.GetFriendsChatNavigationStore)

return function(a1)
    -- Line: 16
    -- upvalues: fetchConversationDetailsToSignals (val), GetConversationStore (val)
    -- upvalues: GetFriendsChatNavigationStore (val)
    -- types: a1: string
    return (fetchConversationDetailsToSignals(a1)):andThen(
        function()
            -- Line: 17
            -- upvalues: GetConversationStore (upval), a1 (val), GetFriendsChatNavigationStore (upval)
            if GetConversationStore(false).getConversation(a1, false) == nil then
                return false
            end

            GetFriendsChatNavigationStore(false).setSelectedConversationId(a1)

            return true
        end,
        function() -- Line: 24
            return false
        end
    )
end