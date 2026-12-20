-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ExpChatIntegration.ExpChatIntegration.useChatInputBarSettings
-- Decompile time: 0.46 ms

local Parent = (script:FindFirstAncestor("ExpChatIntegration")).Parent
local SignalsReact = require(Parent.SignalsReact)
local useChatPlatform = require(script.Parent.useChatPlatform)

return function() -- Line: 8; upvalues: useChatPlatform (val), SignalsReact (val)
    return SignalsReact.useSignalState((useChatPlatform()).getChatInputBarSettings)
end