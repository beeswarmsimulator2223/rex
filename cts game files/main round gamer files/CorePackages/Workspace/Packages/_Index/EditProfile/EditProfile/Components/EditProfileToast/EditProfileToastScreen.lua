-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfile.EditProfile.Components.EditProfileToast.EditProfileToastScreen
-- Decompile time: 0.50 ms

local Parent = (script:FindFirstAncestor("EditProfile")).Parent
local React = require(Parent.React)
local EditProfileToast = require(script.Parent.EditProfileToast)

return function(a1) -- Line: 10; upvalues: React (val), EditProfileToast (val); types: a1: table
    return React.createElement(
        EditProfileToast,
        {text = a1.navigation.getParam("text", "")}
    )
end