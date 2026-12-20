-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.VersionTitleDescriptionPage.VersionTitleDescriptionPageView
-- Decompile time: 5.07 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local FFlagBuildExperienceTitleDescriptionSaveFooter = require(BuildExperience.Flags.FFlagBuildExperienceTitleDescriptionSaveFooter)
local OverflowMenuPageShell = require(BuildExperience.Components.BuildPillMenu.OverflowMenuPageShell)
local Button = Foundation.Button
local IconButton = Foundation.IconButton
local Text = Foundation.Text
local TextArea = Foundation.TextArea
local TextInput = Foundation.TextInput
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local IconName = Foundation.Enums.IconName
local InputSize = Foundation.Enums.InputSize

if FFlagBuildExperienceTitleDescriptionSaveFooter then
    return function(a1)
        -- Line: 111
        -- upvalues: useLocalization (val), LocalizationStrings (val), React (val), OverflowMenuPageShell (val)
        -- upvalues: View (val), TextInput (val), TextArea (val), Button (val), InputSize (val), ButtonVariant (val)
        -- types: a1: table
        local v1 = useLocalization({
            descriptionLabel = LocalizationStrings.TITLE_DESCRIPTION_DESCRIPTION_LABEL,
            save = LocalizationStrings.TITLE_DESCRIPTION_SAVE,
            titleLabel = LocalizationStrings.TITLE_DESCRIPTION_TITLE_LABEL,
            versionTitleDescription = LocalizationStrings.PUBLISH_VERSION_TITLE_DESCRIPTION,
        })

        if not a1.isReady then
            return nil
        end

        local v2 = a1.testId or "version-title-description-page"

        return React.createElement(
            OverflowMenuPageShell,
            {
                layoutOrder = a1.layoutOrder,
                title = v1.versionTitleDescription,
                onClose = a1.onBack,
                testId = v2,
                content = React.createElement(
                    View,
                    {tag = "col gap-xlarge size-full-0 auto-y padding-y-large"},
                    {
                        TitleInput = React.createElement(
                            TextInput,
                            {
                                LayoutOrder = 1,
                                label = v1.titleLabel,
                                text = a1.titleText,
                                width = UDim.new(1, 0),
                                onChanged = a1.onTitleChanged,
                                testId = ("%*-title-input"):format(v2),
                            }
                        ),
                        DescriptionInput = React.createElement(
                            TextArea,
                            {
                                LayoutOrder = 2,
                                numLines = 6,
                                label = v1.descriptionLabel,
                                text = a1.descriptionText,
                                width = UDim.new(1, 0),
                                onChanged = a1.onDescriptionChanged,
                                testId = ("%*-description-input"):format(v2),
                            }
                        ),
                        SaveRow = React.createElement(
                            View,
                            {
                                LayoutOrder = 3,
                                tag = "row align-x-right align-y-center size-full-0 auto-y",
                            },
                            {
                                Save = React.createElement(
                                    Button,
                                    {
                                        onActivated = a1.onSave,
                                        size = InputSize.Small,
                                        testId = ("%*-save"):format(v2),
                                        text = v1.save,
                                        variant = ButtonVariant.Emphasis,
                                        width = UDim.new(0.5, 0),
                                    }
                                ),
                            }
                        ),
                    }
                ),
            }
        )
    end
end

return function(a1)
    -- Line: 35
    -- upvalues: useLocalization (val), LocalizationStrings (val), React (val), View (val), IconButton (val)
    -- upvalues: IconName (val), InputSize (val), ButtonVariant (val), Text (val), TextInput (val), TextArea (val)
    -- types: a1: table
    local v1 = useLocalization({
        descriptionLabel = LocalizationStrings.TITLE_DESCRIPTION_DESCRIPTION_LABEL,
        titleLabel = LocalizationStrings.TITLE_DESCRIPTION_TITLE_LABEL,
        versionTitleDescription = LocalizationStrings.PUBLISH_VERSION_TITLE_DESCRIPTION,
    })
    local descriptionLabel = v1.descriptionLabel
    local titleLabel = v1.titleLabel
    local versionTitleDescription = v1.versionTitleDescription

    if not a1.isReady then
        return nil
    end

    local v2 = a1.testId or "version-title-description-page"

    return React.createElement(
        View,
        {
            LayoutOrder = a1.layoutOrder,
            tag = {
                ["composition-layout-detail"] = true,
                ["col align-x-center size-full bg-surface-0"] = true,
            },
            testId = v2,
        },
        {
            Header = React.createElement(
                View,
                {
                    LayoutOrder = 1,
                    tag = "composition-content-header row align-y-center gap-small size-full-0 auto-y padding-y-medium",
                    testId = ("%*-header"):format(v2),
                },
                {
                    Back = React.createElement(
                        IconButton,
                        {
                            LayoutOrder = 1,
                            isCircular = true,
                            icon = IconName.ArrowLargeLeft,
                            onActivated = a1.onBack,
                            size = InputSize.Medium,
                            variant = ButtonVariant.Utility,
                            testId = ("%*-back"):format(v2),
                        }
                    ),
                    Title = React.createElement(
                        Text,
                        {
                            LayoutOrder = 2,
                            tag = "fill auto-y text-heading-medium text-align-x-left text-truncate-end content-emphasis",
                            Text = versionTitleDescription,
                            testId = ("%*-title"):format(v2),
                        }
                    ),
                }
            ),
            Content = React.createElement(
                View,
                {
                    LayoutOrder = 2,
                    tag = "composition-content-body col gap-xlarge size-full-0 auto-y padding-y-large",
                    testId = ("%*-content-body"):format(v2),
                },
                {
                    TitleInput = React.createElement(
                        TextInput,
                        {
                            LayoutOrder = 1,
                            label = titleLabel,
                            text = a1.titleText,
                            width = UDim.new(1, 0),
                            onChanged = a1.onTitleChanged,
                            onFocusLost = a1.onFocusLost,
                            testId = ("%*-title-input"):format(v2),
                        }
                    ),
                    DescriptionInput = React.createElement(
                        TextArea,
                        {
                            LayoutOrder = 2,
                            numLines = 4,
                            label = descriptionLabel,
                            text = a1.descriptionText,
                            width = UDim.new(1, 0),
                            onChanged = a1.onDescriptionChanged,
                            onFocusLost = a1.onFocusLost,
                            testId = ("%*-description-input"):format(v2),
                        }
                    ),
                }
            ),
        }
    )
end