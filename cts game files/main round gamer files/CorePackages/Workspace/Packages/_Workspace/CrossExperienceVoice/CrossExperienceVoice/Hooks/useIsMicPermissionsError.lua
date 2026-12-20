-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CrossExperienceVoice.CrossExperienceVoice.Hooks.useIsMicPermissionsError
-- Decompile time: 0.73 ms

local CrossExperienceVoice = script:FindFirstAncestor("CrossExperienceVoice")
local Utils = (require(CrossExperienceVoice.dependencies)).CrossExperience.Utils
local useVoiceStatus = require(CrossExperienceVoice.Hooks.useVoiceStatus)

return function() -- Line: 10; upvalues: useVoiceStatus (val), Utils (val)
    local v1 = useVoiceStatus()

    if v1 == nil then
        return false
    end

    return (Utils.VoiceStatus.isMicPermissionsError(v1))
end