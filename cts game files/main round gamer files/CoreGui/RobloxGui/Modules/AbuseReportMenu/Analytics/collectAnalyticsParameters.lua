-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.Analytics.collectAnalyticsParameters
-- Decompile time: 3.11 ms

local AbuseReportMenu = script:FindFirstAncestor("AbuseReportMenu")
require(AbuseReportMenu.Components.Types)

local CorePackages = game:GetService("CorePackages")
local Cryo = require(CorePackages.Packages.Cryo)
local Constants = require(AbuseReportMenu.Components.Constants)

require(AbuseReportMenu.ReportAnything.Utility.ReportAnythingAnalytics)

local AbuseReportBuilder = require(AbuseReportMenu.ReportAnything.Utility.AbuseReportBuilder)

local function u32(a1, a2, a3) -- Line: 12; upvalues: AbuseReportBuilder (val), Cryo (val)
    local v1 = math.floor((workspace:GetServerTimeNow()) * 1000)
    local v2 = 0

    if 0 < a1.menuOpenedUnixTimestampMilliseconds then
        v2 = math.floor(v1 - a1.menuOpenedUnixTimestampMilliseconds)
    end

    return (Cryo.Dictionary.join(
        {
            placeId = game.PlaceId,
            isPortraitMode = a1.isPortraitMode,
            viewportSizeX = a1.viewportSizeX,
            viewportSizeY = a1.viewportSizeY,
            timeSpentMs = v2,
            experiencePersonChangeCount = a1.experiencePersonChangeCount,
            typeofabuseChangeCount = a1.typeofabuseChangeCount,
            personChangeCount = a1.personChangeCount,
            reasonChangeCount = a1.reasonChangeCount,
            captureSceneCount = a1.captureSceneCount,
            reasonSelection = a1.reasonSelection,
            commentAdded = a1.commentAdded,
            experiencePersonSelection = a1.experiencePersonSelection,
            annotationFinalCount = #a2.annotationPoints,
            avatarFinalCount = #(AbuseReportBuilder.interpretAnnotations(a2)),
            interactionType = if not a1.isSubmissionCompleted then 2 else 1,
            typeofabuseSelection = a1.typeofabuseSelection,
            memoryRequirementMet = a1.memoryRequirementMet,
            preselectedAbuseSelection = a1.preselectedAbuseSelection,
        },
        a3
    ))
end

return {
    forPersonReport = function(a1, a2, a3) -- Line: 59; upvalues: u32 (val), Constants (val)
        local v1 = u32(a1, a2, a3)
        local v2 = nil
        local Chat = Constants.AnalyticsAbuseMethods.Chat

        for k, v in pairs(Constants.AbuseMethodToAnalyticsMapping) do
            if k == a1.typeofabuseSelection then
                v2 = v
                Chat = v
            end
        end

        v1.typeofabuseSelection = v2
        v1.inferredTypeofabuseSelection = Chat

        return v1
    end,
    forExperienceReport = function(a1, a2, a3) -- Line: 81; upvalues: u32 (val), Constants (val)
        local v1 = u32(a1, a2, a3)
        v1.typeofabuseSelection = Constants.AnalyticsAbuseMethods.Game
        v1.inferredTypeofabuseSelection = Constants.AnalyticsAbuseMethods.Game

        return v1
    end,
}