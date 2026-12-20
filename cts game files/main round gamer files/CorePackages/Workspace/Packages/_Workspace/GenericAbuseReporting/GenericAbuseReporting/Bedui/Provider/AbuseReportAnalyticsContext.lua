-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.Bedui.Provider.AbuseReportAnalyticsContext
-- Decompile time: 0.78 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
return (require(GenericAbuseReporting.Parent.React)).createContext({
    isReportSubmitted = false,
    abuseVector = (require(GenericAbuseReporting.Enums.AbuseVector)).Invalid,
    setIsReportSubmitted = function(a1) -- Line: 11; types: a1: boolean
    end,
})