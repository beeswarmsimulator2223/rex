-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsRodux.FriendsRodux.Actions.FriendshipDestroyed
-- Decompile time: 0.74 ms

return require((script:FindFirstAncestor("FriendsRodux")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2) -- Line: 5
        return {payload = {userId1 = a1, userId2 = a2}}
    end
)