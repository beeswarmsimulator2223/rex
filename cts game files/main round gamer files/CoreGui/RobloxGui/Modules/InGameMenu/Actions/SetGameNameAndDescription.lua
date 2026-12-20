-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Actions.SetGameNameAndDescription
-- Decompile time: 0.37 ms

return require((game:GetService("CorePackages")).Packages.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2) -- Line: 5
        return {gameName = a1, gameDescription = a2}
    end
)