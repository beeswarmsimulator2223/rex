-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.PrivateInvitesPicker.PrivateInviteUserRow
-- Decompile time: 1.71 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useUserProfileInfo = require(BuildExperience.Components.UserPicker.useUserProfileInfo)
local Text = Foundation.Text

return function(a1) -- Line: 20; upvalues: useUserProfileInfo (val), React (val), Text (val); types: a1: table
    local v1 = useUserProfileInfo(a1.userId)
    local createElement = React.createElement
    local v2 = {
        tag = "size-full-0 auto-y text-body-medium text-align-x-left content-default",
        LayoutOrder = a1.layoutOrder,
    }
    local displayName = if v1.displayName == "" then a1.unknownText else v1.displayName
    v2.Text = displayName

    return createElement(Text, v2)
end