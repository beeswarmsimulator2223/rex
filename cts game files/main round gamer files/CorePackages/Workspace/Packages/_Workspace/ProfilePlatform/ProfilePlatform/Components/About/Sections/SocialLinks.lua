-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.About.Sections.SocialLinks
-- Decompile time: 8.95 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local TextKeys = require(ProfilePlatform.Common.TextKeys)
local FFlagProfileAboutDetailsUseSheet = require(Parent.SharedFlags).FFlagProfileAboutDetailsUseSheet
local FFlagTrustedFriendStarEnabled = (require(Parent.SharedFlags)).FFlagTrustedFriendStarEnabled
local useLocalization = Localization.Hooks.useLocalization
local View = Foundation.View
local Text = Foundation.Text
local Button = Foundation.Button
local InputSize = Foundation.Enums.InputSize
local ButtonVariant = Foundation.Enums.ButtonVariant
local u36 = {
    x = "icons/brands/x",
    facebook = "icons/brands/facebook",
    youtube = "icons/brands/youtube",
    twitch = "icons/brands/twitch",
    guilded = "icons/brands/guilded",
}
local u42 = {"facebook", "x", "youtube", "twitch", "guilded"}

return function(a1)
    -- Line: 47
    -- upvalues: FFlagTrustedFriendStarEnabled (val), FFlagProfileAboutDetailsUseSheet (val), useLocalization (val)
    -- upvalues: TextKeys (val), u42 (val), React (val), Button (val), u36 (val), InputSize (val), ButtonVariant (val)
    -- upvalues: View (val), Text (val)
    -- types: a1: table
    local v1 = if not FFlagTrustedFriendStarEnabled then
        "text-heading-small"
    else
        if not FFlagProfileAboutDetailsUseSheet then
            "text-heading-small"
        else
            if not a1.isUserProfile then "text-heading-small" else "text-title-medium"
    local v2 = useLocalization({socialLinks = TextKeys.SocialLinks, noSocialLink = TextKeys.NoSocialLink})
    local v3 = {}

    if a1.socialLinks then
        local createElement, v4, v5

        for i, v in ipairs(u42) do
            v5 = a1.socialLinks[v]

            if v5 and v5.target then
                createElement = React.createElement
                v4 = {
                    Selectable = false,
                    tag = "auto-y size-full-0 padding-left-small padding-right-small no-hover",
                    LayoutOrder = i,
                    text = v5.target,
                    icon = u36[v],
                    size = InputSize.Small,
                    variant = ButtonVariant.Utility,
                    onActivated = function() -- Line: 68
                    end,
                }
                v3[v] = (createElement(Button, v4))
            end
        end
    end

    local createElement_2 = React.createElement
    local v6 = {tag = "col size-full-0 auto-y gap-small align-x-left", LayoutOrder = a1.layoutOrder}
    local v7 = {
        SocialLinksTitle = React.createElement(
            Text,
            {
                LayoutOrder = 1,
                tag = ("size-full-0 auto-y text-align-x-left %*"):format(v1),
                Text = v2.socialLinks,
            }
        ),
    }
    local v8 = if not a1.socialLinks then
        React.createElement(
            Text,
            {
                LayoutOrder = 2,
                tag = "auto-y size-full-0 text-align-x-left text-body-medium",
                Text = v2.noSocialLink,
            }
        )
    else
        React.createElement(
            View,
            {LayoutOrder = 2, tag = "row wrap size-full-0 auto-xy gap-small align-x-left"},
            v3
        )
    v7.LinksContainer = v8

    return createElement_2(View, v6, v7)
end