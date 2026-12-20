-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.PinAvatar.PinAvatarView
-- Decompile time: 12.64 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local AddAvatarFirstDialog = require(AvatarWorkshop.Components.AddAvatarFirstDialog.AddAvatarFirstDialog)
local ButtonVariant = Foundation.Enums.ButtonVariant
local Dialog = Foundation.Dialog
local DialogSize = Foundation.Enums.DialogSize
local IconName = Foundation.Enums.IconName
local IconVariant = Foundation.Enums.IconVariant
local InputSize = Foundation.Enums.InputSize
local Orientation = Foundation.Enums.Orientation

local function ConfirmDialog(a1)
    -- Line: 44
    -- upvalues: Orientation (val), ButtonVariant (val), React (val), Dialog (val), DialogSize (val)
    -- types: a1: table
    local onCancel = a1.onCancel
    return React.createElement(
        Dialog.Root,
        {
            disablePortal = false,
            hasBackdrop = true,
            size = DialogSize.Small,
            onClose = onCancel,
        },
        {
            DialogTitle = React.createElement(
                Dialog.Title,
                {text = a1.confirmTitle}
            ),
            DialogContent = React.createElement(
                Dialog.Content,
                nil,
                {
                    DialogText = React.createElement(
                        Dialog.Text,
                        {Text = a1.confirmBody}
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
                            text = a1.confirmText,
                            variant = ButtonVariant.Emphasis,
                            onActivated = a1.onConfirm,
                        },
                        {
                            text = a1.cancelText,
                            variant = ButtonVariant.Standard,
                            onActivated = onCancel,
                        },
                    },
                }
            ),
        }
    )
end

return function(a1)
    -- Line: 82
    -- upvalues: React (val), Foundation (val), IconName (val), IconVariant (val), InputSize (val), ButtonVariant (val)
    -- upvalues: ConfirmDialog (val), AddAvatarFirstDialog (val)
    -- types: a1: table
    local v1
    local createElement = React.createElement
    local View = Foundation.View
    local v2 = {}

    if not a1.isPinVisible then
        v1 = nil
    else
        local createElement_2 = React.createElement
        local IconButton = Foundation.IconButton
        local v3 = {testId = "--avatar-workshop-pin-avatar-button"}
        local v4 = {name = IconName.Pin}
        local Filled = if not a1.isPinned then IconVariant.Regular else IconVariant.Filled
        v4.variant = Filled
        v3.icon = v4
        v3.isDisabled = a1.isPinDisabled
        v3.size = InputSize.Medium
        v3.variant = ButtonVariant.Standard
        v3.onActivated = a1.onPinActivated
        v1 = createElement_2(IconButton, v3)
    end

    v2.PinButton = v1
    v2.ConfirmDialog = if not a1.isConfirmOpen then
        nil
    else
        React.createElement(ConfirmDialog, a1)
    v2.AddAvatarFirstDialog = if not a1.isAddFirstOpen then
        nil
    else
        React.createElement(
            AddAvatarFirstDialog,
            {
                gameName = a1.addFirstGameName,
                onConfirm = a1.onAddFirstConfirm,
                onCancel = a1.onAddFirstCancel,
            }
        )

    return createElement(
        View,
        {tag = "auto-xy"},
        v2
    )
end