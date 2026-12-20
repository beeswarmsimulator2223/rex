-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.AddAvatarDialog.AddAvatarDialogView
-- Decompile time: 16.12 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local AvatarPreviewContainer = require(AvatarWorkshop.Components.AvatarPreview.AvatarPreviewContainer)

require(AvatarWorkshop.Components.AvatarPreview.useAvatarPreviewViewModel)

local Dialog = Foundation.Dialog
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local DialogSize = Foundation.Enums.DialogSize
local Orientation = Foundation.Enums.Orientation

return function(a1)
    -- Line: 41
    -- upvalues: React (val), View (val), Foundation (val), AvatarPreviewContainer (val), Orientation (val)
    -- upvalues: ButtonVariant (val), Dialog (val), DialogSize (val)
    -- types: a1: table
    return React.createElement(
        Dialog.Root,
        {
            disablePortal = false,
            hasBackdrop = true,
            testId = "avatar-workshop-add-avatar-dialog",
            size = DialogSize.Small,
            onClose = a1.onCancel,
        },
        {
            DialogTitle = React.createElement(
                Dialog.Title,
                {text = a1.titleText}
            ),
            DialogContent = React.createElement(
                Dialog.Content,
                nil,
                {
                    DialogText = React.createElement(
                        Dialog.Text,
                        {LayoutOrder = 1, Text = a1.bodyText}
                    ),
                    Preview = React.createElement(
                        View,
                        {
                            tag = "size-full-0 radius-medium clip bg-shift-200",
                            LayoutOrder = 2,
                            testId = "avatar-workshop-add-avatar-dialog-preview",
                            aspectRatio = {
                                AspectRatio = 1,
                                AspectType = Enum.AspectType.ScaleWithParentSize,
                                DominantAxis = Enum.DominantAxis.Width,
                            },
                        },
                        {
                            Preview = if a1.previewProps ~= nil then
                                if a1.previewProps == nil then
                                    React.createElement(
                                        View,
                                        {
                                            tag = "row align-x-center align-y-center size-full",
                                            testId = "avatar-workshop-add-avatar-dialog-preview-loading",
                                        },
                                        {
                                            Loading = React.createElement(Foundation.Loading),
                                        }
                                    )
                                else
                                    if not a1.hasPreviewFailed then
                                        React.createElement(AvatarPreviewContainer, a1.previewProps)
                                    else
                                        React.createElement(
                                            View,
                                            {tag = "size-full padding-medium"},
                                            {
                                                ErrorState = React.createElement(
                                                    Foundation.Empty,
                                                    {testId = "avatar-workshop-add-avatar-dialog-preview-failed", text = a1.previewFailedText, button = {text = a1.tryAgainText, onActivated = a1.onRetryPreview}}
                                                ),
                                            }
                                        )
                            else
                                if a1.hasLoadFailed then
                                    React.createElement(
                                        View,
                                        {tag = "size-full padding-medium"},
                                        {
                                            ErrorState = React.createElement(
                                                Foundation.Empty,
                                                {testId = "avatar-workshop-add-avatar-dialog-load-failed", text = a1.previewFailedText, button = {text = a1.tryAgainText, onActivated = a1.onRetryLoad}}
                                            ),
                                        }
                                    )
                                else
                                    if a1.previewProps == nil then
                                        React.createElement(
                                            View,
                                            {
                                                tag = "row align-x-center align-y-center size-full",
                                                testId = "avatar-workshop-add-avatar-dialog-preview-loading",
                                            },
                                            {
                                                Loading = React.createElement(Foundation.Loading),
                                            }
                                        )
                                    else
                                        if not a1.hasPreviewFailed then
                                            React.createElement(AvatarPreviewContainer, a1.previewProps)
                                        else
                                            React.createElement(
                                                View,
                                                {tag = "size-full padding-medium"},
                                                {ErrorState = React.createElement(
                                                    Foundation.Empty,
                                                    {testId = "avatar-workshop-add-avatar-dialog-preview-failed", text = a1.previewFailedText, button = {text = a1.tryAgainText, onActivated = a1.onRetryPreview}}
                                                )}
                                            ),
                        }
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