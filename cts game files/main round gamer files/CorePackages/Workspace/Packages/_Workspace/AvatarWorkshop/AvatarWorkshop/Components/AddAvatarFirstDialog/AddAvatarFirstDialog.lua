-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.AddAvatarFirstDialog.AddAvatarFirstDialog
-- Decompile time: 3.23 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local useLocalization = Localization.Hooks.useLocalization
local escapeRichText = require(AvatarWorkshop.Utils.escapeRichText)
local Dialog = Foundation.Dialog
local ButtonVariant = Foundation.Enums.ButtonVariant
local DialogSize = Foundation.Enums.DialogSize
local Orientation = Foundation.Enums.Orientation

return function(a1)
    -- Line: 25
    -- upvalues: useLocalization (val), escapeRichText (val), Orientation (val), ButtonVariant (val), React (val)
    -- upvalues: Dialog (val), DialogSize (val)
    -- types: a1: table
    local v1 = useLocalization({
        title = "Feature.AvatarWorkshop.Heading.AddAvatarFirst",
        add = "Feature.AvatarWorkshop.Action.AddAvatar",
        cancel = "CommonUI.Controls.Action.Cancel",
        body = {
            "Feature.AvatarWorkshop.Description.AddAvatarFirst",
            gameName = escapeRichText(a1.gameName),
        },
    })
    return React.createElement(
        Dialog.Root,
        {
            disablePortal = false,
            hasBackdrop = true,
            testId = "avatar-workshop-add-avatar-first-dialog",
            size = DialogSize.Small,
            onClose = a1.onCancel,
        },
        {
            DialogTitle = React.createElement(
                Dialog.Title,
                {text = v1.title}
            ),
            DialogContent = React.createElement(
                Dialog.Content,
                nil,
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
                    LayoutOrder = 1,
                    orientation = Orientation.Vertical,
                    actions = {
                        {
                            text = v1.add,
                            variant = ButtonVariant.Emphasis,
                            onActivated = a1.onConfirm,
                        },
                        {
                            text = v1.cancel,
                            variant = ButtonVariant.Standard,
                            onActivated = a1.onCancel,
                        },
                    },
                }
            ),
        }
    )
end