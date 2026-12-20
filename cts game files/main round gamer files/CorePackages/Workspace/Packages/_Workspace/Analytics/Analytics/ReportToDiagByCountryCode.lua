-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Analytics.Analytics.ReportToDiagByCountryCode
-- Decompile time: 0.86 ms

local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
math.randomseed(tick())

return function(a1, a2, a3, a4) -- Line: 5; upvalues: RbxAnalyticsService (val)
    if a4 < 100 * math.random() then
        return
    end

    RbxAnalyticsService:ReportToDiagByCountryCode(a1, a2, a3)
end