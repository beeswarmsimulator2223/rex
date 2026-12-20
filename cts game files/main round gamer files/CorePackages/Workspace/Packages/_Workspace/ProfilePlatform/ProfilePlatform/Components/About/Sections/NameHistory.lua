-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.About.Sections.NameHistory
-- Decompile time: 3.34 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local TextKeys = require(ProfilePlatform.Common.TextKeys)
local FFlagProfileAboutDetailsUseSheet = require(Parent.SharedFlags).FFlagProfileAboutDetailsUseSheet
local FFlagTrustedFriendStarEnabled = (require(Parent.SharedFlags)).FFlagTrustedFriendStarEnabled
local Text = Foundation.Text
local View = Foundation.View
local useLocalization = Localization.Hooks.useLocalization

return function(a1)
    -- Line: 21
    -- upvalues: FFlagTrustedFriendStarEnabled (val), FFlagProfileAboutDetailsUseSheet (val), useLocalization (val)
    -- upvalues: TextKeys (val), React (val), View (val), Text (val)
    -- types: a1: table
    local v1 = if not FFlagTrustedFriendStarEnabled then
        "text-heading-small"
    else
        if not FFlagProfileAboutDetailsUseSheet then
            "text-heading-small"
        else
            if not a1.isUserProfile then "text-heading-small" else "text-title-medium"
    local v2 = useLocalization({previousNames = TextKeys.PreviousNames, noPreviousName = TextKeys.NoPreviousName})

    return React.createElement(
        View,
        {tag = "col size-full-0 auto-y gap-small align-x-left", LayoutOrder = a1.layoutOrder},
        {
            Title = React.createElement(
                Text,
                {
                    LayoutOrder = 1,
                    tag = ("size-full-0 auto-y text-align-x-left %*"):format(v1),
                    Text = v2.previousNames,
                }
            ),
            Content = React.createElement(
                Text,
                {
                    LayoutOrder = 2,
                    tag = "auto-y size-full-0 text-align-x-left text-body-medium text-wrap",
                    RichText = true,
                    Text = if not a1.nameHistory then
                        v2.noPreviousName
                    else
                        if #a1.nameHistory ~= 0 then
                            table.concat(a1.nameHistory, ", ")
                        else
                            v2.noPreviousName,
                }
            ),
        }
    )
end