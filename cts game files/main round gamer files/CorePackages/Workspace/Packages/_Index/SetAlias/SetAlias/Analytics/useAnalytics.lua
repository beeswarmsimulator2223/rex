-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SetAlias.SetAlias.Analytics.useAnalytics
-- Decompile time: 0.54 ms

local Parent_2 = script.Parent.Parent
local SetAliasAnalyticsContext = require(script.Parent.SetAliasAnalyticsContext)
local React = require(Parent_2.dependencies).React

return function() -- Line: 8; upvalues: React (val), SetAliasAnalyticsContext (val)
    return React.useContext(SetAliasAnalyticsContext)
end