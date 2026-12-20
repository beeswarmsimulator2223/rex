-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SetAlias.SetAlias.Analytics.SetAliasAnalyticsContext
-- Decompile time: 0.55 ms

local Parent_2 = script.Parent.Parent
local dependencies = require(Parent_2.dependencies)

return dependencies.React.createContext({fireAnalyticsEvent = dependencies.Dash.noop})