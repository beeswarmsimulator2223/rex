-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Analytics.AnalyticsEventContext
-- Decompile time: 0.47 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)

require(BuildExperience.Analytics.AnalyticsPageEvents)

return React.createContext(nil)