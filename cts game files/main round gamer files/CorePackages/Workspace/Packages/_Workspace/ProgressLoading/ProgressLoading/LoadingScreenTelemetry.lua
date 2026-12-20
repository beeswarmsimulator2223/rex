-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProgressLoading.ProgressLoading.LoadingScreenTelemetry
-- Decompile time: 9.08 ms

local ProgressLoading = script:FindFirstAncestor("ProgressLoading")
local Parent = ProgressLoading.Parent
local TelemetryService = game:GetService("TelemetryService")
local QueueExperimentation = require(Parent.SocialExperiments).QueueExperimentation
local u18 = QueueExperimentation.getIsJoinNewServerButtonEnabled()

if not u18 then
    u18 = QueueExperimentation.getIsAutoJoinNewServerEnabled()
end

local FIntLoadingScreenQueuedStateButtonClickThrottleHundredthsPercent = (require(Parent.SharedFlags)).FIntLoadingScreenQueuedStateButtonClickThrottleHundredthsPercent
require(ProgressLoading.RatingDisplay.RatingDisplayControllerTypes)

local u29 = {
    Enum.TelemetryStandardizedField.AddPlaceId,
    Enum.TelemetryStandardizedField.AddUniverseId,
    Enum.TelemetryStandardizedField.AddOsInfo,
}
local u38 = {
    eventName = "loadingScreenQueuedStateButtonClick",
    description = "Event fired when the user clicks a queued-state action button on the loading screen.",
    links = "https://docs.google.com/document/d/1vbUe9xu9Hi6P7wpRpBC3jKHLXel03wCB-ezb9eJFCBc/edit?usp=sharing",
    backends = {"EventIngest"},
    throttlingPercentage = FIntLoadingScreenQueuedStateButtonClickThrottleHundredthsPercent,
}
u38.lastUpdated = {2026, 4, 8}

local function getDaysBucket(a1) -- Line: 95; types: a1: number?
    if a1 == nil then
        return "None"
    end

    if a1 <= 1 then
        return (tostring((math.max(a1, 0))))
    end

    if a1 <= 7 then
        return "2-7"
    end

    if a1 <= 30 then
        return "8-30"
    end

    if a1 <= 90 then
        return "31-90"
    end

    return "91+"
end

