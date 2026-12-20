-- Script path: game:GetService("CoreGui").RobloxGui.Modules.VoiceChat.Components.getIconVoiceIndicator
-- Decompile time: 0.69 ms

local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local default = require(RobloxGui.Modules.VoiceChat.VoiceChatServiceManager).default

return function(a1, a2) -- Line: 5; upvalues: default (val); types: a1: string, a2: string
    return default:GetIcon(a1, a2)
end