-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ApolloFriends.ApolloFriends.Cache.addFriendToFriendsByUserIdCache
-- Decompile time: 2.14 ms

local Parent = script:FindFirstAncestor("ApolloFriends").Parent
local Cryo = require(Parent.Cryo)
local utils = require(Parent.ApolloLocalState).typePolicies.utils
local createFriendInCache = require(script.Parent.createFriendInCache)

return function(a1, a2) -- Line: 16; upvalues: createFriendInCache (val), Cryo (val), utils (val); types: a2: table
    local u8 = createFriendInCache(
        a1,
        {
            userId = a2.userId,
            targetUserId = a2.targetUserId,
            hasVerifiedBadge = a2.hasVerifiedBadge,
        }
    )
    a1.cache:modify({
        id = a1.cache:identify({__typename = "AllFriendsPage"}),
        fields = {
            allFriendsByUserId = function(a1, a2_2, a3) -- Line: 28; upvalues: a2 (val), Cryo (upval), utils (upval), u8 (val)
                if a2_2.targetUserId == a2.targetUserId then
                    return (Cryo.Dictionary.join(
                        a2_2,
                        {
                            friends = utils.mergeListsWithoutDuplicates(
                                a2_2.friends,
                                {u8},
                                "__ref"
                            ),
                        }
                    ))
                end

                return a2_2
            end,
        },
    })
end