-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Squads.Squads.Components.SquadVoiceAbuseReportScreen.SquadVoiceAbuseReport
-- Decompile time: 2.89 ms

local Squads = script:FindFirstAncestor("Squads")
local HttpService = game:GetService("HttpService")
local Parent = Squads.Parent
local AbuseReporting = require(Parent.AbuseReporting)

require(Squads.Common.ModelTypes)

local dependencies = require(Squads.dependencies)
local Logger = require(Squads.Logger)
local React = dependencies.React
local DefaultTwoStepReportFlow = AbuseReporting.UXFlows.DefaultTwoStepReportFlow
local NetworkingSquads = dependencies.NetworkingSquads
local useDispatch = dependencies.Hooks.useDispatch
local u30 = {
    {localizationKey = "Feature.ReportAbuse.Label.CategoryInappropriate", value = "Swearing"},
    {localizationKey = "Feature.ReportAbuse.Label.CategoryBullyingV2", value = "Bullying"},
    {localizationKey = "Feature.ReportAbuse.Label.CategoryTheft", value = "Scamming"},
    {localizationKey = "Feature.ReportAbuse.Label.CategoryDating", value = "Dating"},
    {localizationKey = "Feature.ReportAbuse.Label.CategoryScamming", value = "Cheating/Exploiting"},
    {localizationKey = "Feature.ReportAbuse.Label.CategoryPrivateInfo", value = "Personal Question"},
}

return function(a1)
    -- Line: 33
    -- upvalues: useDispatch (val), React (val), Logger (val), HttpService (val), NetworkingSquads (val)
    -- upvalues: DefaultTwoStepReportFlow (val), u30 (val)
    -- types: a1: table
    local u2 = useDispatch()
    return React.createElement(
        DefaultTwoStepReportFlow,
        {
            analyticsContext = "Squad",
            onSubmitProps = {
                hasNextSteps = false,
                onSubmit = React.useCallback(
                    function(a1_2, a2)
                        -- Line: 35
                        -- upvalues: Logger (upval), HttpService (upval), a1 (val), u2 (val), NetworkingSquads (upval)
                        Logger:info("Submitting abuse report. Reason: {}, Comment: {}, Data: {}", a1_2, a2, (HttpService:JSONEncode(a1.reportData)))

                        local v1, v2 = u2(
                            NetworkingSquads.SendSquadVoiceAbuseReport.API({
                                submitterUserId = a1.reportData.submitterUserId,
                                abuserUserId = a1.reportData.abuserUserId,
                                reportBeginTimestampMs = a1.reportData.reportBeginTimestampMs,
                                voiceChannelId = a1.reportData.voiceChannelId,
                                voiceUserIds = a1.reportData.voiceUserIds,
                                voiceUserCount = a1.reportData.voiceUserCount,
                                abuseReason = a1_2,
                                abuseComment = a2,
                            })
                        ):await()

                        if v1 then
                            Logger:info("Abuse report submitted successfully. Response: {}", (HttpService:JSONEncode(v2)))
                            return v1
                        end

                        Logger:error("Failed to submit abuse report. Response: {}", (HttpService:JSONEncode(v2)))

                        return v1
                    end,
                    {a1.reportData, u2}
                ),
            },
            onCloseProps = {hasPreviousSteps = false, onAbandon = a1.onAbandon},
            onComplete = a1.onComplete,
            reportCategories = u30,
        }
    )
end