-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceIntervention.InExperienceIntervention.InterventionTreatmentConfigs.PartyChatDialogTimeoutConfig
-- Decompile time: 4.95 ms

local InExperienceIntervention = script:FindFirstAncestor("InExperienceIntervention")
local Parent = InExperienceIntervention.Parent
local AbuseVector = require(Parent.UniversalFeatureRestrictions.AbuseVector)
local Constants = require(Parent.InterventionShared).Utils.Constants
local InterventionAnalytics = require(Parent.InterventionShared).InterventionAnalytics
local interventionTreatmentShownSignal = require(Parent.InterventionShared).Signals.interventionTreatmentShownSignal
local partyChatTimeoutReceivedSignal = require(Parent.InterventionShared).Signals.partyChatTimeoutReceivedSignal
local showFeatureRestrictionFromRealtime = require(Parent.UniversalFeatureRestrictions.showFeatureRestrictionFromRealtime)
local FFlagAppChatReactiveFeatureRestrictions = require(Parent.SharedFlags).FFlagAppChatReactiveFeatureRestrictions

require(InExperienceIntervention.Utils.Types)

local function onPartyChatTimeoutUFRShown()
    -- Line: 16
    -- upvalues: interventionTreatmentShownSignal (val), Constants (val)
    interventionTreatmentShownSignal:fire(Constants.TreatmentType.PartyChatTimeoutDialog)
end

local function onPartyChatTimeoutAcknowledgementSuccess() -- Line: 19; upvalues: partyChatTimeoutReceivedSignal (val)
    partyChatTimeoutReceivedSignal:fire(nil)
end

local function onPartyChatTimeoutUFRAppeal() -- Line: 24
end

return {
    configName = "PartyChatDialogNudge",
    shouldTriggerVisualTreatment = function(a1) -- Line: 28; upvalues: Constants (val)
        local v1 = false

        if a1.type == Constants.NotificationDialogType.Timeout then
            v1 = a1.abuseVector == Constants.AbuseVectorType.PartyChat
        end

        return v1
    end,
    shouldTriggerBehavioralTreatment = function(a1) -- Line: 32; upvalues: Constants (val)
        local v1 = false

        if a1.type == Constants.NotificationDialogType.Timeout then
            v1 = a1.abuseVector == Constants.AbuseVectorType.PartyChat
        end

        return v1
    end,
    shouldTriggerEventReceived = function(a1) -- Line: 36; upvalues: Constants (val)
        local v1 = false

        if a1.type == Constants.NotificationDialogType.Timeout then
            v1 = a1.abuseVector == Constants.AbuseVectorType.PartyChat
        end

        return v1
    end,
    onTriggerVisualTreatment = function(a1, a2)
        -- Line: 40
        -- upvalues: showFeatureRestrictionFromRealtime (val), AbuseVector (val), onPartyChatTimeoutUFRAppeal (val)
        -- upvalues: onPartyChatTimeoutUFRShown (val), FFlagAppChatReactiveFeatureRestrictions (val)
        -- upvalues: onPartyChatTimeoutAcknowledgementSuccess (val)
        showFeatureRestrictionFromRealtime(
            AbuseVector.PartyChat,
            a2,
            {
                onAppeal = onPartyChatTimeoutUFRAppeal,
                onShown = onPartyChatTimeoutUFRShown,
                onAcknowledgementSuccess = if not FFlagAppChatReactiveFeatureRestrictions then
                    nil
                else
                    onPartyChatTimeoutAcknowledgementSuccess,
            }
        )
    end,
    onTriggerBehavioralTreatment = function(a1) -- Line: 49; upvalues: partyChatTimeoutReceivedSignal (val)
        partyChatTimeoutReceivedSignal:fire(a1.vectorTargetId)
    end,
    onTriggerEventReceived = function(a1) -- Line: 52; upvalues: InterventionAnalytics (val), Constants (val)
        InterventionAnalytics.sendAnalyticsEvent(
            InterventionAnalytics.TelemetryConfigs.MessageReceived,
            {
                eventType = InterventionAnalytics.Constants.EventTypes.ModalMessageReceived,
                counterNamespace = InterventionAnalytics.Constants.CounterNamespaceTypes.PartyChat,
                interventionType = InterventionAnalytics.Constants.InterventionTypes.PartyChatTimeout,
                renderedTimestamp = DateTime.now().UnixTimestampMillis,
                eventId = a1.decisionEventId,
                duration = a1.timeoutDurationSeconds,
                placement = Constants.InterventionPlacementType.InExperience,
            }
        )
    end,
}