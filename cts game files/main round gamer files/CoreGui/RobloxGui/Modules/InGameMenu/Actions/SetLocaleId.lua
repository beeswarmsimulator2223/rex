-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Actions.SetLocaleId
-- Decompile time: 0.34 ms

return require((game:GetService("CorePackages")).Packages.Rodux).makeActionCreator(
    "SET_LOCALE_ID",
    function(a1) -- Line: 5
        return {newLocaleId = a1}
    end
)