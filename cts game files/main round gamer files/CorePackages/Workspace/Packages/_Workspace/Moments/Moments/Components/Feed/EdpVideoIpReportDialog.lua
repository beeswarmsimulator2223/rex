-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.EdpVideoIpReportDialog
-- Decompile time: 4.01 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local Foundation = require(Parent.Foundation)
local InputHandlers = require(Parent.InputHandlers)
local Localization = require(Parent.Localization)
local React = require(Parent.React)

require(Parent.ReactFocusNavigation)

local Dialog = Foundation.Dialog
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local useLocalization = Localization.Hooks.useLocalization
local u30 = {}
u30[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack
u30[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack
local u35 = {
    continue = "Feature.Moments.Action.Continue",
    cancel = "Feature.Moments.Action.Cancel",
    dialogTitle = "Feature.Moments.Title.EDPMomentIPReportInstructions",
    dialogBody = "Feature.Moments.Body.EDPMomentIPReportInstructions",
}

return function(a1)
    -- Line: 35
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
            testId = "moments-edp-video-ip-report-dialog",
            ref = useFocusRoot({
                isAutoFocusRoot = true,
                surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
                eventMap = u30,
                eventHandlers = React.useMemo(
                    function()
                        -- Line: 38
                        -- upvalues: FocusNavigationEventNameEnum (upval), InputHandlers (upval), onCancel (val)
                        local v1 = {}
                        v1[FocusNavigationEventNameEnum.NavigateBack] = {
                            handler = InputHandlers.onRelease(function(a1) -- Line: 41; upvalues: onCancel (upval)
                                onCancel()
                                a1:cancel()
                            end),
                        }

                        return v1
                    end,
                    {onCancel}
                ),
            }),
            onClose = a1.onCancel,
            size = Foundation.Enums.DialogSize.Medium,
        },
        {
            DialogTitle = React.createElement(
                Dialog.Title,
                {LayoutOrder = 1, text = v1.dialogTitle}
            ),
            DialogContent = React.createElement(
                Dialog.Content,
                {LayoutOrder = 2},
                {
                    DialogText = React.createElement(
                        Dialog.Text,
                        {Text = v1.dialogBody}
                    ),
                }
            ),
            DialogActions = React.createElement(
                Dialog.Actions,
                {
                    LayoutOrder = 3,
                    actions = {
                        {
                            testId = "moments-edp-video-ip-report-continue",
                            text = v1.continue,
                            variant = Foundation.Enums.ButtonVariant.Emphasis,
                            onActivated = a1.onContinue,
                        },
                        {
                            testId = "moments-edp-video-ip-report-cancel",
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