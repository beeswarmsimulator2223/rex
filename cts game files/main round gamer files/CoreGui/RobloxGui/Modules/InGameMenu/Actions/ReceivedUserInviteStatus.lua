-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Actions.ReceivedUserInviteStatus
-- Decompile time: 0.33 ms

return require((game:GetService("CorePackages")).Packages.Rodux).makeActionCreator(
    "RECEIVED_USER_INVITE_STATUS",
    function(a1, a2) -- Line: 5
        return {userId = tostring(a1), inviteStatus = a2}
    end
)