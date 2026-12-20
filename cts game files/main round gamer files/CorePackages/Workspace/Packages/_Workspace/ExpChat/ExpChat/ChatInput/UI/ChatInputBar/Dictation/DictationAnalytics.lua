-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChatInput.UI.ChatInputBar.Dictation.DictationAnalytics
-- Decompile time: 8.99 ms

local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local TelemetryService = game:GetService("TelemetryService")
local Parent = (script:FindFirstAncestor("ExpChat")).Parent
local Analytics = (require(Parent.ExpChatShared)).Analytics
local EngineFeature = game:GetEngineFeature("RbxAnalyticsServiceExposePlaySessionId")
local u26 = {
    SttMode = "stt_mode",
    SttOutcome = "stt_outcome",
    EntryPoint = "entry_point",
    TriggerType = "trigger_type",
    Status = "status",
    Timestamp = "client_timestamp",
    PlaySessionId = "play_session_id",
    Success = "success",
    ErrorReason = "error_reason",
    LatencyMs = "latency_ms",
    CharCount = "char_count",
    FinalCharCount = "final_char_count",
    DurationSeconds = "duration_seconds",
    EditType = "edit_type",
    WasEdited = "was_edited",
    EditDistance = "edit_distance",
    TextStt = "text_stt",
    TextSent = "text_sent",
    TextSttTruncated = "text_stt_truncated",
    TextSentTruncated = "text_sent_truncated",
    DismissReason = "dismiss_reason",
    CanDeepLink = "can_deep_link",
}

local function getPlaySessionId() -- Line: 141; upvalues: EngineFeature (val), RbxAnalyticsService (val)
    if EngineFeature then
        return RbxAnalyticsService:GetPlaySessionId()
    end

    return ""
end

local u36 = {
    Started = {
        eventName = "ExpChatDictationStarted",
        description = "A user initiated a dictation session from the chat input mic. customFields: mode (standard/continuous), entry_point (tap/long_press).",
        links = "",
        backends = {"RobloxTelemetryCounter"},
        lastUpdated = {2026, 9, 9},
    },
    Ended = {
        eventName = "ExpChatDictationEnded",
        description = "A dictation recording session ended. Session-level only; continuous auto-chunk stops are excluded. customFields: mode, reason (user_manual/time_up/auto_pause/safety_intervention/rate_limited).",
        links = "",
        backends = {"RobloxTelemetryCounter"},
        lastUpdated = {2026, 11, 2},
    },
    VadStop = {
        eventName = "ExpChatDictationVadStop",
        description = "A standard-mode dictation recording ended early because the engine VAD finalized the utterance (end-of-speech detected) rather than the user tapping stop or the timer running out. customFields: mode.",
        links = "",
        backends = {"RobloxTelemetryCounter"},
        lastUpdated = {2026, 9, 10},
    },
    Permission = {
        eventName = "ExpChatDictationPermission",
        description = "Microphone permission resolved for a dictation attempt. customFields: mode, result (granted/denied/already_allowed).",
        links = "",
        backends = {"RobloxTelemetryCounter"},
        lastUpdated = {2026, 9, 9},
    },
    Transcription = {
        eventName = "ExpChatDictationTranscription",
        description = "A speech-to-text transcription completed for a dictation utterance. customFields: mode, result (success/failure).",
        links = "",
        backends = {"RobloxTelemetryCounter"},
        lastUpdated = {2026, 9, 9},
    },
    SafetyReminder = {
        eventName = "ExpChatDictationSafetyReminder",
        description = "A continuous-dictation message came back fully text-filtered and the once-per-session \"use kind words\" reminder was requested.",
        links = "",
        backends = {"RobloxTelemetryCounter"},
        lastUpdated = {2026, 9, 30},
    },
    MessageSent = {
        eventName = "ExpChatDictationMessageSent",
        description = "A chat message produced via dictation was sent. customFields: mode.",
        links = "",
        backends = {"RobloxTelemetryCounter"},
        lastUpdated = {2026, 9, 9},
    },
}
local u86 = TelemetryService

local function logDictationCounter(a1, a2) -- Line: 217; upvalues: u86 (ref); types: a1: table, a2: table
    if u86 then
        u86:LogCounter(
            a1,
            {customFields = a2},
            1
        )
    end
end

