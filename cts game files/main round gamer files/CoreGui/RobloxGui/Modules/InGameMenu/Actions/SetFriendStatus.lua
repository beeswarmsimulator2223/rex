-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Actions.SetFriendStatus
-- Decompile time: 0.29 ms

return require((game:GetService("CorePackages")).Packages.Rodux).makeActionCreator(
    "SET_FRIEND_STATUS",
    function(a1, a2) -- Line: 5
        return {userId = a1, friendStatus = a2}
    end
)