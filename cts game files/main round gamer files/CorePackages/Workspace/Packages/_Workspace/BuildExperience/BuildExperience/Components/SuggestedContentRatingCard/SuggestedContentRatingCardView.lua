-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.SuggestedContentRatingCard.SuggestedContentRatingCardView
-- Decompile time: 2.01 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local Button = Foundation.Button
local Icon = Foundation.Icon
local Text = Foundation.Text
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local FillBehavior = Foundation.Enums.FillBehavior
local IconName = Foundation.Enums.IconName
local InputSize = Foundation.Enums.InputSize

return function(a1)
    -- Line: 26
    -- upvalues: useLocalization (val), LocalizationStrings (val), Foundation (val), React (val), View (val), Icon (val)
    -- upvalues: IconName (val), Text (val), Button (val), InputSize (val), ButtonVariant (val), FillBehavior (val)
    -- types: a1: table
    local v1 = useLocalization({
        accept = LocalizationStrings.PUBLISH_SUGGESTED_RATING_ACCEPT,
        body = LocalizationStrings.PUBLISH_SUGGESTED_RATING_BODY,
        title = {LocalizationStrings.PUBLISH_SUGGESTED_RATING_TITLE, displayName = a1.displayName},
    })
    return React.createElement(
        View,
        {
            tag = "col gap-large size-full-0 auto-y padding-large stroke-standard stroke-default radius-large",
            testId = "SuggestedContentRatingCard",
            LayoutOrder = a1.layoutOrder,
        },
        {
            Content = React.createElement(
                View,
                {LayoutOrder = 1, tag = "col gap-xxsmall size-full-0 auto-y"},
                {
                    Title = React.createElement(
                        View,
                        {LayoutOrder = 1, tag = "row align-y-center gap-small size-full-0 auto-y"},
                        {
                            Icon = React.createElement(
                                Icon,
                                {
                                    LayoutOrder = 1,
                                    name = IconName.Megaphone,
                                    style = (Foundation.Hooks.useTokens()).Color.Content.Emphasis,
                                }
                            ),
                            Label = React.createElement(
                                Text,
                                {
                                    LayoutOrder = 2,
                                    tag = "fill auto-y text-title-medium text-wrap text-align-x-left content-emphasis",
                                    Text = v1.title,
                                }
                            ),
                        }
                    ),
                    Body = React.createElement(
                        Text,
                        {
                            LayoutOrder = 2,
                            tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-emphasis",
                            Text = v1.body,
                        }
                    ),
                }
            ),
            Actions = React.createElement(
                View,
                {LayoutOrder = 2, tag = "row size-full-0 auto-y"},
                {
                    Accept = React.createElement(
                        Button,
                        {
                            testId = "SuggestedContentRatingCard.Accept",
                            text = v1.accept,
                            size = InputSize.Small,
                            variant = ButtonVariant.SoftEmphasis,
                            fillBehavior = FillBehavior.Fill,
                            isLoading = a1.isAccepting,
                            onActivated = a1.onAccept,
                        }
                    ),
                }
            ),
        }
    )
end