-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsLanding.FriendsLanding.installReducer.friendsActionAdaptor
-- Decompile time: 2.11 ms

local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local dependencies = require(FriendsLanding.dependencies)
local Players = dependencies.Players
local llama = dependencies.llama
local RoduxFriends = dependencies.RoduxFriends

return function(a1) -- Line: 9; upvalues: RoduxFriends (val), Players (val), llama (val); types: a1: string?
    local function friendshipCreatedWithUser(a1_2)
        -- Line: 10
        -- upvalues: RoduxFriends (upval), a1 (val), Players (upval)
        return RoduxFriends.Actions.FriendshipCreated(a1_2.id, a1 or tostring(Players.LocalPlayer.UserId))
    end

    return {
        AddUser = function(a1) -- Line: 15; upvalues: friendshipCreatedWithUser (val)
            if a1.user.isFriend then
                return {friendshipCreatedWithUser(a1.user)}
            end

            return {a1}
        end,
        AddUsers = function(a1) -- Line: 23; upvalues: llama (upval), friendshipCreatedWithUser (val)
            return llama.Dictionary.values(
                llama.Dictionary.map(
                    a1.users,
                    function(a1, a2) -- Line: 24; upvalues: friendshipCreatedWithUser (upval)
                        if a1.isFriend then
                            return friendshipCreatedWithUser(a1)
                        end

                        return nil
                    end
                )
            )
        end,
        SetFriendRequestsCount = function(a1) -- Line: 33; upvalues: RoduxFriends (upval)
            return {RoduxFriends.Actions.RequestReceivedCountUpdated(a1.count)}
        end,
    }
end