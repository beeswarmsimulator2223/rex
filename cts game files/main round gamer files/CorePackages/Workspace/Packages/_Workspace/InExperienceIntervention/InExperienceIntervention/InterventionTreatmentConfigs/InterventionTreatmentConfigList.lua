-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceIntervention.InExperienceIntervention.InterventionTreatmentConfigs.InterventionTreatmentConfigList
-- Decompile time: 1.88 ms

local InExperienceIntervention = script:FindFirstAncestor("InExperienceIntervention")
local Parent = InExperienceIntervention.Parent
local ChatToastNudgeConfig = require(InExperienceIntervention.InterventionTreatmentConfigs.ChatToastNudgeConfig)
local ChatTimeoutConfig = require(InExperienceIntervention.InterventionTreatmentConfigs.ChatTimeoutConfig)
local ChatDialogNudgeConfig = require(InExperienceIntervention.InterventionTreatmentConfigs.ChatDialogNudgeConfig)
local PartyChatDialogNudgeConfig = require(InExperienceIntervention.InterventionTreatmentConfigs.PartyChatDialogNudgeConfig)
local PartyChatDialogTimeoutConfig = require(InExperienceIntervention.InterventionTreatmentConfigs.PartyChatDialogTimeoutConfig)
local VoiceInterventionConfig = require(InExperienceIntervention.InterventionTreatmentConfigs.VoiceInterventionConfig)
local SharedFlags = require(Parent.SharedFlags)
local FFlagProactiveVoiceRestrictionsUFR = SharedFlags.FFlagProactiveVoiceRestrictionsUFR
local FFlagReactiveVoiceRestrictionsUFR = SharedFlags.FFlagReactiveVoiceRestrictionsUFR
local v1 = {ChatToastNudgeConfig, ChatDialogNudgeConfig, ChatTimeoutConfig}

table.insert(v1, PartyChatDialogNudgeConfig)
table.insert(v1, PartyChatDialogTimeoutConfig)

if FFlagProactiveVoiceRestrictionsUFR and FFlagReactiveVoiceRestrictionsUFR then
    table.insert(v1, VoiceInterventionConfig)
end

return v1