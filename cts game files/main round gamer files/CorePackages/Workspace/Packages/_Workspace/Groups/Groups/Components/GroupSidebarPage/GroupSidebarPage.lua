-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Components.GroupSidebarPage.GroupSidebarPage
-- Decompile time: 0.82 ms

local Parent = (script:FindFirstAncestor("Groups")).Parent
local React = require(Parent.React)
local GroupSidebarPageView = require(script.Parent.GroupSidebarPageView)
local useGroupSidebarPageViewModel = require(script.Parent.useGroupSidebarPageViewModel)

return function() -- Line: 7; upvalues: useGroupSidebarPageViewModel (val), React (val), GroupSidebarPageView (val)
    return React.createElement(GroupSidebarPageView, (useGroupSidebarPageViewModel()))
end