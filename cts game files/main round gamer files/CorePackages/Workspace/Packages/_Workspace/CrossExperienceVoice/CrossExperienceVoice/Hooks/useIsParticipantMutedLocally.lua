-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CrossExperienceVoice.CrossExperienceVoice.Hooks.useIsParticipantMutedLocally
-- Decompile time: 1.11 ms

local CrossExperienceVoice = script:FindFirstAncestor("CrossExperienceVoice")
local useSelector = require(CrossExperienceVoice.dependencies).RoactUtils.Hooks.RoactRodux.useSelector

return function(a1) -- Line: 7; upvalues: useSelector (val); types: a1: number
    return useSelector(function(a1_2) -- Line: 8; upvalues: a1 (val)
        if a1_2 and a1_2.Squad and a1_2.Squad.CrossExperienceVoice then
            local v1 = a1_2.Squad.CrossExperienceVoice.Participants.participants[a1]

            if v1 then
                return v1.isMutedLocally
            end

            return nil
        end

        return nil
    end)
end