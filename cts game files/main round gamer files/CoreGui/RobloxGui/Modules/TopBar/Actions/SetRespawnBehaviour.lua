-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Actions.SetRespawnBehaviour
-- Decompile time: 0.34 ms

return require((game:GetService("CorePackages")).Packages.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2) -- Line: 5
        return {respawnEnabled = a1, customCallback = a2}
    end
)