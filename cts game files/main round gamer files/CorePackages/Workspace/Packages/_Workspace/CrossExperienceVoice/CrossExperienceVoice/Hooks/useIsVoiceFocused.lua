-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CrossExperienceVoice.CrossExperienceVoice.Hooks.useIsVoiceFocused
-- Decompile time: 1.24 ms

local CrossExperienceVoice = script:FindFirstAncestor("CrossExperienceVoice")
local AUDIO_FOCUS_MANAGEMENT = (require(CrossExperienceVoice.dependencies)).CrossExperience.Constants.AUDIO_FOCUS_MANAGEMENT
local useAudioCurrentContextId = require(CrossExperienceVoice.Hooks.useAudioCurrentContextId)
local CONTEXT_ID = AUDIO_FOCUS_MANAGEMENT.CEV.CONTEXT_ID

return function() -- Line: 10; upvalues: useAudioCurrentContextId (val), CONTEXT_ID (val)
    return useAudioCurrentContextId() == CONTEXT_ID
end