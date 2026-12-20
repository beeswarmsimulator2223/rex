-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.List.Rows.CommentRow.CommentDeleteConfirmationDialog
-- Decompile time: 5.96 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local Foundation = require(Parent.Foundation)
local InputHandlers = require(Parent.InputHandlers)
local Localization = require(Parent.Localization)
local React = require(Parent.React)

require(Parent.ReactFocusNavigation)

local useLocalization = Localization.Hooks.useLocalization
local Dialog = Foundation.Dialog
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local u30 = {}
u30[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack
u30[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack
local u35 = {
    title = "Feature.Moments.Label.DeleteCommentTitle",
    body = "Feature.Moments.Label.DeleteCommentBody",
    delete = "Feature.Moments.Action.Delete",
    cancel = "Feature.Moments.Action.Cancel",
}

return function(a1)
    -- Line: 36
    -- upvalues: useLocalization (val), u35 (val), React (val), FocusNavigationEventNameEnum (val), InputHandlers (val)
    -- upvalues: useFocusRoot (val), FocusNavigableSurfaceIdentifierEnum (val), u30 (val), Dialog (val)
    -- upvalues: Foundation (val)
    -- types: a1: table
    local v1 = useLocalization(u35)
    local onCancel = a1.onCancel

    return React.createElement(
        Dialog.Root,
        {
            disablePortal = false,
            hasBackdrop = true,
            ref = useFocusRoot({
                isAutoFocusRoot = true,
                surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
                eventMap = u30,
                eventHandlers = React.useMemo(
                    function()
                        -- Line: 39
                        -- upvalues: FocusNavigationEventNameEnum (upval), InputHandlers (upval), onCancel (val)
                        local v1 = {}
                        v1[FocusNavigationEventNameEnum.NavigateBack] = {
                            handler = InputHandlers.onRelease(function(a1) -- Line: 42; upvalues: onCancel (upval)
                                onCancel()
                                a1:cancel()
                            end),
                        }

                        return v1
                    end,
                    {onCancel}
                ),
            }),
            size = Foundation.Enums.DialogSize.Medium,
            testId = ("moments-comment-delete-dialog-%*"):format(a1.commentId),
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
                            testId = ("moments-comment-delete-confirm-%*"):format(a1.commentId),
                        },
                        {
                            text = v1.cancel,
                            variant = Foundation.Enums.ButtonVariant.Standard,
                            onActivated = a1.onCancel,
                            testId = ("moments-comment-delete-cancel-%*"):format(a1.commentId),
                        },
                    },
                }
            ),
        }
    )
end