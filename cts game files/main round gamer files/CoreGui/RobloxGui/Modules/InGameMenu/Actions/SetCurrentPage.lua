-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Actions.SetCurrentPage
-- Decompile time: 0.37 ms

return require((game:GetService("CorePackages")).Packages.Rodux).makeActionCreator(
    "SET_CURRENT_PAGE",
    function(a1) -- Line: 5
        return {newPage = a1}
    end
)