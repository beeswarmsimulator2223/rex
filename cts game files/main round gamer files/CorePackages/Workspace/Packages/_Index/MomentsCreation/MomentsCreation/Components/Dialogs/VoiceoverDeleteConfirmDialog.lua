-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Components.Dialogs.VoiceoverDeleteConfirmDialog
-- Decompile time: 1.56 ms

local Parent = script:FindFirstAncestor("MomentsCreation").Parent
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local Dialog = Foundation.Dialog
local useLocalization = Localization.Hooks.useLocalization

return function(a1)
    -- Line: 21
    -- upvalues: useLocalization (val), React (val), Dialog (val), Foundation (val)
    -- types: a1: table
    local v1 = useLocalization({
        title = "Feature.Moments.Label.DeleteVoiceoverTitle",
        body = "Feature.Moments.Label.DeleteVoiceoverBody",
        delete = "Feature.Moments.Action.Delete",
        cancel = "Feature.Moments.Action.Cancel",
    })
    return React.createElement(
        Dialog.Root,
        {hasBackdrop = true, size = Foundation.Enums.DialogSize.Small},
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
                        {Text = v1.body}
                    ),
                }
            ),
            DialogActions = React.createElement(
                Dialog.Actions,
                {
                    LayoutOrder = 3,
                    orientation = Foundation.Enums.Orientation.Vertical,
                    actions = {
                        {
                            text = v1.delete,
                            variant = Foundation.Enums.ButtonVariant.Alert,
                            onActivated = a1.onConfirm,
                        },
                        {
                            text = v1.cancel,
                            variant = Foundation.Enums.ButtonVariant.Standard,
                            onActivated = a1.onCancel,
                        },
                    },
                }
            ),
        }
    )
end