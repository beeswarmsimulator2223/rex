-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.Bedui.Provider.useAnalyticsContext
-- Decompile time: 0.68 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local React = require(Parent.React)
local AbuseReportAnalyticsContext = require(GenericAbuseReporting.Bedui.Provider.AbuseReportAnalyticsContext)

return function() -- Line: 7; upvalues: React (val), AbuseReportAnalyticsContext (val)
    return React.useContext(AbuseReportAnalyticsContext)
end