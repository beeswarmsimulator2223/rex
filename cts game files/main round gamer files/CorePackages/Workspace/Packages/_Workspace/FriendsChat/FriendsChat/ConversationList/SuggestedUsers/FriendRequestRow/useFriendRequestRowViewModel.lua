-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.ConversationList.SuggestedUsers.FriendRequestRow.useFriendRequestRowViewModel
-- Decompile time: 3.89 ms

local FriendsChat = script:FindFirstAncestor("FriendsChat")
local Parent = FriendsChat.Parent
local React = require(Parent.React)

require(Parent.FriendRequests)

local FriendsHydrationReact = require(Parent.FriendsHydrationReact)
local UserList = require(Parent.UserList)
local FFlagFriendsChatSuggestedUsersCtaAnalytics = require(FriendsChat.Flags.FFlagFriendsChatSuggestedUsersCtaAnalytics)

require(FriendsChat.ConversationList.SuggestedUsers.SuggestedUserTypes)

local showSuggestedUserToast = require(FriendsChat.ConversationList.SuggestedUsers.showSuggestedUserToast)
local useFriendChatCta = require(FriendsChat.ConversationList.SuggestedUsers.useFriendChatCta)
local useSuggestedUserRowSize = require(FriendsChat.ConversationList.SuggestedUsers.useSuggestedUserRowSize)
local FFlagFriendsChatSuggestedUsersXSmallRows = require(FriendsChat.Flags.FFlagFriendsChatSuggestedUsersXSmallRows)
local ButtonTypes = UserList.Enums.ButtonTypes
local RowSize = UserList.Enums.RowSize
local u50 = {
    subpage = "SuggestedUsers_friendsrequest",
    surface = UserList.Enums.CtaSurfaces.FriendsChat,
}
local u54 = {skipFetch = true}

return function(a1)
    -- Line: 35
    -- upvalues: FFlagFriendsChatSuggestedUsersXSmallRows (val), useSuggestedUserRowSize (val)
    -- upvalues: FriendsHydrationReact (val), u54 (val), useFriendChatCta (val), React (val), ButtonTypes (val)
    -- upvalues: FFlagFriendsChatSuggestedUsersCtaAnalytics (val), u50 (val), RowSize (val)
    -- upvalues: showSuggestedUserToast (val)
    -- types: a1: table
    local u25, v1
    local request = a1.request
    local id = request.id
    local v2 = if not FFlagFriendsChatSuggestedUsersXSmallRows then nil else useSuggestedUserRowSize()
    _, u25 = useFriendChatCta(id, (FriendsHydrationReact.useGetFriendshipStatus(id, u54)) == Enum.FriendStatus.Friend, a1.onConversationActivated)
    local v3 = {u25}
    local v4 = React.useMemo(
        function() -- Line: 45; upvalues: ButtonTypes (upval), u25 (val)
            return {type = ButtonTypes.Chat, onActivated = u25}
        end,
        v3
    )

    return {
        hideDeclineCta = true,
        hidePresence = true,
        request = request,
        analytics = if not FFlagFriendsChatSuggestedUsersCtaAnalytics then nil else u50,
        rowSize = if not FFlagFriendsChatSuggestedUsersXSmallRows then RowSize.Small else v2,
        acceptedCta = v4,
        onActivated = if not v1 then nil else u25,
        showToast = showSuggestedUserToast,
    }
end