-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Analytics.AnalyticsPageEvents
-- Decompile time: 2.81 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
require(BuildExperience.Analytics.AnalyticsWindow)
require(BuildExperience.Analytics.Goals.GoalLockedActionId)

local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local FFlagBuildExperienceEventContextTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceEventContextTelemetry)

local function getGranularity(a1, a2) -- Line: 15; types: a1: number, a2: table?
    return {
        universeId = a1,
        placeId = if a2 == nil then nil else a2.placeId,
        conversationId = if a2 == nil then nil else a2.conversationId,
    }
end

return {
    goalImpression = function(a1, a2, a3, a4, a5)
        -- Line: 26
        -- upvalues: sendBuildExperienceEvent (val), FFlagBuildExperienceEventContextTelemetry (val)
        -- types: a1: number, a2: string, a3: string, a5: table?
        local v1

        if not FFlagBuildExperienceEventContextTelemetry then
            v1 = {universeId = a1}
        else
            v1 = {universeId = a1}
            v1.placeId = if a5 == nil then nil else a5.placeId
            v1.conversationId = if a5 == nil then nil else a5.conversationId
        end

        sendBuildExperienceEvent(
            "ANALYTICS_PAGE_GOAL_IMPRESSION",
            v1,
            {goalId = a2, state = a3, windowId = a4}
        )
    end,
    goalClick = function(a1, a2, a3)
        -- Line: 47
        -- upvalues: sendBuildExperienceEvent (val), FFlagBuildExperienceEventContextTelemetry (val)
        -- types: a1: number, a2: string, a3: table?
        local v1

        if not FFlagBuildExperienceEventContextTelemetry then
            v1 = {universeId = a1}
        else
            v1 = {universeId = a1}
            v1.placeId = if a3 == nil then nil else a3.placeId
            v1.conversationId = if a3 == nil then nil else a3.conversationId
        end

        sendBuildExperienceEvent(
            "ANALYTICS_PAGE_GOAL_CLICK",
            v1,
            {goalId = a2}
        )
    end,
    goalCtaImpression = function(a1, a2, a3, a4, a5)
        -- Line: 59
        -- upvalues: sendBuildExperienceEvent (val), FFlagBuildExperienceEventContextTelemetry (val)
        -- types: a1: number, a2: string, a4: string, a5: table?
        local v1

        if not FFlagBuildExperienceEventContextTelemetry then
            v1 = {universeId = a1}
        else
            v1 = {universeId = a1}
            v1.placeId = if a5 == nil then nil else a5.placeId
            v1.conversationId = if a5 == nil then nil else a5.conversationId
        end

        sendBuildExperienceEvent(
            "ANALYTICS_PAGE_GOAL_CTA_IMPRESSION",
            v1,
            {goalId = a2, actionId = a3, slot = a4}
        )
    end,
    goalCtaClick = function(a1, a2, a3, a4, a5)
        -- Line: 81
        -- upvalues: sendBuildExperienceEvent (val), FFlagBuildExperienceEventContextTelemetry (val)
        -- types: a1: number, a2: string, a4: string, a5: table?
        local v1

        if not FFlagBuildExperienceEventContextTelemetry then
            v1 = {universeId = a1}
        else
            v1 = {universeId = a1}
            v1.placeId = if a5 == nil then nil else a5.placeId
            v1.conversationId = if a5 == nil then nil else a5.conversationId
        end

        sendBuildExperienceEvent(
            "ANALYTICS_PAGE_GOAL_CTA_CLICK",
            v1,
            {goalId = a2, actionId = a3, slot = a4}
        )
    end,
}