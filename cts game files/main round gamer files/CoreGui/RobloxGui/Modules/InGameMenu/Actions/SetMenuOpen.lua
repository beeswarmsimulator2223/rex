-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Actions.SetMenuOpen
-- Decompile time: 0.47 ms

return require((game:GetService("CorePackages")).Packages.Rodux).makeActionCreator(
    "SET_MENU_OPEN",
    function(a1) -- Line: 5
        return {isMenuOpen = a1}
    end
)