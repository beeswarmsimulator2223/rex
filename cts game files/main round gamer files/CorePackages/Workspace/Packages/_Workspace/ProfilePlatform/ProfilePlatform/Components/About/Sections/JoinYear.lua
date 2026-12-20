-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.About.Sections.JoinYear
-- Decompile time: 5.36 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local BuilderIcons = require(Parent.BuilderIcons)
local TextKeys = require(ProfilePlatform.Common.TextKeys)
local FFlagProfileAboutDetailsUseSheet = require(Parent.SharedFlags).FFlagProfileAboutDetailsUseSheet
local FFlagTrustedFriendStarEnabled = (require(Parent.SharedFlags)).FFlagTrustedFriendStarEnabled
local Text = Foundation.Text
local View = Foundation.View
local Icon = Foundation.Icon
local InputSize = Foundation.Enums.InputSize
local IconVariant = Foundation.Enums.IconVariant
local CircleI = BuilderIcons.Icon.CircleI
local useLocalization = Localization.Hooks.useLocalization

return function(a1)
    -- Line: 27
    -- upvalues: FFlagTrustedFriendStarEnabled (val), FFlagProfileAboutDetailsUseSheet (val), useLocalization (val)
    -- upvalues: TextKeys (val), React (val), View (val), Text (val), Icon (val), CircleI (val), InputSize (val)
    -- upvalues: IconVariant (val)
    -- types: a1: table
    local v1 = if not FFlagTrustedFriendStarEnabled then
        "text-heading-small"
    else
        if not FFlagProfileAboutDetailsUseSheet then
            "text-heading-small"
        else
            if not a1.isUserProfile then "text-heading-small" else "text-title-medium"

    if a1.joinDateTime and a1.joinDateTime ~= "" then
        local v2 = string.match(a1.joinDateTime, "^(%d%d%d%d)")

        if not v2 then
            return nil
        end

        local v3 = useLocalization({
            statistics = TextKeys.Statistics,
            joinedInYear = {TextKeys.JoinedInYear, year = v2},
        })

        return React.createElement(
            View,
            {tag = "col size-full-0 auto-y gap-small align-x-left", LayoutOrder = a1.layoutOrder},
            {
                Title = React.createElement(
                    Text,
                    {
                        LayoutOrder = 1,
                        tag = ("size-full-0 auto-y text-align-x-left %*"):format(v1),
                        Text = v3.statistics,
                    }
                ),
                Content = React.createElement(
                    View,
                    {
                        tag = "auto-xy size-0 row align-y-center gap-xsmall",
                        LayoutOrder = a1.layoutOrder,
                    },
                    {
                        Icon = React.createElement(
                            Icon,
                            {
                                LayoutOrder = 1,
                                name = CircleI,
                                size = InputSize.XSmall,
                                variant = IconVariant.Filled,
                            }
                        ),
                        Text = React.createElement(
                            Text,
                            {
                                LayoutOrder = 2,
                                tag = "auto-xy size-0 text-align-x-left text-body-medium",
                                Text = v3.joinedInYear,
                            }
                        ),
                    }
                ),
            }
        )
    end

    return nil
end