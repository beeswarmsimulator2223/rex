-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InterventionShared.InterventionShared.Components.genericComponents.GenericInterventionDialog
-- Decompile time: 39.47 ms

local InterventionShared = script:FindFirstAncestor("InterventionShared")
local Parent = InterventionShared.Parent
local VRService = game:GetService("VRService")
local React = require(Parent.React)
local useCallback = React.useCallback
local useEffect = React.useEffect
local useRef = React.useRef
local Constants = require(InterventionShared.Utils.Constants)
local Cryo = require(Parent.Cryo)
local EvidenceField = require(InterventionShared.Components.genericComponents.EvidenceField)
local InterventionDialogFooter = require(InterventionShared.Components.genericComponents.InterventionDialogFooter)
local InterventionDialogLoadingSkeleton = require(InterventionShared.Components.genericComponents.InterventionDialogLoadingSkeleton)
local InterventionAnalytics = require(InterventionShared.InterventionAnalytics)
local LinkingProtocol = require(Parent.LinkingProtocol).LinkingProtocol
local PostDismissIntervention = require(InterventionShared.Http.PostDismissIntervention)
local Responsive = require(Parent.Responsive)
local NotificationModalsManager = require(Parent.NotificationModalsManager)

require(InterventionShared.Utils.Types)

local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local FocusNavigableSurfaceIdentifierEnum = (require(Parent.FocusNavigationUtils)).FocusNavigableSurfaceIdentifierEnum
local Foundation = require(Parent.Foundation)
local Badge = Foundation.Badge
local BadgeVariant = Foundation.Enums.BadgeVariant
local Button = Foundation.Button
local ButtonVariant = Foundation.Enums.ButtonVariant
local ButtonSize = Foundation.Enums.ButtonSize
local Dialog = Foundation.Dialog
local DialogSize = Foundation.Enums.DialogSize
local Divider = Foundation.Divider
local IconName = Foundation.Enums.IconName
local IconPosition = Foundation.Enums.IconPosition
local IconVariant = Foundation.Enums.IconVariant
local Text = Foundation.Text
local View = Foundation.View
local Images = (require(Parent.FoundationImages)).Images
local useInterventionFocusRoot = require(InterventionShared.Hooks.useInterventionFocusRoot)
local useInterventionPlacement = require(InterventionShared.Hooks.useInterventionPlacement)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local usePreferredInput = Responsive.usePreferredInput
local useSinkCoreShortcuts = require(InterventionShared.Hooks.useSinkCoreShortcuts)
local useTokens = Foundation.Hooks.useTokens
local useWebView = require(InterventionShared.Hooks.useWebView)
local FFlagInterventionDialogBlockExperienceInput = require(InterventionShared.Flags.FFlagInterventionDialogBlockExperienceInput)
local FFlagUFRSupportDisclaimerVariant = require(InterventionShared.Flags.FFlagUFRSupportDisclaimerVariant)
local u127 = Images["icons/actions/accept"]

local function getNonEmptyString(a1) -- Line: 92; types: a1: string?
    if a1 == "" then
        return nil
    end

    return a1
end

