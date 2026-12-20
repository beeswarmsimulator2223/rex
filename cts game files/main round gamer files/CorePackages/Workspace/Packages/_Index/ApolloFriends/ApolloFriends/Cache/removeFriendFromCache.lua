-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ApolloFriends.ApolloFriends.Cache.removeFriendFromCache
-- Decompile time: 0.35 ms

return function(a1, a2) -- Line: 6; types: a2: table
    a1.cache:evict({
        id = a1.cache:identify({__typename = "Friend", id = a2.userId, targetUserId = a2.targetUserId}),
    })

    a1.cache:gc()
end