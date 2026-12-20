-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ShareGame.Actions.ReceivedUserInviteStatus
-- Decompile time: 0.42 ms

return require((game:GetService("CorePackages")).Packages.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2) -- Line: 5
        return {userId = tostring(a1), inviteStatus = a2}
    end
)