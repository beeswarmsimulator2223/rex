-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Analytics.AbuseReportAnalyticsContext
-- Decompile time: 1.00 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local React = require(Parent.React)

require(GenericAbuseReporting.BeduiV2.Analytics.analyticsService)

local u16 = React.createContext(nil)

return {
    AbuseReportAnalyticsContext = u16,
    AbuseReportAnalyticsProvider = function(a1) -- Line: 25; upvalues: React (val), u16 (val); types: a1: table
        return React.createElement(
            u16.Provider,
            {value = a1.analytics},
            a1.children
        )
    end,
    useAbuseReportAnalytics = function() -- Line: 36; upvalues: React (val), u16 (val)
        local v1 = React.useContext(u16)

        if not v1 then
            error("Invalid use of `useAbuseReportAnalytics` hook. Ensure your component has an ancestor wrapped in `AbuseReportAnalyticsProvider`")
        end

        return v1
    end,
    useOptionalAbuseReportAnalytics = function() -- Line: 52; upvalues: React (val), u16 (val)
        return React.useContext(u16)
    end,
}