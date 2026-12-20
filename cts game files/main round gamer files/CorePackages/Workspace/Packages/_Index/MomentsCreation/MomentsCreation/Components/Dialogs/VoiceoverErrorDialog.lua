-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Components.Dialogs.VoiceoverErrorDialog
-- Decompile time: 1.57 ms

local Parent = script:FindFirstAncestor("MomentsCreation").Parent
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local Dialog = Foundation.Dialog
local useLocalization = Localization.Hooks.useLocalization

return function(a1)
    -- Line: 24
    -- upvalues: useLocalization (val), React (val), Dialog (val), Foundation (val)
    -- types: a1: table
    local v1 = useLocalization({
        title = "CommonUI.Messages.Response.SomethingWentWrong",
        tryAgain = "Feature.Moments.Action.TryAgain",
    })
    return React.createElement(
        Dialog.Root,
        {
            hasBackdrop = true,
            size = Foundation.Enums.DialogSize.Small,
            onClose = a1.onDismiss,
        },
        {
            DialogTitle = React.createElement(
                Dialog.Title,
                {LayoutOrder = 1, text = v1.title}
            ),
            DialogContent = React.createElement(
                Dialog.Content,
                {LayoutOrder = 2},
                {
                    DialogText = React.createElement(
                        Dialog.Text,
                        {Text = a1.message}
                    ),
                }
            ),
            DialogActions = React.createElement(
                Dialog.Actions,
                {
                    LayoutOrder = 3,
                    actions = {
                        {
                            text = v1.tryAgain,
                            variant = Foundation.Enums.ButtonVariant.Standard,
                            onActivated = a1.onTryAgain,
                        },
                    },
                }
            ),
        }
    )
end