-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ApolloFriends.ApolloFriends.Cache.createFriendInCache
-- Decompile time: 0.53 ms

local Parent = (script:FindFirstAncestor("ApolloFriends")).Parent
local gql = require(Parent.ApolloClient).gql

return function(a1, a2) -- Line: 13; upvalues: gql (val); types: a2: table
    return (a1.cache:writeFragment({
        data = {
            __typename = "Friend",
            displayName = "",
            id = a2.userId,
            targetUserId = a2.targetUserId,
            hasVerifiedBadge = a2.hasVerifiedBadge or false,
        },
        fragment = gql("\t\t\tfragment NewFriend on Friend {\n\t\t\t\tid\n\t\t\t\ttargetUserId\n\t\t\t\thasVerifiedBadge\n\t\t\t\tdisplayName\n\t\t\t}\n\t\t"),
    }))
end