-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.StopAssistantResponseDialog
-- Decompile time: 5.00 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local Foundation = require(Parent.Foundation)
local InputHandlers = require(Parent.InputHandlers)
local React = require(Parent.React)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local Dialog = Foundation.Dialog
local ButtonVariant = Foundation.Enums.ButtonVariant
local DialogSize = Foundation.Enums.DialogSize
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local useDefaultFocusBehavior = ReactFocusNavigation.useDefaultFocusBehavior
local u38 = {}
u38[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack
u38[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack

return function(a1)
    -- Line: 32
    -- upvalues: useLocalization (val), LocalizationStrings (val), React (val), FocusNavigationEventNameEnum (val)
    -- upvalues: InputHandlers (val), useFocusRoot (val), FocusNavigableSurfaceIdentifierEnum (val), u38 (val)
    -- upvalues: useDefaultFocusBehavior (val), ButtonVariant (val), Dialog (val), DialogSize (val)
    -- types: a1: table
    local u11 = useLocalization({
        cancel = LocalizationStrings.CHAT_STOP_CONFIRMATION_CANCEL,
        description = LocalizationStrings.CHAT_STOP_CONFIRMATION_DESCRIPTION,
        stop = LocalizationStrings.CHAT_STOP_CONFIRMATION_ACTION,
        title = LocalizationStrings.CHAT_STOP_CONFIRMATION_TITLE,
    })
    local onCancel = a1.onCancel
    local v1 = {onCancel}
    local u27, v2 = useDefaultFocusBehavior(
        (useFocusRoot({
            isAutoFocusRoot = true,
            shouldRestoreFocus = false,
            surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
            eventMap = u38,
            eventHandlers = React.useMemo(
                function()
                    -- Line: 40
                    -- upvalues: FocusNavigationEventNameEnum (upval), InputHandlers (upval), onCancel (val)
                    local v1 = {}
                    v1[FocusNavigationEventNameEnum.NavigateBack] = {
                        handler = InputHandlers.onRelease(function(a1) -- Line: 44; upvalues: onCancel (upval)
                            onCancel()
                            a1:cancel()
                        end),
                    }

                    return v1
                end,
                v1
            ),
        }))
    )

    return React.createElement(
        Dialog.Root,
        {
            disablePortal = false,
            hasBackdrop = true,
            testId = "stop-assistant-response-dialog",
            ref = v2,
            size = DialogSize.Small,
        },
        {
            Title = React.createElement(
                Dialog.Title,
                {LayoutOrder = 1, text = u11.title}
            ),
            Content = React.createElement(
                Dialog.Content,
                {LayoutOrder = 2},
                {
                    Description = React.createElement(
                        Dialog.Text,
                        {Text = u11.description}
                    ),
                }
            ),
            Actions = React.createElement(
                Dialog.Actions,
                (React.useMemo(
                    function()
                        -- Line: 62
                        -- upvalues: u11 (val), ButtonVariant (upval), a1 (val), onCancel (val), u27 (val)
                        return {
                            LayoutOrder = 3,
                            actions = {
                                {
                                    text = u11.stop,
                                    variant = ButtonVariant.Alert,
                                    onActivated = a1.onConfirm,
                                },
                                {
                                    text = u11.cancel,
                                    variant = ButtonVariant.Standard,
                                    onActivated = onCancel,
                                    ref = u27,
                                },
                            },
                        }
                    end,
                    {u11.cancel, u11.stop, onCancel, a1.onConfirm, u27}
                ))
            ),
        }
    )
end