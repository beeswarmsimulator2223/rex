-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.Bedui.Provider.AbuseReportBeduiContext
-- Decompile time: 1.38 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
return (require(GenericAbuseReporting.Parent.React)).createContext({
    status = (require(GenericAbuseReporting.Bedui.Provider.AbuseReportBeduiTypes)).AbuseReportBeduiContextStatus.Loading,
})