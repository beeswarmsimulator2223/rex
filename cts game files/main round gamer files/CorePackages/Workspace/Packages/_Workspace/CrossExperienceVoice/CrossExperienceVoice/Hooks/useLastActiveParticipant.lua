-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CrossExperienceVoice.CrossExperienceVoice.Hooks.useLastActiveParticipant
-- Decompile time: 2.02 ms

local EngineFeature = game:GetEngineFeature("AudioFocusManagement")
local CrossExperienceVoice = script:FindFirstAncestor("CrossExperienceVoice")
local dependencies = require(CrossExperienceVoice.dependencies)
local useSelector = dependencies.RoactUtils.Hooks.RoactRodux.useSelector
local useIsVoiceFocused = require(CrossExperienceVoice.Hooks.useIsVoiceFocused)
local GetFFlagEnableCrossExpVoice = dependencies.SharedFlags.GetFFlagEnableCrossExpVoice

return function()
    -- Line: 13
    -- upvalues: GetFFlagEnableCrossExpVoice (val), useIsVoiceFocused (val), useSelector (val), EngineFeature (val)
    if not GetFFlagEnableCrossExpVoice() then
        return nil
    end

    local v1 = useIsVoiceFocused()
    local v2 = useSelector(function(a1) -- Line: 19
        if a1 and a1.Squad and a1.Squad.CrossExperienceVoice then
            local v1
            local activeUserIds = a1.Squad.CrossExperienceVoice.Participants.activeUserIds

            for i = #activeUserIds, 1, -1 do
                v1 = a1.Squad.CrossExperienceVoice.Participants.participants[activeUserIds[i]]

                if v1 and not v1.isMuted then
                    return v1
                end
            end

            return nil
        end

        return nil
    end)

    if EngineFeature and not v1 then
        return nil
    end

    return v2
end