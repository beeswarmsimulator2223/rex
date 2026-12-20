-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceIntervention.InExperienceIntervention.InterventionTreatmentConfigs.ChatToastNudgeConfig
-- Decompile time: 2.84 ms

local InExperienceIntervention = script:FindFirstAncestor("InExperienceIntervention")
local Parent = InExperienceIntervention.Parent
local Constants = require(Parent.InterventionShared).Utils.Constants
local experienceChatInterventionShownSignal = require(Parent.InterventionShared).Signals.experienceChatInterventionShownSignal
local FFlagExpChatDictationStopOnSafetyIntervention = require(Parent.SharedFlags).FFlagExpChatDictationStopOnSafetyIntervention

require(InExperienceIntervention.Utils.Types)

local InExperienceInterventionAnalytics = require(InExperienceIntervention.InExperienceInterventionAnalytics)

return {
    configName = "ChatToastNudge",
    shouldTriggerVisualTreatment = function(a1) -- Line: 14; upvalues: Constants (val)
        local v1 = false

        if a1.type == Constants.NotificationDialogType.Nudge then
            v1 = false

            if a1.modalType == Constants.NotificationModalType.Toast then
                v1 = a1.abuseVector == Constants.AbuseVectorType.ExperienceChat
            end
        end

        return v1
    end,
    shouldTriggerBehavioralTreatment = function(a1) -- Line: 19
        return false
    end,
    shouldTriggerEventReceived = function(a1) -- Line: 22; upvalues: Constants (val)
        local v1 = false

        if a1.type == Constants.NotificationDialogType.Nudge then
            v1 = false

            if a1.modalType == Constants.NotificationModalType.Toast then
                v1 = a1.abuseVector == Constants.AbuseVectorType.ExperienceChat
            end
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
            treatmentType = Constants.TreatmentType.ChatNudgeToast,
            detail = a2,
        })

        if FFlagExpChatDictationStopOnSafetyIntervention then
            experienceChatInterventionShownSignal:fire()
        end
    end,
    onTriggerBehavioralTreatment = function(a1) -- Line: 38
    end,
    onTriggerEventReceived = function(a1) -- Line: 39; upvalues: InExperienceInterventionAnalytics (val)
        InExperienceInterventionAnalytics.sendAnalyticsEvent(InExperienceInterventionAnalytics.Constants.EventTypes.ToastMessageReceived, InExperienceInterventionAnalytics.Constants.InterventionTypes.Nudge, DateTime.now().UnixTimestampMillis, a1.decisionEventId, a1.evidence, a1.timeoutDurationSeconds)
    end,
}