-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Gifting.Gifting.Components.GiftRejectConfirmation.GiftRejectConfirmationView
-- Decompile time: 1.83 ms

local Parent = script:FindFirstAncestor("Gifting").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Dialog = Foundation.Dialog
local ButtonVariant = Foundation.Enums.ButtonVariant
local DialogSize = Foundation.Enums.DialogSize
local Orientation = Foundation.Enums.Orientation

return React.memo(function(a1)
    -- Line: 26
    -- upvalues: ButtonVariant (val), React (val), Dialog (val), DialogSize (val), Orientation (val)
    -- types: a1: table
    if not a1.isOpen then
        return nil
    end

    return React.createElement(
        Dialog.Root,
        {
            hasBackdrop = true,
            disablePortal = false,
            testId = "GiftRejectConfirmationView",
            size = DialogSize.Small,
        },
        {
            Title = React.createElement(
                Dialog.Title,
                {text = a1.titleText}
            ),
            Content = React.createElement(
                Dialog.Content,
                {LayoutOrder = 1},
                {
                    Body = React.createElement(
                        Dialog.Text,
                        {Text = a1.bodyText}
                    ),
                }
            ),
            Actions = React.createElement(
                Dialog.Actions,
                {
                    LayoutOrder = 2,
                    orientation = Orientation.Horizontal,
                    actions = {
                        {
                            text = a1.rejectLabel,
                            variant = ButtonVariant.Alert,
                            isLoading = a1.isRejectLoading,
                            onActivated = a1.onReject,
                        },
                        {
                            text = a1.cancelLabel,
                            variant = ButtonVariant.Standard,
                            onActivated = a1.onCancel,
                        },
                    },
                }
            ),
        }
    )
end)