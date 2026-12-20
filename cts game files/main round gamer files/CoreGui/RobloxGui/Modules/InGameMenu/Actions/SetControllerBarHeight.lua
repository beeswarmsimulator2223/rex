-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Actions.SetControllerBarHeight
-- Decompile time: 0.39 ms

return require((game:GetService("CorePackages")).Packages.Rodux).makeActionCreator(
    "SET_CONTROLLER_BAR_HEIGHT",
    function(a1) -- Line: 5
        return {controllerBarHeight = a1}
    end
)