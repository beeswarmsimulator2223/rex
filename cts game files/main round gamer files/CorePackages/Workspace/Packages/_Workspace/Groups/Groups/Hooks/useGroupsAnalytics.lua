-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Hooks.useGroupsAnalytics
-- Decompile time: 0.50 ms

local Groups = script:FindFirstAncestor("Groups")
local Parent = Groups.Parent
local React = require(Parent.React)
local GroupsAnalyticsContext = require(Groups.Analytics.GroupsAnalyticsContext)

return function() -- Line: 13; upvalues: React (val), GroupsAnalyticsContext (val)
    return React.useContext(GroupsAnalyticsContext)
end