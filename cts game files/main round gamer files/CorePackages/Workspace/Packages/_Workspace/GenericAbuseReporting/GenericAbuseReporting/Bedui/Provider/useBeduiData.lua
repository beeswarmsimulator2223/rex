-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.Bedui.Provider.useBeduiData
-- Decompile time: 0.74 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local React = require(Parent.React)
local AbuseReportBeduiContext = require(GenericAbuseReporting.Bedui.Provider.AbuseReportBeduiContext)

return function() -- Line: 7; upvalues: React (val), AbuseReportBeduiContext (val)
    return React.useContext(AbuseReportBeduiContext)
end