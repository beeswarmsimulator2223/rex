-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserSearch.UserSearch.Components.UserSearchTile.useRelationshipSelector
-- Decompile time: 5.41 ms

local UserSearch = script:FindFirstAncestor("UserSearch")
local Parent = UserSearch.Parent
local React = require(Parent.React)
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local SignalsReact = require(Parent.SignalsReact)
local RODUX_KEY = (require(UserSearch.Common.Constants)).RODUX_KEY
local getDeepValue = require(Parent.LuaSocialLibrariesDeps).SocialLibraries.config({}).Dictionary.getDeepValue
local FFlagSduiUserSearchTile = require(Parent.SharedFlags).FFlagSduiUserSearchTile
local FFlagUserSearchRefreshPendingFriendshipStatus = require(UserSearch.Flags.FFlagUserSearchRefreshPendingFriendshipStatus)
local useGetFriendshipStatus = require(Parent.FriendsHydrationReact).useGetFriendshipStatus
local FollowingStore = require(Parent.DataHydration.Following).FollowingStore
local LocalUserIdStore = require(Parent.LocalUserIdStore).LocalUserIdStore
local u59 = require(Parent.DataHydration).Friends.FriendsStore.get()
local u60 = {skipFetch = true}

local function useRefetchPendingFriendshipStatus(a1)
    -- Line: 27
    -- upvalues: React (val), u59 (val), u60 (val)
    -- types: a1: string
    local v1 = {a1}
    React.useEffect(
        function() -- Line: 28; upvalues: u59 (upval), a1 (val), u60 (upval)
            local v1 = u59.GetFriendshipStatus(a1, u60)

            if v1 and (v1.data(false)) == Enum.FriendStatus.FriendRequestSent then
                u59.RefetchFriendshipStatus(a1)
            end
        end,
        v1
    )
end

return function(a1)
    -- Line: 39
    -- upvalues: FFlagSduiUserSearchTile (val), useGetFriendshipStatus (val)
    -- upvalues: FFlagUserSearchRefreshPendingFriendshipStatus (val), React (val), u59 (val), u60 (val)
    -- upvalues: FollowingStore (val), SignalsReact (val), LocalUserIdStore (val), useSelector (val), getDeepValue (val)
    -- upvalues: RODUX_KEY (val)
    -- types: a1: string
    local v1

    if not FFlagSduiUserSearchTile then
        local u43 = useGetFriendshipStatus(a1, u60)

        if FFlagUserSearchRefreshPendingFriendshipStatus then
            v1 = {a1}
            React.useEffect(
                function() -- Line: 28; upvalues: u59 (upval), a1 (val), u60 (upval)
                    local v1 = u59.GetFriendshipStatus(a1, u60)

                    if v1 and (v1.data(false)) == Enum.FriendStatus.FriendRequestSent then
                        u59.RefetchFriendshipStatus(a1)
                    end
                end,
                v1
            )
        end

        return useSelector(function(a1_2)
            -- Line: 65
            -- upvalues: getDeepValue (upval), RODUX_KEY (upval), a1 (val), u43 (val)
            local v1 = getDeepValue(a1_2, string.format("%s.Friends.followings.followingStatuses.%s", RODUX_KEY, a1))
                or {}
            return {
                status = u43,
                following = v1.isFollowing or false,
                isMyself = a1_2.LocalUserId == a1,
            }
        end)
    end

    local v2 = useGetFriendshipStatus(a1)

    if FFlagUserSearchRefreshPendingFriendshipStatus then
        v1 = {a1}
        React.useEffect(
            function() -- Line: 28; upvalues: u59 (upval), a1 (val), u60 (upval)
                local v1 = u59.GetFriendshipStatus(a1, u60)

                if v1 and (v1.data(false)) == Enum.FriendStatus.FriendRequestSent then
                    u59.RefetchFriendshipStatus(a1)
                end
            end,
            v1
        )
    end

    v1 = {a1}
    local v3 = SignalsReact.useSignalState(
        (React.useMemo(
            function() -- Line: 47; upvalues: FollowingStore (upval), a1 (val)
                return FollowingStore.get().GetIsFollowing(a1)
            end,
            v1
        )).data
    )
    v1 = SignalsReact.useSignalState(LocalUserIdStore.getCurrentUserId)

    return {status = v2, following = v3 == true, isMyself = v1 == a1}
end