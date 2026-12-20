-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.Analytics.useAnalyticsSubmitDispatch
-- Decompile time: 0.68 ms

local Parent = (script:FindFirstAncestor("GenericAbuseReporting")).Parent
local React = require(Parent.React)
local AnalyticsSubmitContext = require(script.Parent.AnalyticsSubmitContext)

return function() -- Line: 6; upvalues: React (val), AnalyticsSubmitContext (val)
    return (React.useContext(AnalyticsSubmitContext))
end