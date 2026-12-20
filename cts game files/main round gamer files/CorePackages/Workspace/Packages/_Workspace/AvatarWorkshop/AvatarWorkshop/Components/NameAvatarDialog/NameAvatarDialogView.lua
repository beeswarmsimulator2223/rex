-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.NameAvatarDialog.NameAvatarDialogView
-- Decompile time: 5.58 ms

local Parent = script:FindFirstAncestor("AvatarWorkshop").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Dialog = Foundation.Dialog
local TextInput = Foundation.TextInput
local ButtonVariant = Foundation.Enums.ButtonVariant
local DialogSize = Foundation.Enums.DialogSize
local InputSize = Foundation.Enums.InputSize
local Orientation = Foundation.Enums.Orientation

return function(a1)
    -- Line: 31
    -- upvalues: ButtonVariant (val), Orientation (val), React (val), Dialog (val), DialogSize (val), TextInput (val)
    -- upvalues: InputSize (val)
    -- types: a1: table
    return React.createElement(
        Dialog.Root,
        {
            disablePortal = false,
            hasBackdrop = true,
            testId = "avatar-workshop-name-avatar-dialog",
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
                    NameInput = React.createElement(
                        TextInput,
                        {
                            label = "",
                            testId = "avatar-workshop-name-avatar-dialog-name-input",
                            text = a1.name,
                            size = InputSize.Medium,
                            width = UDim.new(1, 0),
                            hasError = a1.hasNameError,
                            hint = a1.nameHint,
                            onChanged = a1.onNameChanged,
                            onReturnPressed = a1.onConfirm,
                        }
                    ),
                }
            ),
            DialogActions = React.createElement(
                Dialog.Actions,
                {
                    LayoutOrder = 1,
                    actions = {
                        {
                            text = a1.addText,
                            variant = ButtonVariant.Emphasis,
                            isDisabled = not a1.canConfirm,
                            onActivated = a1.onConfirm,
                        },
                        {
                            text = a1.cancelText,
                            variant = ButtonVariant.Standard,
                            onActivated = a1.onCancel,
                        },
                    },
                    orientation = Orientation.Vertical,
                }
            ),
        }
    )
end