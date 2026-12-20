-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Actions.SetScreenSize
-- Decompile time: 0.31 ms

return require((game:GetService("CorePackages")).Packages.Rodux).makeActionCreator(
    "SET_SCREEN_SIZE",
    function(a1) -- Line: 5
        return {newScreenSize = a1}
    end
)