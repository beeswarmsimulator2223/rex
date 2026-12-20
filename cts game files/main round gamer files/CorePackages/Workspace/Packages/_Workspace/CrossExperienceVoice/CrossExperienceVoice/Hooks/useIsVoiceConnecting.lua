-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CrossExperienceVoice.CrossExperienceVoice.Hooks.useIsVoiceConnecting
-- Decompile time: 1.41 ms

local CrossExperienceVoice = script:FindFirstAncestor("CrossExperienceVoice")
local Constants = (require(CrossExperienceVoice.dependencies)).CrossExperience.Constants
local useVoiceStatus = require(CrossExperienceVoice.Hooks.useVoiceStatus)

return function() -- Line: 8; upvalues: useVoiceStatus (val), Constants (val)
    local v1 = useVoiceStatus()
    local v2 = true

    if v1 ~= Constants.VOICE_STATUS.RCC_CONNECTING then
        v2 = true

        if v1 ~= Constants.VOICE_STATUS.RCC_CONNECTED then
            v2 = true

            if v1 ~= Constants.VOICE_STATUS.RCC_RECONNECTING then
                v2 = true

                if v1 ~= Constants.VOICE_STATUS.VOICE_RECONNECTING then
                    v2 = v1 == Constants.VOICE_STATUS.VOICE_CONNECTING
                end
            end
        end
    end

    return v2
end