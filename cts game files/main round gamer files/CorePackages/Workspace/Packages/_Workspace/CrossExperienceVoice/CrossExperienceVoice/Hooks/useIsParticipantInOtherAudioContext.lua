-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CrossExperienceVoice.CrossExperienceVoice.Hooks.useIsParticipantInOtherAudioContext
-- Decompile time: 1.28 ms

local CrossExperienceVoice = script:FindFirstAncestor("CrossExperienceVoice")
local dependencies = require(CrossExperienceVoice.dependencies)
local useSelector = dependencies.RoactUtils.Hooks.RoactRodux.useSelector
local GetFFlagEnableCrossExpVoice = dependencies.SharedFlags.GetFFlagEnableCrossExpVoice

return function(a1, a2)
    -- Line: 8
    -- upvalues: GetFFlagEnableCrossExpVoice (val), useSelector (val)
    -- types: a1: number, a2: number
    if not GetFFlagEnableCrossExpVoice() then
        return nil
    end

    return useSelector(function(a1_2) -- Line: 12; upvalues: a1 (val), a2 (val)
        if a1_2 and a1_2.Squad and a1_2.Squad.CrossExperienceVoice then
            return a1_2.Squad.CrossExperienceVoice.Participants.publicVoiceFocusedUserIds[a1]
                == true
                ~= (a1_2.Squad.CrossExperienceVoice.Participants.publicVoiceFocusedUserIds[a2]
                    == true)
        end

        return nil
    end)
end