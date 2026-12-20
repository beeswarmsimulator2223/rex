-- Script path: game:GetService("CorePackages").Packages._Index.RoduxFriends.RoduxFriends.Reducers.Friends.utils.countUserFriendsInStore
-- Decompile time: 0.34 ms

return function(a1) -- Line: 3
    local v1 = {}

    for k, v in pairs(a1) do
        v1[k] = #v
    end

    return v1
end