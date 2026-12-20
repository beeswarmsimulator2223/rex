-- Script path: game:GetService("CorePackages").Packages._Index.RoduxFriends.RoduxFriends.Actions.FriendshipDestroyed
-- Decompile time: 0.39 ms

return require((script:FindFirstAncestor("RoduxFriends")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2) -- Line: 5
        return {payload = {userId1 = a1, userId2 = a2}}
    end
)