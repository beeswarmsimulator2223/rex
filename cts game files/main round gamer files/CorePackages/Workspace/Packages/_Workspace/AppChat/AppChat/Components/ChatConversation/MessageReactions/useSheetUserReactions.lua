-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.MessageReactions.useSheetUserReactions
-- Decompile time: 2.15 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)

require(Parent.ReactionsUserList)

local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local GetEmojiSetsStore = require(AppChat.Stores.GetEmojiSetsStore)
local GetMessageReactionsViewModelStore = require(AppChat.Stores.GetMessageReactionsViewModelStore)
local toSheetUserReactions = require(script.Parent.toSheetUserReactions)

return function(a1)
    -- Line: 16
    -- upvalues: React (val), GetMessageReactionsViewModelStore (val), Signals (val), GetEmojiSetsStore (val)
    -- upvalues: toSheetUserReactions (val), SignalsReact (val)
    -- types: a1: string
    return (SignalsReact.useSignalState(
        (React.useMemo(
            function()
                -- Line: 17
                -- upvalues: GetMessageReactionsViewModelStore (upval), a1 (val), Signals (upval)
                -- upvalues: GetEmojiSetsStore (upval), toSheetUserReactions (upval)
                local v1 = GetMessageReactionsViewModelStore(false)
                local u5 = v1.getDisplayReactions(a1)
                local u8 = v1.getReactionCounts(a1)

                return Signals.createComputed(function(a1)
                    -- Line: 21
                    -- upvalues: GetEmojiSetsStore (upval), toSheetUserReactions (upval), u5 (val), u8 (val)
                    local u3 = GetEmojiSetsStore(a1)
                    return toSheetUserReactions(
                        u5(a1),
                        u8(a1) or {},
                        function(a1_2) -- Line: 26; upvalues: u3 (val), a1 (val); types: a1_2: string
                            return u3.getReactionType(a1_2, a1)
                        end
                    )
                end)
            end,
            {a1}
        ))
    ))
end