-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CrossExperienceVoice.CrossExperienceVoice.Hooks.useVoiceStatus
-- Decompile time: 1.09 ms

local CrossExperienceVoice = script:FindFirstAncestor("CrossExperienceVoice")
local dependencies = require(CrossExperienceVoice.dependencies)
local useSelector = dependencies.RoactUtils.Hooks.RoactRodux.useSelector
local GetFFlagEnableCrossExpVoice = dependencies.SharedFlags.GetFFlagEnableCrossExpVoice

return function() -- Line: 8; upvalues: GetFFlagEnableCrossExpVoice (val), useSelector (val)
    if not GetFFlagEnableCrossExpVoice() then
        return nil
    end

    return useSelector(function(a1) -- Line: 12
        if a1 and a1.Squad and a1.Squad.CrossExperienceVoice then
            return a1.Squad.CrossExperienceVoice.Experience.voiceStatus
        end

        return nil
    end)
end