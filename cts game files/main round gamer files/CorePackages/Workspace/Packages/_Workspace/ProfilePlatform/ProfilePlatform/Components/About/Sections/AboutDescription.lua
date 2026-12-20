-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.About.Sections.AboutDescription
-- Decompile time: 3.85 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local TextKeys = require(ProfilePlatform.Common.TextKeys)
local Localization = require(Parent.Localization)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Text = Foundation.Text
local useLocalization = Localization.Hooks.useLocalization
local FFlagProfileAboutDetailsUseSheet = require(Parent.SharedFlags).FFlagProfileAboutDetailsUseSheet
local FFlagTrustedFriendStarEnabled = require(Parent.SharedFlags).FFlagTrustedFriendStarEnabled

return function(a1)
    -- Line: 21
    -- upvalues: FFlagTrustedFriendStarEnabled (val), useLocalization (val), TextKeys (val), React (val), View (val)
    -- upvalues: FFlagProfileAboutDetailsUseSheet (val), Text (val)
    -- types: a1: table
    local v1
    local v2 = if not FFlagTrustedFriendStarEnabled then
        "text-heading-small"
    else
        if not a1.isUserProfile then "text-heading-small" else "text-title-medium"
    local v3 = useLocalization({
        about = TextKeys.About,
        aboutHeading = {TextKeys.AboutDetailsHeading, name = a1.name},
        noBioYet = TextKeys.NoBioYet,
        bio = if not FFlagTrustedFriendStarEnabled then nil else TextKeys.Bio,
    })
    local description = a1.description

    if description == nil or description == "" then
        description = v3.noBioYet
    end

    local createElement = React.createElement
    local v4 = {tag = "col size-full-0 auto-y gap-small align-x-left", LayoutOrder = a1.layoutOrder}
    local v5 = {}

    if not FFlagProfileAboutDetailsUseSheet then
        local createElement_2 = React.createElement
        local v6 = {LayoutOrder = 1, tag = "size-full-0 auto-y text-heading-small text-align-x-left"}
        local aboutHeading = if not a1.name then v3.about else v3.aboutHeading
        v6.Text = aboutHeading
        v1 = createElement_2(Text, v6)
    else
        v1 = if not FFlagTrustedFriendStarEnabled or not a1.isUserProfile then
            nil
        else
            React.createElement(
                Text,
                {
                    LayoutOrder = 1,
                    tag = ("size-full-0 auto-y text-align-x-left %*"):format(v2),
                    Text = v3.bio,
                }
            )
    end

    v5.AboutTitle = v1
    v5.AboutDescription = React.createElement(
        Text,
        {
            LayoutOrder = 2,
            tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left",
            Text = description,
        }
    )

    return createElement(View, v4, v5)
end