-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Middleware.SignalsUnreadMessageCountMiddleware
-- Decompile time: 1.25 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AppChatNetworking = require(Parent.AppChatNetworking)
local GetUnreadMessageCountStore = require(AppChat.Stores.GetUnreadMessageCountStore)
local u14 = {}

u14[AppChatNetworking.rodux.GetConversationMetadata.Succeeded.name] = function(a1)
    -- Line: 8
    -- upvalues: GetUnreadMessageCountStore (val)
    GetUnreadMessageCountStore(false).receivedConversationMetadata(a1.responseBody)
end

return function(a1, a2) -- Line: 16; upvalues: u14 (val); types: a1: function
    return function(a1_2) -- Line: 17; upvalues: a1 (val), u14 (upval)
        local v1 = a1(a1_2)
        local v2 = u14[a1_2.type]

        if v2 then
            v2(a1_2)
        end

        return v1
    end
end