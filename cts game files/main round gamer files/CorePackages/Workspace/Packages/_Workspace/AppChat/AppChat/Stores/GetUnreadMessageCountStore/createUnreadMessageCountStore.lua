-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Stores.GetUnreadMessageCountStore.createUnreadMessageCountStore
-- Decompile time: 0.96 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
require(Parent.Signals)

local createSessionScopedSignal = require(Parent.SignalsUtils).createSessionScopedSignal
require(Parent.AppChatNetworking)

return function() -- Line: 18; upvalues: createSessionScopedSignal (val)
    local v1, u3 = createSessionScopedSignal(0)
    return {
        getUnreadMessageCount = v1,
        receivedConversationMetadata = function(a1) -- Line: 21; upvalues: u3 (val)
            if a1 and a1.global_unread_message_count then
                u3(a1.global_unread_message_count)
            end
        end,
        reset = function() -- Line: 27; upvalues: u3 (val)
            u3(0)
        end,
    }
end