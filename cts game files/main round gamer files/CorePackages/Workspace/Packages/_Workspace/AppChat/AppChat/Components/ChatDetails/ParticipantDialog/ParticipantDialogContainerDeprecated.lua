-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatDetails.ParticipantDialog.ParticipantDialogContainerDeprecated
-- Decompile time: 6.89 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local EnumScreens = require(AppChat.EnumScreens)

require(AppChat.types)

local useAppPolicy = require(AppChat.Hooks.useAppPolicy)
local useIsExternalNavigationAvailable = require(AppChat.Hooks.useIsExternalNavigationAvailable)
local Conversation = require(AppChat.Models.Conversation)
local Cryo = require(Parent.Cryo)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local InputHandlers = require(Parent.InputHandlers)
local React = require(Parent.React)

require(Parent.ReactFocusNavigation)

local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigableSurfaceWrapper = FocusNavigationUtils.FocusNavigableSurfaceWrapper
local AppFocusRoot = FocusNavigationUtils.AppFocusRoot
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local useGetFriendshipStatus = require(Parent.FriendsHydrationReact).useGetFriendshipStatus
local memo = React.memo
local ParticipantDialogDeprecated = require(script.Parent.ParticipantDialogDeprecated)
local PlayerContextualMenuWrapper = require(script.Parent.PlayerContextualMenuWrapper)
local u69 = {
    showRemoveUserButton = false,
    isWideMode = false,
    viewProfileText = "Feature.Chat.Label.ViewProfile",
    chatText = "CommonUI.Features.Label.Chat",
    reportUserText = "Feature.Chat.Action.ReportUser",
    removeFromGroupText = "Feature.Chat.Action.RemoveFromGroup",
    cancelText = "Feature.Chat.Action.Cancel",
}

function u69.onDismiss() -- Line: 67
end

local u71 = {skipFetch = true}

function ParticipantDialogContainerDeprecated(a1)
    -- Line: 73
    -- upvalues: Cryo (val), u69 (val), useAppPolicy (val), useSelector (val), Conversation (val)
    -- upvalues: useGetFriendshipStatus (val), u71 (val), useLocalization (val), useIsExternalNavigationAvailable (val)
    -- upvalues: EnumScreens (val), React (val), FocusNavigationEventNameEnum (val), InputHandlers (val)
    -- upvalues: AppFocusRoot (val), FocusNavigableSurfaceIdentifierEnum (val), PlayerContextualMenuWrapper (val)
    -- upvalues: FocusNavigableSurfaceWrapper (val), ParticipantDialogDeprecated (val)
    -- types: a1: table
    local u6 = Cryo.Dictionary.join(u69, a1)
    local v1 = useAppPolicy(function(a1) -- Line: 75
        return a1.getChatViewProfileOption()
    end)
    local v2 = useSelector(function(a1) -- Line: 79; upvalues: u6 (val), Conversation (upval)
        local ChatAppReducer = a1.ChatAppReducer and a1.ChatAppReducer.Conversations
        local v1 = ChatAppReducer and ChatAppReducer[u6.conversationId]

        return v1 and v1.conversationType == Conversation.Type.MULTI_USER_CONVERSATION
    end)
    local participantId = u6.participantId
    local v3 = (useGetFriendshipStatus(participantId, if not v2 then u71 else nil))
        == Enum.FriendStatus.Friend
    local v4 = useLocalization({
        viewProfileText = u6.viewProfileText,
        chatText = u6.chatText,
        reportUserText = u6.reportUserText,
        removeFromGroupText = u6.removeFromGroupText,
        cancelText = u6.cancelText,
    })
    local v5 = useIsExternalNavigationAvailable({EnumScreens.ViewUserProfile})
    local useMemo = React.useMemo
    local v6 = {u6.onDismiss}
    local v7 = useMemo(
        function() -- Line: 106; upvalues: FocusNavigationEventNameEnum (upval), InputHandlers (upval), u6 (val)
            local v1 = {}
            v1[FocusNavigationEventNameEnum.NavigateBack] = {
                handler = InputHandlers.onRelease(function(a1) -- Line: 109; upvalues: u6 (upval)
                    u6.onDismiss()
                    a1:cancel()
                end),
            }

            return v1
        end,
        v6
    )
    local v8 = Cryo.Dictionary.join(
        u6,
        v4,
        {
            showViewProfileButton = v1,
            showChatButton = if not v2 then false else not not v3,
            isWideMode = u6.isWideMode,
        }
    )

    if not v5[EnumScreens.ViewUserProfile] then
        return React.createElement(
            AppFocusRoot,
            {
                isAutoFocusRoot = true,
                isFocusable = true,
                isIsolated = true,
                shouldRestoreFocus = false,
                customEventHandlers = v7,
                surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
            },
            {
                React.createElement(
                    PlayerContextualMenuWrapper,
                    {
                        conversationId = u6.conversationId,
                        participantId = u6.participantId,
                        onDismiss = u6.onDismiss,
                        openRemoveUserDialog = u6.openRemoveUserDialog,
                        removeFromGroupText = v4.removeFromGroupText,
                        openReportUser = u6.openReportUser,
                        showRemoveUserButton = u6.showRemoveUserButton,
                        openBlockingModal = u6.openBlockingModal,
                    }
                ),
            }
        )
    end

    return React.createElement(
        FocusNavigableSurfaceWrapper,
        {
            isAutoFocusRoot = true,
            isFocusable = true,
            isIsolated = true,
            customEventHandlers = v7,
            surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
        },
        {React.createElement(ParticipantDialogDeprecated, v8)}
    )
end

return memo(ParticipantDialogContainerDeprecated)