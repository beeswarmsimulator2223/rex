-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.LegacyAnalytics.useAnalytics
-- Decompile time: 14.54 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local React = require(Parent.React)
local AnalyticsContext = require(script.Parent.AnalyticsContext)

return function() -- Line: 7; upvalues: React (val), AnalyticsContext (val)
    return React.useContext(AnalyticsContext)
end