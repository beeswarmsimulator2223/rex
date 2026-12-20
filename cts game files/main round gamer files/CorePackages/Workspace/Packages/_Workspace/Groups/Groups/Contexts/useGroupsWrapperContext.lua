-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Contexts.useGroupsWrapperContext
-- Decompile time: 0.72 ms

local Parent = (script:FindFirstAncestor("Groups")).Parent
local GroupsWrapperContext = require(script.Parent.GroupsWrapperContext)
local React = require(Parent.React)

return function() -- Line: 6; upvalues: React (val), GroupsWrapperContext (val)
    return React.useContext(GroupsWrapperContext)
end