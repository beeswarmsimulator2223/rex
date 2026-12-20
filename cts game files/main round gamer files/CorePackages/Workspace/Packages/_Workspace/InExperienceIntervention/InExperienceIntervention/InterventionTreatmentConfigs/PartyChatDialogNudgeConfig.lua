-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceIntervention.InExperienceIntervention.InterventionTreatmentConfigs.PartyChatDialogNudgeConfig
-- Decompile time: 4.54 ms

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

local function onPartyChatNudgeUFRAppeal() -- Line: 17
end

local function onPartyChatNudgeUFRShown()
    -- Line: 18
    -- upvalues: interventionTreatmentShownSignal (val), Constants (val)
    interventionTreatmentShownSignal:fire(Constants.TreatmentType.PartyChatNudgeDialog)
end

local function onPartyChatNudgeAcknowledgementSuccess() -- Line: 21; upvalues: partyChatTimeoutReceivedSignal (val)
    partyChatTimeoutReceivedSignal:fire(nil)
end

return {
    configName = "PartyChatDialogNudge",
    shouldTriggerVisualTreatment = function(a1) -- Line: 27; upvalues: Constants (val)
        local v1 = false

        if a1.type == Constants.NotificationDialogType.Nudge then
            v1 = false

            if a1.modalType == Constants.NotificationModalType.Dialog then
                v1 = a1.abuseVector == Constants.AbuseVectorType.PartyChat
            end
        end

        return v1
    end,
    shouldTriggerBehavioralTreatment = function(a1) -- Line: 32; upvalues: FFlagAppChatReactiveFeatureRestrictions (val), Constants (val)
        local v1 = FFlagAppChatReactiveFeatureRestrictions

        if v1 then
            v1 = false

            if a1.type == Constants.NotificationDialogType.Nudge then
                v1 = false

                if a1.modalType == Constants.NotificationModalType.Dialog then
                    v1 = false

                    if a1.abuseVector == Constants.AbuseVectorType.PartyChat then
                        v1 = a1.acknowledgeable == true
                    end
                end
            end
        end

        return v1
    end,
    shouldTriggerEventReceived = function(a1) -- Line: 39; upvalues: Constants (val)
        local v1 = false

        if a1.type == Constants.NotificationDialogType.Nudge then
            v1 = false

            if a1.modalType == Constants.NotificationModalType.Dialog then
                v1 = a1.abuseVector == Constants.AbuseVectorType.PartyChat
            end
        end

        return v1
    end,
    onTriggerVisualTreatment = function(a1, a2)
        -- Line: 44
        -- upvalues: showFeatureRestrictionFromRealtime (val), AbuseVector (val), onPartyChatNudgeUFRAppeal (val)
        -- upvalues: onPartyChatNudgeUFRShown (val), FFlagAppChatReactiveFeatureRestrictions (val)
        -- upvalues: onPartyChatNudgeAcknowledgementSuccess (val)
        showFeatureRestrictionFromRealtime(
            AbuseVector.PartyChat,
            a2,
            {
                onAppeal = onPartyChatNudgeUFRAppeal,
                onShown = onPartyChatNudgeUFRShown,
                onAcknowledgementSuccess = if not FFlagAppChatReactiveFeatureRestrictions then
                    nil
                else
                    onPartyChatNudgeAcknowledgementSuccess,
            }
        )
    end,
    onTriggerBehavioralTreatment = function(a1) -- Line: 53; upvalues: partyChatTimeoutReceivedSignal (val)
        partyChatTimeoutReceivedSignal:fire(nil)
    end,
    onTriggerEventReceived = function(a1) -- Line: 56; upvalues: InterventionAnalytics (val), Constants (val)
        InterventionAnalytics.sendAnalyticsEvent(
            InterventionAnalytics.TelemetryConfigs.MessageReceived,
            {
                eventType = InterventionAnalytics.Constants.EventTypes.ModalMessageReceived,
                counterNamespace = InterventionAnalytics.Constants.CounterNamespaceTypes.PartyChat,
                interventionType = InterventionAnalytics.Constants.InterventionTypes.PartyChatNudge,
                renderedTimestamp = DateTime.now().UnixTimestampMillis,
                eventId = a1.decisionEventId,
                duration = a1.timeoutDurationSeconds,
                placement = Constants.InterventionPlacementType.InExperience,
            }
        )
    end,
}