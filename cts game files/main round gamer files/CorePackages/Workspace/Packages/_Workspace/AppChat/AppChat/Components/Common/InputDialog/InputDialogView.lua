-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.Common.InputDialog.InputDialogView
-- Decompile time: 2.68 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Dialog = Foundation.Dialog
local Text = Foundation.Text
local TextInput = Foundation.TextInput
local ButtonVariant = Foundation.Enums.ButtonVariant
local DialogSize = Foundation.Enums.DialogSize

return function(a1)
    -- Line: 32
    -- upvalues: React (val), Dialog (val), DialogSize (val), TextInput (val), Text (val), ButtonVariant (val)
    -- types: a1: table
    return React.createElement(
        Dialog.Root,
        {
            disablePortal = false,
            hasBackdrop = true,
            testId = "InputDialogView",
            ref = a1.dialogRef,
            size = DialogSize.Small,
        },
        {
            Title = React.createElement(
                Dialog.Title,
                {LayoutOrder = 1, text = a1.titleText or ""}
            ),
            Content = React.createElement(
                Dialog.Content,
                {LayoutOrder = 2},
                {
                    Input = React.createElement(
                        TextInput,
                        {
                            LayoutOrder = 1,
                            label = "",
                            testId = "InputDialogView--input",
                            text = a1.text,
                            placeholder = a1.placeholderText,
                            hint = a1.counterText,
                            hasError = a1.isOverLimit,
                            onChanged = a1.onTextChanged,
                            width = UDim.new(1, 0),
                        }
                    ),
                    Warning = if not a1.warningText then
                        nil
                    else
                        React.createElement(
                            Text,
                            {
                                LayoutOrder = 2,
                                tag = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-alert",
                                testId = "InputDialogView--warning",
                                Text = a1.warningText,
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
                            text = a1.cancelText,
                            variant = ButtonVariant.Standard,
                            onActivated = a1.onCancel,
                            isDisabled = a1.isLoading,
                        },
                        {
                            text = a1.confirmText,
                            variant = ButtonVariant.Emphasis,
                            onActivated = a1.onConfirm,
                            isDisabled = a1.isOverLimit,
                            isLoading = a1.isLoading,
                        },
                    },
                }
            ),
        }
    )
end