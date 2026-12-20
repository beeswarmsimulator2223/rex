-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceIntervention.InExperienceIntervention.Components.ChatTimeoutToast
-- Decompile time: 2.58 ms

local InExperienceIntervention = script:FindFirstAncestor("InExperienceIntervention")
local Parent = InExperienceIntervention.Parent
local React = require(Parent.React)
local Constants = require(Parent.InterventionShared).Utils.Constants
local InExperienceInterventionAnalytics = require(InExperienceIntervention.InExperienceInterventionAnalytics)
local ChatInterventionGenericToast = require(InExperienceIntervention.Components.ChatInterventionGenericToast)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local determineToastDuration = (require(Parent.InterventionShared)).Utils.determineToastDuration

function ChatTimeoutToast(a1)
    -- Line: 21
    -- upvalues: React (val), useLocalization (val), Constants (val), determineToastDuration (val)
    -- upvalues: ChatInterventionGenericToast (val), InExperienceInterventionAnalytics (val)
    -- types: a1: table
    local v1, u5 = React.useState(0)
    local v2 = useLocalization({
        cannotSend1MinText = Constants.localizationKeys.CannotSend1MinText,
        beRespectfulText = Constants.localizationKeys.BeRespectfulText,
    })
    local useEffect = React.useEffect
    local v3 = {a1.endTime, a1.dispatchTimestamp}

    useEffect(
        function() -- Line: 29; upvalues: a1 (val), u5 (val)
            if a1.endTime then
                u5((math.ceil((a1.endTime - (DateTime.now()).UnixTimestamp) / 60)))
            end
        end,
        v3
    )

    return React.createElement(
        ChatInterventionGenericToast,
        {
            toastTitle = determineToastDuration(v1),
            toastBody = v2.beRespectfulText,
            interventionType = InExperienceInterventionAnalytics.Constants.InterventionTypes.Timeout,
            remainingDurationSec = v1,
            toastAppearEventName = InExperienceInterventionAnalytics.Constants.EventTypes.ChatAttemptToastAppeared,
            toastDismissEventName = InExperienceInterventionAnalytics.Constants.EventTypes.ChatAttemptToastDismissed,
        }
    )
end

return ChatTimeoutToast