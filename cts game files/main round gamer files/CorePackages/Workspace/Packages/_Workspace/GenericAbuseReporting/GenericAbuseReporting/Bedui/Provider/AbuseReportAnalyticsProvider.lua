-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.Bedui.Provider.AbuseReportAnalyticsProvider
-- Decompile time: 0.81 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local React = require(Parent.React)
local AbuseReportAnalyticsContext = require(GenericAbuseReporting.Bedui.Provider.AbuseReportAnalyticsContext)

require(GenericAbuseReporting.Enums.AbuseVector)
require(GenericAbuseReporting.Bedui.Utils.BeduiAnalytics)

return function(a1) -- Line: 18; upvalues: React (val), AbuseReportAnalyticsContext (val); types: a1: table
    local v1, v2 = React.useState(false)
    return React.createElement(
        AbuseReportAnalyticsContext.Provider,
        {
            value = {abuseVector = a1.abuseVector, isReportSubmitted = v1, setIsReportSubmitted = v2},
        },
        a1.children
    )
end