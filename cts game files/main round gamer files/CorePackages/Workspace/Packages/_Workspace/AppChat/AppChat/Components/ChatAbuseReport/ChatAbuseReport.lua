-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatAbuseReport.ChatAbuseReport
-- Decompile time: 3.82 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local DefaultTwoStepReportFlow = require(Parent.AbuseReporting).UXFlows.DefaultTwoStepReportFlow
local AppChatNetworking = require(Parent.AppChatNetworking)
local u24 = (require(AppChat.Logger)):new(script.Name)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local Players = game:GetService("Players")
local u36 = {
    {
        localizationKey = "Feature.ReportAbuse.Label.CategoryInappropriate",
        value = "ABUSE_TYPE_PROFANITY",
    },
    {
        localizationKey = "Feature.ReportAbuse.Label.CategoryPrivateInfo",
        value = "ABUSE_TYPE_PRIVACY_ASKING_FOR_PII",
    },
    {localizationKey = "Feature.ReportAbuse.Label.CategoryBullyingV2", value = "ABUSE_TYPE_HARASSMENT"},
    {
        localizationKey = "Feature.ReportAbuse.Label.CategoryDating",
        value = "ABUSE_TYPE_DATING_AND_ROMANTIC_CONTENT",
    },
    {
        localizationKey = "Feature.ReportAbuse.Label.CategoryScamming",
        value = "ABUSE_TYPE_CHEAT_AND_EXPLOITS",
    },
    {localizationKey = "Feature.ReportAbuse.Label.CategoryTheft", value = "ABUSE_TYPE_SCAMMING"},
    {localizationKey = "Feature.ReportAbuse.Label.CategoryContent", value = "ABUSE_TYPE_SEXUAL_CONTENT"},
    {
        localizationKey = "Feature.ReportAbuse.Label.CategoryThreats",
        value = "ABUSE_TYPE_REAL_LIFE_THREATS",
    },
    {localizationKey = "Feature.ReportAbuse.Label.CategoryOther", value = "ABUSE_TYPE_OTHER"},
}

local function getLocalPlayerUserId() -- Line: 44; upvalues: Players (val)
    local LocalPlayer = Players.LocalPlayer

    if LocalPlayer then
        return LocalPlayer.UserId
    end

    return 0
end

return function(a1)
    -- Line: 49
    -- upvalues: useDispatch (val), React (val), AppChatNetworking (val), Players (val), u24 (val)
    -- upvalues: DefaultTwoStepReportFlow (val), u36 (val)
    -- types: a1: table
    local u2 = useDispatch()
    return React.createElement(
        DefaultTwoStepReportFlow,
        {
            analyticsContext = "AppChat",
            onSubmitProps = {
                hasNextSteps = false,
                onSubmit = React.useCallback(
                    function(a1_2, a2)
                        -- Line: 52
                        -- upvalues: u2 (val), AppChatNetworking (upval), a1 (val), Players (upval), u24 (upval)
                        local API = AppChatNetworking.rodux.SubmitAppChatAbuseReport.API
                        local v1 = {
                            comment = a2,
                            reportedUserId = a1.participantId,
                            reportCategory = a1_2,
                            conversationId = a1.conversationId,
                        }
                        local LocalPlayer = Players.LocalPlayer
                        v1.submitterUserId = if not LocalPlayer then 0 else LocalPlayer.UserId
                        local v2, v3 = u2(API(v1)):await()

                        if v2 then
                            u24:info("Abuse report submitted successfully. Response: {}", (tostring(v3)))
                            return v2
                        end

                        u24:error("Failed to submit abuse report. Response: {}", (tostring(v3)))

                        return v2
                    end,
                    {u2, a1.conversationId, a1.participantId}
                ),
            },
            onCloseProps = {hasPreviousSteps = false, onAbandon = a1.onAbandon},
            onComplete = a1.onComplete,
            reportCategories = u36,
        }
    )
end