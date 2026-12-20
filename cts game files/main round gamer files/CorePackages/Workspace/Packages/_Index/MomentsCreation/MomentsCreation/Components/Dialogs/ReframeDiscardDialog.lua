-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Components.Dialogs.ReframeDiscardDialog
-- Decompile time: 2.56 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local Foundation = require(Parent.Foundation)
local InputHandlers = require(Parent.InputHandlers)
local React = require(Parent.React)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local useCreationFlowStrings = require(MomentsCreation.Hooks.useCreationFlowStrings)
local Dialog = Foundation.Dialog
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local useDefaultFocusBehavior = ReactFocusNavigation.useDefaultFocusBehavior
local u30 = {}
u30[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack
u30[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack

return function(a1)
    -- Line: 39
    -- upvalues: useCreationFlowStrings (val), React (val), FocusNavigationEventNameEnum (val), InputHandlers (val)
    -- upvalues: useFocusRoot (val), FocusNavigableSurfaceIdentifierEnum (val), u30 (val), useDefaultFocusBehavior (val)
    -- upvalues: Foundation (val), Dialog (val)
    -- types: a1: table
    local v1
    local v2 = useCreationFlowStrings()
    local onCancel = a1.onCancel
    local v3 = {onCancel}
    v3, v1 = useDefaultFocusBehavior(
        (useFocusRoot({
            isAutoFocusRoot = true,
            shouldRestoreFocus = false,
            surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
            eventMap = u30,
            eventHandlers = React.useMemo(
                function()
                    -- Line: 43
                    -- upvalues: FocusNavigationEventNameEnum (upval), InputHandlers (upval), onCancel (val)
                    local v1 = {}
                    v1[FocusNavigationEventNameEnum.NavigateBack] = {
                        handler = InputHandlers.onRelease(function(a1) -- Line: 46; upvalues: onCancel (upval)
                            onCancel()
                            a1:cancel()
                        end),
                    }

                    return v1
                end,
                v3
            ),
        }))
    )

    return React.createElement(
        Dialog.Root,
        {hasBackdrop = true, ref = v1, size = Foundation.Enums.DialogSize.Small},
        {
            DialogTitle = React.createElement(
                Dialog.Title,
                {LayoutOrder = 1, text = v2.ReframeDiscardTitle}
            ),
            DialogContent = React.createElement(
                Dialog.Content,
                {LayoutOrder = 2},
                {
                    DialogText = React.createElement(
                        Dialog.Text,
                        {Text = v2.ReframeDiscardBody}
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
                            text = v2.GeneralCtaLeave,
                            variant = Foundation.Enums.ButtonVariant.Emphasis,
                            onActivated = a1.onConfirm,
                        },
                        {
                            text = v2.GeneralCtaCancel,
                            variant = Foundation.Enums.ButtonVariant.Standard,
                            onActivated = onCancel,
                            ref = v3,
                        },
                    },
                }
            ),
        }
    )
end