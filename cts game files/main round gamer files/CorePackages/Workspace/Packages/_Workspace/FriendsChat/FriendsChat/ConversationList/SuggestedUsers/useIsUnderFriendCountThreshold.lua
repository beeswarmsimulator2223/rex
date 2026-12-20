-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.ConversationList.SuggestedUsers.useIsUnderFriendCountThreshold
-- Decompile time: 3.37 ms

local FriendsChat = script:FindFirstAncestor("FriendsChat")
local Parent = FriendsChat.Parent
local FriendsHydrationReact = require(Parent.FriendsHydrationReact)
local getLocalUserId = require(FriendsChat.Utils.getLocalUserId)
local FIntFriendsChatSuggestedUsersFriendCountThreshold = require(FriendsChat.Flags.FIntFriendsChatSuggestedUsersFriendCountThreshold)
local useGetFriendsCountByUserId = FriendsHydrationReact.useGetFriendsCountByUserId

return function()
    -- Line: 12
    -- upvalues: getLocalUserId (val), useGetFriendsCountByUserId (val)
    -- upvalues: FIntFriendsChatSuggestedUsersFriendCountThreshold (val)
    local v1 = getLocalUserId()
    local v2 = useGetFriendsCountByUserId(if not v1 then nil else tostring(v1))
    local v3 = false

    if v2 ~= nil then
        v3 = v2 < FIntFriendsChatSuggestedUsersFriendCountThreshold
    end

    return v3
end