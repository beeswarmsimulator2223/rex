-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.GetFFlagEnableCrossExperienceVoiceCaptureMute
-- Decompile time: 1.33 ms

local GetFFlagEnableCrossExpVoice = require(script.Parent.GetFFlagEnableCrossExpVoice)
return function() -- Line: 3; upvalues: GetFFlagEnableCrossExpVoice (val)
    return GetFFlagEnableCrossExpVoice() and game:GetEngineFeature("CrossExperienceVoiceMuteAll")
end