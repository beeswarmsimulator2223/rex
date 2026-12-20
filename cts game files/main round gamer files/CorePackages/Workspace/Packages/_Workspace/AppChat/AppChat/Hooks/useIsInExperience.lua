-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Hooks.useIsInExperience
-- Decompile time: 0.78 ms

local AppChat = script:FindFirstAncestor("AppChat")
local ChatPlacementContext = require(AppChat.Contexts.ChatPlacementContext)
local useChatPlacementContext = ChatPlacementContext.useChatPlacementContext
local isPlacementInExperience = ChatPlacementContext.isPlacementInExperience

return function() -- Line: 7; upvalues: useChatPlacementContext (val), isPlacementInExperience (val)
    return isPlacementInExperience(useChatPlacementContext().chatPlacement)
end