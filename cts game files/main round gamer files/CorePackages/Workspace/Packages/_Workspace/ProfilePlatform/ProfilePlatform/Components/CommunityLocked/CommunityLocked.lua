-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.CommunityLocked.CommunityLocked
-- Decompile time: 1.31 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local TextKeys = require(ProfilePlatform.Common.TextKeys)
local Text = (require(Parent.Foundation)).Text
local useLocalization = require(Parent.Localization).Hooks.useLocalization

return function(a1)
    -- Line: 13
    -- upvalues: useLocalization (val), TextKeys (val), React (val), Text (val)
    -- types: a1: table
    return React.createElement(
        Text,
        {
            tag = "padding-top-xlarge",
            Text = (useLocalization({groupLocked = TextKeys.GroupLocked})).groupLocked,
        }
    )
end