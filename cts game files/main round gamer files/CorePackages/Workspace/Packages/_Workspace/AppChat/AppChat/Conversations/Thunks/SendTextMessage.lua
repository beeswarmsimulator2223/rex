-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Conversations.Thunks.SendTextMessage
-- Decompile time: 0.64 ms

local SendMessageUsingPolicy = require(script.Parent.SendMessageUsingPolicy)
local SendChatTextMessagePolicy = require(script.Parent.SendPolicies.SendChatTextMessagePolicy)

return function(a1, a2, a3, a4) -- Line: 4; upvalues: SendChatTextMessagePolicy (val), SendMessageUsingPolicy (val)
    return SendMessageUsingPolicy((SendChatTextMessagePolicy:new(a1, a2, a3, a4)))
end