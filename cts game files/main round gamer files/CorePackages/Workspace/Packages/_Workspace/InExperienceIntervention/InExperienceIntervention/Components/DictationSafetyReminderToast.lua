-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceIntervention.InExperienceIntervention.Components.DictationSafetyReminderToast
-- Decompile time: 4.44 ms

local InExperienceIntervention = script:FindFirstAncestor("InExperienceIntervention")
local Parent = InExperienceIntervention.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local LocalizationRoactContext = require(Parent.Localization).LocalizationRoactContext
local InExperienceInterventionAnalytics = require(InExperienceIntervention.InExperienceInterventionAnalytics)
local ChatInterventionGenericToast = require(InExperienceIntervention.Components.ChatInterventionGenericToast)

local function format(a1, a2, a3) -- Line: 14; types: a2: string, a3: string
    if a1 == nil then
        return a3
    end

    local success, err = pcall(function() -- Line: 18; upvalues: a1 (val), a2 (val)
        return a1:Format(a2)
    end)

    if success and type(err) == "string" and err ~= "" then
        return err
    end

    return a3
end

return function()
    -- Line: 27
    -- upvalues: React (val), LocalizationRoactContext (val), Foundation (val), ChatInterventionGenericToast (val)
    -- upvalues: InExperienceInterventionAnalytics (val)
    local v1
    local u3 = React.useContext(LocalizationRoactContext)
    local v2 = Foundation.Hooks.useTokens()
    local createElement = React.createElement
    local v3 = {}

    if u3 ~= nil then
        local u13 = "Feature.InExperienceIntervention.Heading.VoiceTypingMayBeTurnedOff"
        local success, err = pcall(function() -- Line: 18; upvalues: u3 (val), u13 (val)
            return u3:Format(u13)
        end)
        v1 = if not success then
            "Voice typing may be turned off if you break the rules"
        else
            if type(err) ~= "string" then
                "Voice typing may be turned off if you break the rules"
            else
                if err == "" then "Voice typing may be turned off if you break the rules" else err
    else
        v1 = "Voice typing may be turned off if you break the rules"
    end

    v3.toastTitle = v1

    if u3 ~= nil then
        local u29 = "Feature.InExperienceIntervention.Description.KeepWordsKindCommunitySafe"
        local success_2, err_2 = pcall(function() -- Line: 18; upvalues: u3 (val), u29 (val)
            return u3:Format(u29)
        end)
        v1 = if not success_2 then
            "Keep your words kind and your community safe."
        else
            if type(err_2) ~= "string" then
                "Keep your words kind and your community safe."
            else
                if err_2 == "" then "Keep your words kind and your community safe." else err_2
    else
        v1 = "Keep your words kind and your community safe."
    end

    v3.toastBody = v1
    v3.interventionType = InExperienceInterventionAnalytics.Constants.InterventionTypes.DictationSafetyReminder
    v3.toastAppearEventName = InExperienceInterventionAnalytics.Constants.EventTypes.DictationSafetyReminderToastAppeared
    v3.toastDismissEventName = InExperienceInterventionAnalytics.Constants.EventTypes.DictationSafetyReminderToastDismissed
    v3.iconColor = v2.Color.Content.Emphasis.Color3

    return createElement(ChatInterventionGenericToast, v3)
end