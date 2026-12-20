-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.BuildEligibilityDialog
-- Decompile time: 4.28 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local useBuildPageEligibility = require(BuildExperience.useBuildPageEligibility)
local ButtonVariant = Foundation.Enums.ButtonVariant
local Dialog = Foundation.Dialog
local DialogSize = Foundation.Enums.DialogSize

return function(a1)
    -- Line: 21
    -- upvalues: useLocalization (val), LocalizationStrings (val), useBuildPageEligibility (val), React (val)
    -- upvalues: Dialog (val), DialogSize (val), ButtonVariant (val)
    -- types: a1: table
    local v1
    local v2 = useLocalization({
        dialogAction = LocalizationStrings.BUILD_ELIGIBILITY_DIALOG_ACTION,
        errorDescription = LocalizationStrings.BUILD_ELIGIBILITY_ERROR_DESCRIPTION,
        errorTitle = LocalizationStrings.BUILD_ELIGIBILITY_ERROR_TITLE,
        ineligibleDescription = LocalizationStrings.BUILD_ELIGIBILITY_INELIGIBLE_DESCRIPTION,
        ineligibleTitle = LocalizationStrings.BUILD_ELIGIBILITY_INELIGIBLE_TITLE,
    })

    return React.createElement(
        Dialog.Root,
        {testId = "build-eligibility-dialog", size = DialogSize.Small},
        {
            Title = React.createElement(
                Dialog.Title,
                {
                    LayoutOrder = 1,
                    text = if not (a1.variant == useBuildPageEligibility.Status.Ineligible) then
                        v2.errorTitle
                    else
                        v2.ineligibleTitle,
                }
            ),
            Content = React.createElement(
                Dialog.Content,
                {LayoutOrder = 2},
                {
                    Description = React.createElement(
                        Dialog.Text,
                        {
                            Text = if not v1 then v2.errorDescription else v2.ineligibleDescription,
                        }
                    ),
                }
            ),
            Actions = React.createElement(
                Dialog.Actions,
                {
                    LayoutOrder = 3,
                    actions = {
                        {
                            text = v2.dialogAction,
                            variant = ButtonVariant.Emphasis,
                            onActivated = a1.onDismiss,
                        },
                    },
                }
            ),
        }
    )
end