-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatDetails.ParticipantDialog.ParticipantDialogContainer
-- Decompile time: 22.39 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local BackHandlerContext = require(AppChat.Contexts.BackHandlerContext)
local EnumScreens = require(AppChat.EnumScreens)

require(AppChat.types)

local useAppPolicy = require(AppChat.Hooks.useAppPolicy)
local useIsExternalNavigationAvailable = require(AppChat.Hooks.useIsExternalNavigationAvailable)
local useDisplayOrderAboveFriendsChat = require(AppChat.App.useDisplayOrderAboveFriendsChat)
local Conversation = require(AppChat.Models.Conversation)
local Cryo = require(Parent.Cryo)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local InputHandlers = require(Parent.InputHandlers)
local NotificationModalsManager = require(Parent.NotificationModalsManager)
local React = require(Parent.React)

require(Parent.ReactFocusNavigation)

local SharedFlags = require(Parent.SharedFlags)
local useGetFriendshipStatus = require(Parent.FriendsHydrationReact).useGetFriendshipStatus
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local useNavigation = require(Parent.Navigation).useNavigation
local SocialCommon = require(Parent.SocialCommon)
local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)
local NetworkingFriends = require(AppChat.Http.NetworkingFriends)
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigableSurfaceWrapper = FocusNavigationUtils.FocusNavigableSurfaceWrapper
local AppFocusRoot = FocusNavigationUtils.AppFocusRoot
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local FFlagDisableBlockAndReport = SharedFlags.FFlagDisableBlockAndReport
local FFlagKeepSideSheetOpenBesideMenu = SharedFlags.FFlagKeepSideSheetOpenBesideMenu
local memo = React.memo
local GenericDialogType = require(script.Parent.Parent.Dialogs.GenericDialogType)
local ParticipantDialog = require(script.Parent.ParticipantDialog)
local PlayerContextualMenuWrapper = require(script.Parent.PlayerContextualMenuWrapper)
local useTrustedFriendAction = require(script.Parent.useTrustedFriendAction)
local connectAnalytics = require(AppChat.LegacyAnalytics.connectAnalytics)
local RoactChatAnalytics = require(AppChat.LegacyAnalytics.RoactChatAnalytics)
local createConversation = require(AppChat.Conversations.Thunks.createConversation)
local parseCreateConversationErrors = require(AppChat.Conversations.Thunks.parseCreateConversationErrors)
local ChatEntryPointNames = SocialCommon.Enums.ChatEntryPointNames
local EnteredChatFromEntryPoint = require(AppChat.Actions).EnteredChatFromEntryPoint
local Logger = require(script.Parent.Logger)
local Sources = SocialLuaAnalytics.Analytics.Enums.Sources
local u149 = {skipFetch = true}
local u150 = {
    showRemoveUserButton = false,
    isWideMode = false,
    viewProfileText = "Feature.Chat.Label.ViewProfile",
    chatText = "CommonUI.Features.Label.Chat",
    reportUserText = "Feature.Chat.Action.ReportUser",
    removeFromGroupText = "Feature.Chat.Action.RemoveFromGroup",
}

function u150.navigateToDialog() -- Line: 81
end

function u150.onDismiss() -- Line: 88
end

