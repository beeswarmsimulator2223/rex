-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.MessageReactions.useMessageReactionPickerViewModel
-- Decompile time: 16.69 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Reactions = require(Parent.Reactions)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local Constants = require(AppChat.Stores.GetEmojiSetsStore.Constants)
local GetEmojiSetsStore = require(AppChat.Stores.GetEmojiSetsStore)
local GetMessageReactionPickerStore = require(AppChat.Stores.GetMessageReactionPickerStore)
local GetMessageReactionsViewModelStore = require(AppChat.Stores.GetMessageReactionsViewModelStore)
local sendMessageReaction = require(AppChat.Stores.GetMessageReactionsStore.sendMessageReaction)
local ReactionTelemetryConstants = require(script.Parent.ReactionTelemetryConstants)
local getViewerEmoteId = require(script.Parent.getViewerEmoteId)
local useReactionTelemetry = require(script.Parent.useReactionTelemetry)
local ClickAction = ReactionTelemetryConstants.ClickAction
local Component = ReactionTelemetryConstants.Component
local EventType = ReactionTelemetryConstants.EventType
local ReactionSource = ReactionTelemetryConstants.ReactionSource
local PopoverAlign = Foundation.Enums.PopoverAlign
local PopoverSide = Foundation.Enums.PopoverSide

local function useViewerReactionType(a1)
    -- Line: 31
    -- upvalues: React (val), GetMessageReactionsViewModelStore (val), Signals (val), GetEmojiSetsStore (val)
    -- upvalues: SignalsReact (val)
    -- types: a1: string
    local v1 = {a1}
    local v2 = React.useMemo(
        function()
            -- Line: 32
            -- upvalues: GetMessageReactionsViewModelStore (upval), a1 (val), Signals (upval), GetEmojiSetsStore (upval)
            local u5 = GetMessageReactionsViewModelStore(false).getDisplayReactions(a1)
            return (Signals.createComputed(function(a1) -- Line: 34; upvalues: u5 (val), GetEmojiSetsStore (upval)
                for i, j in u5(a1) do
                    if j.has_user_reacted then
                        return GetEmojiSetsStore(a1).getReactionType(j.emote_id, a1)
                    end
                end

                return nil
            end))
        end,
        v1
    )

    SignalsReact.useSignalState(v2)

    return v2(false)
end

return function(a1, a2, a3)
    -- Line: 48
    -- upvalues: Foundation (val), GetMessageReactionPickerStore (val), useReactionTelemetry (val), React (val)
    -- upvalues: EventType (val), Component (val), useViewerReactionType (val), GetEmojiSetsStore (val)
    -- upvalues: getViewerEmoteId (val), sendMessageReaction (val), ClickAction (val), ReactionSource (val)
    -- upvalues: Constants (val), Reactions (val), PopoverSide (val), PopoverAlign (val)
    -- types: a2: boolean, a3: table
    local v1 = Foundation.Hooks.useTokens()
    local u9 = GetMessageReactionPickerStore(false)
    local conversationId = a1.conversationId
    local messageId = a1.messageId
    local u15 = useReactionTelemetry(conversationId, messageId)
    local v2 = {a1, a2}

    React.useEffect(
        function() -- Line: 62; upvalues: a2 (val), u15 (val), EventType (upval), Component (upval), a1 (val)
            if a2 then
                u15(
                    EventType.Show,
                    Component.ReactionBar,
                    nil,
                    {open_source = a1.openSource}
                )
            end
        end,
        v2
    )

    v2 = {u9, u15}
    local v3 = React.useCallback(
        function() -- Line: 71; upvalues: u9 (val), u15 (val), EventType (upval), Component (upval)
            if u9.getOpenPicker(false) == nil then
                return
            end

            u15(EventType.Dismiss, Component.ReactionBar)
            u9.closePicker()
        end,
        v2
    )
    local u32 = useViewerReactionType(messageId)
    local v4 = {u32}
    v2 = React.useMemo(
        function() -- Line: 80; upvalues: u32 (val)
            if u32 == nil then
                return nil
            end

            return {[u32] = true}
        end,
        v4
    )
    local v5 = {u9, conversationId, messageId, u32, u15}
    v4 = {
        isOpen = a2,
        anchorRef = a3,
        onReactionSelected = React.useCallback(
            function(a1, a2)
                -- Line: 89
                -- upvalues: u9 (val), GetEmojiSetsStore (upval), u32 (val), getViewerEmoteId (upval), messageId (val)
                -- upvalues: sendMessageReaction (upval), conversationId (val), ClickAction (upval), u15 (val)
                -- upvalues: EventType (upval), Component (upval), ReactionSource (upval)
                -- types: a2: userdata
                local v1
                u9.closePicker()

                local v2 = GetEmojiSetsStore(false)
                local v3 = if not (a1 == u32) then v2.getEmoteId(a1, false) else nil

                if not v1 and v3 == nil then
                    return
                end

                local v4 = getViewerEmoteId(messageId)
                sendMessageReaction(conversationId, messageId, v3)

                local RemoveExisting = if not v1 then
                    if v4 == nil then ClickAction.AttachNew else ClickAction.ReplaceExisting
                else
                    ClickAction.RemoveExisting
                u15(
                    EventType.Click,
                    Component.ReactionEmoji,
                    v3 or v4,
                    {action = RemoveExisting}
                )

                if v1 then
                    u15(
                        EventType.Remove,
                        Component.ReactionEmoji,
                        v4,
                        {reaction_source = ReactionSource.ReactionBar}
                    )
                    return
                end

                u15(
                    EventType.Sent,
                    Component.ReactionEmoji,
                    v3,
                    {
                        reaction_source = ReactionSource.ReactionBar,
                        previous_reaction_emoji_id = v4,
                    }
                )
            end,
            v5
        ),
        onDismiss = v3,
        reactions = Constants.PICKER_REACTION_ORDER,
        reactionSize = Reactions.Enums.ReactionSize.Medium,
        selectedReactions = v2,
        side = {position = PopoverSide.Top, offset = v1.Size.Size_300},
    }
    local Start = if not a1.isIncoming then PopoverAlign.End else PopoverAlign.Start
    v4.align = Start

    return v4
end