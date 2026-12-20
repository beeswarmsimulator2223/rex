-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatDetails.ChatDetailsContainer
-- Decompile time: 45.62 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local Promise = require(Parent.Promise)
local getDeepValue = require(AppChat.Utils.getDeepValue)
local UserProfiles = require(Parent.UserProfiles)
local useCallback = React.useCallback
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useEffect = React.useEffect
local useEffectOnMount = require(Parent.RoactUtils).Hooks.useEffectOnMount
local useIsGroupChatEnabled = require(AppChat.Hooks.useIsGroupChatEnabled)
local useState = React.useState
local useStyle = UIBlox.Core.Style.useStyle
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local Conversation = require(AppChat.Models.Conversation)
local ConversationChannels = require(AppChat.Models.ConversationChannels)
local useUserProfilesFetch = UserProfiles.Hooks.useUserProfilesFetch
local userProfilesCombinedNameAndUsernameByUserIds = UserProfiles.Queries.userProfilesCombinedNameAndUsernameByUserIds
local useIsUserPending = require(AppChat.Hooks.useIsUserPending)
local LuaAppNavigationContext = require(AppChat.LuaAppNavigationContext)
local useNavigation = require(Parent.Navigation).useNavigation
local useIsChatEnabled = require(AppChat.Hooks.useIsChatEnabled)
local useAppPolicy = require(Parent.UniversalAppPolicy).useAppPolicy
local ChatPlacementContext = require(AppChat.Contexts.ChatPlacementContext)
local useChatPlacementContext = ChatPlacementContext.useChatPlacementContext
local isPlacementInExperience = ChatPlacementContext.isPlacementInExperience
local getConversationTitle = require(AppChat.Conversations.getConversationTitle)
local selectChatUserEntryModelList = require(script.Parent.Selectors.selectChatUserEntryModelList)
local ParticipantDialogContainer = require(script.Parent.ParticipantDialog.ParticipantDialogContainer)
local ChatDetailsPage = require(script.Parent.ChatDetailsPage)
local GenericDialogType = require(script.Parent.Dialogs.GenericDialogType)
local AppChatNetworking = require(Parent.AppChatNetworking)
local useTelemetry = require(AppChat.Telemetry.useTelemetry)
local ChatDetailsTelemetryLayer = require(AppChat.Telemetry.Layers.ChatDetailsTelemetryLayer)
local ChatDetailsTelemetryEvents = require(AppChat.Components.ChatDetails.ChatDetailsTelemetryEvents)
local ChatConversationTelemetryState = require(AppChat.Contexts.TelemetryState.ChatConversationTelemetryState)
local ChatDetailsTelemetryState = require(AppChat.Contexts.TelemetryState.ChatDetailsTelemetryState)
local FFlagAppChatUseUserProfileHydration = require(AppChat.Flags.FFlagAppChatUseUserProfileHydration)
local useProfileNames = require(AppChat.Hooks.useProfileNames)
local getCombinedNameFromProfileNames = require(AppChat.Users.getCombinedNameFromProfileNames)
local GetFFlagIsSquadEnabled = (require(Parent.SharedFlags)).GetFFlagIsSquadEnabled
local u164 = {topBarHeight = 0, wideMode = false}

function u164.navigateBack() -- Line: 64
end

function u164.navigateToEditChatMembers() -- Line: 65
end

function u164.navigateToDialog() -- Line: 66
end

function u164.navigateToToast() -- Line: 67
end

function u164.navigateToConversation() -- Line: 68
end

function u164.navigateToChatLanding() -- Line: 69
end

local function getParticipantProfiles(a1, a2)
    -- Line: 73
    -- upvalues: getCombinedNameFromProfileNames (val)
    -- types: a2: table
    local v1
    local v2 = {}

    for i, j in a2 do
        v1 = getCombinedNameFromProfileNames(a1, j)

        if v1 then
            v2[i] = {names = {combinedName = v1}}
        end
    end

    return v2
end

