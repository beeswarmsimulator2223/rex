-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.VersionHistory.LatestVersionCard.LatestVersionCardView
-- Decompile time: 3.51 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Button = Foundation.Button
local Text = Foundation.Text
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local FillBehavior = Foundation.Enums.FillBehavior
local IconName = Foundation.Enums.IconName
local InputSize = Foundation.Enums.InputSize

return function(a1)
    -- Line: 30
    -- upvalues: React (val), View (val), Text (val), Button (val), IconName (val), InputSize (val), ButtonVariant (val)
    -- upvalues: FillBehavior (val)
    -- types: a1: table
    local v1 = a1.testId or "LatestVersionCardView"
    return React.createElement(
        View,
        {
            tag = "col gap-large size-full-0 auto-y padding-x-large padding-bottom-large padding-top-medium radius-large clip bg-shift-200",
            LayoutOrder = a1.layoutOrder,
            testId = v1,
        },
        {
            Content = React.createElement(
                View,
                {
                    LayoutOrder = 1,
                    tag = "col gap-xxsmall size-full-0 auto-y",
                    testId = ("%*-content"):format(v1),
                },
                {
                    Eyebrow = React.createElement(
                        View,
                        {
                            LayoutOrder = 1,
                            tag = "col align-x-left align-y-top gap-xxsmall size-full-0 auto-y",
                            testId = ("%*-eyebrow"):format(v1),
                        },
                        {
                            Version = React.createElement(
                                Text,
                                {
                                    LayoutOrder = 1,
                                    tag = "size-full-0 auto-y text-caption-medium text-align-x-left content-muted",
                                    Text = a1.versionLabel,
                                    testId = ("%*-version"):format(v1),
                                }
                            ),
                            Title = React.createElement(
                                Text,
                                {
                                    LayoutOrder = 2,
                                    tag = "size-full-0 auto-y text-title-medium text-wrap text-align-x-left content-emphasis",
                                    Text = a1.title,
                                    testId = ("%*-title"):format(v1),
                                }
                            ),
                        }
                    ),
                    Description = React.createElement(
                        Text,
                        {
                            LayoutOrder = 2,
                            tag = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-emphasis",
                            Text = a1.description,
                            testId = ("%*-description"):format(v1),
                        }
                    ),
                }
            ),
            Actions = React.createElement(
                View,
                {
                    LayoutOrder = 2,
                    tag = "row gap-small size-full-0 auto-y",
                    testId = ("%*-actions"):format(v1),
                },
                {
                    Playtest = React.createElement(
                        Button,
                        {
                            LayoutOrder = 1,
                            text = a1.playtestText,
                            icon = IconName.PlaySmall,
                            size = InputSize.Small,
                            variant = ButtonVariant.SoftEmphasis,
                            fillBehavior = FillBehavior.Fill,
                            isDisabled = a1.isPlaytestDisabled,
                            onActivated = a1.onPlaytestActivated,
                            testId = ("%*-playtest"):format(v1),
                        }
                    ),
                    Publish = React.createElement(
                        Button,
                        {
                            LayoutOrder = 2,
                            text = a1.publishText,
                            size = InputSize.Small,
                            variant = ButtonVariant.Standard,
                            fillBehavior = FillBehavior.Fill,
                            isDisabled = a1.isPublishDisabled,
                            onActivated = a1.onPublishActivated,
                            testId = ("%*-publish"):format(v1),
                        }
                    ),
                }
            ),
        }
    )
end