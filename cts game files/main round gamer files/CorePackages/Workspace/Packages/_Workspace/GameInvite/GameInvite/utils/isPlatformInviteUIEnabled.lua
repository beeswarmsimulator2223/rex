-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.utils.isPlatformInviteUIEnabled
-- Decompile time: 0.27 ms

return function() -- Line: 2
    return game:GetEngineFeature("PlatformFriendsService")
        and game:GetService("PlatformFriendsService"):IsInviteFriendsEnabled()
end