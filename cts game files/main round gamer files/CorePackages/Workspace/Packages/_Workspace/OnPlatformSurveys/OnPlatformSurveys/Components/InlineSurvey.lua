-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.OnPlatformSurveys.OnPlatformSurveys.Components.InlineSurvey
-- Decompile time: 11.77 ms

local OnPlatformSurveys = script:FindFirstAncestor("OnPlatformSurveys")
local Parent = OnPlatformSurveys.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local RoactNetworking = require(Parent.RoactServiceTags).RoactNetworking
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local FFlagInlineSurveyEnhancements = require(Parent.SharedFlags).FFlagInlineSurveyEnhancements
local Button = Foundation.Button
local FillBehavior = Foundation.Enums.FillBehavior
local useTokens = Foundation.Hooks.useTokens
local makeDevSurveyRequestImpl = require(OnPlatformSurveys.Dev.makeDevSurveyRequestImpl)
local InlineEventType = require(OnPlatformSurveys.Enums.InlineEventType)

require(OnPlatformSurveys.Enums.InlineSurveyPreset)

local InviteBanner = require(OnPlatformSurveys.Components.InviteBanner)
local InlineSurveyLocalizationKeys = require(OnPlatformSurveys.Constants.InlineSurveyLocalizationKeys)
local Phase = require(OnPlatformSurveys.Enums.Phase)
local InlineSurveyPresets = require(OnPlatformSurveys.Constants.InlineSurveyPresets)
local surveyPhaseSlots = require(OnPlatformSurveys.Components.surveyPhaseSlots)
local Surface = require(OnPlatformSurveys.Enums.Surface)
local SurfaceWrapper = require(OnPlatformSurveys.Components.SurfaceWrapper)
local SurveyCard = require(OnPlatformSurveys.Components.SurveyCard)
local SurveyModal = require(OnPlatformSurveys.Components.SurveyModal)

require(OnPlatformSurveys.Types.InlineSurveyTypes)

local useInlineSurveyFlow = require(OnPlatformSurveys.Hooks.useInlineSurveyFlow)

local function noop() -- Line: 48
end

return React.memo(function(a1)
    -- Line: 50
    -- upvalues: useRoactService (val), RoactNetworking (val), InlineEventType (val), React (val)
    -- upvalues: makeDevSurveyRequestImpl (val), useTokens (val), useLocalization (val)
    -- upvalues: InlineSurveyLocalizationKeys (val), FFlagInlineSurveyEnhancements (val), InlineSurveyPresets (val)
    -- upvalues: useInlineSurveyFlow (val), Phase (val), SurfaceWrapper (val), Surface (val), noop (val)
    -- upvalues: SurveyModal (val), surveyPhaseSlots (val), Button (val), FillBehavior (val), InviteBanner (val)
    -- upvalues: SurveyCard (val)
    -- types: a1: table
    local u3 = useRoactService(RoactNetworking)
    local u8 = a1.eventType == InlineEventType.DevDoNotPushToProd
    local v1 = {u8, u3}
    local v2 = React.useMemo(
        function() -- Line: 53; upvalues: u8 (val), makeDevSurveyRequestImpl (upval), u3 (val)
            if u8 then
                return (makeDevSurveyRequestImpl.makeRequestImpl())
            end

            return u3
        end,
        v1
    )
    local v3 = useTokens()
    v1 = useLocalization({
        surveyTitle = InlineSurveyLocalizationKeys.surveyTitle,
        completedTitle = InlineSurveyLocalizationKeys.completedTitle,
        inviteBody = InlineSurveyLocalizationKeys.inviteBody,
        inviteAccept = InlineSurveyLocalizationKeys.inviteAccept,
        next = InlineSurveyLocalizationKeys.next,
        send = InlineSurveyLocalizationKeys.send,
        done = InlineSurveyLocalizationKeys.done,
        errorText = InlineSurveyLocalizationKeys.errorText,
        retry = InlineSurveyLocalizationKeys.retry,
    })
    local v4 = if not FFlagInlineSurveyEnhancements then
        nil
    else
        InlineSurveyPresets.getPresentationConfig(a1.preset)
    local v5 = {networkImpl = v2, eventType = a1.eventType}
    local hasInvite = false

    if v4 ~= nil then
        hasInvite = v4.hasInvite
    end

    v5.hasInvite = hasInvite
    v5.onClose = a1.onClose
    v5.onComplete = a1.onComplete
    v5.onEligible = a1.onEligible
    local v6 = useInlineSurveyFlow(v5)
    local phase = v6.state.phase
    local v7 = React.useRef(false)
    local dismiss = v6.dismiss
    local errorType = v6.state.errorType
    local v8 = {phase, errorType, dismiss}

    React.useEffect(
        function() -- Line: 88; upvalues: phase (val), Phase (upval), errorType (val), dismiss (val)
            if phase == Phase.Error and errorType == "fetch" then
                dismiss()
            end
        end,
        v8
    )

    if phase == Phase.Closed then
        if not v7.current then
            return nil
        end

        if FFlagInlineSurveyEnhancements then
            return React.createElement(
                SurfaceWrapper,
                {isOpen = false, surface = Surface.Modal, onClose = noop}
            )
        end

        return React.createElement(
            SurveyModal,
            {isOpen = false, onClose = noop}
        )
    end

    if phase == Phase.Loading then
        return nil
    end

    if phase == Phase.Error and v6.state.errorType == "fetch" then
        return nil
    end

    local v9 = surveyPhaseSlots.getSlots(
        v6.state,
        v1,
        v3,
        {
            onAnswerChanged = v6.setAnswer,
            onSubmit = v6.submit,
            onRetry = v6.retry,
            onDismiss = v6.dismiss,
            onAccept = v6.acceptInvite,
        }
    )
    local v10 = v9.primaryAction
        and React.createElement(
            Button,
            {
                text = v9.primaryAction.text,
                variant = v9.primaryAction.variant,
                fillBehavior = FillBehavior.Fill,
                isLoading = v9.primaryAction.isLoading,
                isDisabled = v9.primaryAction.isDisabled,
                onActivated = v9.primaryAction.onActivated,
            }
        )
        or nil

    if FFlagInlineSurveyEnhancements and v4 then
        v8 = phase == Phase.Invite
        local inviteSurface = v4.hasInvite and v8 and v4.inviteSurface or v4.surveySurface
        local declineInvite = if not v8 then v6.dismiss else v6.declineInvite

        if inviteSurface == Surface.InContent and v8 then
            return React.createElement(
                SurfaceWrapper,
                {
                    surface = Surface.InContent,
                    onClose = declineInvite,
                    children = React.createElement(
                        InviteBanner,
                        {onAccept = v6.acceptInvite}
                    ),
                }
            )
        end

        if inviteSurface ~= Surface.Modal then
            return React.createElement(
                SurfaceWrapper,
                {
                    surface = Surface.InContent,
                    onClose = declineInvite,
                    children = React.createElement(
                        SurveyCard,
                        {slots = v9, onDismiss = v6.dismiss}
                    ),
                }
            )
        end

        v7.current = true

        return React.createElement(
            SurfaceWrapper,
            {
                isOpen = true,
                surface = Surface.Modal,
                onClose = declineInvite,
                title = v9.headerTitle,
                footer = v10,
                children = v9.body,
            }
        )
    end

    v7.current = true

    return React.createElement(
        SurveyModal,
        {
            isOpen = true,
            onClose = v6.dismiss,
            title = v9.headerTitle,
            footer = v10,
            children = v9.body,
        }
    )
end)