return {
    Events = {
        MicClick = "dictation_mic_click",
        PermissionPrompt = "dictation_permission_prompt",
        RecordingStart = "dictation_recording_start",
        RecordingStop = "dictation_recording_stop",
        VadStop = "dictation_vad_stop",
        TranscriptionDone = "transcription_done",
        TextEdit = "text_edit",
        MessageSent = "dictation_message_sent",
        FtuxShown = "dictation_ftux_shown",
        FtuxDismiss = "dictation_ftux_dismiss",
        MicToastShown = "dictation_mic_toast_shown",
        MicToastActivated = "dictation_mic_toast_activated",
        MicToastDismiss = "dictation_mic_toast_dismiss",
        SafetyReminderTriggered = "dictation_safety_reminder_triggered",
    },
    Properties = u26,
    Modes = {Standard = "standard", Continuous = "continuous"},
    EntryPoints = {Tap = "tap", LongPress = "long_press"},
    TriggerTypes = {
        UserManual = "user_manual",
        TimeUp = "time_up",
        AutoPause = "auto_pause",
        AutoChunk = "auto_chunk",
        SafetyIntervention = "safety_intervention",
        RateLimited = "rate_limited",
    },
    PermissionStatuses = {Granted = "granted", Denied = "denied", AlreadyAllowed = "already_allowed"},
    EditTypes = {Addition = "addition", Deletion = "deletion", FullClear = "full_clear", Mixed = "mixed"},
    Outcomes = {Full = "stt_full", Partial = "stt_partial"},
    DismissReasons = {Visibility = "visibility", UserInteraction = "user_interaction"},
    Counters = u36,
    fire = function(a1, a2)
        -- Line: 148
        -- upvalues: u26 (val), EngineFeature (val), RbxAnalyticsService (val), Analytics (val)
        -- types: a2: table?
        local v1 = if not a2 then {} else table.clone(a2)
        local PlaySessionId = u26.PlaySessionId
        v1[PlaySessionId] = if not EngineFeature then "" else RbxAnalyticsService:GetPlaySessionId()

        if v1[u26.Timestamp] == nil then
            v1[u26.Timestamp] = (os.clock())
        end

        Analytics.FireClientAnalyticsWithEventName(a1, v1)
    end,
    withTelemetryService = function(a1) -- Line: 213; upvalues: u86 (ref), TelemetryService (val)
        u86 = a1 or TelemetryService
    end,
    reportStartedCounter = function(a1, a2) -- Line: 223; upvalues: u36 (val), u86 (ref)
        local v1 = {mode = a1, entry_point = a2}

        if u86 then
            u86:LogCounter(
                u36.Started,
                {customFields = v1},
                1
            )
        end
    end,
    reportEndedCounter = function(a1, a2) -- Line: 227; upvalues: u36 (val), u86 (ref)
        local v1 = {mode = a1, reason = a2}

        if u86 then
            u86:LogCounter(
                u36.Ended,
                {customFields = v1},
                1
            )
        end
    end,
    reportVadStopCounter = function(a1) -- Line: 231; upvalues: u36 (val), u86 (ref)
        local v1 = {mode = a1}

        if u86 then
            u86:LogCounter(
                u36.VadStop,
                {customFields = v1},
                1
            )
        end
    end,
    reportPermissionCounter = function(a1, a2) -- Line: 235; upvalues: u36 (val), u86 (ref)
        local v1 = {mode = a1, result = a2}

        if u86 then
            u86:LogCounter(
                u36.Permission,
                {customFields = v1},
                1
            )
        end
    end,
    reportTranscriptionCounter = function(a1, a2) -- Line: 239; upvalues: u36 (val), u86 (ref); types: a2: boolean
        local v1 = {mode = a1 or "unknown", result = if not a2 then "failure" else "success"}

        if u86 then
            u86:LogCounter(
                u36.Transcription,
                {customFields = v1},
                1
            )
        end
    end,
    reportMessageSentCounter = function(a1) -- Line: 246; upvalues: u36 (val), u86 (ref)
        local v1 = {mode = a1}

        if u86 then
            u86:LogCounter(
                u36.MessageSent,
                {customFields = v1},
                1
            )
        end
    end,
    reportSafetyReminderCounter = function() -- Line: 250; upvalues: u36 (val), u86 (ref)
        if u86 then
            u86:LogCounter(
                u36.SafetyReminder,
                {customFields = {}},
                1
            )
        end
    end,
}