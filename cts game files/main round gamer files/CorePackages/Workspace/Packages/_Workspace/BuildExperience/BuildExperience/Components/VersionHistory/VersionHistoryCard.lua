-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.VersionHistory.VersionHistoryCard
-- Decompile time: 3.74 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local Button = Foundation.Button
local Text = Foundation.Text
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local FillBehavior = Foundation.Enums.FillBehavior
local InputSize = Foundation.Enums.InputSize

return function(a1)
    -- Line: 27
    -- upvalues: useLocalization (val), LocalizationStrings (val), React (val), View (val), Text (val), Button (val)
    -- upvalues: InputSize (val), ButtonVariant (val), FillBehavior (val)
    -- types: a1: table
    local v1 = a1.testId or "version-history-card"
    return React.createElement(
        View,
        {
            tag = "size-full-0 auto-y stroke-standard stroke-default radius-large clip bg-surface-100",
            LayoutOrder = a1.layoutOrder,
            testId = v1,
        },
        {
            Content = React.createElement(
                View,
                {
                    LayoutOrder = 1,
                    tag = "col size-full-0 auto-y padding-x-large padding-bottom-large padding-top-medium",
                },
                {
                    Header = React.createElement(
                        View,
                        {
                            LayoutOrder = 1,
                            tag = "col align-x-left align-y-top gap-xxsmall size-full-0 auto-y",
                            testId = ("%*-header"):format(v1),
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
                    Slot = React.createElement(
                        View,
                        {LayoutOrder = 2, tag = "col gap-large size-full-0 auto-y"},
                        {
                            Description = React.createElement(
                                Text,
                                {
                                    LayoutOrder = 1,
                                    tag = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-emphasis",
                                    Text = a1.description,
                                    testId = ("%*-description"):format(v1),
                                }
                            ),
                            RestoreRow = React.createElement(
                                View,
                                {tag = "row size-full-0 auto-y", LayoutOrder = 2},
                                {
                                    Restore = React.createElement(
                                        Button,
                                        {
                                            text = (useLocalization({
                                                autosaved = LocalizationStrings.VERSION_HISTORY_AUTOSAVED,
                                                previouslyPublished = LocalizationStrings.VERSION_HISTORY_PREVIOUSLY_PUBLISHED,
                                                published = LocalizationStrings.VERSION_HISTORY_PUBLISHED,
                                                restore = LocalizationStrings.VERSION_HISTORY_RESTORE,
                                            })).restore,
                                            size = InputSize.Small,
                                            variant = ButtonVariant.Standard,
                                            fillBehavior = FillBehavior.Fill,
                                            isDisabled = a1.isRestoreDisabled,
                                            onActivated = React.useCallback(
                                                function() -- Line: 36; upvalues: a1 (val)
                                                    a1.onRestore()
                                                end,
                                                {a1.onRestore}
                                            ),
                                            testId = ("%*-restore"):format(v1),
                                        }
                                    ),
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end