-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TrustAndSafety.Actions.BeginReportFlow
-- Decompile time: 0.43 ms

return require((game:GetService("CorePackages")).Packages.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2) -- Line: 5
        return {reportType = a1, targetPlayer = a2}
    end
)