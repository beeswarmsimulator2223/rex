-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TrustAndSafety.Actions.SelectReportListing
-- Decompile time: 0.50 ms

return require((game:GetService("CorePackages")).Packages.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2, a3) -- Line: 5
        return {reportType = a1, targetPlayer = a2, sortedUserIds = a3}
    end
)