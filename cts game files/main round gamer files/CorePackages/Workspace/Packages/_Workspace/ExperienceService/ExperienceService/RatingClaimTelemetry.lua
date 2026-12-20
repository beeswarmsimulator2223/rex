-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExperienceService.ExperienceService.RatingClaimTelemetry
-- Decompile time: 5.56 ms

local HttpService = game:GetService("HttpService")
require(script.Parent.GameProtocolTypes)

local u10 = {
    ClaimCounter = {
        eventName = "GameJoinRatingClaim",
        description = "Experience launches that claimed showedMaturityRating, by launch source",
        backends = {"RobloxTelemetryCounter"},
        lastUpdated = {2026, 11, 16},
    },
    ClaimEvent = {
        eventName = "gameJoinRatingClaim",
        throttlingPercentage = 10000,
        description = "Experience launch that claimed showedMaturityRating, keyed by joinAttemptId",
        backends = {"EventIngest"},
        lastUpdated = {2026, 11, 16},
    },
}
local u25 = {}
u25.TelemetryService = game:GetService("TelemetryService")

function u25.report(a1, a2) -- Line: 30; upvalues: HttpService (val), u25 (val), u10 (val); types: a2: string?
    if a1.showedMaturityRating ~= true then
        return a1
    end

    local joinAttemptId = a1.joinAttemptId

    if joinAttemptId == nil then
        joinAttemptId = string.lower(HttpService:GenerateGUID(false))
        a1 = table.clone(a1)
        a1.joinAttemptId = joinAttemptId
    end

    local TelemetryService = u25.TelemetryService
    TelemetryService:LogCounter(
        u10.ClaimCounter,
        {customFields = {source = a2 or "none"}},
        1
    )

    TelemetryService:LogEvent(
        u10.ClaimEvent,
        {
            customFields = {
                joinAttemptId = joinAttemptId,
                source = a2 or "none",
                placeId = tostring(a1.placeId or ""),
            },
        }
    )

    return a1
end

return u25