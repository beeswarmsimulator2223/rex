-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatLanding.ConversationEntry
-- Decompile time: 30.54 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local HttpService = game:GetService("HttpService")
local React = require(Parent.React)
local memo = React.memo
local useMemo = React.useMemo
local useIsUserPending = require(AppChat.Hooks.useIsUserPending)
local useRelativeTimestampBinding = require(AppChat.Hooks.useRelativeTimestampBinding)
local useChatPagePadding = require(AppChat.Contexts.ChatPagePadding.useChatPagePadding)
local UIBlox = require(Parent.UIBlox)
local useStyle = UIBlox.Core.Style.useStyle
local useTextSizeOffset = UIBlox.Core.Style.useTextSizeOffset
local Cryo = require(Parent.Cryo)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local GetTextSize = require(Parent.Style).GetTextSize
local getBoldTextTheme = require(script.Parent.Utils.getBoldTextTheme)
local ConversationCell = require(AppChat.Components.Cells).ConversationCell
local ConversationRelativeTimestamp = require(script.Parent.ConversationRelativeTimestamp)
local DomLocators = require(AppChat.Utils.DomLocators)
local SquadJoinButton = require(Parent.Squads.SquadJoinButton)
local SquadButtonSourceEnum = require(Parent.Squads.Enums).SquadButtonSourceEnum
local SquadComponentAccessWrapper = require(Parent.Squads.SquadComponentAccessWrapper)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useNavigation = require(Parent.Navigation).useNavigation
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local useActivationOnFocus = require(Parent.FocusNavigationUtils).useActivationOnFocus
local getFFlagDebugAppChat = require(AppChat.Flags.getFFlagDebugAppChat)
local FFlagDebugAppChatEnableDomLocators = require(AppChat.Flags.FFlagDebugAppChatEnableDomLocators)
local FFlagAppChatTimestampInSubtitle = require(AppChat.Flags.FFlagAppChatTimestampInSubtitle)
local FFlagAppChatUseActivationOnFocus = require(Parent.SharedFlags).FFlagAppChatUseActivationOnFocus
local conversationFocusActivationDelaySeconds = require(AppChat.Flags.conversationFocusActivationDelaySeconds)
local FFlagAppChatEnableU13ChatOptIn = require(Parent.SharedFlags).FFlagAppChatEnableU13ChatOptIn
local useTelemetry = require(AppChat.Telemetry.useTelemetry)
local ChatLandingTelemetryLayer = require(AppChat.Telemetry.Layers.ChatLandingTelemetryLayer)
local Constants = require(AppChat.Constants)
local RemovedConversation = require(AppChat.Conversations.Actions.RemovedConversation)
local EnumScreens = require(AppChat.EnumScreens)
local Conversation = require(AppChat.Models.Conversation)
local shouldShowOSAForConversation = require(AppChat.Utils.shouldShowOSAForConversation)
local shouldShowU13ChatOptInForConversation = require(AppChat.Utils.shouldShowU13ChatOptInForConversation)
local GetOverlayStore = require(AppChat.Stores.GetOverlayStore)
local OverlayTypes = require(AppChat.Stores.GetOverlayStore.OverlayTypes)
local useChatPlacementContext = require(AppChat.Contexts.ChatPlacementContext).useChatPlacementContext
local useCanAccessParty = require(Parent.Squads.useCanAccessParty)

require(AppChat.types)

local u177 = {entryHeight = 64, boldTitle = true}

function u177.onSquadJoinButtonActivated() -- Line: 76
end

