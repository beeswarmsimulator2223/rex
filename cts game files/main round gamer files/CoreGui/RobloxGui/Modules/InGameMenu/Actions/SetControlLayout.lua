-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Actions.SetControlLayout
-- Decompile time: 0.28 ms

return require((game:GetService("CorePackages")).Packages.Rodux).makeActionCreator(
    "SET_CONTROL_LAYOUT",
    function(a1) -- Line: 5
        return {controlLayout = a1}
    end
)