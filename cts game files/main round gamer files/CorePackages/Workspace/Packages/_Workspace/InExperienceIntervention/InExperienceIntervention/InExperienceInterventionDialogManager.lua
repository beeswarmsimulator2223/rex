-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceIntervention.InExperienceIntervention.InExperienceInterventionDialogManager
-- Decompile time: 9.89 ms

local InExperienceIntervention = script:FindFirstAncestor("InExperienceIntervention")
local Parent = InExperienceIntervention.Parent
local React = require(Parent.React)
local ChatNudgeCustomDialog = require(InExperienceIntervention.Components.ChatNudgeCustomDialog)
local ChatNudgeCustomDialogV2 = require(InExperienceIntervention.Components.ChatNudgeCustomDialogV2)
local ChatTimeoutCustomDialog = require(InExperienceIntervention.Components.ChatTimeoutCustomDialog)
local ChatNudgeToast = require(InExperienceIntervention.Components.ChatNudgeToast)
local ChatTimeoutToast = require(InExperienceIntervention.Components.ChatTimeoutToast)
local ChatTimeoutCustomDialogV2 = require(InExperienceIntervention.Components.ChatTimeoutCustomDialogV2)
local DictationSafetyReminderToast = require(InExperienceIntervention.Components.DictationSafetyReminderToast)
local UniversalFeatureRestrictionDialog = require(Parent.InterventionShared).Components.UniversalFeatureRestrictionDialog
local CursorProvider = require(Parent.UIBlox).App.SelectionCursor.CursorProvider
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local u55 = ReactFocusNavigation.FocusNavigationService.new(ReactFocusNavigation.EngineInterface.CoreGui)
local Provider = require(Parent.FocusNavigationUtils).FocusNavigableSurfaceRegistry.Provider
local Constants = require(Parent.InterventionShared).Utils.Constants

require(InExperienceIntervention.Utils.Types)

local reportChatSuspensionDialogVisibility = require(InExperienceIntervention.Utils.reportChatSuspensionDialogVisibility)
local GetFFlagGameJoinTimeoutChatAttemptEnabled = require(Parent.SharedFlags).GetFFlagGameJoinTimeoutChatAttemptEnabled
local FFlagExpChatDictationContinuousSafetyReminder = require(Parent.SharedFlags).FFlagExpChatDictationContinuousSafetyReminder
local FFlagUFRSupportDisclaimerVariant = require(Parent.InterventionShared).Flags.FFlagUFRSupportDisclaimerVariant
local u89 = React.memo(function(a1)
    -- Line: 37
    -- upvalues: React (val), ReactFocusNavigation (val), u55 (val), Provider (val), CursorProvider (val)
    return React.createElement(
        ReactFocusNavigation.FocusNavigationContext.Provider,
        {value = u55},
        {
            RegistryProvider = React.createElement(
                Provider,
                nil,
                {
                    CursorProvider = React.createElement(
                        CursorProvider,
                        {},
                        a1.children
                    ),
                }
            ),
        }
    )
end)

