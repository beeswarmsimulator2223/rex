-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CrossExperienceVoice.CrossExperienceVoice.Hooks.useIsActiveParticipant
-- Decompile time: 1.35 ms

local EngineFeature = game:GetEngineFeature("AudioFocusManagement")
local CrossExperienceVoice = script:FindFirstAncestor("CrossExperienceVoice")
local dependencies = require(CrossExperienceVoice.dependencies)
local useSelector = dependencies.RoactUtils.Hooks.RoactRodux.useSelector
local GetFFlagEnableCrossExpVoice = dependencies.SharedFlags.GetFFlagEnableCrossExpVoice
local useIsVoiceFocused = require(CrossExperienceVoice.Hooks.useIsVoiceFocused)

return function(a1)
    -- Line: 11
    -- upvalues: GetFFlagEnableCrossExpVoice (val), useIsVoiceFocused (val), useSelector (val), EngineFeature (val)
    -- types: a1: number
    if not GetFFlagEnableCrossExpVoice() then
        return false
    end

    local v1 = useIsVoiceFocused()
    local v2 = useSelector(function(a1_2) -- Line: 16; upvalues: a1 (val)
        if a1_2 and a1_2.Squad and a1_2.Squad.CrossExperienceVoice then
            if table.find(a1_2.Squad.CrossExperienceVoice.Participants.activeUserIds, a1)
                == nil then
                return false
            end

            local v1 = a1_2.Squad.CrossExperienceVoice.Participants.participants[a1]

            return v1 and not v1.isMuted
        end

        return false
    end)

    if EngineFeature and not v1 then
        return false
    end

    return v2
end