return React.memo(function(a1)
    -- Line: 101
    -- upvalues: useTokens (val), useRef (val), useInterventionPlacement (val), useLocalization (val), Constants (val)
    -- upvalues: usePreferredInput (val), Responsive (val), UrlBuilder (val), useWebView (val), LinkingProtocol (val)
    -- upvalues: useInterventionFocusRoot (val), FocusNavigableSurfaceIdentifierEnum (val)
    -- upvalues: FFlagInterventionDialogBlockExperienceInput (val), useSinkCoreShortcuts (val), useEffect (val)
    -- upvalues: InterventionAnalytics (val), useCallback (val), PostDismissIntervention (val)
    -- upvalues: NotificationModalsManager (val), u127 (val), VRService (val), React (val), Text (val), View (val)
    -- upvalues: Divider (val), EvidenceField (val), Badge (val), BadgeVariant (val), IconName (val), IconPosition (val)
    -- upvalues: IconVariant (val), Cryo (val), Button (val), ButtonVariant (val), ButtonSize (val), Dialog (val)
    -- upvalues: DialogSize (val), InterventionDialogLoadingSkeleton (val), InterventionDialogFooter (val)
    -- upvalues: FFlagUFRSupportDisclaimerVariant (val)
    -- types: a1: table
    local v1, v2
    local u2 = useTokens()
    local interventionId = a1.interventionId
    local u5 = if interventionId ~= "" then interventionId else nil
    local dsaMessage = a1.dsaMessage
    local v3 = if dsaMessage ~= "" then dsaMessage else nil
    local evidence = a1.evidence
    local v4 = if evidence ~= "" then evidence else nil
    local formattedEndDate = a1.formattedEndDate
    local v5 = if formattedEndDate ~= "" then formattedEndDate else nil
    local userNote = a1.userNote
    local v6 = if userNote ~= "" then userNote else nil
    local violationReason = a1.violationReason
    local v7 = if violationReason ~= "" then violationReason else nil
    local violationUid = a1.violationUid
    local v8 = if violationUid ~= "" then violationUid else nil
    local u34 = useRef(DateTime.now().UnixTimestampMillis)
    local u36 = useInterventionPlacement()
    local u40 = useLocalization(Constants.localizationKeys)
    local u47 = usePreferredInput() == Responsive.Input.Directional
    local u60 = if not v8 then
        UrlBuilder.static.safetyDashboard.violations()
    else
        UrlBuilder.static.safetyDashboard.violation({id = v8})
    local u67 = useWebView(u60, u40.AccountStatusTitleText)
    local default = LinkingProtocol.default
    local v9 = useInterventionFocusRoot({
        isAutoFocusRoot = true,
        surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.ModerationOverlay,
    })

    if FFlagInterventionDialogBlockExperienceInput then
        useSinkCoreShortcuts(u36 == Constants.InterventionPlacementType.InExperience)
    end

    local v10 = {u34}
    useEffect(
        function() -- Line: 132; upvalues: InterventionAnalytics (upval), a1 (val), u36 (val), u34 (val)
            InterventionAnalytics.sendAnalyticsEvent(
                InterventionAnalytics.TelemetryConfigs.DialogRendered,
                {
                    eventType = InterventionAnalytics.Constants.EventTypes.ModalAppeared,
                    interventionType = a1.interventionTypeForAnalytics,
                    placement = u36,
                    renderedTimestamp = u34.current,
                    eventId = a1.eventId,
                    evidence = a1.evidence,
                    duration = a1.durationForAnalytics,
                    acknowledgeable = a1.acknowledgeable,
                    abuseVector = a1.abuseVectorForAnalytics,
                }
            )
        end,
        v10
    )

    v10 = {
        a1.acknowledgeable,
        u5,
        a1.interventionTypeForAnalytics,
        u36,
        u34.current,
        a1.eventId,
        a1.abuseVectorForAnalytics,
        a1.onAcknowledgementSuccess,
        a1.onAcknowledgementFailure,
    }
    local u126 = useCallback(
        function()
            -- Line: 147
            -- upvalues: a1 (val), u5 (val), PostDismissIntervention (upval), InterventionAnalytics (upval), u36 (val)
            -- upvalues: u34 (val)
            if a1.acknowledgeable and u5 then
                local u3 = false
                ;((PostDismissIntervention(u5)):andThen(function(a1_2)
                    -- Line: 151
                    -- upvalues: u3 (ref), InterventionAnalytics (upval), a1 (upval), u36 (upval), u34 (upval)
                    u3 = true
                    InterventionAnalytics.sendAnalyticsEvent(
                        InterventionAnalytics.TelemetryConfigs.DialogInterventionDismissSuccess,
                        {
                            eventType = InterventionAnalytics.Constants.EventTypes.DialogInterventionDismissSuccess,
                            interventionType = a1.interventionTypeForAnalytics,
                            placement = u36,
                            renderedTimestamp = u34.current,
                            eventId = a1.eventId,
                            acknowledgeable = a1.acknowledgeable,
                            abuseVector = a1.abuseVectorForAnalytics,
                        }
                    )

                    if a1.onAcknowledgementSuccess then
                        a1.onAcknowledgementSuccess()
                    end
                end)):catch(function(a1_2)
                    -- Line: 168
                    -- upvalues: InterventionAnalytics (upval), a1 (upval), u36 (upval), u34 (upval), u3 (ref)
                    InterventionAnalytics.sendAnalyticsEvent(
                        InterventionAnalytics.TelemetryConfigs.DialogInterventionDismissFailed,
                        {
                            eventType = InterventionAnalytics.Constants.EventTypes.DialogInterventionDismissFailed,
                            interventionType = a1.interventionTypeForAnalytics,
                            placement = u36,
                            renderedTimestamp = u34.current,
                            eventId = a1.eventId,
                            error = a1_2.error,
                            acknowledgeable = a1.acknowledgeable,
                            abuseVector = a1.abuseVectorForAnalytics,
                        }
                    )

                    if not u3 and a1.onAcknowledgementFailure then
                        a1.onAcknowledgementFailure()
                    end
                end)
            end
        end,
        v10
    )
    local v11 = {
        a1.onDismiss,
        a1.interventionTypeForAnalytics,
        u36,
        u34.current,
        a1.eventId,
        a1.abuseVectorForAnalytics,
        a1.acknowledgeable,
        u5,
        u126,
        a1.onAcknowledgementSuccess,
    }
    local v12 = useCallback(
        function() -- Line: 204; upvalues: InterventionAnalytics (upval), a1 (val), u36 (val), u34 (val), u126 (val)
            InterventionAnalytics.sendAnalyticsEvent(
                InterventionAnalytics.TelemetryConfigs.DialogCtaClicked,
                {
                    eventType = InterventionAnalytics.Constants.EventTypes.CtaClicked,
                    interventionType = a1.interventionTypeForAnalytics,
                    placement = u36,
                    renderedTimestamp = u34.current,
                    eventId = a1.eventId,
                    acknowledgeable = a1.acknowledgeable,
                    abuseVector = a1.abuseVectorForAnalytics,
                }
            )

            u126()
            a1.onDismiss()
        end,
        v11
    )
    local v13 = {
        u67,
        default,
        VRService.VREnabled,
        u47,
        a1.interventionTypeForAnalytics,
        u36,
        u34.current,
        u60,
        a1.abuseVectorForAnalytics,
        a1.acknowledgeable,
        u5,
        a1.eventId,
        u40.FeedbackHelpsText,
        u40.TakeALookText,
        a1.onAppeal,
        a1.shouldOpenAppealsPortal,
        a1.onDismiss,
        a1.useDetailedLayout,
        u2.Color.System.Success.Color3,
        u126,
    }
    v10 = useCallback(
        function()
            -- Line: 233
            -- upvalues: InterventionAnalytics (upval), a1 (val), u36 (val), u34 (val), u126 (val)
            -- upvalues: NotificationModalsManager (upval), u127 (upval), u40 (val), u2 (val), VRService (upval)
            -- upvalues: u47 (val), default (val), u60 (val), u67 (val)
            InterventionAnalytics.sendAnalyticsEvent(
                InterventionAnalytics.TelemetryConfigs.DialogAppealClicked,
                {
                    eventType = InterventionAnalytics.Constants.EventTypes.AppealClicked,
                    interventionType = a1.interventionTypeForAnalytics,
                    placement = u36,
                    renderedTimestamp = u34.current,
                    eventId = a1.eventId,
                    acknowledgeable = a1.acknowledgeable,
                    abuseVector = a1.abuseVectorForAnalytics,
                }
            )

            if a1.useDetailedLayout and a1.onAppeal then
                a1.onAppeal()

                if not a1.shouldOpenAppealsPortal then
                    u126()
                    a1.onDismiss()

                    NotificationModalsManager.SetUIBloxToast({
                        iconImage = u127,
                        toastTitle = u40.TakeALookText,
                        toastSubtitle = u40.FeedbackHelpsText,
                        sequenceNumber = DateTime.now().UnixTimestamp,
                        iconColorStyle = {Transparency = 0, Color = u2.Color.System.Success.Color3},
                    })

                    return
                end
            end

            if not VRService.VREnabled and not u47 then
                u67()
                return
            end

            default:openURL(u60)
        end,
        v13
    )
    v11 = {}
    local useDetailedLayout = a1.useDetailedLayout

    if a1.bodyText and a1.bodyText ~= "" then
        v11.BodyText = React.createElement(
            Text,
            {
                tag = "auto-xy text-body-medium content-default text-align-x-left text-wrap",
                testId = "dialog-body-text",
                LayoutOrder = 1,
                Text = a1.bodyText,
            }
        )
    end

    if useDetailedLayout then
        v1 = {}
        local v14 = v7 or v6 or v5

        if v4 then
            v1.EvidenceItem = React.createElement(
                View,
                {
                    tag = "size-full-0 auto-y padding-x-medium",
                    testId = "dialog-evidence-item",
                    LayoutOrder = 1,
                },
                {
                    EvidenceText = React.createElement(
                        Text,
                        {
                            tag = "auto-xy text-body-medium text-align-x-left text-wrap",
                            RichText = true,
                            Text = v4,
                        }
                    ),
                }
            )

            if v14 then
                v1.DividerBelowEvidence = React.createElement(
                    Divider,
                    {LayoutOrder = 2}
                )
            end
        end

        if v7 then
            v1.ReasonItem = React.createElement(
                View,
                {
                    tag = "size-full-0 auto-y padding-x-medium",
                    testId = "dialog-reason-item",
                    LayoutOrder = 3,
                },
                {
                    ReasonField = React.createElement(
                        EvidenceField,
                        {fieldLabel = u40.ReasonText, fieldValue = v7}
                    ),
                }
            )
        end

        if v6 then
            v1.NoteItem = React.createElement(
                View,
                {
                    tag = "size-full-0 auto-y padding-x-medium",
                    testId = "dialog-note-item",
                    LayoutOrder = 4,
                },
                {
                    NoteText = React.createElement(
                        EvidenceField,
                        {fieldLabel = u40.ModeratorNoteLabel, fieldValue = v6}
                    ),
                }
            )
        end

        if v5 then
            local createElement_8 = React.createElement
            local v15 = {
                EndingOnInfo = React.createElement(
                    View,
                    {tag = "col fill auto-xy", LayoutOrder = 1},
                    {
                        EvidenceField = React.createElement(
                            EvidenceField,
                            {hasColon = false, fieldLabel = u40.EndsOnText, fieldValue = v5}
                        ),
                    }
                ),
            }
            local createElement_11 = React.createElement
            local v16 = {LayoutOrder = 2}
            local countdownText = a1.countdownText or u40.CompleteText
            v16.text = countdownText
            v16.variant = BadgeVariant.Neutral
            v16.icon = if not a1.countdownText then
                nil
            else
                {
                    name = IconName.Clock,
                    position = IconPosition.Left,
                    variant = IconVariant.Filled,
                }
            v15.CountdownBadge = createElement_11(Badge, v16)
            v1.EndingOnItem = createElement_8(
                View,
                {
                    tag = "size-full-0 auto-y row padding-x-medium align-y-center",
                    testId = "dialog-ending-on-item",
                    LayoutOrder = 5,
                },
                v15
            )
        end

        if not Cryo.isEmpty(v1) then
            v11.DetailedList = React.createElement(
                View,
                {
                    tag = "size-full-0 auto-y padding-top-xxsmall padding-x-xxsmall padding-bottom-medium",
                    testId = "dialog-detailed-list",
                    LayoutOrder = 2,
                },
                React.createElement(
                    View,
                    {
                        tag = "col gap-medium size-full-0 auto-y padding-y-large stroke-standard stroke-default radius-large bg-shift-100",
                    },
                    v1
                )
            )
        end
    elseif v4 or v7 or a1.isAppealable then
        local createElement_12 = React.createElement
        v2 = {}
        local createElement_13 = React.createElement
        local v17 = {
            EvidenceText = v4
                and React.createElement(
                    Text,
                    {
                        tag = "auto-xy text-body-medium text-align-x-left text-wrap",
                        RichText = true,
                        LayoutOrder = 1,
                        Text = v4,
                    }
                ),
            Reason = v7
                and React.createElement(
                    Text,
                    {
                        tag = "auto-xy text-body-medium text-align-x-left text-wrap",
                        RichText = true,
                        LayoutOrder = 2,
                        Text = ("<b>%*:</b>\n%*"):format(u40.ReasonText, v7),
                    }
                ),
        }
        local isAppealable = a1.isAppealable
            and React.createElement(
                Button,
                {
                    LayoutOrder = 3,
                    text = u40.ReportMistakeText,
                    variant = ButtonVariant.Standard,
                    size = ButtonSize.XSmall,
                    width = UDim.new(1, 0),
                    onActivated = v10,
                }
            )
        v17.AppealButton = isAppealable
        v2[1] = createElement_13(
            View,
            {
                tag = "size-full-0 auto-y col gap-small padding-medium radius-medium bg-surface-200 stroke-standard stroke-default",
            },
            v17
        )
        v11.Evidence = createElement_12(
            View,
            {tag = "size-full-0 auto-y padding-xxsmall", LayoutOrder = 2},
            v2
        )
    end

    if v3 and not useDetailedLayout then
        v11.DsaMessage = React.createElement(
            Text,
            {
                tag = "auto-xy text-caption-small content-default text-align-x-left text-wrap",
                LayoutOrder = 3,
                Text = v3,
            }
        )
    end

    v1 = {}
    v1[1] = {
        variant = ButtonVariant.Emphasis,
        size = ButtonSize.Small,
        text = u40.OkText,
        onActivated = v12,
    }
    local createElement_18 = React.createElement
    local Root = Dialog.Root
    v2 = {hasCloseButton = false}
    v2.size = DialogSize.Medium
    v2.ref = v9
    v2.hasBackdrop = not VRService.VREnabled
    v2.disablePortal = u36 ~= Constants.InterventionPlacementType.InExperience
    local v18 = {
        DialogTitle = not a1.isLoading and React.createElement(
            Dialog.Title,
            {text = a1.titleText}
        ),
    }
    v18.DialogContent = React.createElement(
        Dialog.Content,
        if not useDetailedLayout then nil else {LayoutOrder = 2},
        if not a1.isLoading then
            React.createElement(
                View,
                {tag = "size-full-0 auto-y col gap-medium"},
                v11
            )
        else
            React.createElement(InterventionDialogLoadingSkeleton)
    )
    v18.DialogFooter = not a1.isLoading
        and useDetailedLayout
            and React.createElement(
                InterventionDialogFooter,
                {
                    ctaText = u40.OkText,
                    disclaimerVariant = if not FFlagUFRSupportDisclaimerVariant then nil else a1.disclaimerVariant,
                    dsaMessage = a1.dsaMessage,
                    isAppealable = a1.isAppealable,
                    onAppealActivated = v10,
                    onCtaActivated = v12,
                }
            )
    v18.DialogActions = not a1.isLoading
        and not useDetailedLayout and React.createElement(
            Dialog.Actions,
            {actions = v1}
        )

    return createElement_18(Root, v2, v18)
end)