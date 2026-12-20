-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendRequests.FriendRequests.useFriendRequestContextInfoSource
-- Decompile time: 8.96 ms

local Parent = script:FindFirstAncestor("FriendRequests").Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local DataHydration = require(Parent.DataHydration)
local Following = require(Parent.DataHydration.Following)

require(Parent.DataHydration.FriendsRequests)

local SharedFlags = require(Parent.SharedFlags)
local UserList = require(Parent.UserList)
local FFlagAddFriendsAcceptedRequestUx = SharedFlags.FFlagAddFriendsAcceptedRequestUx
local FFlagAddFriendsClassmateFriendRequestSource = SharedFlags.FFlagAddFriendsClassmateFriendRequestSource
local ContextInfoTypes = UserList.Enums.ContextInfoTypes
local FriendshipOriginSourceType = DataHydration.Friends.Enums.FriendshipOriginSourceType
local u41 = Signals.createComputed(function() -- Line: 24
    return nil
end)

local function useFollowState(a1)
    -- Line: 28
    -- upvalues: React (val), Following (val), SignalsReact (val), u41 (val)
    -- types: a1: string?
    local v1 = {a1}
    local v2 = React.useMemo(
        function() -- Line: 29; upvalues: a1 (val), Following (upval)
            if a1 then
                return (Following.FollowingStore.get().GetIsFollowing(a1))
            end

            return nil
        end,
        v1
    )
    local v3 = {a1}
    local v4 = React.useMemo(
        function() -- Line: 32; upvalues: a1 (val), Following (upval)
            if a1 then
                return (Following.FollowingStore.get().GetIsFollowed(a1))
            end

            return nil
        end,
        v3
    )
    v1 = SignalsReact.useSignalState(if not v2 then u41 else v2.data)
    v3 = SignalsReact.useSignalState(if not v4 then u41 else v4.data)

    return v1 == true, v3 == true
end

local function useSentFromExperienceName(a1)
    -- Line: 40
    -- upvalues: React (val), DataHydration (val), Signals (val), SignalsReact (val)
    -- types: a1: number?
    local u4 = if not a1 then nil else if a1 == 0 then nil else tostring(a1)
    local v1 = {u4}
    local v2 = SignalsReact.useSignalState(
        (React.useMemo(
            function() -- Line: 42; upvalues: u4 (val), DataHydration (upval), Signals (upval)
                local u10 = if not u4 then
                    nil
                else
                    DataHydration.Game.getGameInfoStore(false).getAndFetchGameInfo(
                        u4,
                        function() -- Line: 44
                            return true
                        end
                    )
                return Signals.createComputed(function(a1) -- Line: 48; upvalues: u10 (val)
                    if u10 then
                        return (u10.data(a1))
                    end

                    return nil
                end)
            end,
            v1
        ))
    )

    if u4 and v2 and not v2.isUnavailable and v2.name ~= nil and v2.name ~= "" then
        return v2.name
    end

    return nil
end

return function(a1, a2)
    -- Line: 65
    -- upvalues: useFollowState (val), useSentFromExperienceName (val), FFlagAddFriendsAcceptedRequestUx (val)
    -- upvalues: React (val), ContextInfoTypes (val), FriendshipOriginSourceType (val)
    -- upvalues: FFlagAddFriendsClassmateFriendRequestSource (val)
    local u3 = a1 ~= nil
    local contactName = if not a1 then nil else a1.contactName
    local originSourceType = if not a1 then nil else a1.originSourceType
    local u14 = if not a1 then
        0
    else
        if not a1.mutualFriendsIds then 0 else #a1.mutualFriendsIds
    local u22, u23 = useFollowState(if not a1 then nil else a1.id)
    local u30 = useSentFromExperienceName(if not a1 then nil else a1.sourceUniverseId)
    local u41 = FFlagAddFriendsAcceptedRequestUx

    if u41 then
        u41 = a2 == Enum.FriendStatus.Friend
    end

    return React.useMemo(
        function()
            -- Line: 78
            -- upvalues: u3 (val), u41 (val), ContextInfoTypes (upval), contactName (val), originSourceType (val)
            -- upvalues: FriendshipOriginSourceType (upval), FFlagAddFriendsClassmateFriendRequestSource (upval)
            -- upvalues: u14 (val), u30 (val), u22 (val), u23 (val)
            if not u3 then
                return nil
            end

            local NewFriend = nil

            if u41 then
                NewFriend = ContextInfoTypes.NewFriend
            elseif not contactName then
                if originSourceType == FriendshipOriginSourceType.PhoneContactImporter then
                    NewFriend = ContextInfoTypes.FromCI
                elseif originSourceType == FriendshipOriginSourceType.QrCode then
                    NewFriend = ContextInfoTypes.FromQR
                elseif not FFlagAddFriendsClassmateFriendRequestSource then
                    if u14 > 0 then
                        NewFriend = ContextInfoTypes.MutualFriends
                    elseif u30 ~= nil then
                        NewFriend = ContextInfoTypes.FromExperience
                    elseif u22 then
                        NewFriend = ContextInfoTypes.FollowingUser
                    elseif u23 then
                        NewFriend = ContextInfoTypes.FollowingMe
                    end
                elseif originSourceType == FriendshipOriginSourceType.SchoolMemberList then
                    NewFriend = ContextInfoTypes.SchoolMemberList
                elseif u14 > 0 then
                    NewFriend = ContextInfoTypes.MutualFriends
                elseif u30 ~= nil then
                    NewFriend = ContextInfoTypes.FromExperience
                elseif u22 then
                    NewFriend = ContextInfoTypes.FollowingUser
                elseif u23 then
                    NewFriend = ContextInfoTypes.FollowingMe
                end
            elseif contactName ~= "" then
                NewFriend = ContextInfoTypes.HaveContact
            elseif originSourceType == FriendshipOriginSourceType.PhoneContactImporter then
                NewFriend = ContextInfoTypes.FromCI
            elseif originSourceType == FriendshipOriginSourceType.QrCode then
                NewFriend = ContextInfoTypes.FromQR
            elseif not FFlagAddFriendsClassmateFriendRequestSource then
                if u14 > 0 then
                    NewFriend = ContextInfoTypes.MutualFriends
                elseif u30 ~= nil then
                    NewFriend = ContextInfoTypes.FromExperience
                elseif u22 then
                    NewFriend = ContextInfoTypes.FollowingUser
                elseif u23 then
                    NewFriend = ContextInfoTypes.FollowingMe
                end
            elseif originSourceType == FriendshipOriginSourceType.SchoolMemberList then
                NewFriend = ContextInfoTypes.SchoolMemberList
            elseif u14 > 0 then
                NewFriend = ContextInfoTypes.MutualFriends
            elseif u30 ~= nil then
                NewFriend = ContextInfoTypes.FromExperience
            elseif u22 then
                NewFriend = ContextInfoTypes.FollowingUser
            elseif u23 then
                NewFriend = ContextInfoTypes.FollowingMe
            end

            return {
                type = NewFriend,
                mutualFriendsCount = if NewFriend ~= ContextInfoTypes.MutualFriends then nil else u14,
                contactName = if NewFriend ~= ContextInfoTypes.HaveContact then nil else contactName,
                sentFromExperienceName = if NewFriend ~= ContextInfoTypes.FromExperience then nil else u30,
            }
        end,
        {u3, contactName, originSourceType, u14, u30, u22, u23, u41}
    )
end