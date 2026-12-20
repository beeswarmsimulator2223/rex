-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Analytics.GroupsAnalyticsContext
-- Decompile time: 0.46 ms

local Parent = (script:FindFirstAncestor("Groups")).Parent
local React = require(Parent.React)

require(script.Parent.EventNames)

return React.createContext({
    fireAnalyticsEvent = function() -- Line: 15
    end,
})