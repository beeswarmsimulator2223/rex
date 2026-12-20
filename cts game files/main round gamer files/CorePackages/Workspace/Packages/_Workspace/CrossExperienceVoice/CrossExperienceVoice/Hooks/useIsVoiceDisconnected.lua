-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CrossExperienceVoice.CrossExperienceVoice.Hooks.useIsVoiceDisconnected
-- Decompile time: 0.89 ms

local CrossExperienceVoice = script:FindFirstAncestor("CrossExperienceVoice")
local Constants = (require(CrossExperienceVoice.dependencies)).CrossExperience.Constants
local useVoiceStatus = require(CrossExperienceVoice.Hooks.useVoiceStatus)

return function() -- Line: 8; upvalues: useVoiceStatus (val), Constants (val)
    return useVoiceStatus() == Constants.VOICE_STATUS.DISCONNECTED
end