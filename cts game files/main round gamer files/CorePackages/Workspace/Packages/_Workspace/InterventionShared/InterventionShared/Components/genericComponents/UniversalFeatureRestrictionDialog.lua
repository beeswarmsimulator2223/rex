-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InterventionShared.InterventionShared.Components.genericComponents.UniversalFeatureRestrictionDialog
-- Decompile time: 6.68 ms

local InterventionShared = script:FindFirstAncestor("InterventionShared")
local Parent = InterventionShared.Parent
local IXPService = game:GetService("IXPService")
local React = require(Parent.React)
local useCallback = React.useCallback
local useEffect = React.useEffect
local useRef = React.useRef
local AppUserLayers = require(Parent.ExperimentLayers).AppUserLayers
local Constants = require(InterventionShared.Utils.Constants)
local determineAppealsState = require(InterventionShared.Utils.determineAppealsState)
local determineUFRInterventionType = require(InterventionShared.Utils.determineUFRInterventionType)
local GenericInterventionDialog = require(InterventionShared.Components.genericComponents.GenericInterventionDialog)

require(InterventionShared.Utils.Types)

local useParsedBadUtterances = require(InterventionShared.Hooks.useParsedBadUtterances)
local useRestrictionEndDateInfo = require(InterventionShared.Hooks.useRestrictionEndDateInfo)
local FFlagUFRFriendsChatIXPExposure = require(InterventionShared.Flags.FFlagUFRFriendsChatIXPExposure)
local FFlagUFRRunUnlessFeatureRestricted = require(Parent.UniversalFeatureRestrictions.FFlagUFRRunUnlessFeatureRestricted)
local FFlagUFRSupportDisclaimerVariant = require(InterventionShared.Flags.FFlagUFRSupportDisclaimerVariant)

return React.memo(function(a1)
    -- Line: 60
    -- upvalues: Constants (val), determineUFRInterventionType (val), useParsedBadUtterances (val)
    -- upvalues: useRestrictionEndDateInfo (val), determineAppealsState (val), useEffect (val)
    -- upvalues: FFlagUFRFriendsChatIXPExposure (val), IXPService (val), AppUserLayers (val)
    -- upvalues: FFlagUFRRunUnlessFeatureRestricted (val), useRef (val), useCallback (val), React (val)
    -- upvalues: GenericInterventionDialog (val), FFlagUFRSupportDisclaimerVariant (val)
    -- types: a1: table
    local moderationDetail = a1.moderationDetail
    local consequenceTransparencyMessage = moderationDetail.consequenceTransparencyMessage
    local interventionId = moderationDetail.interventionId
    local acknowledgeable = moderationDetail.acknowledgeable
    local badUtterances = moderationDetail.badUtterances
    local labelTranslationKey = moderationDetail.labelTranslationKey
    local violation = moderationDetail.violation
    local messageToUser = if a1.abuseVector == Constants.AbuseVectorType.RobloxExperienceKick then
        moderationDetail.messageToUser
    else
        nil
    local v1 = determineUFRInterventionType(moderationDetail.punishmentTypeDescription)
    local v2 = useParsedBadUtterances(
        badUtterances or {},
        {labelTranslationKey = labelTranslationKey}
    )
    local v3 = table.concat(v2.textItems, "\n")
    local v4 = table.concat(v2.abuseTypes, ", ")
    local v5 = useRestrictionEndDateInfo(moderationDetail.endDate)
    local v6 = determineAppealsState({
        onAppeal = a1.onAppeal,
        beginDate = moderationDetail.beginDate,
        endDate = moderationDetail.endDate,
        acknowledgeable = acknowledgeable,
    })

    useEffect(
        function()
            -- Line: 94
            -- upvalues: FFlagUFRFriendsChatIXPExposure (upval), a1 (val), Constants (upval), IXPService (upval)
            -- upvalues: AppUserLayers (upval)
            if FFlagUFRFriendsChatIXPExposure
                and a1.abuseVector == Constants.AbuseVectorType.PartyChat
                and game:GetEngineFeature("EnableLogFlagLinkedUserLayerExposure") then
                IXPService:LogFlagLinkedUserLayerExposure(AppUserLayers.FriendsChatRestrictionUserIDLayer)
            end

            if a1.onShownCallback then
                a1.onShownCallback()
            end
        end,
        {}
    )

    local u59 = nil

    if FFlagUFRRunUnlessFeatureRestricted then
        local u58 = useRef(false)
        u59 = u58
        local v7 = {a1.onClosedCallback}

        useEffect(
            function() -- Line: 115; upvalues: a1 (val), u58 (val)
                local onClosedCallback = a1.onClosedCallback
                u58.current = false

                return function() -- Line: 118; upvalues: onClosedCallback (val), u58 (upval)
                    if onClosedCallback then
                        onClosedCallback(u58.current)
                    end
                end
            end,
            v7
        )
    end

    return (React.createElement(
        GenericInterventionDialog,
        {
            useDetailedLayout = true,
            titleText = a1.titleOverride or moderationDetail.title or "",
            bodyText = a1.bodyOverride or moderationDetail.body or "",
            userNote = messageToUser,
            isAppealable = v6.isAppealable,
            evidence = v3,
            violationReason = v4,
            onDismiss = useCallback(
                function() -- Line: 127; upvalues: FFlagUFRRunUnlessFeatureRestricted (upval), u59 (ref), a1 (val)
                    if FFlagUFRRunUnlessFeatureRestricted and u59 then
                        u59.current = true
                    end

                    a1.onDismiss()

                    if a1.onDismissCallback then
                        a1.onDismissCallback()
                    end
                end,
                {
                    a1.onDismiss,
                    a1.onDismissCallback,
                    if not FFlagUFRRunUnlessFeatureRestricted then nil else u59,
                }
            ),
            dsaMessage = consequenceTransparencyMessage,
            interventionId = interventionId,
            acknowledgeable = acknowledgeable,
            eventId = a1.analyticsEventId or interventionId,
            interventionTypeForAnalytics = v1,
            abuseVectorForAnalytics = a1.abuseVector,
            formattedEndDate = v5.formattedEndDate,
            countdownText = v5.countdownText,
            onAppeal = a1.onAppeal,
            onAcknowledgementSuccess = a1.onAcknowledgementSuccess,
            onAcknowledgementFailure = a1.onAcknowledgementFailure,
            shouldOpenAppealsPortal = v6.shouldOpenAppealsPortal,
            disclaimerVariant = if not FFlagUFRSupportDisclaimerVariant then nil else a1.disclaimerVariant,
            violationUid = if not violation then nil else violation.uid,
        }
    ))
end)