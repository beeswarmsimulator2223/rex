-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Components.CaptureService.CapturePermissionsPromptV2
-- Decompile time: 5.70 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local Button = Foundation.Button
local ButtonVariant = Foundation.Enums.ButtonVariant
local Dialog = Foundation.Dialog
local DialogSize = Foundation.Enums.DialogSize
local InputSize = Foundation.Enums.InputSize
local Text = Foundation.Text
local View = Foundation.View
local useAnalytics = require(Parent_2.Analytics.useAnalytics)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useLocalization = Localization.Hooks.useLocalization
local usePinInputStateWhileOpen = require(Parent_2.Hooks.usePinInputStateWhileOpen)
local EventNames = require(Parent_2.Analytics.EventNames)
local PermissionPromptFinished = require(Parent_2.Thunks.PermissionPromptFinished)
local FFlagCapturePermissionsPromptFreeMouse = require(Parent_2.Flags.FFlagCapturePermissionsPromptFreeMouse)

return function(a1)
    -- Line: 34
    -- upvalues: useAnalytics (val), useDispatch (val), useLocalization (val), usePinInputStateWhileOpen (val)
    -- upvalues: FFlagCapturePermissionsPromptFreeMouse (val), React (val), EventNames (val)
    -- upvalues: PermissionPromptFinished (val), Dialog (val), DialogSize (val), View (val), Text (val), Button (val)
    -- upvalues: ButtonVariant (val), InputSize (val)
    -- types: a1: table
    local u2 = useAnalytics()
    local u4 = useDispatch()
    local v1 = useLocalization({
        allow = "Feature.Captures.Action.Allow",
        allowAccessToCapturesBody = "Feature.Captures.Body.AllowAccessToCaptures",
        allowAccessToCapturesTitle = "Feature.Captures.Title.AllowAccessToCaptures",
        dontAllow = "Feature.Captures.Action.DontAllow",
    })

    usePinInputStateWhileOpen(FFlagCapturePermissionsPromptFreeMouse)

    React.useEffect(
        function() -- Line: 50; upvalues: u2 (val), EventNames (upval)
            u2.fireEvent(EventNames.CapturePermissionsPromptViewed)
        end,
        {}
    )

    return React.createElement(
        Dialog.Root,
        {size = DialogSize.Small},
        {
            ModalFix = if not FFlagCapturePermissionsPromptFreeMouse then
                nil
            else
                React.createElement(
                    "ImageButton",
                    {BackgroundTransparency = 1, Modal = true, Size = UDim2.new(0, 0, 0, 0)}
                ),
            DialogTitle = React.createElement(
                View,
                {
                    LayoutOrder = 1,
                    tag = "col align-x-center align-y-center auto-y gap-small size-full-0 margin-top-small",
                },
                {
                    DialogTitleText = React.createElement(
                        Text,
                        {
                            tag = "auto-xy text-heading-small text-wrap",
                            Text = v1.allowAccessToCapturesTitle,
                        }
                    ),
                }
            ),
            DialogContent = React.createElement(
                View,
                {
                    LayoutOrder = 2,
                    tag = "col align-x-center align-y-center auto-y gap-small size-full-0 margin-none",
                },
                {
                    DialogContentText = React.createElement(
                        Text,
                        {
                            LayoutOrder = 1,
                            tag = "auto-xy text-body-small text-wrap padding-bottom-xsmall",
                            Text = v1.allowAccessToCapturesBody,
                        }
                    ),
                    Buttons = React.createElement(
                        View,
                        {LayoutOrder = 2, tag = "row align-x-center align-y-center auto-xy gap-medium"},
                        {
                            AcceptButton = React.createElement(
                                Button,
                                {
                                    text = v1.allow,
                                    variant = ButtonVariant.Emphasis,
                                    onActivated = React.useCallback(
                                        function()
                                            -- Line: 54
                                            -- upvalues: u2 (val), EventNames (upval), u4 (val)
                                            -- upvalues: PermissionPromptFinished (upval), a1 (val)
                                            u2.fireEvent(EventNames.CapturePermissionsPromptAccepted)
                                            u4(PermissionPromptFinished(a1.promptId, true))
                                        end,
                                        {a1.promptId}
                                    ),
                                    size = InputSize.Small,
                                    width = UDim.new(0.45, 0),
                                }
                            ),
                            RejectButton = React.createElement(
                                Button,
                                {
                                    text = v1.dontAllow,
                                    variant = ButtonVariant.Standard,
                                    onActivated = React.useCallback(
                                        function()
                                            -- Line: 60
                                            -- upvalues: u2 (val), EventNames (upval), u4 (val)
                                            -- upvalues: PermissionPromptFinished (upval), a1 (val)
                                            u2.fireEvent(EventNames.CapturePermissionsPromptRejected)
                                            u4(PermissionPromptFinished(a1.promptId, false))
                                        end,
                                        {a1.promptId}
                                    ),
                                    size = InputSize.Small,
                                    width = UDim.new(0.45, 0),
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end