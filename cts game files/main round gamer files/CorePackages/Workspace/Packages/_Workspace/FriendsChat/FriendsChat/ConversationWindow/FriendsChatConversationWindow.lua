-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.ConversationWindow.FriendsChatConversationWindow
-- Decompile time: 19.88 ms

local Players = game:GetService("Players")
local FriendsChat = script:FindFirstAncestor("FriendsChat")
local Parent = FriendsChat.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local AppChatNetworking = require(Parent.AppChatNetworking)
local ChatUIPrimitives = require(Parent.ChatUIPrimitives)
local SharedFlags = require(Parent.SharedFlags)

require(Parent.AppChat.ConversationChannels)

local GetConversationMessageListStore = require(Parent.AppChat.GetConversationMessageListStore)
local GetConversationStore = require(Parent.AppChat.GetConversationStore)
local FFlagDebugFriendsChat = require(script.Parent.Parent.Flags.FFlagDebugFriendsChat)
local FFlagFriendsChatBubbleMessages = require(script.Parent.Parent.Flags.FFlagFriendsChatBubbleMessages)
local FFlagFriendsChatMessageListHeaderFade = require(script.Parent.Parent.Flags.FFlagFriendsChatMessageListHeaderFade)
local FFlagFriendsChatPaginateOlderMessages = require(script.Parent.Parent.Flags.FFlagFriendsChatPaginateOlderMessages)
local FIntFriendsChatBubbleMaxMessages = require(script.Parent.Parent.Flags.FIntFriendsChatBubbleMaxMessages)
local FFlagFriendsChatConversationListFocusNav = SharedFlags.FFlagFriendsChatConversationListFocusNav
local FFlagFriendsCallingClientGate_DEV = SharedFlags.FFlagFriendsCallingClientGate_DEV
local FStringDebugFriendsChatConversationId = require(script.Parent.Parent.Flags.FStringDebugFriendsChatConversationId)
local useInterpolatedClientSettings = require(Parent.ExpChatIntegration.useInterpolatedClientSettings)
local useChatWindowSettings = require(Parent.ExpChatIntegration.useChatWindowSettings)
local ExpChatConversationListAdapter = require(script.Parent.Parent.ConversationList.ExpChatConversationListAdapter)
local FriendsChatConversationHeaderBar = require(script.Parent.Parent.HeaderBar.FriendsChatConversationHeaderBar)
local FriendsChatBubbleMessageListContainer = require(script.Parent.FriendsChatBubbleMessageListContainer)
local FriendsChatChatWindowSlot = require(script.Parent.FriendsChatChatWindowSlot)
local FriendsChatInputBarHost = require(script.Parent.FriendsChatInputBarHost)
local useFocusInputBarOnWindowEnter = require(script.Parent.useFocusInputBarOnWindowEnter)
local FriendsChatOsaAcknowledgement = require(script.Parent.FriendsChatOsaAcknowledgement)
local useConversationHeaderFadeLayout = require(script.Parent.useConversationHeaderFadeLayout)
local useConversationHeaderProps = require(script.Parent.useConversationHeaderProps)
local useConversationModerationType = require(script.Parent.useConversationModerationType)
local useFetchAllOlderMessages = require(script.Parent.useFetchAllOlderMessages)
local useFetchNewestMessagePage = require(script.Parent.useFetchNewestMessagePage)
local resolveFade = require(script.Parent.Parent.Utils.resolveFade)
local LayoutConstants = require(FriendsChat.LayoutConstants)
local useFriendsChatConversationTelemetry = require(script.Parent.Parent.Telemetry.ChatConversation.useFriendsChatConversationTelemetry)

