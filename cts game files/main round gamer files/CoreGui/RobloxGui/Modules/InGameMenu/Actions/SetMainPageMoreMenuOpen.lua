-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Actions.SetMainPageMoreMenuOpen
-- Decompile time: 0.37 ms

return require((game:GetService("CorePackages")).Packages.Rodux).makeActionCreator(
    "SET_MORE_MENU_OPEN",
    function(a1) -- Line: 5
        return {isMainPageMoreMenuOpen = a1}
    end
)