return function(a1)
    -- Line: 84
    -- upvalues: Cryo (val), u164 (val), useStyle (val), useLocalization (val), GetFFlagIsSquadEnabled (val)
    -- upvalues: React (val), LuaAppNavigationContext (val), useDispatch (val), useState (val), useNavigation (val)
    -- upvalues: useIsGroupChatEnabled (val), useIsChatEnabled (val), useEffect (val), useSelector (val)
    -- upvalues: getDeepValue (val), Conversation (val), AppChatNetworking (val)
    -- upvalues: FFlagAppChatUseUserProfileHydration (val), useProfileNames (val), useUserProfilesFetch (val)
    -- upvalues: userProfilesCombinedNameAndUsernameByUserIds (val), useTelemetry (val), ChatDetailsTelemetryLayer (val)
    -- upvalues: selectChatUserEntryModelList (val), getParticipantProfiles (val), getConversationTitle (val)
    -- upvalues: useIsUserPending (val), ConversationChannels (val), Promise (val), GenericDialogType (val)
    -- upvalues: ChatDetailsTelemetryEvents (val), useCallback (val), useAppPolicy (val), useChatPlacementContext (val)
    -- upvalues: isPlacementInExperience (val), ChatConversationTelemetryState (val), ChatDetailsTelemetryState (val)
    -- upvalues: useEffectOnMount (val), ChatDetailsPage (val), ParticipantDialogContainer (val)
    local moderationType, userPendingStatus, v1
    local u10 = Cryo.Dictionary.join(
        u164,
        a1 or {}
    )
    local v2 = useStyle()
    local u40 = useLocalization({
        generalText = "Feature.Chat.Label.General",
        titleNotSetText = "Feature.Chat.Label.NotSet",
        membersText = "Feature.Chat.Label.Members",
        addFriendsText = "Feature.Chat.Label.AddFriends",
        leaveGroupText = "Feature.Chat.Heading.LeaveGroup",
        onlinePresenceText = "Common.Presence.Label.Online",
        offlinePresenceText = "Common.Presence.Label.Offline",
        networkErrorToastText = "Feature.Toast.NetworkingError.SomethingIsWrong",
        conversationTypeHeaderText = "Feature.Chat.Label.ExpandedChatFeatures",
        enabledText = "Feature.Chat.Label.Available",
        disabledText = "Feature.Chat.Label.Unavailable",
        createUnfilteredChatText = "Feature.Chat.Label.CreateUnfilteredChat",
        createUnfilteredChatSubtitleText = "Feature.Chat.Description.CreateUnfilteredChatCell",
        pageHeaderText = if not GetFFlagIsSquadEnabled() then "Feature.Chat.Label.ChatDetails" else "Feature.Chat.Label.Details",
        chatGroupText = if not GetFFlagIsSquadEnabled() then
            "Feature.Chat.Label.ChatGroupName"
        else
            "Feature.Chat.Label.GroupName",
        tooManyPeopleText = {
            if not GetFFlagIsSquadEnabled() then
                "Feature.Chat.Message.AddFriendsLimit"
            else
                "Feature.Chat.Message.AddFriendsPartyLimit",
            friendNum = 5,
            connectionsNum = 5,
        },
    })
    local u44 = React.useContext(LuaAppNavigationContext)
    local u46 = useDispatch()
    local v3, u50 = useState(false)
    local u53, u54 = useState(nil)
    local v4, u58 = useState(nil)
    local u60 = useNavigation()
    local v5 = useIsGroupChatEnabled()
    local u64 = useIsChatEnabled()
    local v6 = {u64, u10.navigateToChatLanding}

    useEffect(
        function() -- Line: 124; upvalues: u64 (val), u10 (val)
            if not u64 then
                u10.navigateToChatLanding()
            end
        end,
        v6
    )

    local u76 = useSelector(function(a1) -- Line: 130; upvalues: getDeepValue (upval), u10 (val), Conversation (upval)
        return getDeepValue(a1, (("ChatAppReducer.Conversations.%*"):format(u10.conversationId or "")))
            or Conversation.empty()
    end)
    local v7 = useSelector(function(a1) -- Line: 134; upvalues: getDeepValue (upval), u10 (val)
        return getDeepValue(a1, (("ChatAppReducer.ParticipantMetadata.%*"):format(u10.conversationId or "")))
    end)
    local source = u76

    if source then
        source = u76.source
    end

    local v8 = {u10.conversationId, u10.participants, source}
    useEffect(
        function() -- Line: 139; upvalues: source (val), u46 (val), AppChatNetworking (upval), u10 (val)
            if source ~= "channels" then
                return
            end

            u46(
                AppChatNetworking.rodux.GetConversationsParticipantsMetadata.API({u10.conversationId})
            ):catch(function() -- Line: 145
                warn("Error in ChatDetailsContainer -> GetConversationsParticipantsMetadata")
            end)
        end,
        v8
    )

    local u105 = nil
    local u93 = nil

    if not FFlagAppChatUseUserProfileHydration then
        u105 = useUserProfilesFetch({userIds = u76.participants, query = userProfilesCombinedNameAndUsernameByUserIds})
    else
        u93 = useProfileNames(u76.participants)
    end

    local u109 = useTelemetry(ChatDetailsTelemetryLayer.Context)
    local v9 = nil
    local u135 = nil
    local u129 = nil
    local titleNotSetText = nil
    local v10 = nil
    local v11 = nil

    if u76 then
        v9 = useSelector(function(a1)
            -- Line: 170
            -- upvalues: selectChatUserEntryModelList (upval), u76 (val), FFlagAppChatUseUserProfileHydration (upval)
            -- upvalues: getParticipantProfiles (upval), u93 (ref), u105 (ref)
            return selectChatUserEntryModelList(a1, u76.participants, if not FFlagAppChatUseUserProfileHydration then if not u105 then nil else if not u105.data then nil else u105.data.userProfiles else getParticipantProfiles(u93, u76.participants))
        end)
        u129 = u76.conversationType == Conversation.Type.MULTI_USER_CONVERSATION
        u135 = useSelector(function(a1) -- Line: 181; upvalues: u129 (ref), u76 (val)
            return u129 and u76.initiator == a1.LocalUserId
        end)
        titleNotSetText = getConversationTitle(u76)

        if v7 then
            local join_2

            for i, j in v9 do
                join_2 = Cryo.Dictionary.join
                v1 = {metadata = v7[i]}
                v9[i] = (join_2(j, v1))
            end
        end

        v10 = useIsUserPending(u76)

        if u129 and v10 then
            v5 = false
        end

        v11 = u76.moderationType == ConversationChannels.ModerationType.TrustedComms
    end

    local v12 = v9 and #v9 or 0
    local enabledText = if not v11 then u40.disabledText else u40.enabledText

    if u76.isDefaultTitle then
        titleNotSetText = u40.titleNotSetText
    end

    local function v13(a1) -- Line: 208; upvalues: Promise (upval)
        return Promise.new(function(a1_2, a2) -- Line: 209; upvalues: a1 (val)
            if #a1.participants > 5 then
                a2()
                return
            end

            a1_2()
        end)
    end

    local function v14() -- Line: 219; upvalues: u10 (val), GenericDialogType (upval)
        u10.navigateToDialog(
            GenericDialogType.EditChatGroupNameDialog,
            {conversationId = u10.conversationId}
        )
    end

    local function v15()
        -- Line: 224
        -- upvalues: u60 (val), u10 (val), GenericDialogType (upval), u109 (val), ChatDetailsTelemetryEvents (upval)
        local v1 = false

        if u60 then
            v1 = u60.getParam("isRooted", false)
        end

        u10.navigateToDialog(
            GenericDialogType.LeaveGroupDialog,
            {conversationId = u10.conversationId, isRooted = v1}
        )

        u109.emit(
            ChatDetailsTelemetryEvents.ChatDetailsLeaveGroupBtnClicked,
            {}
        )
    end

    v1 = {u44, u60}
    local v16 = useCallback(
        function() -- Line: 235; upvalues: u60 (val), u44 (val)
            if u60 then
                u44.navigateToUnfilteredThreadsLearnMore(u60.navigate)
                return
            end

            u44.navigateToUnfilteredThreadsLearnMore()
        end,
        v1
    )
    local v17 = {
        u46,
        u50,
        u10.navigateToToast,
        u10.navigateToConversation,
        u10.conversationId,
        v12,
        u135,
        u109,
    }
    local v18 = useCallback(
        function()
            -- Line: 243
            -- upvalues: u109 (val), ChatDetailsTelemetryEvents (upval), u50 (val), u46 (val), AppChatNetworking (upval)
            -- upvalues: u10 (val), u40 (val)
            u109.emit(
                ChatDetailsTelemetryEvents.ChatDetailsCreateUnfilteredChatCellClicked,
                {}
            )

            u50(true)

            ;(((u46((AppChatNetworking.rodux.DuplicateConversation.API(u10.conversationId, "trusted_comms")))):andThen(function(a1)
                -- Line: 247
                -- upvalues: u10 (upval), u40 (upval)
                local responseBody = a1.responseBody
                local conversations = responseBody
                    and responseBody.conversations
                        and responseBody.conversations[1] and responseBody.conversations[1].id

                if conversations then
                    u10.navigateToConversation(conversations)
                    return
                end

                u10.navigateToToast({toastProps = {toastContent = {toastTitle = u40.networkErrorToastText}}})
            end)):catch(function() -- Line: 265; upvalues: u10 (upval), u40 (upval)
                u10.navigateToToast({toastProps = {toastContent = {toastTitle = u40.networkErrorToastText}}})
            end)):finally(function() -- Line: 274; upvalues: u50 (upval)
                u50(false)
            end)
        end,
        v17
    )

    function v1() -- Line: 290; upvalues: u54 (val), u58 (val)
        u54(nil)
        u58(nil)
    end

    function v17(a1, a2) -- Line: 295; upvalues: u53 (val), u54 (val), u58 (val)
        local v1 = tostring(a1)

        if u53 == v1 then
            u54(nil)
            u58(nil)

            return
        end

        u54(v1)
        u58(a2)
    end

    local function u336(a1) -- Line: 306; upvalues: u10 (val)
        u10.navigateToToast({toastProps = {toastContent = {toastTitle = a1}}})
    end

    local function u337(a1)
        -- Line: 316
        -- upvalues: u76 (val), Promise (upval), u10 (val), u336 (val), u109 (val), ChatDetailsTelemetryEvents (upval)
        local u1 = u76
        ;(Promise.new(function(a1, a2) -- Line: 209; upvalues: u1 (val)
            if #u1.participants > 5 then
                a2()
                return
            end

            a1()
        end)):andThen(
            function() -- Line: 317; upvalues: u10 (upval), u76 (upval)
                u10.navigateToEditChatMembers(u76)
            end,
            function() -- Line: 320; upvalues: u336 (upval), a1 (val)
                u336(a1)
            end
        )

        u109.emit(
            ChatDetailsTelemetryEvents.ChatDetailsAddFriendsBtnClicked,
            {}
        )
    end

    local v19 = useAppPolicy(function(a1) -- Line: 328
        return a1.getWebViewSupport()
    end)
    local v20 = isPlacementInExperience((useChatPlacementContext()).chatPlacement)

    if not u76 then
        moderationType = Cryo.None
    else
        moderationType = u76.moderationType

        if not moderationType then
            moderationType = Cryo.None
        end
    end

    if not u76 then
        userPendingStatus = Cryo.None
    else
        userPendingStatus = u76.userPendingStatus

        if not userPendingStatus then
            userPendingStatus = Cryo.None
        end
    end

    local u360 = ChatConversationTelemetryState.useMergeState()
    local v21 = {u10.conversationId, moderationType, userPendingStatus}

    useEffect(
        function() -- Line: 338; upvalues: u360 (val), u10 (val), moderationType (val), userPendingStatus (val)
            u360({
                conversationId = u10.conversationId,
                moderationType = moderationType,
                userPendingStatus = userPendingStatus,
            })
        end,
        v21
    )

    local u378 = ChatDetailsTelemetryState.useMergeState()
    local v22 = {#u76.participants, u135}

    useEffect(
        function() -- Line: 346; upvalues: u378 (val), u76 (val), u135 (ref)
            u378({participantsCount = #u76.participants, isGroupOwner = u135})
        end,
        v22
    )

    useEffectOnMount(function() -- Line: 353; upvalues: u109 (val), ChatDetailsTelemetryEvents (upval), u129 (ref)
        u109.emit(
            ChatDetailsTelemetryEvents.ScreenRendered,
            {isGroupConversation = u129}
        )
    end)

    local v23 = Cryo.Dictionary.join(
        {
            shouldShowCreateUnfilteredChat = false,
            LayoutOrder = 2,
            navigateBack = u10.navigateBack,
            onGroupNameEntryCellActivated = v14,
            onLeaveGroupCellActivated = v15,
            onParticipantCellActivated = v17,
            onAddFriendsCellActivated = function() -- Line: 364; upvalues: u337 (val), u40 (val)
                return u337(u40.tooManyPeopleText)
            end,
            onConversationTypeIconActivated = v16,
            onCreateUnfilteredChatCellActivated = v18,
            conversationTitle = titleNotSetText,
            conversation = u76,
            conversationId = u10.conversationId,
            participants = v9,
            isGroupConversation = u129,
            wideMode = u10.wideMode,
            shouldHideGroupChatFunctionality = nil,
            shouldShowAddFriends = v5,
            shouldShowConversationTypeInfo = v19 or v20,
            conversationTypeText = enabledText,
            isCreateUnfilteredChatLoading = v3,
            topBarHeight = u10.topBarHeight,
            style = v2,
        },
        u40
    )
    v23.activeParticipantId = u53
    local createElement = React.createElement
    local v24 = {
        BackgroundTransparency = 1,
        Active = true,
        AutoButtonColor = false,
        Selectable = false,
        Size = UDim2.new(1, 0, 1, 0),
    }
    local v25 = {
        ChatDetailsPage = React.createElement(
            "Frame",
            {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)},
            {
                UIListLayout = React.createElement(
                    "UIListLayout",
                    {SortOrder = Enum.SortOrder.LayoutOrder}
                ),
                Content = React.createElement(ChatDetailsPage, v23),
            }
        ),
    }
    v25.ParticipantDialog = if u53 == nil then
        nil
    else
        React.createElement(
            ParticipantDialogContainer,
            {
                anchorRef = v4,
                conversationId = u10.conversationId,
                isWideMode = u10.wideMode,
                navigateToDialog = u10.navigateToDialog,
                onDismiss = v1,
                participantId = u53,
                showRemoveUserButton = not v10 and u129 and u135,
            }
        )

    return (createElement("ImageButton", v24, v25))
end