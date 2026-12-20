-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Telemetry.sendBuildExperienceStat
-- Decompile time: 1.07 ms

local TelemetryService = game:GetService("TelemetryService")
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local shouldSampleHundredthsPercent = require(BuildExperience.Telemetry.shouldSampleHundredthsPercent)

return function(a1)
    -- Line: 21
    -- upvalues: shouldSampleHundredthsPercent (val), TelemetryService (val)
    -- types: a1: table
    local sampleHundredthsPercent = a1.sampleHundredthsPercent

    if sampleHundredthsPercent and not shouldSampleHundredthsPercent(sampleHundredthsPercent) then
        return
    end

    TelemetryService:LogStat(
        a1.config,
        {customFields = a1.customFields},
        a1.value
    )
end