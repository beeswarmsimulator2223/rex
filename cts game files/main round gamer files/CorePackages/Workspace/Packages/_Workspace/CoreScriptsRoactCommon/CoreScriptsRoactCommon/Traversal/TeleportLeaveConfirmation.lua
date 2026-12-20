-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreScriptsRoactCommon.CoreScriptsRoactCommon.Traversal.TeleportLeaveConfirmation
-- Decompile time: 3.86 ms

local Parent = script:FindFirstAncestor("CoreScriptsRoactCommon").Parent
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local TeleportBack = require(script.Parent.TeleportBack)
local TraversalTelemetry = require(script.Parent.TraversalTelemetry)
local Dialog = Foundation.Dialog
local DialogSize = Foundation.Enums.DialogSize
local ButtonVariant = Foundation.Enums.ButtonVariant
local Orientation = Foundation.Enums.Orientation
local useLocalization = Localization.Hooks.useLocalization

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 40
        -- upvalues: useLocalization (val), React (val), TraversalTelemetry (val), TeleportBack (val), Dialog (val)
        -- upvalues: DialogSize (val), Orientation (val), ButtonVariant (val)
        -- types: a1: table
        local v1 = useLocalization({
            leaveHeader = "CoreScripts.InGameMenu.Traversal.LeaveHeader",
            leaveContinueAction = "CoreScripts.InGameMenu.Actions.Continue",
            leaveCancelAction = "CoreScripts.InGameMenu.Cancel",
            leaveBody = {"CoreScripts.InGameMenu.Traversal.LeaveBody", PREVIOUS_EXPERIENCE = a1.teleportName},
        })
        return React.createElement(
            Dialog.Root,
            {
                size = DialogSize.Small,
                onClose = function(a1_2) -- Line: 65; upvalues: TraversalTelemetry (upval), a1 (val)
                    TraversalTelemetry.sendTeleportConfirmationActions({event_type = "cancel", source = a1.source})

                    if a1.onClose then
                        a1.onClose(a1_2)
                    end
                end,
                hasBackdrop = if a1.hasBackdrop == nil then true else a1.hasBackdrop,
                ref = a2,
            },
            {
                DialogTitle = React.createElement(
                    Dialog.Title,
                    {testId = "--foundation-dialog--title", text = v1.leaveHeader}
                ),
                DialogContent = React.createElement(
                    Dialog.Content,
                    {LayoutOrder = 2},
                    {
                        DialogText = React.createElement(
                            Dialog.Text,
                            {Text = v1.leaveBody}
                        ),
                    }
                ),
                DialogActions = React.createElement(
                    Dialog.Actions,
                    {
                        LayoutOrder = 3,
                        orientation = Orientation.Vertical,
                        actions = {
                            {
                                testId = "--teleport-leave-continue",
                                text = v1.leaveContinueAction,
                                variant = ButtonVariant.Emphasis,
                                onActivated = React.useCallback(
                                    function()
                                        -- Line: 54
                                        -- upvalues: TraversalTelemetry (upval), a1 (val), TeleportBack (upval)
                                        TraversalTelemetry.sendTeleportConfirmationActions({event_type = "confirm", source = a1.source})
                                        TeleportBack(a1.placeId)
                                    end,
                                    {TeleportBack, a1.placeId}
                                ),
                            },
                            {
                                testId = "--teleport-leave-cancel",
                                text = v1.leaveCancelAction,
                                variant = ButtonVariant.Standard,
                                onActivated = function() -- Line: 105; upvalues: TraversalTelemetry (upval), a1 (val)
                                    TraversalTelemetry.sendTeleportConfirmationActions({event_type = "cancel", source = a1.source})
                                    a1.onCancel()
                                end,
                            },
                        },
                    }
                ),
            }
        )
    end)
)