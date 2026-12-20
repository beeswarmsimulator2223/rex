-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsRodux.FriendsRodux.Reducers.Friends.followings.followingStatuses
-- Decompile time: 1.70 ms

local FriendsRodux = script:FindFirstAncestor("FriendsRodux")
local Parent = FriendsRodux.Parent

require(FriendsRodux.roduxFriendsTypes)

local Rodux = require(Parent.Rodux)
local Dash = require(Parent.Dash)
local u15 = {}

return function(a1) -- Line: 20; upvalues: Rodux (val), u15 (val), Dash (val)
    local friendsNetworking = a1.friendsNetworking
    local userBlockingNetworking = a1.userBlockingNetworking
    local createReducer = Rodux.createReducer
    local v1 = {}

    v1[friendsNetworking.GetFollowingExists.Succeeded.name] = function(a1, a2) -- Line: 25; upvalues: Dash (upval)
        local u2 = {}
        Dash.forEach(
            a2.responseBody.followings,
            function(a1) -- Line: 27; upvalues: u2 (val)
                local v1 = tostring(a1.userId)
                u2[v1] = {isFollowed = a1.isFollowed, isFollowing = a1.isFollowing}
            end
        )

        return Dash.join(a1, u2)
    end

    v1[userBlockingNetworking.BlockUserById.Succeeded.name] = function(a1, a2) -- Line: 36; upvalues: Dash (upval)
        return Dash.join(
            a1,
            {[(tostring(a2.namedIds.users))] = {isFollowed = false, isFollowing = false}}
        )
    end

    return createReducer(u15, v1)
end