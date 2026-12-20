-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InterventionShared.InterventionShared.InterventionAnalytics
-- Decompile time: 6.93 ms

local InterventionShared = script:FindFirstAncestor("InterventionShared")
local Players = game:GetService("Players")
local Parent = InterventionShared.Parent
local Cryo = require(Parent.Cryo)
local LoggingProtocol = require(Parent.LoggingProtocol)
local default = LoggingProtocol.default
local u18 = {
    EventContext = "InExperienceInterventionEvent",
    EventName = "InExperienceInterventionEvent",
    InterventionTypes = {
        Nudge = "INTERVENTION_CHAT_NUDGE",
        Timeout = "INTERVENTION_CHAT_TIMEOUT",
        PartyChatNudge = "INTERVENTION_PARTY_CHAT_NUDGE",
        PartyChatTimeout = "INTERVENTION_PARTY_CHAT_TIMEOUT",
        UFRNudge = "INTERVENTION_UFR_NUDGE",
        UFRTimeout = "INTERVENTION_UFR_TIMEOUT",
    },
    CounterNamespaceTypes = {PartyChat = "PartyChat"},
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
        DialogInterventionDismissSuccess = "EVENT_DIALOG_INTERVENTION_DISMISS_SUCCESS",
        DialogInterventionDismissFailed = "EVENT_DIALOG_INTERVENTION_DISMISS_FAILED",
        GetModerationDetailFailed = "EVENT_GET_MODERATION_DETAIL_FAILED",
    },
}
local v1 = {
    eventName = u18.EventName,
    backends = {LoggingProtocol.TelemetryBackends.EventIngest},
    formatCustomFields = function(a1) -- Line: 74; upvalues: Players (val), Cryo (val), u18 (val); types: a1: table
        local eventType = a1.eventType
        local interventionType = a1.interventionType
        local renderedTimestamp = a1.renderedTimestamp
        local eventId = a1.eventId
        local evidence = a1.evidence
        local duration = a1.duration
        local acknowledgeable = a1.acknowledgeable
        local UserId = Players and Players.LocalPlayer and Players.LocalPlayer.UserId or 0
        local UnixTimestampMillis = DateTime.now().UnixTimestampMillis
        local v1 = {
            user_id = tostring(UserId),
            timestamp_milliseconds = tostring(UnixTimestampMillis),
            event_type = eventType,
            intervention_type = interventionType,
            event_id = eventId,
            evidence = evidence,
        }
        v1.timeout_duration_seconds = if duration == nil then nil else tostring(duration)
        v1.placement = a1.placement

        if acknowledgeable ~= nil then
            v1 = Cryo.Dictionary.join(
                {acknowledgeable = tostring(acknowledgeable)},
                v1
            )
        end

        if a1.abuseVector ~= nil then
            v1 = Cryo.Dictionary.join(
                {abuse_vector = a1.abuseVector},
                v1
            )
        end

        if eventType == u18.EventTypes.CtaClicked
            or eventType == u18.EventTypes.AppealClicked
            or eventType == u18.EventTypes.NudgeToastDismissed
            or eventType == u18.EventTypes.ChatAttemptToastDismissed then
            v1 = Cryo.Dictionary.join(
                {
                    time_to_interact_seconds = tostring((UnixTimestampMillis - renderedTimestamp) / 1000),
                },
                v1
            )
        end

        if eventType == u18.EventTypes.DialogInterventionDismissFailed
            or eventType == u18.EventTypes.GetModerationDetailFailed then
            v1 = Cryo.Dictionary.join(
                {error = a1.error},
                v1
            )
        end

        return v1
    end,
}

local function v2(a1) -- Line: 137; upvalues: LoggingProtocol (val); types: a1: string
    return {
        counterSuffix = a1,
        backends = {LoggingProtocol.TelemetryBackends.Counter},
        formatCustomFields = function(a1) -- Line: 141; types: a1: table
            return {
                eventType = a1.eventType,
                interventionType = a1.interventionType,
                placement = a1.placement,
            }
        end,
    }
end

local v3 = {
    MessageReceived = {
        throttlingPercentage = 10000,
        description = "Intervention RTN message Received",
        loggingTypes = {Event = v1, Counter = v2("Message.Received")},
        lastUpdated = {2025, 3, 25},
    },
    DialogRendered = {
        throttlingPercentage = 10000,
        description = "Intervention Dialog Rendered",
        loggingTypes = {Event = v1, Counter = v2("Dialog.Rendered")},
        lastUpdated = {2025, 3, 25},
    },
    DialogCtaClicked = {
        throttlingPercentage = 10000,
        description = "Intervention Dialog CTA Clicked",
        loggingTypes = {Event = v1, Counter = v2("Dialog.Button.Cta")},
        lastUpdated = {2025, 3, 25},
    },
    DialogAppealClicked = {
        throttlingPercentage = 10000,
        description = "Intervention Dialog Appeal Clicked",
        loggingTypes = {Event = v1, Counter = v2("Dialog.Button.Appeal")},
        lastUpdated = {2025, 3, 25},
    },
    DialogInterventionDismissSuccess = {
        throttlingPercentage = 10000,
        description = "Intervention Dialog Intervention Dismiss Success",
        loggingTypes = {Event = v1},
        lastUpdated = {2025, 10, 20},
    },
    DialogInterventionDismissFailed = {
        throttlingPercentage = 10000,
        description = "Intervention Dialog Intervention Dismiss Failed",
        loggingTypes = {Event = v1},
        lastUpdated = {2025, 10, 20},
    },
    GetModerationDetailFailed = {
        throttlingPercentage = 10000,
        description = "Intervention Get Moderation Detail Failed",
        loggingTypes = {Event = v1},
        lastUpdated = {2026, 3, 27},
    },
}

return {
    sendAnalyticsEvent = function(a1, a2) -- Line: 214; upvalues: default (val); types: a1: table, a2: table
        local v1
        local loggingTypes = a1.loggingTypes

        if loggingTypes.Event then
            local Event = loggingTypes.Event
            v1 = Event.formatCustomFields(a2)

            default:logRobloxTelemetryEvent(
                {
                    eventName = Event.eventName,
                    backends = Event.backends,
                    throttlingPercentage = a1.throttlingPercentage,
                    lastUpdated = a1.lastUpdated,
                    description = a1.description,
                    links = a1.links,
                },
                Event.standardizedFields or {},
                v1
            )
        end

        if loggingTypes.Counter then
            local Counter = loggingTypes.Counter
            v1 = Counter.formatCustomFields(a2)

            default:logRobloxTelemetryCounter(
                {
                    eventName = ("Intervention.%*.%*"):format(a2.counterNamespace or "Unknown", Counter.counterSuffix),
                    backends = Counter.backends,
                    throttlingPercentage = a1.throttlingPercentage,
                    lastUpdated = a1.lastUpdated,
                    description = a1.description,
                    links = a1.links,
                },
                1,
                v1
            )
        end
    end,
    Constants = u18,
    TelemetryConfigs = v3,
}