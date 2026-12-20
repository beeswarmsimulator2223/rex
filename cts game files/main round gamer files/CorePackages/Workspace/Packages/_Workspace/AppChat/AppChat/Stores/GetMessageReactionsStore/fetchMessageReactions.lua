-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Stores.GetMessageReactionsStore.fetchMessageReactions
-- Decompile time: 1.44 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AppChatNetworking = require(Parent.AppChatNetworking)
local u16 = (require(AppChat.Logger)):new(script.Name)
local GetMessageReactionsStore = require(AppChat.Stores.GetMessageReactionsStore)

return function(a1, a2)
    -- Line: 14
    -- upvalues: AppChatNetworking (val), GetMessageReactionsStore (val), u16 (val)
    -- types: a1: string, a2: table
    return ((AppChatNetworking.http.GetMessages(
        nil,
        a1,
        a2,
        {include_reactions = true}
    )):andThen(function(a1) -- Line: 17; upvalues: GetMessageReactionsStore (upval)
        if a1.responseBody then
            GetMessageReactionsStore(false).ingestMessageReactions(a1.responseBody.messages)
        end
    end)):catch(function(a1_2) -- Line: 22; upvalues: u16 (upval), a1 (val), a2 (val)
        u16:warning("Failed to fetch reactions for conversationId: {}, messageIds: {}, error: {}", a1, table.concat(a2, ","), (tostring(a1_2)))
    end)
end