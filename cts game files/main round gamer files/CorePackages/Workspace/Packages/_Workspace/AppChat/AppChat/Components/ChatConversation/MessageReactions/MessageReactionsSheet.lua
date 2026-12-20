-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.MessageReactions.MessageReactionsSheet
-- Decompile time: 9.43 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local UserInputService = game:GetService("UserInputService")
local LocalUserIdStore = require(Parent.LocalUserIdStore).LocalUserIdStore
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local React = require(Parent.React)
local ReactionsUserList = require(Parent.ReactionsUserList)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local BackHandlerContext = require(AppChat.Contexts.BackHandlerContext)
local Enums = require(AppChat.MessageData.Enums)
local GetConversationMessageStore = require(AppChat.Stores.GetConversationMessageStore)
local GetMessageReactionsSheetStore = require(AppChat.Stores.GetMessageReactionsSheetStore)
local sendMessageReaction = require(AppChat.Stores.GetMessageReactionsStore.sendMessageReaction)
local ReactionTelemetryConstants = require(script.Parent.ReactionTelemetryConstants)
local getViewerEmoteId = require(script.Parent.getViewerEmoteId)
local useReactionTelemetry = require(script.Parent.useReactionTelemetry)
local useSheetUserReactions = require(script.Parent.useSheetUserReactions)
local Component = ReactionTelemetryConstants.Component
local EventType = ReactionTelemetryConstants.EventType
local ReactionSource = ReactionTelemetryConstants.ReactionSource

local function closeSheet() -- Line: 32; upvalues: GetMessageReactionsSheetStore (val)
    GetMessageReactionsSheetStore(false).closeSheet()
end

local function OpenSheet(a1)
    -- Line: 36
    -- upvalues: useSheetUserReactions (val), SignalsReact (val), LocalUserIdStore (val), useLocalization (val)
    -- upvalues: UserInputService (val), React (val), Signals (val), GetConversationMessageStore (val), Enums (val)
    -- upvalues: BackHandlerContext (val), closeSheet (val), useReactionTelemetry (val), EventType (val)
    -- upvalues: Component (val), getViewerEmoteId (val), sendMessageReaction (val), ReactionSource (val)
    -- upvalues: ReactionsUserList (val)
    -- types: a1: table
    local v1 = useSheetUserReactions(a1.messageId)
    local v2 = SignalsReact.useSignalState(LocalUserIdStore.getCurrentUserId)
    local v3 = useLocalization({
        title = "Feature.Chat.Label.Reactions",
        removeHint = if not UserInputService.TouchEnabled then
            "Feature.Chat.Label.SelectToRemove"
        else
            if UserInputService.MouseEnabled then
                "Feature.Chat.Label.SelectToRemove"
            else
                "Feature.Chat.Label.TapToRemove",
    })
    local useMemo = React.useMemo
    local v4 = {a1.messageId}
    local v5 = SignalsReact.useSignalState(
        (useMemo(
            function()
                -- Line: 47
                -- upvalues: Signals (upval), GetConversationMessageStore (upval), a1 (val), Enums (upval)
                return Signals.createComputed(function(a1_2)
                    -- Line: 48
                    -- upvalues: GetConversationMessageStore (upval), a1 (upval), Enums (upval)
                    local v1 = GetConversationMessageStore(false).getMessage(a1.messageId, a1_2)
                    local v2 = true

                    if v1 ~= nil then
                        v2 = v1.visibility == Enums.MessageVisibility.Hidden
                    end

                    return v2
                end)
            end,
            v4
        ))
    )
    local u38 = React.useContext(BackHandlerContext)
    local v6 = {u38}

    React.useLayoutEffect(
        function() -- Line: 57; upvalues: u38 (val), closeSheet (upval)
            return u38(closeSheet)
        end,
        v6
    )

    local u48 = useReactionTelemetry(a1.conversationId, a1.messageId)
    React.useEffect(
        function() -- Line: 64; upvalues: u48 (val), EventType (upval), Component (upval)
            u48(EventType.Show, Component.WhoReactedList)
        end,
        {}
    )

    return React.createElement(
        ReactionsUserList.ReactionsUserListSheet,
        {
            title = v3.title,
            userReactions = v1,
            localUserId = if not v5 then v2 else nil,
            tapToRemoveText = v3.removeHint,
            onRemoveReaction = React.useCallback(
                function()
                    -- Line: 68
                    -- upvalues: getViewerEmoteId (upval), a1 (val), sendMessageReaction (upval), u48 (val)
                    -- upvalues: EventType (upval), Component (upval), ReactionSource (upval)
                    local v1 = getViewerEmoteId(a1.messageId)
                    sendMessageReaction(a1.conversationId, a1.messageId, nil)

                    u48(
                        EventType.Remove,
                        Component.ReactionEmoji,
                        v1,
                        {reaction_source = ReactionSource.WhoReactedList}
                    )
                end,
                {a1.conversationId, a1.messageId, u48}
            ),
            onClose = closeSheet,
        }
    )
end

return React.memo(function()
    -- Line: 86
    -- upvalues: SignalsReact (val), GetMessageReactionsSheetStore (val), React (val), OpenSheet (val)
    local v1 = SignalsReact.useSignalState(GetMessageReactionsSheetStore(false).getOpenSheet)

    if v1 == nil then
        return nil
    end

    return React.createElement(
        OpenSheet,
        {
            key = v1.messageId,
            conversationId = v1.conversationId,
            messageId = v1.messageId,
        }
    )
end)