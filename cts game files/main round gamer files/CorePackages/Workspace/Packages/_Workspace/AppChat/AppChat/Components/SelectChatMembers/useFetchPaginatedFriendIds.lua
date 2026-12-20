-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.SelectChatMembers.useFetchPaginatedFriendIds
-- Decompile time: 2.01 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local UserProfiles = require(Parent.UserProfiles)
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local useFriendsListOrderedByPresence = (require(Parent.FriendsCommon)).Hooks.useFriendsListOrderedByPresence

function useFetchPaginatedFriendIds()
    -- Line: 14
    -- upvalues: useLocalUserId (val), React (val), useFriendsListOrderedByPresence (val), Cryo (val)
    -- upvalues: UserProfiles (val)
    local v1 = useLocalUserId()
    local v2 = React.useRef({})
    local v3 = useFriendsListOrderedByPresence({pageSize = 50, userId = v1})
    local v4 = Cryo.List.map(
        Cryo.List.join(v3.onlineFriends, v3.offlineFriends),
        function(a1) -- Line: 23
            return a1.id
        end
    )
    local u25 = Cryo.List.toSet(v2.current)
    local v5 = Cryo.List.filter(
        v4,
        function(a1) -- Line: 27; upvalues: u25 (val)
            return not u25[a1]
        end
    )

    if #v5 > 0 then
        UserProfiles.Stores.UserProfileStore.get().fetchNamesByUserIds(v5)
    end

    v2.current = v4

    return v2.current, v3.fetchMoreFriends, v3.isEndOfList, v3
end

return useFetchPaginatedFriendIds