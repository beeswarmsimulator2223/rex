-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceIntervention.InExperienceIntervention.InterventionTreatmentConfigs.VoiceInterventionConfig
-- Decompile time: 3.96 ms

local InExperienceIntervention = script:FindFirstAncestor("InExperienceIntervention")
local Parent = InExperienceIntervention.Parent
local AbuseVector = require(Parent.UniversalFeatureRestrictions.AbuseVector)
local Constants = require(Parent.InterventionShared).Utils.Constants
local voiceInterventionReceivedSignal = require(Parent.InterventionShared).Signals.voiceInterventionReceivedSignal
local showFeatureRestrictionFromRealtime = require(Parent.UniversalFeatureRestrictions.showFeatureRestrictionFromRealtime)

require(InExperienceIntervention.Utils.Types)

local function isVoiceRestriction(a1) -- Line: 12; upvalues: Constants (val)
    local v1 = false

    if a1.abuseVector == Constants.AbuseVectorType.Voice then
        v1 = true

        if a1.type ~= Constants.NotificationDialogType.Nudge then
            v1 = a1.type == Constants.NotificationDialogType.Timeout
        end
    end

    return v1
end

local function onVoiceRestrictionAppeal() -- Line: 21
end

return {
    configName = "VoiceIntervention",
    shouldTriggerVisualTreatment = isVoiceRestriction,
    shouldTriggerBehavioralTreatment = isVoiceRestriction,
    shouldTriggerEventReceived = function(a1) -- Line: 27
        return false
    end,
    onTriggerVisualTreatment = function(a1, a2)
        -- Line: 30
        -- upvalues: showFeatureRestrictionFromRealtime (val), AbuseVector (val), onVoiceRestrictionAppeal (val)
        showFeatureRestrictionFromRealtime(
            AbuseVector.Voice,
            a2,
            {onAppeal = onVoiceRestrictionAppeal}
        )
    end,
    onTriggerBehavioralTreatment = function(a1) -- Line: 36; upvalues: voiceInterventionReceivedSignal (val)
        voiceInterventionReceivedSignal:fire(a1)
    end,
    onTriggerEventReceived = function(a1) -- Line: 39
    end,
}