function InExperienceInterventionDialogManager(a1)
    -- Line: 47
    -- upvalues: React (val), Constants (val), FFlagExpChatDictationContinuousSafetyReminder (val)
    -- upvalues: reportChatSuspensionDialogVisibility (val), ChatNudgeCustomDialog (val), ChatTimeoutCustomDialog (val)
    -- upvalues: ChatNudgeToast (val), ChatTimeoutToast (val), GetFFlagGameJoinTimeoutChatAttemptEnabled (val)
    -- upvalues: u89 (val), ChatTimeoutCustomDialogV2 (val), ChatNudgeCustomDialogV2 (val)
    -- upvalues: UniversalFeatureRestrictionDialog (val), FFlagUFRSupportDisclaimerVariant (val)
    -- upvalues: DictationSafetyReminderToast (val)
    -- types: a1: table
    local useCallback = React.useCallback
    local v1 = {a1.uiStateDispatch}
    local v2 = useCallback(
        function() -- Line: 48; upvalues: a1 (val), Constants (upval)
            a1.uiStateDispatch({
                isShown = false,
                type = Constants.UIStateActions.ToggleNotificationDialog,
                treatmentType = Constants.TreatmentType.None,
            })
        end,
        v1
    )
    local uiState = a1.uiState
    local treatmentType = uiState.treatmentType
    local detail = uiState.detail
    local options = if not detail then nil else detail.options
    local isShown = uiState.isShown

    if FFlagExpChatDictationContinuousSafetyReminder
        and treatmentType == Constants.TreatmentType.DictationSafetyReminderToast then
        isShown = false
    end

    local v3 = {isShown}
    React.useEffect(
        function() -- Line: 71; upvalues: reportChatSuspensionDialogVisibility (upval), isShown (ref)
            reportChatSuspensionDialogVisibility(isShown)
        end,
        v3
    )

    if uiState.isShown then
        if treatmentType == Constants.TreatmentType.ChatNudgeDialog then
            return (React.createElement(
                ChatNudgeCustomDialog,
                {
                    violatingChatLine = detail.evidence,
                    onDismiss = v2,
                    eventId = detail.decisionEventId,
                }
            ))
        end

        if treatmentType == Constants.TreatmentType.ChatTimeoutDialog
            and 0 < (detail.timeoutDurationSeconds or 0) then
            return (React.createElement(
                ChatTimeoutCustomDialog,
                {
                    duration = detail.timeoutDurationSeconds,
                    onDismiss = v2,
                    eventId = detail.decisionEventId,
                    violatingChatLine = detail.evidence,
                }
            ))
        end

        if treatmentType == Constants.TreatmentType.ChatNudgeToast then
            return (React.createElement(
                ChatNudgeToast,
                {violatingChatLine = detail.evidence, eventId = detail.decisionEventId}
            ))
        end

        if treatmentType == Constants.TreatmentType.ChatTimeoutChatAttempt then
            return (React.createElement(
                ChatTimeoutToast,
                {
                    endTime = uiState.endTime,
                    treatmentType = Constants.TreatmentType.ChatTimeoutChatAttempt,
                    dispatchTimestamp = uiState.dispatchTimestamp,
                }
            ))
        end

        if GetFFlagGameJoinTimeoutChatAttemptEnabled()
            and treatmentType == Constants.TreatmentType.ChatTimeoutGameJoin then
            return (React.createElement(
                ChatTimeoutToast,
                {
                    endTime = uiState.endTime,
                    treatmentType = Constants.TreatmentType.ChatTimeoutGameJoin,
                    dispatchTimestamp = uiState.dispatchTimestamp,
                }
            ))
        end

        if treatmentType == Constants.TreatmentType.ChatTimeoutDialogV2
            and detail.moderationDetail then
            return (React.createElement(
                u89,
                {},
                {
                    React.createElement(
                        ChatTimeoutCustomDialogV2,
                        {onDismiss = v2, moderationDetail = detail.moderationDetail}
                    ),
                }
            ))
        end

        if treatmentType == Constants.TreatmentType.ChatNudgeDialogV2 and detail.moderationDetail then
            return (React.createElement(
                u89,
                {},
                {
                    React.createElement(
                        ChatNudgeCustomDialogV2,
                        {onDismiss = v2, moderationDetail = detail.moderationDetail}
                    ),
                }
            ))
        end

        if treatmentType == Constants.TreatmentType.UniversalFeatureRestriction
            and detail.moderationDetail then
            return (React.createElement(
                u89,
                {},
                {
                    UniversalFeatureRestrictionDialog = React.createElement(
                        UniversalFeatureRestrictionDialog,
                        {
                            onDismiss = v2,
                            moderationDetail = detail.moderationDetail,
                            abuseVector = detail.abuseVector,
                            onDismissCallback = options and options.onDismiss,
                            titleOverride = options and options.titleOverride,
                            bodyOverride = options and options.bodyOverride,
                            disclaimerVariant = if not FFlagUFRSupportDisclaimerVariant then
                                nil
                            else
                                options and options.disclaimerVariant,
                            onAppeal = options and options.onAppeal,
                            onShownCallback = options and options.onShown,
                            onAcknowledgementSuccess = options and options.onAcknowledgementSuccess,
                            onAcknowledgementFailure = options and options.onAcknowledgementFailure,
                            onClosedCallback = detail.onClosed,
                            analyticsEventId = options and options.analyticsEventId,
                        }
                    ),
                }
            ))
        end

        if FFlagExpChatDictationContinuousSafetyReminder
            and treatmentType == Constants.TreatmentType.DictationSafetyReminderToast then
            return (React.createElement(DictationSafetyReminderToast))
        end
    end

    return nil
end

return InExperienceInterventionDialogManager