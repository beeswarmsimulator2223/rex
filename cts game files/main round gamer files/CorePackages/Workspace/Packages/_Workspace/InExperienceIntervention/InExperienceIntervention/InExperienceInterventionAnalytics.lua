-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceIntervention.InExperienceIntervention.InExperienceInterventionAnalytics
-- Decompile time: 3.80 ms

local InExperienceIntervention = script:FindFirstAncestor("InExperienceIntervention")
local LocalPlayer = game:GetService("Players").LocalPlayer
local Parent = InExperienceIntervention.Parent
local EventIngestService = game:GetService("EventIngestService")
local EventIngest = (require(Parent.Analytics)).AnalyticsReporters.EventIngest
local Cryo = require(Parent.Cryo)
local u27 = EventIngest.new(EventIngestService)
local u28 = {
    EventContext = "InExperienceInterventionEvent",
    EventName = "InExperienceInterventionEvent",
    InterventionTypes = {
        Nudge = "INTERVENTION_CHAT_NUDGE",
        Timeout = "INTERVENTION_CHAT_TIMEOUT",
        PartyChatNudge = "INTERVENTION_PARTY_CHAT_NUDGE",
        PartyChatTimeout = "INTERVENTION_PARTY_CHAT_TIMEOUT",
        DictationSafetyReminder = "INTERVENTION_DICTATION_SAFETY_REMINDER",
    },
    EventTypes = {
        AppealClicked = "EVENT_APPEAL_CLICKED",
        CtaClicked = "EVENT_CTA_CLICKED",
        ModalAppeared = "EVENT_MODAL_APPEARED",
        ModalMessageReceived = "EVENT_MODAL_MESSAGE_RECEIVED",
        ToastMessageReceived = "EVENT_TOAST_MESSAGE_RECEIVED",
        NudgeToastAppeared = "EVENT_NUDGE_TOAST_APPEARED",
        NudgeToastDismissed = "EVENT_NUDGE_TOAST_DISMISSED",
        ChatAttemptToastAppeared = "EVENT_CHAT_ATTEMPT_TOAST_APPEARED",
        ChatAttemptToastDismissed = "EVENT_CHAT_ATTEMPT_TOAST_DISMISSED",
        DictationSafetyReminderToastAppeared = "EVENT_DICTATION_SAFETY_REMINDER_TOAST_APPEARED",
        DictationSafetyReminderToastDismissed = "EVENT_DICTATION_SAFETY_REMINDER_TOAST_DISMISSED",
        GetModerationDetailFailed = "EVENT_GET_MODERATION_DETAIL_FAILED",
    },
}
local UserId = 0

if LocalPlayer then
    UserId = LocalPlayer.UserId
end

local function u33(a1, a2, a3, a4, a5, a6, a7, a8) -- Line: 46; upvalues: UserId (ref), u28 (val), Cryo (val)
    local UnixTimestampMillis = DateTime.now().UnixTimestampMillis
    local v1 = {
        user_id = UserId,
        timestamp_milliseconds = UnixTimestampMillis,
        event_type = a1,
        intervention_type = a2,
        event_id = a4,
        evidence = a5,
        timeout_duration_seconds = a6,
        acknowledgeable = a8,
    }

    if a1 == u28.EventTypes.CtaClicked
        or a1 == u28.EventTypes.AppealClicked
        or a1 == u28.EventTypes.NudgeToastDismissed
        or a1 == u28.EventTypes.ChatAttemptToastDismissed
        or a1 == u28.EventTypes.DictationSafetyReminderToastDismissed then
        v1 = Cryo.Dictionary.join(
            {time_to_interact_seconds = (UnixTimestampMillis - a3) / 1000},
            v1
        )
    end

    if a1 == u28.EventTypes.GetModerationDetailFailed then
        v1 = Cryo.Dictionary.join(
            {error = a7},
            v1
        )
    end

    return v1
end

return {
    sendAnalyticsEvent = function(a1, a2, a3, a4, a5, a6, a7, a8) -- Line: 89; upvalues: u27 (val), u28 (val), u33 (val)
        u27:sendEventDeferred(u28.EventContext, u28.EventName, (u33(a1, a2, a3, a4, a5, a6, a7, a8)))
    end,
    Constants = u28,
}