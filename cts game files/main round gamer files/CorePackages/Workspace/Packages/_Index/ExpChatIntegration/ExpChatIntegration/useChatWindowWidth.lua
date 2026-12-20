-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ExpChatIntegration.ExpChatIntegration.useChatWindowWidth
-- Decompile time: 0.48 ms

local Parent = (script:FindFirstAncestor("ExpChatIntegration")).Parent
local SignalsReact = require(Parent.SignalsReact)
local useChatPlatform = require(script.Parent.useChatPlatform)

return function() -- Line: 7; upvalues: useChatPlatform (val), SignalsReact (val)
    local getChatWindowWidth = useChatPlatform().getChatWindowWidth
    assert(getChatWindowWidth, "useChatWindowWidth requires the chat-window width feature to be enabled")

    return SignalsReact.useSignalState(getChatWindowWidth)
end