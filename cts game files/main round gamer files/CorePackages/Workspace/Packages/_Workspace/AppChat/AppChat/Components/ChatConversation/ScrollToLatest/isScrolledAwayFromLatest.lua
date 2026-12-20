-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.ScrollToLatest.isScrolledAwayFromLatest
-- Decompile time: 0.81 ms

local AppChat = script:FindFirstAncestor("AppChat")
local FIntAppChatScrollToLatestThresholdPercent = require(AppChat.Flags.FIntAppChatScrollToLatestThresholdPercent)

return function(a1, a2, a3)
    -- Line: 8
    -- upvalues: FIntAppChatScrollToLatestThresholdPercent (val)
    -- types: a1: number, a2: number, a3: number?
    if a2 <= 0 then
        return false
    end

    return a2 * math.max(0, a3 or FIntAppChatScrollToLatestThresholdPercent) / 100 < a1
end