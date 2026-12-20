-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Actions.SetInspectMenuEnabled
-- Decompile time: 0.36 ms

return require((game:GetService("CorePackages")).Packages.Rodux).makeActionCreator(
    "SET_INSPECT_MENU_ENABLED",
    function(a1) -- Line: 5
        return {enabled = a1}
    end
)