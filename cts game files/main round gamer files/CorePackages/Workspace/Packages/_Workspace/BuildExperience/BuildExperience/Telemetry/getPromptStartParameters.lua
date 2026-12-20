-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Telemetry.getPromptStartParameters
-- Decompile time: 0.84 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local FFlagBuildExperiencePromptIsInExperienceTelemetry = require(BuildExperience.Flags.FFlagBuildExperiencePromptIsInExperienceTelemetry)
local getAttachmentEventParameters = require(script.Parent.getAttachmentEventParameters)

return function(a1, a2)
    -- Line: 9
    -- upvalues: getAttachmentEventParameters (val), FFlagBuildExperiencePromptIsInExperienceTelemetry (val)
    -- types: a2: boolean
    local v1 = getAttachmentEventParameters.forPrompt(a1)
    v1.admitted = tostring(a2)

    if FFlagBuildExperiencePromptIsInExperienceTelemetry then
        v1.isInExperience = if game.GameId ~= 0 then "true" else "false"
    end

    return v1
end