function ParticipantDialogContainer(a1)
    -- Line: 94
    -- upvalues: Cryo (val), u150 (val), React (val), BackHandlerContext (val), useNavigation (val), useDispatch (val)
    -- upvalues: useAppPolicy (val), useSelector (val), Conversation (val), useGetFriendshipStatus (val), u149 (val)
    -- upvalues: useLocalization (val), useIsExternalNavigationAvailable (val), EnumScreens (val)
    -- upvalues: useTrustedFriendAction (val), FFlagKeepSideSheetOpenBesideMenu (val)
    -- upvalues: useDisplayOrderAboveFriendsChat (val), FocusNavigationEventNameEnum (val), InputHandlers (val)
    -- upvalues: Logger (val), GenericDialogType (val), RoactChatAnalytics (val), NetworkingFriends (val)
    -- upvalues: NotificationModalsManager (val), Sources (val), EnteredChatFromEntryPoint (val)
    -- upvalues: ChatEntryPointNames (val), createConversation (val), parseCreateConversationErrors (val)
    -- upvalues: FFlagDisableBlockAndReport (val), AppFocusRoot (val), FocusNavigableSurfaceIdentifierEnum (val)
    -- upvalues: PlayerContextualMenuWrapper (val), FocusNavigableSurfaceWrapper (val), ParticipantDialog (val)
    -- types: a1: table
    local u6 = Cryo.Dictionary.join(u150, a1)
    local u10 = React.useContext(BackHandlerContext)
    local u14 = React.useRef(u6.onDismiss)
    u14.current = u6.onDismiss
    local v1 = {u10}

    React.useLayoutEffect(
        function() -- Line: 99; upvalues: u10 (val), u14 (val)
            return u10(function() -- Line: 100; upvalues: u14 (upval)
                u14.current()
            end)
        end,
        v1
    )

    local u23 = useNavigation()
    local u25 = useDispatch()
    local navigateToDialog = u6.navigateToDialog

    if not navigateToDialog then
        function navigateToDialog() -- Line: 107
        end
    end

    local v2 = useAppPolicy(function(a1) -- Line: 109
        return a1.getChatViewProfileOption()
    end)
    local v3 = useSelector(function(a1) -- Line: 113; upvalues: u6 (val), Conversation (upval)
        local ChatAppReducer = a1.ChatAppReducer and a1.ChatAppReducer.Conversations
        local v1 = ChatAppReducer and ChatAppReducer[u6.conversationId]

        return v1 and v1.conversationType == Conversation.Type.MULTI_USER_CONVERSATION
    end)
    local participantId = u6.participantId
    local v4 = (useGetFriendshipStatus(participantId, if not v3 then u149 else nil))
        == Enum.FriendStatus.Friend
    local u62 = useLocalization({
        chatUnavailableWithUser = "Feature.Chat.Message.ChatUnavailableWithUser",
        networkErrorText = "Feature.Toast.NetworkingError.SomethingIsWrong",
        viewProfileText = u6.viewProfileText,
        chatText = u6.chatText,
        reportUserText = u6.reportUserText,
        removeFromGroupText = u6.removeFromGroupText,
    })
    local v5 = useIsExternalNavigationAvailable({EnumScreens.ViewUserProfile})[EnumScreens.ViewUserProfile]
    local u73 = useTrustedFriendAction(u6.participantId)
    local action = u73.action
    local refetch = u73.refetch
    local u79 = if not FFlagKeepSideSheetOpenBesideMenu then nil else useDisplayOrderAboveFriendsChat()
    local isDisabled = if action == nil then false else action.isDisabled
    local actionText = u73.actionText
    local useMemo = React.useMemo
    local v6 = {u6.onDismiss}
    local v7 = useMemo(
        function() -- Line: 154; upvalues: FocusNavigationEventNameEnum (upval), InputHandlers (upval), u6 (val)
            local v1 = {}
            v1[FocusNavigationEventNameEnum.NavigateBack] = {
                handler = InputHandlers.onRelease(function(a1) -- Line: 157; upvalues: u6 (upval)
                    u6.onDismiss()
                    a1:cancel()
                end),
            }

            return v1
        end,
        v6
    )
    local useCallback = React.useCallback
    local v8 = {u6.onDismiss, navigateToDialog}
    local v9 = useCallback(
        function(a1, a2)
            -- Line: 165
            -- upvalues: Logger (upval), u6 (val), navigateToDialog (val), GenericDialogType (upval)
            Logger:info("User activated removeFromGroup | userId: {}, conversationId: {}", a1, a2)
            u6.onDismiss()

            navigateToDialog(
                GenericDialogType.RemoveUserDialog,
                {conversationId = a2, participantId = a1}
            )
        end,
        v8
    )
    local useCallback_2 = React.useCallback
    local v10 = {u23, u6.analytics, u6.onDismiss}
    v6 = useCallback_2(
        function(a1)
            -- Line: 174
            -- upvalues: u23 (val), EnumScreens (upval), Logger (upval), u6 (val), RoactChatAnalytics (upval)
            local v1 = (u23.getScreenProps(
                "navigateToLuaAppPages",
                {}
            ))[EnumScreens.ViewUserProfile]

            if not v1 then
                Logger:warning("UserProfile page was not set in navigateToLuaAppPages screenProps")
                return
            end

            Logger:info("Navigate To UserProfile from {screen}")

            if u6.analytics then
                u6.analytics:navigate(RoactChatAnalytics.NavigationEvents.ChatDetailsProfile)
            end

            u6.onDismiss()

            v1(
                a1,
                {}
            )
        end,
        v10
    )
    local useCallback_3 = React.useCallback
    local v11 = {action, u73, u6.participantId, u6.onDismiss, u25, refetch, u23, u79}
    v8 = useCallback_3(
        function()
            -- Line: 191
            -- upvalues: action (val), u6 (val), u25 (val), NetworkingFriends (upval), refetch (val)
            -- upvalues: NotificationModalsManager (upval), u73 (val), u79 (val), Logger (upval), u23 (val)
            -- upvalues: EnumScreens (upval), Sources (upval)
            local v1

            if action == nil then
                return
            end

            if action.actionType == "RemoveTrustedConnection" then
                u6.onDismiss()

                ;((u25((NetworkingFriends.RemoveTC.API(u6.participantId)))):andThen(function()
                    -- Line: 199
                    -- upvalues: refetch (upval), NotificationModalsManager (upval), u73 (upval), u79 (upval)
                    refetch()

                    NotificationModalsManager.SetUIBloxToast(
                        {
                            sequenceNumber = DateTime.now().UnixTimestamp,
                            toastTitle = u73.toastText,
                        },
                        u79
                    )
                end)):catch(function(a1) -- Line: 206; upvalues: Logger (upval), u6 (upval)
                    Logger:warning("Error removing trusted connection for userId {}: {}", u6.participantId, (tostring(a1)))
                end)

                return
            end

            local modalVariantOverride = action.modalVariantOverride
            u6.onDismiss()

            if action.actionType == "AddIncomingTrustedConnection" then
                v1 = {userId = u6.participantId, onRequestAccepted = refetch}
                u23.navigate(EnumScreens.TrustedConnectionsUpsell, v1)

                return
            end

            v1 = {
                userId = u6.participantId,
                source = Sources.ChatDetails,
                modalVariantOverride = modalVariantOverride,
                onRequestSent = refetch,
            }
            u23.navigate(EnumScreens.TrustedConnectionsUpsell, v1)
        end,
        v11
    )
    local useCallback_4 = React.useCallback
    local v12 = {u25, u23, u6.onDismiss, u62}
    v10 = useCallback_4(
        function(a1)
            -- Line: 247
            -- upvalues: Logger (upval), u25 (val), EnteredChatFromEntryPoint (upval), ChatEntryPointNames (upval)
            -- upvalues: u6 (val), createConversation (upval), u23 (val), EnumScreens (upval)
            -- upvalues: parseCreateConversationErrors (upval), u62 (val)
            Logger:info("User activated openChat | userId: {}", a1)
            u25(EnteredChatFromEntryPoint(ChatEntryPointNames.ChatDetailsParticipantDialog))
            u6.onDismiss()

            ;((u25(
                (createConversation(
                    "one_to_one",
                    {(tostring(a1))}
                ))
            )):andThen(function(a1) -- Line: 252; upvalues: u23 (upval), EnumScreens (upval)
                u23.navigate(
                    EnumScreens.ChatConversation,
                    {conversationId = a1.id}
                )
            end)):catch(function(a1_2)
                -- Line: 257
                -- upvalues: Logger (upval), a1 (val), parseCreateConversationErrors (upval), u62 (upval), u23 (upval)
                -- upvalues: EnumScreens (upval)
                Logger:warning("Error creating 1:1 conversation for userId {}: {}", a1, (tostring(a1_2)))

                local chatUnavailableWithUser = if parseCreateConversationErrors(a1_2)
                    ~= "participant_chat_disabled" then
                    u62.networkErrorText
                else
                    u62.chatUnavailableWithUser
                u23.navigate(
                    EnumScreens.RoactChatToast,
                    {toastProps = {toastContent = {toastTitle = chatUnavailableWithUser}}}
                )
            end)
        end,
        v12
    )
    local useCallback_5 = React.useCallback
    local v13 = {u23, u6.onDismiss}
    v11 = useCallback_5(
        function(a1, a2) -- Line: 279; upvalues: u6 (val), u23 (val), EnumScreens (upval)
            u6.onDismiss()

            u23.navigate(
                EnumScreens.AppChatReportAbuse,
                {participantId = a1, conversationId = a2}
            )
        end,
        v13
    )
    local useCallback_6 = React.useCallback
    local v14 = {u23, u6.onDismiss}
    v12 = useCallback_6(
        function(a1, a2)
            -- Line: 287
            -- upvalues: u23 (val), EnumScreens (upval), u6 (val), FFlagDisableBlockAndReport (upval)
            u6.onDismiss()

            u23.navigate(
                EnumScreens.BlockingModal,
                {
                    navProps = {
                        userId = a1,
                        openReportUser = function() -- Line: 288; upvalues: u23 (upval), EnumScreens (upval), a1 (val), a2 (val)
                            u23.pop()

                            u23.navigate(
                                EnumScreens.AppChatReportAbuse,
                                {participantId = a1, conversationId = a2}
                            )
                        end,
                        disableReportOption = FFlagDisableBlockAndReport,
                    },
                }
            )
        end,
        v14
    )
    v13 = Cryo.Dictionary.join(
        u6,
        u62,
        {
            showViewProfileButton = v2,
            showChatButton = if not v3 then false else not not v4,
            showTrustedFriendButton = v5 and action ~= nil,
            trustedFriendText = actionText,
            isTrustedFriendButtonDisabled = isDisabled,
            openViewProfile = v6,
            openTrustedFriend = v8,
            openChat = v10,
            openReportUser = v11,
            openRemoveUserDialog = v9,
        }
    )

    if not v5 then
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
                        openRemoveUserDialog = v9,
                        removeFromGroupText = u62.removeFromGroupText,
                        openReportUser = v11,
                        showRemoveUserButton = u6.showRemoveUserButton,
                        openBlockingModal = if not u6.openBlockingModal then v12 else u6.openBlockingModal,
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
        {React.createElement(ParticipantDialog, v13)}
    )
end

ParticipantDialogContainer = connectAnalytics(function(a1) -- Line: 352
    return {analytics = a1}
end)(ParticipantDialogContainer)

return memo(ParticipantDialogContainer)