-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Actions.SetRespawnBehavior
-- Decompile time: 0.40 ms

return require((game:GetService("CorePackages")).Packages.Rodux).makeActionCreator(
    "SET_RESPAWN_BEHAVIOR",
    function(a1, a2) -- Line: 5
        return {respawnEnabled = a1, customCallback = a2}
    end
)