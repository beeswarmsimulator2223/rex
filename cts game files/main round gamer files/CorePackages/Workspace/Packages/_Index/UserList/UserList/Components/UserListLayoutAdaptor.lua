-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserList.UserList.Components.UserListLayoutAdaptor
-- Decompile time: 1.43 ms

local UserList = script:FindFirstAncestor("UserList")
local Parent = UserList.Parent
local React = require(Parent.React)
local VerticalUserListSection = require(UserList.Components.VerticalUserList).VerticalUserListSection
local HorizontalUserList = require(UserList.Components.HorizontalUserList).HorizontalUserList
local Enums = require(UserList.Common.Enums)

require(UserList.Common.Types)

return React.memo(function(a1)
    -- Line: 41
    -- upvalues: Enums (val), VerticalUserListSection (val), HorizontalUserList (val), React (val)
    -- types: a1: table
    local v1 = if a1.layoutMode ~= Enums.LayoutMode.Vertical then
        HorizontalUserList
    else
        VerticalUserListSection
    local v2 = table.clone(a1)
    v2.layoutMode = nil

    return React.createElement(v1, v2)
end)