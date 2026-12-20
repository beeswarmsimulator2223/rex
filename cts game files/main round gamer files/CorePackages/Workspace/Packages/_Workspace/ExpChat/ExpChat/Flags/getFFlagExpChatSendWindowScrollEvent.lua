-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Flags.getFFlagExpChatSendWindowScrollEvent
-- Decompile time: 0.84 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local getFFlagExpChatTelemetryEventTrigger = require(ExpChat.Flags.getFFlagExpChatTelemetryEventTrigger)

game:DefineFastFlag("ExpChatSendWindowScrollEvent", false)

return function() -- Line: 5; upvalues: getFFlagExpChatTelemetryEventTrigger (val)
    return game:GetFastFlag("ExpChatSendWindowScrollEvent") and getFFlagExpChatTelemetryEventTrigger()
end