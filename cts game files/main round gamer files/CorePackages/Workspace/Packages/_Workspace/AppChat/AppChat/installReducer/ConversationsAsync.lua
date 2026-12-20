-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.installReducer.ConversationsAsync
-- Decompile time: 2.31 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AppChatNetworking = require(Parent.AppChatNetworking)
local Rodux = require(Parent.Rodux)
local NetworkingChat = require(AppChat.Http.NetworkingChat)
local Immutable = require(Parent.AppCommonLib).Immutable
local createReducer = Rodux.createReducer
local v1 = {}

v1[NetworkingChat.GetUserConversations.Succeeded.name] = function(a1, a2) -- Line: 13; upvalues: Immutable (val)
    if #a2.responseBody < a2.queryArgs.pageSize then
        return Immutable.JoinDictionaries(
            a1,
            {oldestConversationIsFetched = true}
        )
    end

    return a1
end

v1[AppChatNetworking.rodux.GetUserConversations.Succeeded.name] = function(a1, a2)
    -- Line: 19
    -- upvalues: Immutable (val)
    local next_cursor = a2.responseBody.next_cursor

    if next_cursor ~= nil and next_cursor ~= "" then
        return a1
    end

    return Immutable.JoinDictionaries(
        a1,
        {oldestConversationIsFetched = true}
    )
end

return createReducer(
    {},
    v1
)