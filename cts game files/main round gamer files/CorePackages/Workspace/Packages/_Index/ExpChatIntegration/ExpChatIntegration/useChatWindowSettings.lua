-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ExpChatIntegration.ExpChatIntegration.useChatWindowSettings
-- Decompile time: 0.28 ms

local useChatPlatform = require(script.Parent.useChatPlatform)
require(script.Parent.ChatPlatformContext)

return function() -- Line: 8; upvalues: useChatPlatform (val)
    return useChatPlatform().chatWindowSettings
end