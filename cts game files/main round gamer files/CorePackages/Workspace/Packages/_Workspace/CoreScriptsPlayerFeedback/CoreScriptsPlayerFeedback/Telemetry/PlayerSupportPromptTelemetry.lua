-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreScriptsPlayerFeedback.CoreScriptsPlayerFeedback.Telemetry.PlayerSupportPromptTelemetry
-- Decompile time: 4.03 ms

local TelemetryService = game:GetService("TelemetryService")
local v1 = game:DefineFastInt("PlayerSupportPromptTelemetryThrottleHundredthsPercent", 10000)
local u11 = {
    Enum.TelemetryStandardizedField.AddPlaceId,
    Enum.TelemetryStandardizedField.AddUniverseId,
    Enum.TelemetryStandardizedField.AddSessionInfo,
    Enum.TelemetryStandardizedField.AddPlaySessionId,
}
local u16 = {
    eventName = "PlayerSupportPromptAction",
    description = "Funnel events for the player support ticket prompt.",
    backends = {"EventIngest"},
    throttlingPercentage = v1,
}
u16.lastUpdated = {2026, 9, 23}
local u23 = {
    Opened = "opened",
    Submitted = "submitted",
    Dismissed = "dismissed",
    ReportAbuseClicked = "report_abuse_clicked",
    EligibilityBlocked = "eligibility_blocked",
    ErrorShown = "error_shown",
    RejectionRetry = "rejection_retry",
    TicketResult = "ticket_result",
}
local v2 = {Submitted = "submitted", Failed = "failed", Rejected = "rejected"}
local u26 = {
    TICKET_CREATION_SUBMITTED = v2.Submitted,
    TICKET_CREATION_FAILED = v2.Failed,
    TICKET_CREATION_TEXT_FILTER_ERROR = v2.Rejected,
    TICKET_CREATION_GIBBERISH_ERROR = v2.Rejected,
}

local function fieldString(a1) -- Line: 75
    if a1 == nil then
        return ""
    end

    return (tostring(a1))
end

local u32 = {Action = u23, DismissMethod = {Escape = "escape", DialogClose = "dialog_close"}, TicketResult = v2}

function u32.log(a1) -- Line: 88; upvalues: TelemetryService (ref), u16 (val), u11 (val); types: a1: table
    pcall(function() -- Line: 89; upvalues: a1 (val), TelemetryService (upval), u16 (upval), u11 (upval)
        local v1 = {action = a1.action, category = a1.category or ""}
        local shareUserId = a1.shareUserId
        v1.share_user_id = if shareUserId ~= nil then tostring(shareUserId) else ""
        local shareUserIdRequired = a1.shareUserIdRequired
        v1.share_user_id_required = if shareUserIdRequired ~= nil then tostring(shareUserIdRequired) else ""
        local descriptionLength = a1.descriptionLength
        v1.description_length = if descriptionLength ~= nil then tostring(descriptionLength) else ""
        v1.dismiss_method = a1.dismissMethod or ""
        v1.reason = a1.reason or ""
        v1.result = a1.result or ""

        if a1.repliesDisabled ~= nil then
            v1.replies_disabled = tostring(a1.repliesDisabled)
        end

        TelemetryService:LogEvent(
            u16,
            {eventContext = "PlayerSupportPrompt", standardizedFields = u11, customFields = v1}
        )
    end)
end

function u32.logTicketResult(a1, a2)
    -- Line: 112
    -- upvalues: u26 (val), u32 (val), u23 (val)
    -- types: a1: string, a2: table?
    local v1 = u26[a1]

    if not v1 then
        return
    end

    local v2 = a2 or {}
    u32.log({
        action = u23.TicketResult,
        result = v1,
        reason = a1,
        category = v2.category,
        shareUserId = v2.shareUserId,
        descriptionLength = v2.descriptionLength,
    })
end

function u32.logUnavailableShown(a1) -- Line: 130; upvalues: u26 (val), u23 (val), u32 (val); types: a1: string
    if u26[a1] then
        return
    end

    u32.log({
        action = if string.sub(a1, 1, 43) ~= "TICKET_CREATION_ELIGIBILITY_FAILURE_REASON_" then
            u23.ErrorShown
        else
            u23.EligibilityBlocked,
        reason = a1,
    })
end

function u32._setServicesForTesting(a1) -- Line: 143; upvalues: TelemetryService (ref)
    TelemetryService = a1
end

return u32