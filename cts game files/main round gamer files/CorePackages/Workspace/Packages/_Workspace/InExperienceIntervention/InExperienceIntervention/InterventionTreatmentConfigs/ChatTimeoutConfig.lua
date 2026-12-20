-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceIntervention.InExperienceIntervention.InterventionTreatmentConfigs.ChatTimeoutConfig
-- Decompile time: 2.42 ms

local InExperienceIntervention = script:FindFirstAncestor("InExperienceIntervention")
local Parent = InExperienceIntervention.Parent
local Constants = require(Parent.InterventionShared).Utils.Constants
local experienceChatInterventionShownSignal = require(Parent.InterventionShared).Signals.experienceChatInterventionShownSignal
local FFlagExpChatDictationStopOnSafetyIntervention = require(Parent.SharedFlags).FFlagExpChatDictationStopOnSafetyIntervention

require(InExperienceIntervention.Utils.Types)

local InExperienceInterventionAnalytics = require(InExperienceIntervention.InExperienceInterventionAnalytics)

return {
    configName = "ChatTimeout",
    shouldTriggerVisualTreatment = function(a1) -- Line: 14; upvalues: Constants (val)
        local v1 = false

        if a1.type == Constants.NotificationDialogType.Timeout then
            v1 = false

            if a1.abuseVector == Constants.AbuseVectorType.ExperienceChat then
                v1 = not a1.acknowledgeable
            end
        end

        return v1
    end,
    shouldTriggerBehavioralTreatment = function(a1) -- Line: 19; upvalues: Constants (val)
        local v1 = false

        if a1.type == Constants.NotificationDialogType.Timeout then
            v1 = a1.abuseVector == Constants.AbuseVectorType.ExperienceChat
        end

        return v1
    end,
    shouldTriggerEventReceived = function(a1) -- Line: 23; upvalues: Constants (val)
        local v1 = false

        if a1.type == Constants.NotificationDialogType.Timeout then
            v1 = a1.abuseVector == Constants.AbuseVectorType.ExperienceChat
        end

        return v1
    end,
    onTriggerVisualTreatment = function(a1, a2)
        -- Line: 27
        -- upvalues: Constants (val), FFlagExpChatDictationStopOnSafetyIntervention (val)
        -- upvalues: experienceChatInterventionShownSignal (val)
        a1({
            isShown = true,
            type = Constants.UIStateActions.ToggleNotificationDialog,
            treatmentType = Constants.TreatmentType.ChatTimeoutDialog,
            detail = a2,
        })

        if FFlagExpChatDictationStopOnSafetyIntervention then
            experienceChatInterventionShownSignal:fire()
        end
    end,
    onTriggerBehavioralTreatment = function(a1) -- Line: 38
    end,
    onTriggerEventReceived = function(a1) -- Line: 41; upvalues: InExperienceInterventionAnalytics (val)
        InExperienceInterventionAnalytics.sendAnalyticsEvent(InExperienceInterventionAnalytics.Constants.EventTypes.ModalMessageReceived, InExperienceInterventionAnalytics.Constants.InterventionTypes.Timeout, DateTime.now().UnixTimestampMillis, a1.decisionEventId, a1.evidence, a1.timeoutDurationSeconds)
    end,
}