-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Actions.SetRespawning
-- Decompile time: 0.43 ms

return require((game:GetService("CorePackages")).Packages.Rodux).makeActionCreator(
    "SET_RESPAWNING",
    function(a1) -- Line: 5
        return {respawning = a1}
    end
)