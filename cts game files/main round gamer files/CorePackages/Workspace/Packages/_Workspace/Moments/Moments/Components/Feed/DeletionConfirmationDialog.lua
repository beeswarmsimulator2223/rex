-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.DeletionConfirmationDialog
-- Decompile time: 2.36 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local Dialog = Foundation.Dialog
local useLocalization = Localization.Hooks.useLocalization
local u18 = {
    title = "Feature.Moments.Label.DeleteMomentTitle",
    body = "Feature.Moments.Label.DeleteMomentBody",
    delete = "Feature.Moments.Action.Delete",
    cancel = "Feature.Moments.Action.Cancel",
}

return function(a1)
    -- Line: 24
    -- upvalues: useLocalization (val), u18 (val), React (val), Dialog (val), Foundation (val)
    -- types: a1: table
    local v1 = useLocalization(u18)
    return React.createElement(
        Dialog.Root,
        {
            disablePortal = false,
            hasBackdrop = true,
            size = Foundation.Enums.DialogSize.Medium,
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
                        {Text = v1.body}
                    ),
                }
            ),
            DialogActions = React.createElement(
                Dialog.Actions,
                {
                    LayoutOrder = 3,
                    actions = {
                        {
                            text = v1.delete,
                            variant = Foundation.Enums.ButtonVariant.Emphasis,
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