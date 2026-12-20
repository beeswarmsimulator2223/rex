-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.DuplicateAvatarDialog.DuplicateAvatarDialogView
-- Decompile time: 1.02 ms

local Parent = script:FindFirstAncestor("AvatarWorkshop").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Dialog = Foundation.Dialog
local ButtonVariant = Foundation.Enums.ButtonVariant
local DialogSize = Foundation.Enums.DialogSize
local Orientation = Foundation.Enums.Orientation

return function(a1)
    -- Line: 24
    -- upvalues: Orientation (val), ButtonVariant (val), React (val), Dialog (val), DialogSize (val)
    -- types: a1: table
    return React.createElement(
        Dialog.Root,
        {
            disablePortal = false,
            hasBackdrop = true,
            testId = "avatar-workshop-duplicate-avatar-dialog",
            size = DialogSize.Small,
            onClose = a1.onCancel,
        },
        {
            DialogTitle = React.createElement(
                Dialog.Title,
                {text = a1.title}
            ),
            DialogContent = React.createElement(
                Dialog.Content,
                nil,
                {
                    DialogText = React.createElement(
                        Dialog.Text,
                        {Text = a1.body}
                    ),
                }
            ),
            DialogActions = React.createElement(
                Dialog.Actions,
                {
                    LayoutOrder = 1,
                    orientation = Orientation.Vertical,
                    actions = {
                        {
                            text = a1.addText,
                            variant = ButtonVariant.Emphasis,
                            onActivated = a1.onConfirm,
                        },
                        {
                            text = a1.cancelText,
                            variant = ButtonVariant.Standard,
                            onActivated = a1.onCancel,
                        },
                    },
                }
            ),
        }
    )
end