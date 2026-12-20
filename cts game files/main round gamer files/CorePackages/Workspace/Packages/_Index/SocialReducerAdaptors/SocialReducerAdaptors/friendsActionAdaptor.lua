-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialReducerAdaptors.SocialReducerAdaptors.friendsActionAdaptor
-- Decompile time: 2.27 ms

local SocialReducerAdaptors = script:FindFirstAncestor("SocialReducerAdaptors")
local dependencies = require(SocialReducerAdaptors.dependencies)
local Players = dependencies.Players
local llama = dependencies.llama

return function(a1, a2) -- Line: 13; upvalues: Players (val), llama (val); types: a2: string?
    local function friendshipCreatedWithUser(a1_2)
        -- Line: 14
        -- upvalues: a1 (val), a2 (val), Players (upval)
        -- types: a1_2: table
        return a1.Actions.FriendshipCreated(a1_2.id, a2 or tostring(Players.LocalPlayer.UserId))
    end

    return {
        AddUser = function(a1) -- Line: 19; upvalues: friendshipCreatedWithUser (val); types: a1: table
            if a1.user.isFriend then
                return {friendshipCreatedWithUser(a1.user)}
            end

            return {a1}
        end,
        AddUsers = function(a1) -- Line: 27; upvalues: llama (upval), friendshipCreatedWithUser (val); types: a1: table
            return llama.Dictionary.values(
                llama.Dictionary.map(
                    a1.users,
                    function(a1, a2) -- Line: 28; upvalues: friendshipCreatedWithUser (upval)
                        if a1.isFriend then
                            return friendshipCreatedWithUser(a1)
                        end

                        return nil
                    end
                )
            )
        end,
        SetFriendRequestsCount = function(a1_2) -- Line: 37; upvalues: a1 (val); types: a1_2: table
            return {a1.Actions.RequestReceivedCountUpdated(a1_2.count)}
        end,
    }
end