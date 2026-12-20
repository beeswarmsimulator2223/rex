-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.ConversationTitleWithFacePile
-- Decompile time: 7.26 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local ChatConversationTelemetryEvents = require(script.Parent.ChatConversationTelemetryEvents)
local ChatConversationTelemetryLayer = require(AppChat.Telemetry.Layers.ChatConversationTelemetryLayer)
local useTelemetry = require(AppChat.Telemetry.useTelemetry)
local ConversationFacePile = require(AppChat.Components.Cells.ConversationFacePile)
local useGetConversationFromId = require(AppChat.Hooks.useGetConversationFromId)
local useGetUserFromId = require(AppChat.Hooks.useGetUserFromId)
local Conversation = require(AppChat.Models.Conversation)
local ConversationChannels = require(AppChat.Models.ConversationChannels)
local getOtherParticipants = require(AppChat.Conversations.getOtherParticipants)
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local DataHydration = require(Parent.DataHydration)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local u69 = DataHydration.TrustedConnections.TrustedConnectionsStore.get()

return function(a1)
    -- Line: 30
    -- upvalues: useTokens (val), useTelemetry (val), ChatConversationTelemetryLayer (val), React (val)
    -- upvalues: ChatConversationTelemetryEvents (val), useGetConversationFromId (val), useLocalUserId (val)
    -- upvalues: Conversation (val), getOtherParticipants (val), useGetUserFromId (val), Signals (val), u69 (val)
    -- upvalues: SignalsReact (val), Foundation (val), ConversationFacePile (val), ConversationChannels (val)
    -- types: a1: table
    local v1 = useTokens()
    local u6 = useTelemetry(ChatConversationTelemetryLayer.Context)
    local useCallback = React.useCallback
    local v2 = {a1.navigateToChatDetails, u6}
    local v3 = useCallback(
        function() -- Line: 33; upvalues: u6 (val), ChatConversationTelemetryEvents (upval), a1 (val)
            u6.emit(
                ChatConversationTelemetryEvents.ConversationInfoBtnClicked,
                {}
            )

            a1.navigateToChatDetails()
        end,
        v2
    )
    local v4 = nil
    local titleText = a1.titleText
    local v5 = useGetConversationFromId(a1.conversationId)
    local v6 = useLocalUserId()
    local v7 = v5 and v5.conversationType == Conversation.Type.ONE_TO_ONE_CONVERSATION
    local u37 = if not v7 then nil else getOtherParticipants(v5, v6)[1]
    local v8 = useGetUserFromId(u37)
    local v9 = {u37}
    local v10 = SignalsReact.useSignalState(
        (React.useMemo(
            function() -- Line: 51; upvalues: Signals (upval), u37 (val), u69 (upval)
                return Signals.createComputed(function(a1) -- Line: 52; upvalues: u37 (upval), u69 (upval)
                    if u37 ~= nil and u37 ~= "" then
                        return (u69.getIsTrustedConnection(u37).data(a1))
                    end

                    return nil
                end)
            end,
            v9
        ))
    )

    if v8 then
        titleText = v5.title
        v4 = if not v10 then ("@%*"):format(v8.name) else ""
    end

    local createElement = React.createElement
    local View = Foundation.View
    local v11 = {Size = UDim2.new(1, 0, 1, 0)}
    local v12 = {}
    local createElement_2 = React.createElement
    local View_2 = Foundation.View
    local v13 = {
        Size = UDim2.new(1, 0, 1, 0),
        Position = UDim2.new(0, 0, 0, 0),
        cornerRadius = UDim.new(0, v1.Radius.Medium),
    }
    local v14 = {}
    local createElement_3 = React.createElement
    local v15 = {
        conversationId = a1.conversationId,
        titleText = titleText,
        titleStyle = v1.Typography.TitleLarge,
        onActivated = v3,
        subtitleText = v4,
        trustedConnectionIndicatorEnabled = not not v7,
    }
    v15.shouldShowUnfilteredChatIndicator = if v5 == nil then
        nil
    else
        if v5.moderationType ~= ConversationChannels.ModerationType.TrustedComms then
            nil
        else
            true
    v14.ConversationFacePile = createElement_3(ConversationFacePile, v15)
    v12.TitleContainer = createElement_2(View_2, v13, v14)

    return createElement(View, v11, v12)
end