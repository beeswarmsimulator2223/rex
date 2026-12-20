-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AmpUpsell.AmpUpsell.Components.Upsells.FacialAgeEstimation.FAEUpsellContainer
-- Decompile time: 26.92 ms

local AmpUpsell = script:FindFirstAncestor("AmpUpsell")
local Parent = AmpUpsell.Parent
local Players = game:GetService("Players")
local AppLinking = require(Parent.RoactServiceTags).AppLinking
local React = require(Parent.React)
local Promise = require(Parent.Promise)
local IDVApiProvider = require(Parent.IdentityVerification).IDVApiProvider
local usePollIDVStatus = require(Parent.IdentityVerification).usePollIDVStatus
local Foundation = require(Parent.Foundation)
local IconSize = Foundation.Enums.IconSize
local Loading = Foundation.Loading
local useNavigation = require(Parent.Navigation).useNavigation
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useAppPolicy = require(Parent.UniversalAppPolicy).useAppPolicy
local NavigateDown = require(Parent.NavigationRodux).Thunks.NavigateDown
local AppPage = require(Parent.RobloxAppEnums).AppPage
local UrlUtils = require(AmpUpsell.Common.UrlUtils)
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local FacialAgeEstimationServiceWrapper = require(script.Parent.FacialAgeEstimationServiceWrapper)
local FAEDirectLinkUpsell = require(script.Parent.FAEDirectLinkUpsell)
local FAEWithQRCodeUpsell = require(script.Parent.FAEWithQRCodeUpsell)
local FAEFailedModal = require(script.Parent.FAEFailedModal)
local FAELoadingModal = require(script.Parent.FAELoadingModal)
local AuthAnalytics = require(Parent.AuthAnalytics)
local authMsgShown = AuthAnalytics.Events.authMsgShown
local authModalShown = AuthAnalytics.Events.authModalShown
local authFormInteraction = AuthAnalytics.Events.authFormInteraction
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local RoactNetworking = require(Parent.RoactServiceTags).RoactNetworking
local GetFFlagEnableRoactNetworkingForChallengeInteception = require(AmpUpsell.Flags.GetFFlagEnableRoactNetworkingForChallengeInteception)
local GetFFlagShowFAELoadingModal = require(AmpUpsell.Flags.GetFFlagShowFAELoadingModal)
local u128 = game:DefineFastFlag("EnableFAECancellationAnalytics", false)
local u134 = game:DefineFastFlag("EnableValidateFAEVerificationLink", false)
local GetFFlagMoveAmpUpsellOffNavigateDown = require(Parent.SharedFlags).GetFFlagMoveAmpUpsellOffNavigateDown
local GetFFlagEnableWebAmpWizardForFAEHandoff = require(AmpUpsell.Flags.GetFFlagEnableWebAmpWizardForFAEHandoff)
local GetFFlagEnableFAEQRCodeHandoff = require(AmpUpsell.Flags.GetFFlagEnableFAEQRCodeHandoff)
local logEventOnceIfEnabled = (require(AmpUpsell.Common.LoggingUtils)).logEventOnceIfEnabled
local u157 = game:DefineFastInt("FAEWithCallbackPollDelay", 2)
local u163 = game:DefineFastInt("FAEWithCallbackPollMaxRetries", 5)
local u169 = game:DefineFastInt("FAEBackgroundOnlyPollDelay", 15)
local u175 = game:DefineFastInt("FAEBackgroundOnlyPollMaxRetries", 40)
local u181 = game:DefineFastInt("FAEWithWebViewCallbackPollDelay", 2)
local u187 = game:DefineFastInt("FAEWithWebViewCallbackPollMaxRetries", 15)

