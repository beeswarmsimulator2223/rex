-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.LegacyFriendsRodux.LegacyFriendsRodux.Actions.FetchUserFriendsFailed
-- Decompile time: 1.21 ms

return require((script:FindFirstAncestor("LegacyFriendsRodux")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2) -- Line: 6
        return {userId = a1, response = a2}
    end
)