-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Actions.OpenReportDialog
-- Decompile time: 0.37 ms

return require((game:GetService("CorePackages")).Packages.Rodux).makeActionCreator(
    "OPEN_REPORT_DIALOG",
    function(a1, a2) -- Line: 5
        return {userId = a1, userName = a2}
    end
)