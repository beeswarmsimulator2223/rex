-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCards.SocialCards.Components.ExperienceInviteCard.JoinConfirmationDialog
-- Decompile time: 5.82 ms

local ContextActionService = game:GetService("ContextActionService")
local Parent = script:FindFirstAncestor("SocialCards").Parent
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local Foundation = require(Parent.Foundation)
local InputHandlers = require(Parent.InputHandlers)
local Localization = require(Parent.Localization)
local React = require(Parent.React)

require(Parent.ReactFocusNavigation)

local Dialog = Foundation.Dialog
local ButtonVariant = Foundation.Enums.ButtonVariant
local DialogSize = Foundation.Enums.DialogSize
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local useLocalization = Localization.Hooks.useLocalization
local u39 = {
    title = "Notifications.ToastNotifications.Title.LeavingExperience",
    body = "Notifications.ToastNotifications.Label.LeaveExperienceConfirmation",
}
local u40 = {
    title = "Notifications.ToastNotifications.Title.LeavingServer",
    body = "Notifications.ToastNotifications.Label.LeaveServerConfirmation",
}
local u41 = {cancel = "InGame.InspectMenu.Action.Cancel", confirm = "InGame.InspectMenu.Action.Confirm"}
local u42 = {}
u42[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack
u42[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack

return function(a1)
    -- Line: 48
    -- upvalues: useLocalization (val), u40 (val), u39 (val), u41 (val), React (val), ContextActionService (val)
    -- upvalues: FocusNavigationEventNameEnum (val), InputHandlers (val), ButtonVariant (val), useFocusRoot (val)
    -- upvalues: FocusNavigableSurfaceIdentifierEnum (val), u42 (val), Dialog (val), DialogSize (val)
    -- types: a1: table
    local v1 = useLocalization(if not a1.isSameExperience then u39 else u40)
    local v2 = useLocalization(u41)
    local onCancel = a1.onCancel
    local v3 = {onCancel}

    React.useEffect(
        function() -- Line: 55; upvalues: ContextActionService (upval), onCancel (val)
            local v1 = ContextActionService
            local Escape = Enum.KeyCode.Escape
            local ButtonB = Enum.KeyCode.ButtonB

            v1:BindCoreAction(
                "ExperienceInviteJoinConfirmationCloseOnBack",
                function(a1, a2) -- Line: 56; upvalues: onCancel (upval)
                    if a2 == Enum.UserInputState.Begin then
                        onCancel()
                    end

                    return Enum.ContextActionResult.Sink
                end,
                false,
                Escape,
                ButtonB
            )

            return function() -- Line: 62; upvalues: ContextActionService (upval)
                ContextActionService:UnbindCoreAction("ExperienceInviteJoinConfirmationCloseOnBack")
            end
        end,
        v3
    )

    return React.createElement(
        Dialog.Root,
        {
            disablePortal = false,
            hasBackdrop = true,
            testId = "InviteJoinConfirmation",
            ref = useFocusRoot({
                isAutoFocusRoot = true,
                surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
                eventMap = u42,
                eventHandlers = React.useMemo(
                    function()
                        -- Line: 68
                        -- upvalues: FocusNavigationEventNameEnum (upval), InputHandlers (upval), onCancel (val)
                        local v1 = {}
                        v1[FocusNavigationEventNameEnum.NavigateBack] = {
                            handler = InputHandlers.onRelease(function(a1) -- Line: 71; upvalues: onCancel (upval)
                                onCancel()
                                a1:cancel()
                            end),
                        }

                        return v1
                    end,
                    {onCancel}
                ),
            }),
            size = DialogSize.Small,
            onClose = onCancel,
        },
        {
            Title = React.createElement(
                Dialog.Title,
                {LayoutOrder = 1, text = v1.title}
            ),
            Content = React.createElement(
                Dialog.Content,
                {LayoutOrder = 2},
                {
                    Body = React.createElement(
                        Dialog.Text,
                        {Text = v1.body}
                    ),
                }
            ),
            Actions = React.createElement(
                Dialog.Actions,
                {
                    LayoutOrder = 3,
                    actions = {
                        {
                            text = v2.cancel,
                            variant = ButtonVariant.Standard,
                            onActivated = onCancel,
                        },
                        {
                            text = v2.confirm,
                            variant = ButtonVariant.Emphasis,
                            onActivated = a1.onConfirm,
                        },
                    },
                }
            ),
        }
    )
end