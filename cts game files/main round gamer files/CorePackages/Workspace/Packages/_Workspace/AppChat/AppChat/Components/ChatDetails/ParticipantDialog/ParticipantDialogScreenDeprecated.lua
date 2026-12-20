-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatDetails.ParticipantDialog.ParticipantDialogScreenDeprecated
-- Decompile time: 10.88 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local EnumScreens = require(AppChat.EnumScreens)
local React = require(Parent.React)
local RoactRodux = require(Parent.RoactRodux)
local SocialCommon = require(Parent.SocialCommon)
local GenericDialogType = require(script.Parent.Parent.Dialogs.GenericDialogType)
local Logger = require(script.Parent.Logger)
local ParticipantDialogContainerDeprecated = require(script.Parent.ParticipantDialogContainerDeprecated)
local connectAnalytics = require(AppChat.LegacyAnalytics.connectAnalytics)
local RoactChatAnalytics = require(AppChat.LegacyAnalytics.RoactChatAnalytics)
local createConversation = require(AppChat.Conversations.Thunks.createConversation)
local parseCreateConversationErrors = require(AppChat.Conversations.Thunks.parseCreateConversationErrors)
local ChatEntryPointNames = SocialCommon.Enums.ChatEntryPointNames
local EnteredChatFromEntryPoint = require(AppChat.Actions).EnteredChatFromEntryPoint
local FFlagDisableBlockAndReport = (require(Parent.SharedFlags)).FFlagDisableBlockAndReport
local v1 = React.PureComponent:extend("ParticipantDialogScreenDeprecated")
v1.defaultProps = {}

function v1.init(a1)
    -- Line: 31
    -- upvalues: Logger (val), GenericDialogType (val), EnumScreens (val), RoactChatAnalytics (val)
    -- upvalues: EnteredChatFromEntryPoint (val), ChatEntryPointNames (val), createConversation (val)
    -- upvalues: parseCreateConversationErrors (val), FFlagDisableBlockAndReport (val)
    function a1.onDismiss() -- Line: 32; upvalues: a1 (val)
        a1.props.navigation.goBack()
    end

    function a1.openRemoveUserDialog(a1_2, a2)
        -- Line: 35
        -- upvalues: Logger (upval), a1 (val), GenericDialogType (upval)
        Logger:info("User activated removeFromGroup | userId: {}, conversationId: {}", a1_2, a2)

        a1.props.navigation.replace(
            GenericDialogType.RemoveUserDialog,
            {conversationId = a2, participantId = a1_2}
        )
    end

    function a1.openViewProfile(a1_2)
        -- Line: 43
        -- upvalues: a1 (val), EnumScreens (upval), Logger (upval), RoactChatAnalytics (upval)
        local v1 = (a1.props.navigation.getScreenProps(
            "navigateToLuaAppPages",
            {}
        ))[EnumScreens.ViewUserProfile]

        if not v1 then
            Logger:warning("UserProfile page was not set in navigateToLuaAppPages screenProps")
            return
        end

        Logger:info("Navigate To UserProfile from {screen}")
        a1.props.analytics:navigate(RoactChatAnalytics.NavigationEvents.ChatDetailsProfile)

        v1(
            a1_2,
            {}
        )
    end

    function a1.openChat(a1_2)
        -- Line: 55
        -- upvalues: Logger (upval), a1 (val), EnteredChatFromEntryPoint (upval), ChatEntryPointNames (upval)
        -- upvalues: createConversation (upval), EnumScreens (upval), parseCreateConversationErrors (upval)
        Logger:info("User activated openChat | userId: {}", a1_2)
        a1.props.dispatch(EnteredChatFromEntryPoint(ChatEntryPointNames.ChatDetailsParticipantDialog))
        a1.props.navigation.goBack()

        ;((a1.props.dispatch(
            (createConversation(
                "one_to_one",
                {(tostring(a1_2))}
            ))
        )):andThen(function(a1_2) -- Line: 61; upvalues: a1 (upval), EnumScreens (upval)
            a1.props.navigation.navigate(
                EnumScreens.ChatConversation,
                {conversationId = a1_2.id}
            )
        end)):catch(function(a1_3)
            -- Line: 66
            -- upvalues: Logger (upval), a1_2 (val), parseCreateConversationErrors (upval), a1 (upval)
            -- upvalues: EnumScreens (upval)
            Logger:warning("Error creating 1:1 conversation for userId {}: {}", a1_2, (tostring(a1_3)))

            local v1 = if parseCreateConversationErrors(a1_3) ~= "participant_chat_disabled" then
                "Feature.Toast.NetworkingError.SomethingIsWrong"
            else
                "Feature.Chat.Message.PartyUnavailableWithUser"
            a1.props.navigation.navigate(
                EnumScreens.RoactChatToast,
                {toastProps = {toastContent = {toastTitle = v1}}}
            )
        end)
    end

    function a1.openReportUser(a1_2, a2) -- Line: 81; upvalues: a1 (val), EnumScreens (upval)
        a1.props.navigation.replace(
            EnumScreens.AppChatReportAbuse,
            {participantId = a1_2, conversationId = a2}
        )
    end

    function a1.openBlockingModal(a1_2, a2)
        -- Line: 88
        -- upvalues: a1 (val), EnumScreens (upval), FFlagDisableBlockAndReport (upval)
        a1.props.navigation.replace(
            EnumScreens.BlockingModal,
            {
                navProps = {
                    userId = a1_2,
                    openReportUser = function() -- Line: 89; upvalues: a1 (upval), EnumScreens (upval), a1_2 (val), a2 (val)
                        a1.props.navigation.pop()

                        a1.props.navigation.navigate(
                            EnumScreens.AppChatReportAbuse,
                            {participantId = a1_2, conversationId = a2}
                        )
                    end,
                    disableReportOption = FFlagDisableBlockAndReport,
                },
            }
        )
    end
end

function v1.render(a1) -- Line: 107; upvalues: Logger (val), React (val), ParticipantDialogContainerDeprecated (val)
    local navigation = a1.props.navigation
    assert(type(navigation) ~= "nil", "ParticipantDialogScreenDeprecated should be wrapped with navigation")

    local v1 = navigation.getParam("conversationId", nil)
    local v2 = navigation.getParam("participantId", nil)
    local v3 = navigation.getParam("showRemoveUserButton", false)
    local v4 = navigation.getScreenProps("wideMode", false)

    if v1 ~= nil and v2 ~= nil then
        return React.createElement(
            ParticipantDialogContainerDeprecated,
            {
                conversationId = v1,
                participantId = v2,
                showRemoveUserButton = v3,
                isWideMode = v4,
                onDismiss = a1.onDismiss,
                openRemoveUserDialog = a1.openRemoveUserDialog,
                openReportUser = a1.openReportUser,
                openViewProfile = a1.openViewProfile,
                openChat = a1.openChat,
                openBlockingModal = a1.openBlockingModal,
            }
        )
    end

    Logger:warning("ConversationId and participantId are required to open {screen}")

    return nil
end

function v1.didMount(a1) -- Line: 136; upvalues: Logger (val)
    Logger:info("{screen} mounted")
end

v1 = connectAnalytics(function(a1) -- Line: 140
    return {analytics = a1}
end)(v1)

return (RoactRodux.connect(
    nil,
    function(a1) -- Line: 144
        return {dispatch = a1}
    end
)(v1))