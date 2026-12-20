-- Script path: game:GetService("CoreGui").RobloxGui.Modules.VoiceChat.Components.isVoiceServiceInitialized
-- Decompile time: 0.48 ms

local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local CorePackages = game:GetService("CorePackages")

require(CorePackages.Packages.Promise)

local default = require(RobloxGui.Modules.VoiceChat.VoiceChatServiceManager).default

return function() -- Line: 10; upvalues: default (val)
    return default:asyncInit()
end