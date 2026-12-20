-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Conversations.Thunks.SendPolicies.SendMessagePolicy
-- Decompile time: 1.14 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local Promise = require(Parent.Promise)
local v1 = {}
v1.__index = v1

function v1.onBeforeSendingMessage(a1, a2) -- Line: 9
end

function v1.sendMessage(a1, a2) -- Line: 11; upvalues: Promise (val)
    return Promise.reject("Not implemented")
end

function v1.onSuccess(a1, a2, a3) -- Line: 15
    return a3
end

function v1.onFailure(a1, a2, a3) -- Line: 19
    return a3
end

return v1