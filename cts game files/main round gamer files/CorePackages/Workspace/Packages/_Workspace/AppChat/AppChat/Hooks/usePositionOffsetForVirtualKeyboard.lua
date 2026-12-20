-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Hooks.usePositionOffsetForVirtualKeyboard
-- Decompile time: 0.74 ms

local AppChat = script:FindFirstAncestor("AppChat")
local ChatPlacementContext = require(AppChat.Contexts.ChatPlacementContext)
local useChatPlacementContext = ChatPlacementContext.useChatPlacementContext
local isPlacementInExperience = ChatPlacementContext.isPlacementInExperience

return function(a1)
    -- Line: 12
    -- upvalues: useChatPlacementContext (val), isPlacementInExperience (val)
    -- types: a1: table
    if not isPlacementInExperience(useChatPlacementContext().chatPlacement) then
        return nil
    end

    return 0
end