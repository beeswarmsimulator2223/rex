-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.Analytics.useAnalyticsDispatch
-- Decompile time: 0.60 ms

local Parent = (script:FindFirstAncestor("GenericAbuseReporting")).Parent
local React = require(Parent.React)
local AnalyticsDispatchContext = require(script.Parent.AnalyticsDispatchContext)

return function() -- Line: 6; upvalues: React (val), AnalyticsDispatchContext (val)
    return (React.useContext(AnalyticsDispatchContext))
end