return {
    countPlayerLocalizationChoiceNotReady = function() -- Line: 21; upvalues: TelemetryService (val), u29 (val)
        TelemetryService:LogCounter(
            {
                eventName = "PlayerLocalizationChoiceNotReady",
                description = "Counter to track when the auto translate badge doesn't mount before the API response arrived.",
                links = "https://grafana.rbx.com/goto/cfe9j31p1wge8a?orgId=1",
                backends = {"RobloxTelemetryCounter"},
                lastUpdated = {2026, 2, 24},
            },
            {standardizedFields = u29},
            1
        )
    end,
    countPlayerLocalizationChoiceFailed = function(a1) -- Line: 32; upvalues: TelemetryService (val), u29 (val); types: a1: table
        TelemetryService:LogCounter(
            {
                eventName = "PlayerLocalizationChoiceFailed",
                description = "Counter to track when the player localization choice API returns an error.",
                links = "https://grafana.rbx.com/goto/cfe9j31p1wge8a?orgId=1",
                backends = {"RobloxTelemetryCounter"},
                lastUpdated = {2026, 2, 24},
            },
            {
                standardizedFields = u29,
                customFields = {responseCode = a1.responseCode, errorType = a1.errorType},
            },
            1
        )
    end,
    countAutoTranslateZeroUniverseId = function() -- Line: 49; upvalues: TelemetryService (val), u29 (val)
        TelemetryService:LogCounter(
            {
                eventName = "AutoTranslateZeroUniverseId",
                description = "Counter to track when AutoTranslateBadge skips the API request because universeId is 0.",
                links = "https://grafana.rbx.com/goto/cfe9j31p1wge8a?orgId=1",
                backends = {"RobloxTelemetryCounter"},
                lastUpdated = {2026, 3, 11},
            },
            {standardizedFields = u29},
            1
        )
    end,
    countRatingBadgeIconNotLoaded = function(a1) -- Line: 80; upvalues: TelemetryService (val), u29 (val); types: a1: string
        TelemetryService:LogCounter(
            {
                eventName = "RatingBadgeIconNotLoaded",
                description = "Counter to track when the rating badge is shown without its icon: the fetch failed or timed out, or the rating has no icon.",
                links = "https://grafana.rbx.com/goto/cfe9j31p1wge8a?orgId=1",
                backends = {"RobloxTelemetryCounter"},
                lastUpdated = {2026, 12, 1},
            },
            {standardizedFields = u29, customFields = {outcome = a1}},
            1
        )
    end,
    countRatingBadgePresentTimedOut = function() -- Line: 139; upvalues: TelemetryService (val), u29 (val)
        TelemetryService:LogCounter(
            {
                eventName = "RatingBadgePresentTimedOut",
                description = "Counter to track when the rating badge's icon gives no final load status in time, so its display time starts without it.",
                links = "https://grafana.rbx.com/goto/cfe9j31p1wge8a?orgId=1",
                backends = {"RobloxTelemetryCounter"},
                lastUpdated = {2026, 12, 8},
            },
            {standardizedFields = u29},
            1
        )
    end,
    countJoiningUniverseIdHintMismatch = function() -- Line: 60; upvalues: TelemetryService (val), u29 (val)
        TelemetryService:LogCounter(
            {
                eventName = "JoiningUniverseIdHintMismatch",
                description = "Counter to track when the launch universe id hint differs from the resolved universe id.",
                links = "https://grafana.rbx.com/goto/cfe9j31p1wge8a?orgId=1",
                backends = {"RobloxTelemetryCounter"},
                lastUpdated = {2026, 11, 19},
            },
            {standardizedFields = u29},
            1
        )
    end,
    countRatingRejoinEvaluated = function(a1) -- Line: 110; upvalues: TelemetryService (val), u29 (val)
        local v1 = {standardizedFields = u29}
        local v2 = {reason = a1.reason}
        local daysSinceRecorded = a1.daysSinceRecorded
        v2.daysBucket = if daysSinceRecorded == nil then
            "None"
        else
            if not (daysSinceRecorded <= 1) then
                if not (daysSinceRecorded <= 7) then
                    if not (daysSinceRecorded <= 30) then
                        if not (daysSinceRecorded <= 90) then "91+" else "31-90"
                    else
                        "8-30"
                else
                    "2-7"
            else
                tostring((math.max(daysSinceRecorded, 0)))
        v2.ratingChanged = if a1.ratingChanged ~= nil then tostring(a1.ratingChanged) else "None"
        v1.customFields = v2

        TelemetryService:LogCounter(
            {
                eventName = "RatingRejoinEvaluated",
                description = "Counter to track the re-join history check for a mature rating: why the hold was kept or skipped, days since the last recorded join, and whether the rating changed since.",
                links = "https://grafana.rbx.com/goto/cfe9j31p1wge8a?orgId=1",
                backends = {"RobloxTelemetryCounter"},
                lastUpdated = {2026, 12, 6},
            },
            v1,
            1
        )
    end,
    countRatingRejoinRecordFailed = function() -- Line: 128; upvalues: TelemetryService (val), u29 (val)
        TelemetryService:LogCounter(
            {
                eventName = "RatingRejoinRecordFailed",
                description = "Counter to track when a completed mature rating display could not be written to the re-join history.",
                links = "https://grafana.rbx.com/goto/cfe9j31p1wge8a?orgId=1",
                backends = {"RobloxTelemetryCounter"},
                lastUpdated = {2026, 12, 6},
            },
            {standardizedFields = u29},
            1
        )
    end,
    logQueuedStateButtonClick = function(a1) -- Line: 150; upvalues: u18 (val), TelemetryService (val), u38 (val)
        if u18 then
            TelemetryService:LogEvent(
                u38,
                {customFields = a1 or {}}
            )
        end
    end,
}