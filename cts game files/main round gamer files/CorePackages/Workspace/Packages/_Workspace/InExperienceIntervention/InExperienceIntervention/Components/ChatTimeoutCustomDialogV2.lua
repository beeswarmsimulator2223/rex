-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceIntervention.InExperienceIntervention.Components.ChatTimeoutCustomDialogV2
-- Decompile time: 5.11 ms

local InExperienceIntervention = script:FindFirstAncestor("InExperienceIntervention")
local Parent = InExperienceIntervention.Parent
local IXPService = game:GetService("IXPService")
local LocalizationService = game:GetService("LocalizationService")
local React = require(Parent.React)
local AppUserLayers = require(Parent.ExperimentLayers).AppUserLayers
local GenericInterventionDialog = require(Parent.InterventionShared).Components.GenericInterventionDialog
local useTimeoutInfoBinding = require(Parent.InterventionShared).Hooks.useTimeoutInfoBinding
local InterventionAnalytics = require(Parent.InterventionShared).InterventionAnalytics
local useParsedBadUtterances = require(Parent.InterventionShared).Hooks.useParsedBadUtterances
local u48 = require(Parent.RobloxAppLocales).Localization.new(LocalizationService.RobloxLocaleId)
local FFlagNotApprovedPageIXPExposure = require(Parent.SharedFlags).FFlagNotApprovedPageIXPExposure

require(InExperienceIntervention.Utils.Types)

return React.memo(function(a1)
    -- Line: 34
    -- upvalues: React (val), FFlagNotApprovedPageIXPExposure (val), IXPService (val), AppUserLayers (val)
    -- upvalues: useTimeoutInfoBinding (val), useParsedBadUtterances (val), u48 (val), GenericInterventionDialog (val)
    -- upvalues: InterventionAnalytics (val)
    -- types: a1: table
    local moderationDetail = a1.moderationDetail
    React.useEffect(
        function()
            -- Line: 37
            -- upvalues: FFlagNotApprovedPageIXPExposure (upval), IXPService (upval), AppUserLayers (upval)
            if FFlagNotApprovedPageIXPExposure and game:GetEngineFeature("EnableLogFlagLinkedUserLayerExposure") then
                IXPService:LogFlagLinkedUserLayerExposure(AppUserLayers.NotApprovedPageUserIDLayer)
            end
        end,
        {}
    )

    local v1 = useTimeoutInfoBinding(moderationDetail.endDate, moderationDetail.duration)
    local heading = v1.heading
    local description = v1.description
    local consequenceTransparencyMessage = moderationDetail.consequenceTransparencyMessage
    local interventionId = moderationDetail.interventionId
    local acknowledgeable = moderationDetail.acknowledgeable
    local v2 = useParsedBadUtterances(
        moderationDetail.badUtterances or {},
        {shouldAddPlayerName = true}
    )
    local v3 = table.concat(v2.textItems, "\n")
    local v4 = table.concat(v2.abuseTypes, ", ")

    if v4 == "" then
        v4 = u48:Format("Feature.NotApproved.Label.AbuseType.Other")
    end

    return React.createElement(
        GenericInterventionDialog,
        {
            isAppealable = true,
            titleText = heading:map(function(a1) -- Line: 64
                return a1
            end),
            bodyText = description:map(function(a1) -- Line: 68
                return a1
            end),
            evidence = v3,
            violationReason = v4,
            onDismiss = a1.onDismiss,
            dsaMessage = consequenceTransparencyMessage,
            interventionId = interventionId,
            acknowledgeable = acknowledgeable,
            eventId = interventionId,
            durationForAnalytics = moderationDetail.duration / 1000000000,
            interventionTypeForAnalytics = InterventionAnalytics.Constants.InterventionTypes.Timeout,
        }
    )
end)