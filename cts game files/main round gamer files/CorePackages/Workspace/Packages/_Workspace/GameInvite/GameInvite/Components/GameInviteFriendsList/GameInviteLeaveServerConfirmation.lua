-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.Components.GameInviteFriendsList.GameInviteLeaveServerConfirmation
-- Decompile time: 2.53 ms

local Parent = script:FindFirstAncestor("GameInvite").Parent
local React = require(Parent.React)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local DeeplinkConfirmationModal = require(Parent.NotificationsCommon).DeeplinkConfirmationModal
local useGameInviteLeaveServerConfirmationViewModel = require(script.Parent.useGameInviteLeaveServerConfirmationViewModel)
local FocusRoot = FocusNavigationUtils.FocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local u24 = {}
u24[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack
u24[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack

return function(a1)
    -- Line: 22
    -- upvalues: useGameInviteLeaveServerConfirmationViewModel (val), React (val), FocusRoot (val)
    -- upvalues: FocusNavigableSurfaceIdentifierEnum (val), u24 (val), DeeplinkConfirmationModal (val)
    local v1 = useGameInviteLeaveServerConfirmationViewModel(a1)
    return React.createElement(
        FocusRoot,
        {
            isIsolated = true,
            isAutoFocusRoot = true,
            surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
            eventMap = u24,
            eventHandlers = v1.focusEventHandlers,
        },
        {
            Confirmation = React.createElement(
                DeeplinkConfirmationModal,
                {
                    closeCallback = v1.closeCallback,
                    titleKey = v1.titleKey,
                    bodyKey = v1.bodyKey,
                }
            ),
        }
    )
end