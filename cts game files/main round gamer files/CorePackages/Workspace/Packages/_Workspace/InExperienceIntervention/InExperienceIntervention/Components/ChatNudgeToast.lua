-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceIntervention.InExperienceIntervention.Components.ChatNudgeToast
-- Decompile time: 2.98 ms

local InExperienceIntervention = script:FindFirstAncestor("InExperienceIntervention")
local Parent = InExperienceIntervention.Parent
local React = require(Parent.React)
local Constants = require(Parent.InterventionShared).Utils.Constants
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local InExperienceInterventionAnalytics = require(InExperienceIntervention.InExperienceInterventionAnalytics)
local ChatInterventionGenericToast = require(InExperienceIntervention.Components.ChatInterventionGenericToast)

function ChatNudgeToast(a1)
    -- Line: 14
    -- upvalues: useLocalization (val), Constants (val), React (val), ChatInterventionGenericToast (val)
    -- upvalues: InExperienceInterventionAnalytics (val)
    -- types: a1: table
    local v1 = useLocalization(Constants.localizationKeys)
    return React.createElement(
        ChatInterventionGenericToast,
        {
            eventId = a1.eventId,
            violatingChatLine = a1.violatingChatLine,
            toastTitle = v1.ChatBreaksRulesText,
            toastBody = v1.TextChatMayBeSuspendedText,
            interventionType = InExperienceInterventionAnalytics.Constants.InterventionTypes.Nudge,
            toastAppearEventName = InExperienceInterventionAnalytics.Constants.EventTypes.NudgeToastAppeared,
            toastDismissEventName = InExperienceInterventionAnalytics.Constants.EventTypes.NudgeToastDismissed,
        }
    )
end

return ChatNudgeToast