-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.MessageReactions.useMessageReactionCounts
-- Decompile time: 1.19 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local GetMessageReactionsViewModelStore = require(AppChat.Stores.GetMessageReactionsViewModelStore)

return function(a1)
    -- Line: 12
    -- upvalues: React (val), GetMessageReactionsViewModelStore (val), SignalsReact (val)
    -- types: a1: string
    local v1 = {a1}
    local v2 = React.useMemo(
        function() -- Line: 13; upvalues: GetMessageReactionsViewModelStore (upval), a1 (val)
            return GetMessageReactionsViewModelStore(false).getReactionCounts(a1)
        end,
        v1
    )

    SignalsReact.useSignalState(v2)

    return v2(false)
end