return memo(function(a1)
    -- Line: 80
    -- upvalues: Cryo (val), u177 (val), useStyle (val), useTokens (val), useTextSizeOffset (val), useTelemetry (val)
    -- upvalues: ChatLandingTelemetryLayer (val), useIsUserPending (val), getBoldTextTheme (val), useDispatch (val)
    -- upvalues: useChatPlacementContext (val), useChatPagePadding (val), useRelativeTimestampBinding (val)
    -- upvalues: useMemo (val), GetTextSize (val), FFlagAppChatTimestampInSubtitle (val), React (val)
    -- upvalues: useNavigation (val), GetOverlayStore (val), EnumScreens (val), OverlayTypes (val), Conversation (val)
    -- upvalues: RemovedConversation (val), shouldShowU13ChatOptInForConversation (val), Constants (val)
    -- upvalues: shouldShowOSAForConversation (val), HttpService (val), FFlagAppChatEnableU13ChatOptIn (val)
    -- upvalues: FFlagAppChatUseActivationOnFocus (val), useActivationOnFocus (val)
    -- upvalues: conversationFocusActivationDelaySeconds (val), ReactFocusNavigation (val), useCanAccessParty (val)
    -- upvalues: SquadComponentAccessWrapper (val), SquadJoinButton (val), SquadButtonSourceEnum (val)
    -- upvalues: FFlagDebugAppChatEnableDomLocators (val), DomLocators (val), ConversationCell (val)
    -- upvalues: getFFlagDebugAppChat (val), ConversationRelativeTimestamp (val), Foundation (val)
    -- types: a1: table
    local v1
    local u6 = Cryo.Dictionary.join(u177, a1)
    local v2 = useStyle()
    local u10 = useTokens()
    local v3 = useTextSizeOffset()
    local u16 = useTelemetry(ChatLandingTelemetryLayer.Context)
    local conversation = u6.conversation
    local hasGroupUp = conversation.hasGroupUp
    local v4 = useIsUserPending(conversation)
    local hasUnreadMessages = conversation.hasUnreadMessages and not v4
    local v5 = hasUnreadMessages and not hasUnreadMessages
    local v6 = if not v5 then v2 else getBoldTextTheme(v2)
    local u35 = useDispatch()
    local v7 = useChatPlacementContext()
    local v8 = useChatPagePadding()
    local CaptionSubHeader = v6.Font.CaptionSubHeader
    local u46 = v6.Font.BaseSize * CaptionSubHeader.RelativeSize
    local u52 = u6.conversation.shortRelativeTime or ""
    local v9 = useRelativeTimestampBinding(u6.conversation.unixTime)
    local v10 = {
        u52,
        CaptionSubHeader.Font,
        u46,
        v3,
        u10.Typography.CaptionLarge.Font,
    }
    local v11 = useMemo(
        function() -- Line: 105; upvalues: GetTextSize (upval), u52 (val), u46 (val), u10 (val)
            return GetTextSize(u52, u46, u10.Typography.CaptionLarge.Font, Vector2.new(10000, 10000)).X
        end,
        v10
    )
    local u80 = React.useRef(nil)
    local u82 = useNavigation()
    local u89 = false

    if u82.getScreenProps then
        u89 = u82.getScreenProps("wideMode", u89)
    end

    React.useEffect(
        function() -- Line: 122; upvalues: u6 (val)
            u6.fireImpressionEvent(u6.conversation)
        end,
        {}
    )

    local u101 = GetOverlayStore(false)
    local v12 = {u82}
    local u108 = React.useCallback(
        function(a1) -- Line: 130; upvalues: u82 (val), EnumScreens (upval); types: a1: string
            u82.navigate(
                EnumScreens.ChatConversation,
                {isNavigatedFromGroupOSAJoin = true, conversationId = a1}
            )
        end,
        v12
    )
    local v13 = {u108, u35}
    local u118 = React.useCallback(
        function(a1, a2, a3, a4, a5)
            -- Line: 138
            -- upvalues: u101 (val), OverlayTypes (upval), u108 (val), Conversation (upval), u35 (val)
            -- upvalues: RemovedConversation (upval)
            -- types: a1: string, a2: string?, a3: string?, a4: string?, a5: function?
            u101.showOverlay(
                OverlayTypes.GroupOSADialog,
                {
                    conversationId = a1,
                    impressionId = a2,
                    modalVariant = a3,
                    onJoin = function() -- Line: 149; upvalues: u101 (upval), a5 (val), a1 (val), u108 (upval)
                        u101.dismissOverlay()

                        if a5 then
                            a5(a1)
                            return
                        end

                        u108(a1)
                    end,
                    onDecline = function()
                        -- Line: 157
                        -- upvalues: a1 (val), a4 (val), Conversation (upval), u35 (upval), RemovedConversation (upval)
                        -- upvalues: u101 (upval)
                        if a1 and a4 == Conversation.Type.MULTI_USER_CONVERSATION then
                            u35(RemovedConversation(a1))
                        end

                        u101.dismissOverlay()
                    end,
                }
            )
        end,
        v13
    )
    local useCallback_3 = React.useCallback
    v13 = {u118, u6.onActivated, u6.fireClickEvent, u16}
    local v14 = useCallback_3(
        function(a1)
            -- Line: 172
            -- upvalues: shouldShowU13ChatOptInForConversation (upval), Constants (upval)
            -- upvalues: shouldShowOSAForConversation (upval), HttpService (upval), u118 (ref), u6 (val), u16 (val)
            local v1 = nil
            local ChatOptInInfoCard = nil

            if shouldShowU13ChatOptInForConversation(a1) then
                ChatOptInInfoCard = Constants.OptInVariant.ChatOptInInfoCard
            elseif shouldShowOSAForConversation(a1) then
                ChatOptInInfoCard = Constants.OptInVariant.OsaContextCard
            end

            if ChatOptInInfoCard then
                v1 = HttpService:GenerateGUID(false)
                u118(a1.id, v1, ChatOptInInfoCard, a1.conversationType)
            elseif u6.onActivated then
                u6.onActivated(a1)
            end

            u6.fireClickEvent(a1, u16, v1)
        end,
        v13
    )
    local onSquadJoinButtonActivated = u6.onSquadJoinButtonActivated
    local v15 = {u118, conversation, onSquadJoinButtonActivated}
    local v16 = React.useCallback(
        function(a1)
            -- Line: 201
            -- upvalues: shouldShowOSAForConversation (upval), conversation (val), Constants (upval)
            -- upvalues: FFlagAppChatEnableU13ChatOptIn (upval), shouldShowU13ChatOptInForConversation (upval)
            -- upvalues: Conversation (upval), u118 (ref), HttpService (upval), onSquadJoinButtonActivated (val)
            -- types: a1: string
            local OsaContextCard = nil

            if shouldShowOSAForConversation(conversation) then
                OsaContextCard = Constants.OptInVariant.OsaContextCard
            elseif FFlagAppChatEnableU13ChatOptIn
                and shouldShowU13ChatOptInForConversation(conversation)
                and conversation.conversationType == Conversation.Type.MULTI_USER_CONVERSATION then
                OsaContextCard = Constants.OptInVariant.ChatOptInInfoCard
            end

            if OsaContextCard and u118 then
                local v1 = HttpService:GenerateGUID(false)
                u118(a1, v1, OsaContextCard, conversation.conversationType, onSquadJoinButtonActivated)

                return
            end

            if onSquadJoinButtonActivated then
                onSquadJoinButtonActivated(a1)
            end
        end,
        v15
    )
    local u150 = v14

    if not FFlagAppChatUseActivationOnFocus then
        local u167 = React.useContext(ReactFocusNavigation.FocusNavigationContext)
        v1 = {u150, u89, u167}

        React.useEffect(
            function() -- Line: 244; upvalues: u89 (ref), u150 (val), u167 (val), u80 (val), conversation (val)
                if u89 and u150 and u167 then
                    local u8 = u167.focusedGuiObject:subscribe(function(a1)
                        -- Line: 246
                        -- upvalues: u80 (upval), u150 (upval), conversation (upval)
                        if u80.current and a1 == u80.current.cell then
                            u150(conversation)
                        end
                    end)
                    return function() -- Line: 251; upvalues: u8 (val)
                        u8:unsubscribe()
                    end
                end

                return function() -- Line: 255
                end
            end,
            v1
        )
    else
        useActivationOnFocus(
            u89,
            u80,
            function() -- Line: 235; upvalues: u150 (val), conversation (val)
                u150(conversation)
            end,
            function(a1) -- Line: 237
                if a1 then
                    return a1.cell
                end

                return nil
            end,
            function() -- Line: 239; upvalues: conversation (val)
                return conversation and conversation.id
            end,
            nil,
            conversationFocusActivationDelaySeconds
        )
    end

    local children = u6.children or {}
    local Size_1900 = u10.Size.Size_1900
    v1 = useCanAccessParty()
    local v17 = if not hasUnreadMessages then 0 else u10.Size.Size_200 + u10.Gap.XSmall
    local right = v8.right
    local v18 = if not v1 then
        if not FFlagAppChatTimestampInSubtitle then
            v11 + v17 + right
        else
            if not hasUnreadMessages then 0 else u10.Gap.Medium + u10.Size.Size_200
    else
        if not hasGroupUp then
            if not FFlagAppChatTimestampInSubtitle then
                v11 + v17 + right
            else
                if not hasUnreadMessages then 0 else u10.Gap.Medium + u10.Size.Size_200
        else
            right + Size_1900
    local v19 = if not v1 or not hasGroupUp or not conversation.id then
        nil
    else
        React.createElement(
            SquadComponentAccessWrapper,
            {parentChannelId = conversation.id},
            {
                React.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 1,
                        LayoutOrder = 2,
                        Size = UDim2.new(0, Size_1900, 1, 0),
                    },
                    {},
                    {
                        layout = React.createElement(
                            "UIListLayout",
                            {
                                HorizontalAlignment = Enum.HorizontalAlignment.Right,
                                VerticalAlignment = Enum.VerticalAlignment.Center,
                            }
                        ),
                        padding = React.createElement(
                            "UIPadding",
                            {PaddingRight = UDim.new(0, 0)}
                        ),
                        button = React.createElement(
                            SquadJoinButton,
                            {
                                isFullWidth = false,
                                isInCard = false,
                                layoutOrder = 0,
                                Selectable = false,
                                shouldAnimate = false,
                                conversationId = conversation.id,
                                onActivated = v16,
                                squadLocation = v7.chatPlacement,
                                squadButtonSource = SquadButtonSourceEnum.ConversationEntry,
                                testId = if not FFlagDebugAppChatEnableDomLocators then
                                    nil
                                else
                                    DomLocators.chatLandingConversationEntrySquadButton(conversation.title),
                            }
                        ),
                    }
                ),
            }
        )
    local createElement_6 = React.createElement
    local v20 = {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, u6.entryHeight), ref = u80}
    local v21 = {}
    local createElement_7 = React.createElement
    local v22 = {
        hideLeftAvatarPadding = true,
        Size = UDim2.new(1, 0, 0, u6.entryHeight),
        conversation = u6.conversation,
        childWidth = v18,
    }
    local id = if not getFFlagDebugAppChat() then
        u6.conversation.lastMessageContent
    else
        u6.conversation.id
    v22.subTitleText = id
    v22.subTitleTimestamp = if not FFlagAppChatTimestampInSubtitle then nil else v9
    v22.onActivated = u150
    v22.style = v6
    v22.boldTitle = v5
    v22.onSquadJoinButtonActivated = u6.onSquadJoinButtonActivated
    v22.paddingLeft = v8.left
    v22.paddingRight = v8.right
    v22.testId = if not FFlagDebugAppChatEnableDomLocators then
        nil
    else
        DomLocators.chatLandingConversationEntry(conversation.title)
    local join = Cryo.Dictionary.join
    local v23 = {
        timeStamp = if v19 then
            nil
        else
            if not FFlagAppChatTimestampInSubtitle then
                React.createElement(
                    ConversationRelativeTimestamp,
                    {timestampText = v9, hasUnreadMessages = hasUnreadMessages}
                )
            else
                nil,
    }
    v23.unreadDot = if not FFlagAppChatTimestampInSubtitle or v19 or not hasUnreadMessages then
        nil
    else
        React.createElement(
            Foundation.View,
            {tag = "size-200-200 radius-circle bg-action-emphasis"}
        )
    v23.squadButton = v19
    v21.cell = createElement_7(ConversationCell, v22, join(children, v23))

    return (createElement_6("Frame", v20, v21))
end)