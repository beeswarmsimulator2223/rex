-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Actions.SetMenuIconTooltipOpen
-- Decompile time: 0.40 ms

return require((game:GetService("CorePackages")).Packages.Rodux).makeActionCreator(
    "SET_MENU_ICON_TOOLTIP_OPEN",
    function(a1) -- Line: 5
        return {menuIconTooltipOpen = a1}
    end
)