-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UserRelationshipModals.UserRelationshipModals["UserRelationshipModals.storybook"]
-- Decompile time: 1.27 ms

local UserRelationshipModals = script:FindFirstAncestor("UserRelationshipModals")
local Parent = UserRelationshipModals.Parent
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)

return {
    name = "UserRelationshipModals",
    storyRoots = {UserRelationshipModals.Stories},
    roact = React,
    reactRoblox = ReactRoblox,
}