return function(a1)
    -- Line: 87
    -- upvalues: useChatWindowSettings (val), React (val), useInterpolatedClientSettings (val)
    -- upvalues: FFlagDebugFriendsChat (val), FStringDebugFriendsChatConversationId (val), Players (val)
    -- upvalues: ExpChatConversationListAdapter (val), Signals (val), GetConversationStore (val), SignalsReact (val)
    -- upvalues: AppChatNetworking (val), FriendsChatOsaAcknowledgement (val), useConversationHeaderProps (val)
    -- upvalues: useConversationModerationType (val), useFetchNewestMessagePage (val)
    -- upvalues: FFlagFriendsChatBubbleMessages (val), FFlagFriendsChatPaginateOlderMessages (val)
    -- upvalues: FIntFriendsChatBubbleMaxMessages (val), useFetchAllOlderMessages (val)
    -- upvalues: GetConversationMessageListStore (val), useFriendsChatConversationTelemetry (val)
    -- upvalues: useConversationHeaderFadeLayout (val), FFlagFriendsChatConversationListFocusNav (val)
    -- upvalues: useFocusInputBarOnWindowEnter (val), FriendsChatConversationHeaderBar (val)
    -- upvalues: FFlagFriendsCallingClientGate_DEV (val), FriendsChatBubbleMessageListContainer (val)
    -- upvalues: FFlagFriendsChatMessageListHeaderFade (val), ChatUIPrimitives (val), FriendsChatChatWindowSlot (val)
    -- upvalues: resolveFade (val), LayoutConstants (val), FriendsChatInputBarHost (val)
    -- types: a1: table
    local v1
    local u2 = useChatWindowSettings()
    local v2 = {u2}
    local v3 = React.useMemo(
        function() -- Line: 89; upvalues: u2 (val)
            return {
                BackgroundColor3 = u2.ChatWindowBackgroundColor3,
                BackgroundTransparency = u2.ChatWindowBackgroundTransparency,
            }
        end,
        v2
    )
    local v4 = a1.chatWindowSettings or v3
    v2 = useInterpolatedClientSettings(v4)
    local u17 = a1.conversationId or ""

    if u17 == "" and FFlagDebugFriendsChat then
        u17 = FStringDebugFriendsChatConversationId
    end

    local u20 = u17 ~= ""
    local LocalPlayer = Players.LocalPlayer
    local UserId = if not LocalPlayer then 0 else LocalPlayer.UserId
    local v5 = ExpChatConversationListAdapter.isFriendPlaceholder(u17)
    local v6 = u20 and not v5
    local v7 = {u17}
    local v8 = SignalsReact.useSignalState(
        (React.useMemo(
            function() -- Line: 109; upvalues: Signals (upval), GetConversationStore (upval), u17 (ref)
                return Signals.createComputed(function(a1)
                    -- Line: 110
                    -- upvalues: GetConversationStore (upval), u17 (upval)
                    local v1 = GetConversationStore(a1).getConversation(u17, a1)

                    if v1 then
                        return v1.osaAcknowledgementStatus
                    end

                    return nil
                end)
            end,
            v7
        ))
    )
    v7 = false

    if v8 == AppChatNetworking.Constants.OsaAcknowledgementStatusResponse.Unacknowledged then
        v7 = not FriendsChatOsaAcknowledgement.hasSubmitted(u17)
    end

    local v9 = useConversationHeaderProps({conversationId = u17, hasConversationId = u20, localUserId = UserId})
    local v10 = useConversationModerationType({conversationId = u17, hasConversationId = u20})
    local v11 = {u17, u20}

    React.useEffect(
        function() -- Line: 131; upvalues: u20 (val), ExpChatConversationListAdapter (upval), u17 (ref)
            if u20 then
                ExpChatConversationListAdapter.markConversationRead(u17)
            end
        end,
        v11
    )

    local v12 = useFetchNewestMessagePage(u17, v6, FFlagFriendsChatBubbleMessages)
    local v13 = FFlagFriendsChatPaginateOlderMessages

    if v13 then
        v13 = FFlagFriendsChatBubbleMessages

        if v13 then
            v13 = false

            if FIntFriendsChatBubbleMaxMessages == 0 then
                v13 = v6 and v7
            end
        end
    end

    v11 = if not FFlagFriendsChatPaginateOlderMessages then
        true
    else
        useFetchAllOlderMessages(u17, v13 and v12)
    local v14 = {u17, u20}
    local v15 = React.useCallback(
        function() -- Line: 157; upvalues: u20 (val), GetConversationMessageListStore (upval), u17 (ref)
            if not u20 then
                return 0
            end

            return #GetConversationMessageListStore(false).getOrderedIds(u17, false)
        end,
        v14
    )
    local v16 = useFriendsChatConversationTelemetry({conversationId = u17, getLoadedMessageCount = v15})
    v14 = a1.parentLayoutOrder or 1
    local onOpenDetails = a1.onOpenDetails
    local fireInfoButtonClicked = v16.fireInfoButtonClicked
    local v17 = {fireInfoButtonClicked, onOpenDetails, u17}
    local v18 = React.useCallback(
        function() -- Line: 175; upvalues: fireInfoButtonClicked (val), onOpenDetails (val), u17 (ref)
            fireInfoButtonClicked()
            onOpenDetails(u17)
        end,
        v17
    )
    local v19 = useConversationHeaderFadeLayout({transparencyValue = a1.transparencyValue, conversationId = u17})
    v17 = React.useRef(nil)
    local v20 = React.useRef(nil)
    local v21 = React.useRef(nil)

    useFocusInputBarOnWindowEnter(v20, v21)

    local createElement = React.createElement
    local v22 = FriendsChatConversationHeaderBar
    local v23 = {
        layoutOrder = 1,
        suppressBackground = true,
        zIndex = 2,
        backButtonRef = if not FFlagFriendsChatConversationListFocusNav then nil else v17,
        localUserId = UserId,
    }
    v23.participantUserIds = if not v9 then nil else v9.participantUserIds
    v23.titleText = if not v9 then nil else v9.titleText
    v23.chatWindowSettings = v4
    v23.transparencyValue = a1.transparencyValue
    v23.onHovered = a1.onHovered
    v23.onUnhovered = a1.onUnhovered
    v23.onBack = a1.onBack
    v23.conversationId = if not FFlagFriendsCallingClientGate_DEV then nil else if not u20 then nil else u17
    v23.onActivated = if not a1.onOpenDetails then nil else if not v6 then nil else v18
    v23.onAbsoluteSizeChanged = v19.onHeaderAbsoluteSizeChanged
    v23.interactable = v19.headerInteractable
    local v24 = createElement(v22, v23)

    if not FFlagFriendsChatBubbleMessages then
        v22 = React.createElement(
            FriendsChatChatWindowSlot,
            {
                layoutOrder = 2,
                conversationId = u17,
                hasConversationId = u20,
                fadeLayout = v19,
                hostChatWindowSettings = a1.chatWindowSettings,
                chatWindowSettings = v4,
                transparencyValue = a1.transparencyValue,
                textTransparency = a1.textTransparency,
                isSpatialUIEnabled = a1.isSpatialUIEnabled,
                isChannelBarVisible = a1.isChannelBarVisible,
                shouldOpenToOsaSystemMessage = v7,
                onHovered = a1.onHovered,
                onUnhovered = a1.onUnhovered,
                onAbsoluteSizeChanged = a1.onAbsoluteSizeChanged,
                onAbsolutePositionChanged = a1.onAbsolutePositionChanged,
            }
        )
    else
        local createElement_2 = React.createElement
        local v25 = {
            layoutOrder = 2,
            conversationId = u17,
            hasConversationId = u20,
            isRealConversation = v6,
            hasLoadedNewestPage = v12 and v11,
            shouldOpenToOsaSystemMessage = v7,
        }
        local headerVisibleHeight = if not FFlagFriendsChatMessageListHeaderFade then
            v19.headerHeight
        else
            if not ChatUIPrimitives.Flags.FFlagExpChatMessageListScrollParity then
                v19.headerHeight
            else
                v19.headerVisibleHeight
        v25.topInset = headerVisibleHeight
        v25.chatWindowSettings = v4
        v25.isSpatialUIEnabled = a1.isSpatialUIEnabled
        v25.textTransparency = a1.textTransparency
        v25.onHovered = a1.onHovered
        v25.onUnhovered = a1.onUnhovered
        v25.onAbsoluteSizeChanged = a1.onAbsoluteSizeChanged
        v25.onAbsolutePositionChanged = a1.onAbsolutePositionChanged
        v22 = createElement_2(FriendsChatBubbleMessageListContainer, v25)
    end

    local createElement_4 = React.createElement
    local Fragment = React.Fragment
    local v26 = {}
    local createElement_5 = React.createElement
    local v27 = {Name = "FriendsChatHeaderWindow", BorderSizePixel = 0, LayoutOrder = v14}
    local BackgroundColor3 = v2.BackgroundColor3 or u2.ChatWindowBackgroundColor3
    v27.BackgroundColor3 = BackgroundColor3
    v27.BackgroundTransparency = resolveFade(v2.BackgroundTransparency, a1.transparencyValue)
    v27.Size = UDim2.new(1, 0, 1, LayoutConstants.PanelTopSpacerHeight)
    v27.ref = if not FFlagFriendsChatConversationListFocusNav then nil else v20
    v26.friendsChatHeaderWindow = createElement_5(
        "Frame",
        v27,
        {
            layout = React.createElement(
                "UIListLayout",
                {
                    Name = "FriendsChatHeaderWindowLayout",
                    FillDirection = Enum.FillDirection.Vertical,
                    Padding = v19.headerLayoutPadding,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                }
            ),
            header = v24,
            windowSlot = v22,
        }
    )
    v26.friendsChatInput = React.createElement(
        FriendsChatInputBarHost,
        {
            LayoutOrder = v14 + 1,
            conversationId = u17,
            conversationModerationType = v10,
            onFriendPlaceholderConversationCreated = a1.onFriendPlaceholderConversationCreated,
            chatWindowSettings = a1.chatWindowSettings,
            transparencyValue = a1.transparencyValue,
            isSpatialUIEnabled = a1.isSpatialUIEnabled,
            onHovered = a1.onHovered,
            onUnhovered = a1.onUnhovered,
            backButtonRef = v1,
            rootRef = if not FFlagFriendsChatConversationListFocusNav then nil else v21,
        }
    )

    return (createElement_4(Fragment, nil, v26))
end