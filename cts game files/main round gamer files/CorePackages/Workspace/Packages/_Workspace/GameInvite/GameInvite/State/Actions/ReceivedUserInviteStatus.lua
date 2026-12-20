-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.State.Actions.ReceivedUserInviteStatus
-- Decompile time: 0.61 ms

return require((script:FindFirstAncestor("GameInvite")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2) -- Line: 6
        return {userId = tostring(a1), inviteStatus = a2}
    end
)