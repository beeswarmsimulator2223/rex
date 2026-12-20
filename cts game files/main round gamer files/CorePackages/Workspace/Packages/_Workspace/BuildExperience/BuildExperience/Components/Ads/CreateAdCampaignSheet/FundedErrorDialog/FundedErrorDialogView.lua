-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Ads.CreateAdCampaignSheet.FundedErrorDialog.FundedErrorDialogView
-- Decompile time: 2.61 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Dialog = Foundation.Dialog
local Icon = Foundation.Icon
local Text = Foundation.Text
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local ButtonVariant = Foundation.Enums.ButtonVariant
local DialogSize = Foundation.Enums.DialogSize
local IconName = Foundation.Enums.IconName

return function(a1)
    -- Line: 27
    -- upvalues: useTokens (val), ButtonVariant (val), React (val), Dialog (val), DialogSize (val), View (val)
    -- upvalues: Icon (val), IconName (val), Text (val)
    -- types: a1: table
    return React.createElement(
        Dialog.Root,
        {
            disablePortal = false,
            hasBackdrop = true,
            testId = "two-options-ad-campaign-funded-error-dialog",
            ref = a1.dialogRef,
            size = DialogSize.Medium,
            onClose = if not a1.isRetryPending then a1.onDismiss else nil,
        },
        {
            Title = React.createElement(
                Dialog.Title,
                {LayoutOrder = 1, text = a1.title}
            ),
            Content = React.createElement(
                Dialog.Content,
                {LayoutOrder = 2},
                {
                    Body = React.createElement(
                        View,
                        {tag = "col align-x-center gap-medium size-full-0 auto-y"},
                        {
                            Icon = React.createElement(
                                Icon,
                                {
                                    LayoutOrder = 1,
                                    tag = "content-emphasis",
                                    name = IconName.TriangleExclamation,
                                    size = (useTokens()).Size.Size_1200,
                                }
                            ),
                            Description = React.createElement(
                                Text,
                                {
                                    LayoutOrder = 2,
                                    tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-center content-default",
                                    Text = a1.description,
                                }
                            ),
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
                            text = a1.retryText,
                            variant = ButtonVariant.Emphasis,
                            isLoading = a1.isRetryPending,
                            onActivated = a1.onRetry,
                            ref = a1.retryRef,
                        },
                    },
                }
            ),
        }
    )
end