-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CrossExperienceVoice.CrossExperienceVoice.Hooks.useIsParticipantMuted
-- Decompile time: 1.26 ms

local CrossExperienceVoice = script:FindFirstAncestor("CrossExperienceVoice")
local dependencies = require(CrossExperienceVoice.dependencies)
local useSelector = dependencies.RoactUtils.Hooks.RoactRodux.useSelector
local GetFFlagEnableCrossExpVoice = dependencies.SharedFlags.GetFFlagEnableCrossExpVoice

return function(a1) -- Line: 8; upvalues: GetFFlagEnableCrossExpVoice (val), useSelector (val); types: a1: number
    if not GetFFlagEnableCrossExpVoice() then
        return nil
    end

    return useSelector(function(a1_2) -- Line: 12; upvalues: a1 (val)
        if a1_2 and a1_2.Squad and a1_2.Squad.CrossExperienceVoice then
            local v1 = a1_2.Squad.CrossExperienceVoice.Participants.participants[a1]

            if v1 then
                return v1.isMuted
            end

            return nil
        end

        return nil
    end)
end