return function()
    -- Line: 76
    -- upvalues: useNavigation (val), useDispatch (val), useRoactService (val), RoactNetworking (val)
    -- upvalues: useAppPolicy (val), AppLinking (val), GetFFlagEnableFAEQRCodeHandoff (val), React (val)
    -- upvalues: authModalShown (val), authFormInteraction (val), authMsgShown (val)
    -- upvalues: GetFFlagMoveAmpUpsellOffNavigateDown (val), AppPage (val), FFlagSignalsNavP3Dispatch (val)
    -- upvalues: NavigationCommands (val), NavigateDown (val), FacialAgeEstimationServiceWrapper (val), u157 (val)
    -- upvalues: u163 (val), u169 (val), u175 (val), GetFFlagEnableWebAmpWizardForFAEHandoff (val), u181 (val)
    -- upvalues: u187 (val), usePollIDVStatus (val), Players (val), Promise (val), UrlUtils (val), u134 (val)
    -- upvalues: GetFFlagEnableRoactNetworkingForChallengeInteception (val), logEventOnceIfEnabled (val)
    -- upvalues: IDVApiProvider (val), u128 (val), FAEFailedModal (val), FAEWithQRCodeUpsell (val)
    -- upvalues: FAEDirectLinkUpsell (val), GetFFlagShowFAELoadingModal (val), FAELoadingModal (val), Loading (val)
    -- upvalues: IconSize (val)
    local sessionId
    local u1 = useNavigation()
    local u3 = useDispatch()
    local u6 = useRoactService(RoactNetworking)
    local u9 = useAppPolicy(function(a1) -- Line: 81
        return a1.getHasWebViewSupportForFAE()
    end)
    local extraProps = u1.getParam("extraProps")
    local entryPointEventCtx = extraProps.entryPointEventCtx
    local metadata = extraProps.metadata
    local skipFacialAgeEstimationWebLinkModal = extraProps.skipFacialAgeEstimationWebLinkModal
    local u18 = useRoactService(AppLinking)
    local onSuccess = extraProps.onSuccess
    local onCancel = extraProps.onCancel
    local onFailure = extraProps.onFailure
    local onRetry = extraProps.onRetry
    local u25 = u9

    if u25 then
        u25 = GetFFlagEnableFAEQRCodeHandoff()
    end

    local v1, u30 = React.useState(false)
    local v2, u35 = React.useState(nil)
    local v3, u40 = React.useState(nil)
    local v4, u45 = React.useState(false)
    local v5, u50 = React.useState(false)

    if not metadata then
        sessionId = ""
    else
        sessionId = metadata.sessionId

        if not sessionId then
            sessionId = ""
        end
    end

    local v6, u59 = React.useState(sessionId)
    local v7 = {entryPointEventCtx}
    local u70 = React.useCallback(
        function(a1) -- Line: 108; upvalues: authModalShown (upval), entryPointEventCtx (val), u30 (val)
            authModalShown(entryPointEventCtx, a1, "faeFailed")
            u30(true)
        end,
        v7
    )
    local v8 = {onCancel, entryPointEventCtx}
    local u80 = React.useCallback(
        function(a1) -- Line: 113; upvalues: authFormInteraction (upval), entryPointEventCtx (val), onCancel (val)
            authFormInteraction(entryPointEventCtx, a1, "faeCancelled")
            onCancel()
        end,
        v8
    )
    local v9 = {onSuccess, entryPointEventCtx}
    local u90 = React.useCallback(
        function(a1) -- Line: 118; upvalues: authMsgShown (upval), entryPointEventCtx (val), onSuccess (val)
            authMsgShown(entryPointEventCtx, a1, "faeSuccess")
            onSuccess()
        end,
        v9
    )
    local u113 = React.useCallback(
        function(a1, a2)
            -- Line: 123
            -- upvalues: GetFFlagMoveAmpUpsellOffNavigateDown (upval), u1 (val), AppPage (upval)
            -- upvalues: FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), u3 (val), NavigateDown (upval)
            if GetFFlagMoveAmpUpsellOffNavigateDown() then
                u1.push(
                    AppPage.GenericWebPage,
                    {
                        detail = a1,
                        extraProps = {
                            title = "",
                            onClose = function() -- Line: 129; upvalues: a2 (val)
                                a2()
                            end,
                        },
                    }
                )
                return
            end

            local v1 = {
                name = AppPage.GenericWebPage,
                detail = a1,
                extraProps = {
                    title = "",
                    onClose = function() -- Line: 140; upvalues: a2 (val)
                        a2()
                    end,
                },
            }

            if FFlagSignalsNavP3Dispatch then
                NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
                return
            end

            u3(NavigateDown(v1))
        end,
        {GetFFlagMoveAmpUpsellOffNavigateDown() and u1 or u3}
    )
    local v10 = {u9, u25}
    v9 = React.useMemo(
        function()
            -- Line: 153
            -- upvalues: FacialAgeEstimationServiceWrapper (upval), u157 (upval), u163 (upval), u25 (val), u169 (upval)
            -- upvalues: u175 (upval), u9 (val), GetFFlagEnableWebAmpWizardForFAEHandoff (upval), u181 (upval)
            -- upvalues: u187 (upval)
            if FacialAgeEstimationServiceWrapper.isAvailable() then
                return {delay = u157, retries = u163}
            end

            if u25 then
                return {delay = u169, retries = u175}
            end

            if u9 and not GetFFlagEnableWebAmpWizardForFAEHandoff() then
                return {delay = u181, retries = u187}
            end

            return {delay = u169, retries = u175}
        end,
        v10
    )
    local u135, u136 = usePollIDVStatus({delay = v9.delay, retries = v9.retries})
    local v11 = {entryPointEventCtx, u9, u113, u45, skipFacialAgeEstimationWebLinkModal, u18, u25}
    local u172 = React.useCallback(
        function(a1, a2)
            -- Line: 179
            -- upvalues: FacialAgeEstimationServiceWrapper (upval), authModalShown (upval), entryPointEventCtx (val)
            -- upvalues: u45 (val), u25 (val), Players (upval), u40 (val), Promise (upval)
            -- upvalues: GetFFlagEnableWebAmpWizardForFAEHandoff (upval), u35 (val), UrlUtils (upval), u134 (upval)
            -- upvalues: u9 (val), u113 (val), skipFacialAgeEstimationWebLinkModal (val), u18 (val)
            local sessionIdentifier = a1.sessionIdentifier
            local verificationLink = a1.verificationLink
            local sessionToken = a1.sessionToken

            if FacialAgeEstimationServiceWrapper.isAvailable() then
                authModalShown(entryPointEventCtx, a2, "nativeFae")
                u45(true)

                return FacialAgeEstimationServiceWrapper.startFlow(sessionIdentifier, sessionToken)
            end

            if u25 then
                u45(false)
                authModalShown(entryPointEventCtx, a2, "faeQRCodeHandoff")

                local v1 = "roblox%3A%2F%2Fnavigation%2Famp_wizard%3Ffeature_name=TriggerFacialAgeEstimationRecourse%26namespace=account_identity%252FAgeCheck%26entry_point="
                    .. entryPointEventCtx
                        .. "%26user_id="
                            .. tostring(Players.LocalPlayer and Players.LocalPlayer.UserId or 0)
                u40("https://ro.blox.com/Ebh5" .. "?pid=QR_code&c=fae_onelink" .. "&is_retargeting=false" .. "&af_dp=" .. v1 .. "&deep_link_value=" .. v1)

                return Promise.resolve(sessionIdentifier)
            end

            if GetFFlagEnableWebAmpWizardForFAEHandoff() then
                authModalShown(entryPointEventCtx, a2, "webHandoffFAE")
                u45(false)
                u35(UrlUtils.buildAmpWizardUrl("TriggerAgeVerifyRecourse", "social%2FUpsells", entryPointEventCtx, "my%2Faccount"))

                return Promise.resolve(sessionIdentifier)
            end

            if not u134 then
                authModalShown(entryPointEventCtx, a2, "noNativeFae")
                u45(false)

                if u9 then
                    return Promise.new(function(a1)
                        -- Line: 232
                        -- upvalues: sessionIdentifier (val), u113 (upval), verificationLink (val)
                        u113(
                            verificationLink,
                            function() -- Line: 233; upvalues: a1 (val), sessionIdentifier (upval)
                                a1(sessionIdentifier)
                            end
                        )
                    end)
                end

                if not skipFacialAgeEstimationWebLinkModal then
                    u35(verificationLink)
                else
                    u18:openURL(verificationLink)
                end

                return Promise.resolve(sessionIdentifier)
            end

            if verificationLink and verificationLink ~= "" then
                authModalShown(entryPointEventCtx, a2, "noNativeFae")
                u45(false)

                if u9 then
                    return Promise.new(function(a1)
                        -- Line: 232
                        -- upvalues: sessionIdentifier (val), u113 (upval), verificationLink (val)
                        u113(
                            verificationLink,
                            function() -- Line: 233; upvalues: a1 (val), sessionIdentifier (upval)
                                a1(sessionIdentifier)
                            end
                        )
                    end)
                end

                if not skipFacialAgeEstimationWebLinkModal then
                    u35(verificationLink)
                else
                    u18:openURL(verificationLink)
                end

                return Promise.resolve(sessionIdentifier)
            end

            return Promise.reject("Invalid verification link")
        end,
        v11
    )

    React.useEffect(
        function()
            -- Line: 260
            -- upvalues: sessionId (val), GetFFlagEnableRoactNetworkingForChallengeInteception (upval)
            -- upvalues: logEventOnceIfEnabled (upval), IDVApiProvider (upval), u6 (val), u59 (val), u172 (val)
            -- upvalues: u50 (val), u135 (val), u90 (val), u128 (upval), u80 (val), u70 (val), u136 (val)
            local u0 = sessionId

            if not GetFFlagEnableRoactNetworkingForChallengeInteception() then
                (((((IDVApiProvider.startVerification({ageEstimation = true})):andThen(function(a1)
                    -- Line: 303
                    -- upvalues: u0 (ref), u59 (upval)
                    u0 = ("%*_%*"):format(u0, a1.sessionIdentifier)
                    u59(u0)

                    return a1
                end)):andThen(function(a1) -- Line: 308; upvalues: u172 (upval), u0 (ref)
                    return u172(a1, u0)
                end)):andThen(function(a1) -- Line: 311; upvalues: u50 (upval), u135 (upval)
                    u50(true)
                    return u135(a1)
                end)):andThen(function() -- Line: 315; upvalues: u90 (upval), u0 (ref)
                    return u90(u0)
                end)):catch(function(a1) -- Line: 318; upvalues: u128 (upval), u80 (upval), u0 (ref), u70 (upval)
                    if u128
                        and a1
                        and a1.resultType == Enum.FacialAgeEstimationResultType.Cancel then
                        u80(u0)
                        return
                    end

                    u70(u0)
                end)
                return function() -- Line: 330; upvalues: u136 (upval)
                    u136()
                end
            end

            logEventOnceIfEnabled("start_verification_init")

            ;(((((IDVApiProvider.startVerificationWithWrappedNetworking(
                u6,
                {ageEstimation = true}
            )):andThen(function(a1) -- Line: 265; upvalues: u0 (ref), u59 (upval), logEventOnceIfEnabled (upval)
                u0 = ("%*_%*"):format(u0, a1.sessionIdentifier)
                u59(u0)
                logEventOnceIfEnabled("start_verification_end")

                return a1
            end)):andThen(function(a1) -- Line: 271; upvalues: logEventOnceIfEnabled (upval), u172 (upval), u0 (ref)
                logEventOnceIfEnabled("persona_flow_init")
                return u172(a1, u0)
            end)):andThen(function(a1)
                -- Line: 275
                -- upvalues: logEventOnceIfEnabled (upval), u50 (upval), u135 (upval)
                logEventOnceIfEnabled("persona_flow_end")
                u50(true)
                logEventOnceIfEnabled("status_polling_init")

                return u135(a1)
            end)):andThen(function() -- Line: 281; upvalues: logEventOnceIfEnabled (upval), u90 (upval), u0 (ref)
                logEventOnceIfEnabled("status_polling_end")
                return u90(u0)
            end)):catch(function(a1)
                -- Line: 285
                -- upvalues: logEventOnceIfEnabled (upval), u128 (upval), u80 (upval), u0 (ref), u70 (upval)
                logEventOnceIfEnabled("status_polling_end")

                if u128 and a1 and a1.resultType == Enum.FacialAgeEstimationResultType.Cancel then
                    u80(u0)
                    return
                end

                u70(u0)
            end)

            return function() -- Line: 298; upvalues: u136 (upval)
                u136()
            end
        end,
        {}
    )

    if v1 then
        return React.createElement(
            FAEFailedModal,
            {
                sessionId = v6,
                entryPointEventCtx = entryPointEventCtx,
                onClose = onFailure,
                onRetry = onRetry,
            }
        )
    end

    if v3 then
        return React.createElement(
            FAEWithQRCodeUpsell,
            {
                appsFlyerLink = v3,
                sessionId = v6,
                entryPointEventCtx = entryPointEventCtx,
                onCancel = onCancel,
            }
        )
    end

    if v2 then
        return React.createElement(
            FAEDirectLinkUpsell,
            {
                sessionId = v6,
                entryPointEventCtx = entryPointEventCtx,
                webLink = v2,
                onCancel = onCancel,
            }
        )
    end

    if GetFFlagShowFAELoadingModal() and v5 and not v4 then
        return React.createElement(
            FAELoadingModal,
            {sessionId = v6, entryPointEventCtx = entryPointEventCtx, onCancel = onCancel}
        )
    end

    return React.createElement(
        Loading,
        {
            size = IconSize.Medium,
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
        }
    )
end