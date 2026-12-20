-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CrossExperienceVoice.CrossExperienceVoice.Hooks.useIsBackgroundDMActive
-- Decompile time: 0.84 ms

local CrossExperienceVoice = script:FindFirstAncestor("CrossExperienceVoice")
local useBackgroundExperience = require(CrossExperienceVoice.Hooks.useBackgroundExperience)

return function() -- Line: 5; upvalues: useBackgroundExperience (val)
    local v1 = useBackgroundExperience()
    local jobId = v1 and v1.jobId
    local v2 = false

    if jobId ~= nil then
        v2 = jobId ~= ""
    end

    return v2
end