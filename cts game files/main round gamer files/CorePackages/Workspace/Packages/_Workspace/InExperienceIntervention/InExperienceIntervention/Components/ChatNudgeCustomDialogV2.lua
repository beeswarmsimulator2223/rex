-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceIntervention.InExperienceIntervention.Components.ChatNudgeCustomDialogV2
-- Decompile time: 3.53 ms

local InExperienceIntervention = script:FindFirstAncestor("InExperienceIntervention")
local Parent = InExperienceIntervention.Parent
local IXPService = game:GetService("IXPService")
local LocalizationService = game:GetService("LocalizationService")
local React = require(Parent.React)
local AppUserLayers = require(Parent.ExperimentLayers).AppUserLayers
local GenericInterventionDialog = require(Parent.InterventionShared).Components.GenericInterventionDialog
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local InterventionAnalytics = require(Parent.InterventionShared).InterventionAnalytics
local useParsedBadUtterances = require(Parent.InterventionShared).Hooks.useParsedBadUtterances
local u48 = require(Parent.RobloxAppLocales).Localization.new(LocalizationService.RobloxLocaleId)
local FFlagNotApprovedPageIXPExposure = require(Parent.SharedFlags).FFlagNotApprovedPageIXPExposure
local Constants = require(Parent.InterventionShared).Utils.Constants

require(InExperienceIntervention.Utils.Types)

return React.memo(function(a1)
    -- Line: 31
    -- upvalues: useLocalization (val), Constants (val), React (val), FFlagNotApprovedPageIXPExposure (val)
    -- upvalues: IXPService (val), AppUserLayers (val), useParsedBadUtterances (val), u48 (val)
    -- upvalues: GenericInterventionDialog (val), InterventionAnalytics (val)
    -- types: a1: table
    local v1 = useLocalization(Constants.localizationKeys)
    React.useEffect(
        function()
            -- Line: 34
            -- upvalues: FFlagNotApprovedPageIXPExposure (upval), IXPService (upval), AppUserLayers (upval)
            if FFlagNotApprovedPageIXPExposure and game:GetEngineFeature("EnableLogFlagLinkedUserLayerExposure") then
                IXPService:LogFlagLinkedUserLayerExposure(AppUserLayers.NotApprovedPageUserIDLayer)
            end
        end,
        {}
    )

    local moderationDetail = a1.moderationDetail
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
            titleText = v1.ChatBreaksRulesText,
            bodyText = v1.TextChatMayBeSuspendedText,
            evidence = v3,
            violationReason = v4,
            onDismiss = a1.onDismiss,
            dsaMessage = consequenceTransparencyMessage,
            interventionId = interventionId,
            acknowledgeable = acknowledgeable,
            eventId = interventionId,
            interventionTypeForAnalytics = InterventionAnalytics.Constants.InterventionTypes.Nudge,
        }
    )
end)