-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthSignup.AuthSignup.Components.SignUpExitModal
-- Decompile time: 4.59 ms

local Parent = script:FindFirstAncestor("AuthSignup").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local AuthAnalytics = require(Parent.AuthAnalytics)
local authModalShown = AuthAnalytics.Events.authModalShown
local authButtonClick = AuthAnalytics.Events.authButtonClick
local EventStreamConstants = AuthAnalytics.EventStreamConstants
local InputSize = Foundation.Enums.InputSize
local Dialog = Foundation.Dialog
local DialogSize = Foundation.Enums.DialogSize
local ButtonVariant = Foundation.Enums.ButtonVariant
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useFocusGuiObject = ReactFocusNavigation.useFocusGuiObject
local FocusNavigationEventNameEnum = require(Parent.FocusNavigationUtils).FocusNavigationEventNameEnum
local InputHandlers = require(Parent.InputHandlers)
local u43 = {}
u43[Enum.KeyCode.ButtonA] = FocusNavigationEventNameEnum.Confirm
u43[Enum.KeyCode.Return] = FocusNavigationEventNameEnum.Confirm

local function useFocusNavigationBindings(a1)
    -- Line: 29
    -- upvalues: ReactFocusNavigation (val), u43 (val), React (val), FocusNavigationEventNameEnum (val)
    -- upvalues: InputHandlers (val)
    return ReactFocusNavigation.useEventHandlerMap(
        React.useMemo(
            function() -- Line: 31; upvalues: FocusNavigationEventNameEnum (upval), InputHandlers (upval)
                local v1 = {}
                v1[FocusNavigationEventNameEnum.Confirm] = {
                    handler = InputHandlers.onRelease(function() -- Line: 34
                    end),
                }

                return v1
            end,
            {}
        ),
        (ReactFocusNavigation.useEventMap(u43, a1))
    )
end

return function(a1)
    -- Line: 46
    -- upvalues: useLocalization (val), useFocusGuiObject (val), React (val), useFocusNavigationBindings (val)
    -- upvalues: authModalShown (val), EventStreamConstants (val), authButtonClick (val), Dialog (val), DialogSize (val)
    -- upvalues: Foundation (val), ButtonVariant (val), InputSize (val)
    -- types: a1: table
    local v1 = useLocalization({
        cancel = "Authentication.SignUp.Action.Cancel",
        confirm = "Authentication.SignUp.Action.ExitModalLeave",
        title = "Authentication.SignUp.Label.ExitModalTitle",
        subtitle = "Authentication.SignUp.Label.ExitModalSubtitle",
    })
    local u5 = useFocusGuiObject()
    local u9 = React.useRef(nil)
    local v2 = useFocusNavigationBindings(nil)

    React.useEffect(
        function() -- Line: 58; upvalues: u5 (val), u9 (val), authModalShown (upval), EventStreamConstants (upval)
            u5(u9.current)
            authModalShown(EventStreamConstants.Context.SignUpExitModal, EventStreamConstants.State.Success)
        end,
        {}
    )

    return React.createElement(
        Dialog.Root,
        {hasBackdrop = true, size = DialogSize.Small, ref = v2},
        {
            DialogTitle = React.createElement(
                Dialog.Title,
                {text = v1.title}
            ),
            DialogContent = React.createElement(
                Dialog.Content,
                {},
                {
                    DialogView = React.createElement(
                        Foundation.View,
                        {tag = "col fill auto-xy items-start gap-medium"},
                        {
                            DialogText = React.createElement(
                                Dialog.Text,
                                {LayoutOrder = 1, Text = v1.subtitle}
                            ),
                            PrimaryButton = React.createElement(
                                Foundation.Button,
                                {
                                    LayoutOrder = 2,
                                    text = v1.confirm,
                                    variant = ButtonVariant.Alert,
                                    size = InputSize.Small,
                                    width = UDim.new(1, 0),
                                    TextTruncate = Enum.TextTruncate.None,
                                    onActivated = React.useCallback(
                                        function()
                                            -- Line: 63
                                            -- upvalues: authButtonClick (upval), EventStreamConstants (upval), a1 (val)
                                            authButtonClick(EventStreamConstants.Context.SignUpExitModal, EventStreamConstants.Button.SignUpExitModalLeave)
                                            a1.onConfirm()
                                        end,
                                        {a1.onConfirm}
                                    ),
                                }
                            ),
                            SecondaryButton = React.createElement(
                                Foundation.Button,
                                {
                                    LayoutOrder = 3,
                                    text = v1.cancel,
                                    variant = ButtonVariant.Standard,
                                    size = InputSize.Small,
                                    width = UDim.new(1, 0),
                                    TextTruncate = Enum.TextTruncate.None,
                                    onActivated = React.useCallback(
                                        function()
                                            -- Line: 71
                                            -- upvalues: authButtonClick (upval), EventStreamConstants (upval), a1 (val)
                                            authButtonClick(EventStreamConstants.Context.SignUpExitModal, EventStreamConstants.Button.SignUpExitModalCancel)
                                            a1.onClose()
                                        end,
                                        {a1.onClose}
                                    ),
                                    ref = u9,
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end