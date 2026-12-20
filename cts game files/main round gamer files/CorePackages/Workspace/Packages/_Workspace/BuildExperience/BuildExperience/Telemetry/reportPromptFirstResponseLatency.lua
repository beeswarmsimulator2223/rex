-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Telemetry.reportPromptFirstResponseLatency
-- Decompile time: 1.11 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local FIntBuildExperiencePromptFirstResponseMsThrottleHundredthsPercent = require(BuildExperience.Flags.FIntBuildExperiencePromptFirstResponseMsThrottleHundredthsPercent)
local sendBuildExperienceStat = require(BuildExperience.Telemetry.sendBuildExperienceStat)
local u13 = {
    eventName = "buildExperiencePromptFirstResponseMs",
    description = "Milliseconds from sending a Build chat prompt to its first visible response (agent text or tool activity), including backend retries.",
    backends = {"RobloxTelemetryStat"},
    lastUpdated = {2026, 10, 8},
}

return function(a1, a2)
    -- Line: 14
    -- upvalues: sendBuildExperienceStat (val), u13 (val)
    -- upvalues: FIntBuildExperiencePromptFirstResponseMsThrottleHundredthsPercent (val)
    -- types: a1: number, a2: boolean
    sendBuildExperienceStat({
        config = u13,
        sampleHundredthsPercent = FIntBuildExperiencePromptFirstResponseMsThrottleHundredthsPercent,
        value = math.max(0, (math.round(a1))),
        customFields = {stalled = a2},
    })
end