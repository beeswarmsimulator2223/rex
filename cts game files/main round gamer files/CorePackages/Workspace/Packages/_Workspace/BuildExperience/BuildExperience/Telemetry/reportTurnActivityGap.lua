-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Telemetry.reportTurnActivityGap
-- Decompile time: 2.74 ms

local TelemetryService = game:GetService("TelemetryService")
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local SharedFlags = require(Parent.SharedFlags)
local sendBuildExperienceStat = require(BuildExperience.Telemetry.sendBuildExperienceStat)
local FFlagBuildExperiencePromptFailureTelemetry = SharedFlags.FFlagBuildExperiencePromptFailureTelemetry

game:DefineFastInt("BuildExperienceTurnActivityGapMsThrottleHundredthsPercent", 0)

local u25 = {
    eventName = "buildExperienceTurnActivityGapMs",
    description = "Milliseconds between visible chat-turn UI updates during a live CAS turn.",
    backends = {"RobloxTelemetryStat"},
    lastUpdated = {2026, 6, 30},
}

local function shouldSample(a1) -- Line: 23; types: a1: number
    if a1 <= 0 then
        return false
    end

    if a1 >= 10000 then
        return true
    end

    return math.random(1, 10000) <= a1
end

return {
    log = function(a1, a2, a3)
        -- Line: 33
        -- upvalues: FFlagBuildExperiencePromptFailureTelemetry (val), sendBuildExperienceStat (val), u25 (val)
        -- upvalues: TelemetryService (val)
        -- types: a1: number, a2: boolean, a3: number?
        if FFlagBuildExperiencePromptFailureTelemetry then
            sendBuildExperienceStat({
                config = u25,
                sampleHundredthsPercent = game:GetFastInt("BuildExperienceTurnActivityGapMsThrottleHundredthsPercent"),
                value = math.max(0, (math.round(a1))),
                customFields = {universeId = a3, isFirstActivity = a2},
            })
            return
        end

        local FastInt = game:GetFastInt("BuildExperienceTurnActivityGapMsThrottleHundredthsPercent")

        if not (if not (FastInt <= 0) then
            if not (FastInt >= 10000) then math.random(1, 10000) <= FastInt else true
        else
            false) then
            return
        end

        TelemetryService:LogStat(
            u25,
            {customFields = {universeId = a3, isFirstActivity = a2}},
            (math.max(0, (math.floor(a1 + 0.5))))
        )
    end,
    TurnActivityGapStatConfig = u25,
}