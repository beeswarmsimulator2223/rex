-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.MessageReactions.MessageReactionChip
-- Decompile time: 4.81 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Reactions = require(Parent.Reactions)
local GetMessageReactionsSheetStore = require(AppChat.Stores.GetMessageReactionsSheetStore)
local useMessageReactionCounts = require(script.Parent.useMessageReactionCounts)

return React.memo(function(a1)
    -- Line: 22
    -- upvalues: useMessageReactionCounts (val), React (val), GetMessageReactionsSheetStore (val), Foundation (val)
    -- upvalues: Reactions (val)
    -- types: a1: table
    local v1 = useMessageReactionCounts(a1.messageId)
    local useCallback = React.useCallback
    local v2 = {a1.conversationId, a1.messageId}
    local v3 = useCallback(
        function() -- Line: 25; upvalues: GetMessageReactionsSheetStore (upval), a1 (val)
            GetMessageReactionsSheetStore(false).openSheet(a1.conversationId, a1.messageId)
        end,
        v2
    )

    if v1 == nil then
        return nil
    end

    return React.createElement(
        Foundation.View,
        {
            ZIndex = 2,
            testId = "MessageReactionChip",
            tag = {
                ["col align-y-bottom size-full-600"] = true,
                ["align-x-left"] = a1.isIncoming,
                ["align-x-right"] = not a1.isIncoming,
            },
            LayoutOrder = a1.layoutOrder,
        },
        {
            ReactionChip = if not a1.isHidden then
                React.createElement(
                    Reactions.ReactionChip,
                    {
                        reactionCounts = v1,
                        onActivated = if not a1.isDisabled then v3 else nil,
                    }
                )
            else
                nil,
        }
    )
end)