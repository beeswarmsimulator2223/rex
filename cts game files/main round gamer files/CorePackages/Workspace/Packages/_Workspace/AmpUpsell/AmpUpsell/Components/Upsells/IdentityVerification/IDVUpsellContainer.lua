-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AmpUpsell.AmpUpsell.Components.Upsells.IdentityVerification.IDVUpsellContainer
-- Decompile time: 64.23 ms

local AmpUpsell = script:FindFirstAncestor("AmpUpsell")
local Parent = AmpUpsell.Parent
local React = require(Parent.React)
local Promise = require(Parent.Promise)
local Foundation = require(Parent.Foundation)
local IconSize = Foundation.Enums.IconSize
local Loading = Foundation.Loading
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local AppScreens = require(AmpUpsell.Common.AppScreens)
local IDVWithQRCodeUpsell = require(script.Parent.IDVWithQRCodeUpsell)
local IDVApiProvider = require(Parent.IdentityVerification).IDVApiProvider
local GetFStringBiometricPrivacyPolicyLink = require(AmpUpsell.Flags.GetFStringBiometricPrivacyPolicyLink)
local GetFIntIDVPollDelay = (require(Parent.IdentityVerification)).GetFIntIDVPollDelay
local GetFIntIDVMaxRetries = (require(Parent.IdentityVerification)).GetFIntIDVMaxRetries
local useNavigation = require(Parent.Navigation).useNavigation
local Enums = require(AmpUpsell.Common.Enums)
local IDVStep = Enums.IDVStep
local IDVSessionStatusEnum = require(Parent.IdentityVerification).Enums.IDVSessionStatusEnum
local ActionStatusEnum = Enums.ActionStatusEnum
local IDVErrorScreen = require(script.Parent.IDVErrorScreen)
local LocalizationStrings = require(AmpUpsell.Common.LocalizationStrings)
local idvErrorScreenStrings = LocalizationStrings.idvErrorScreenStrings
local idvWithQRCodeUpsellStrings = LocalizationStrings.idvWithQRCodeUpsellStrings
local IDVDirectLinkUpsell = require(script.Parent.IDVDirectLinkUpsell)
local RobloxAppHooks = require(Parent.RobloxAppHooks)
local useDeviceType = RobloxAppHooks.useDeviceType
local useRoactService = RobloxAppHooks.useRoactService
local AppLinking = require(Parent.RoactServiceTags).AppLinking
local DeviceType = (require(Parent.RobloxAppEnums)).DeviceType
local GetFFlagEnableDirectLinkForTablets = require(AmpUpsell.Flags.GetFFlagEnableDirectLinkForTablets)
local RoactNetworking = require(Parent.RoactServiceTags).RoactNetworking
local GetFFlagEnableRoactNetworkingForChallengeInteception = require(AmpUpsell.Flags.GetFFlagEnableRoactNetworkingForChallengeInteception)
local GetFFlagEnableNativePersonaInquiryForAmpIDVUpsell = require(AmpUpsell.Flags.GetFFlagEnableNativePersonaInquiryForAmpIDVUpsell)
local GetFFlagEnableAmpIDVUpsellAnalytics = require(AmpUpsell.Flags.GetFFlagEnableAmpIDVUpsellAnalytics)
local FacialAgeEstimationServiceWrapper = require(script.Parent.Parent.FacialAgeEstimation.FacialAgeEstimationServiceWrapper)
local AuthAnalytics = require(Parent.AuthAnalytics)
local authMsgShown = AuthAnalytics.Events.authMsgShown
local authModalShown = AuthAnalytics.Events.authModalShown
local authFormInteraction = AuthAnalytics.Events.authFormInteraction
local u129 = GetFIntIDVPollDelay()
local u131 = GetFIntIDVMaxRetries()

local function isFailure(a1) -- Line: 65; upvalues: IDVSessionStatusEnum (val)
    local v1 = true

    if a1 ~= IDVSessionStatusEnum.Failure then
        v1 = true

        if a1 ~= IDVSessionStatusEnum.RequiresManualReview then
            v1 = true

            if a1 ~= IDVSessionStatusEnum.RequiresRetry then
                v1 = a1 == IDVSessionStatusEnum.Expired
            end
        end
    end

    return v1
end

local function getErrorDescription(a1, a2) -- Line: 72; upvalues: IDVSessionStatusEnum (val)
    if a1 ~= IDVSessionStatusEnum.Failure and a1 ~= IDVSessionStatusEnum.RequiresManualReview then
        if a1 == IDVSessionStatusEnum.RequiresRetry then
            return a2.retry
        end

        if a1 == IDVSessionStatusEnum.Expired then
            return a2.timeout
        end

        return a2.retry
    end

    return a2.declined
end

return function(a1)
    -- Line: 84
    -- upvalues: IDVApiProvider (val), useDeviceType (val), useNavigation (val), useLocalization (val)
    -- upvalues: idvErrorScreenStrings (val), idvWithQRCodeUpsellStrings (val), React (val), ActionStatusEnum (val)
    -- upvalues: GetFFlagEnableNativePersonaInquiryForAmpIDVUpsell (val), FacialAgeEstimationServiceWrapper (val)
    -- upvalues: GetFFlagEnableDirectLinkForTablets (val), DeviceType (val), useRoactService (val), AppLinking (val)
    -- upvalues: RoactNetworking (val), AppScreens (val), GetFStringBiometricPrivacyPolicyLink (val)
    -- upvalues: IDVSessionStatusEnum (val), IDVStep (val), GetFFlagEnableAmpIDVUpsellAnalytics (val)
    -- upvalues: authModalShown (val), authMsgShown (val), u129 (val), u131 (val), Promise (val)
    -- upvalues: GetFFlagEnableRoactNetworkingForChallengeInteception (val), authFormInteraction (val)
    -- upvalues: IDVErrorScreen (val), Loading (val), IconSize (val), IDVDirectLinkUpsell (val)
    -- upvalues: IDVWithQRCodeUpsell (val)
    -- types: a1: table
    local pollIDVStatus, sessionId, u77
    local featureName = a1.featureName
    local onSuccess = a1.onSuccess
    local onFailure = a1.onFailure
    local onCancelled = a1.onCancelled
    local idvApiProvider = if not a1.idvApiProvider then IDVApiProvider else a1.idvApiProvider
    local deviceType = a1.deviceType or useDeviceType()
    local u13 = useNavigation()
    local u16 = useLocalization(idvErrorScreenStrings)
    local u19 = useLocalization(idvWithQRCodeUpsellStrings)
    local u22 = a1.entryPointEventCtx or ""

    if not a1.metadata then
        sessionId = ""
    else
        sessionId = a1.metadata.sessionId

        if not sessionId then
            sessionId = ""
        end
    end

    local v1, u31 = React.useState(nil)
    local u35 = React.useRef(true)
    local u40, u41 = React.useState(ActionStatusEnum.Unknown)
    local v2, u46 = React.useState(false)
    local v3, u53 = React.useState(u16.retry)
    local v4, u58 = React.useState(0)
    local v5 = GetFFlagEnableNativePersonaInquiryForAmpIDVUpsell()
        and FacialAgeEstimationServiceWrapper.isAvailable()

    if not GetFFlagEnableDirectLinkForTablets() then
        u77 = deviceType == DeviceType.Phone
    else
        u77 = true

        if deviceType ~= DeviceType.Tablet then
            u77 = deviceType == DeviceType.Phone
        end
    end

    local u80 = useRoactService(AppLinking)
    local u83 = useRoactService(RoactNetworking)
    local schedulePoll = a1.schedulePoll

    if not schedulePoll then
        function schedulePoll(a1, a2) -- Line: 111; types: a1: function, a2: number
            spawn(function() -- Line: 112; upvalues: a2 (val), a1 (val)
                wait(a2)
                a1()
            end)
        end
    end

    local openIdvLink = a1.openIdvLink
        or function(a1) -- Line: 118; upvalues: u80 (val)
            u80:openURL(a1)
        end

    local function v6()
        -- Line: 122
        -- upvalues: u13 (val), AppScreens (upval), GetFStringBiometricPrivacyPolicyLink (upval), u19 (val)
        u13.navigate(
            AppScreens.GenericWebPage,
            {
                detail = GetFStringBiometricPrivacyPolicyLink(),
                extraProps = {transitionAnimation = "SlideInFromBottom", title = u19.privacyPageHeader},
            }
        )
    end

    local function updateChecklist(a1)
        -- Line: 132
        -- upvalues: IDVSessionStatusEnum (upval), u58 (val), IDVStep (upval)
        if a1 == IDVSessionStatusEnum.Stored then
            u58(IDVStep.UpdatedRobloxProfile)
            return
        end

        if a1 == IDVSessionStatusEnum.Success then
            u58(IDVStep.Verified)
            return
        end

        if a1 == IDVSessionStatusEnum.Submitted then
            u58(IDVStep.GotResults)
            return
        end

        if a1 == IDVSessionStatusEnum.Started then
            u58(IDVStep.ConnectedMobile)
        end
    end

    local function reportErrorShown(a1)
        -- Line: 146
        -- upvalues: GetFFlagEnableAmpIDVUpsellAnalytics (upval), authModalShown (upval), u22 (val)
        -- types: a1: string
        if GetFFlagEnableAmpIDVUpsellAnalytics() then
            authModalShown(u22, a1, "idvFailed")
        end
    end

    function pollIDVStatus(a1, a2, a3)
        -- Line: 152
        -- upvalues: u46 (val), u53 (val), u16 (val), GetFFlagEnableAmpIDVUpsellAnalytics (upval)
        -- upvalues: authModalShown (upval), u22 (val), idvApiProvider (val), updateChecklist (val)
        -- upvalues: IDVSessionStatusEnum (upval), authMsgShown (upval), u41 (val), ActionStatusEnum (upval)
        -- upvalues: schedulePoll (val), u35 (val), pollIDVStatus (val), u129 (upval)
        -- types: a1: string, a2: number, a3: string
        if a2 ~= 0 then
            ((idvApiProvider.getVerifiedStatus(a1)):andThen(function(a1_2)
                -- Line: 160
                -- upvalues: updateChecklist (upval), IDVSessionStatusEnum (upval)
                -- upvalues: GetFFlagEnableAmpIDVUpsellAnalytics (upval), authMsgShown (upval), u22 (upval), a3 (val)
                -- upvalues: u41 (upval), ActionStatusEnum (upval), u46 (upval), u53 (upval), u16 (upval)
                -- upvalues: authModalShown (upval), schedulePoll (upval), u35 (upval), pollIDVStatus (upval), a1 (val)
                -- upvalues: a2 (val), u129 (upval)
                local isVerified = a1_2.isVerified
                local sessionStatus = a1_2.sessionStatus

                updateChecklist(sessionStatus)

                if isVerified and sessionStatus == IDVSessionStatusEnum.Stored then
                    if GetFFlagEnableAmpIDVUpsellAnalytics() then
                        authMsgShown(u22, a3, "idvSuccess")
                    end

                    u41(ActionStatusEnum.Success)

                    return
                end

                local v1 = true

                if sessionStatus ~= IDVSessionStatusEnum.Failure then
                    v1 = true

                    if sessionStatus ~= IDVSessionStatusEnum.RequiresManualReview then
                        v1 = true

                        if sessionStatus ~= IDVSessionStatusEnum.RequiresRetry then
                            v1 = sessionStatus == IDVSessionStatusEnum.Expired
                        end
                    end
                end

                if not v1 then
                    schedulePoll(
                        function()
                            -- Line: 176
                            -- upvalues: u35 (upval), pollIDVStatus (upval), a1 (upval), a2 (upval), a3 (upval)
                            if u35.current then
                                pollIDVStatus(a1, a2 - 1, a3)
                            end
                        end,
                        u129
                    )
                    return
                end

                u46(true)
                u41(ActionStatusEnum.Failure)

                local v2 = u16
                u53(if sessionStatus == IDVSessionStatusEnum.Failure then v2.declined else if sessionStatus ~= IDVSessionStatusEnum.RequiresManualReview then if sessionStatus ~= IDVSessionStatusEnum.RequiresRetry then if sessionStatus ~= IDVSessionStatusEnum.Expired then v2.retry else v2.timeout else v2.retry else v2.declined)

                if not GetFFlagEnableAmpIDVUpsellAnalytics() then
                    return
                end

                authModalShown(u22, a3, "idvFailed")
            end)):catch(function(a1)
                -- Line: 183
                -- upvalues: u46 (upval), u53 (upval), u16 (upval), a3 (val)
                -- upvalues: GetFFlagEnableAmpIDVUpsellAnalytics (upval), authModalShown (upval), u22 (upval)
                u46(true)
                u53(u16.retry)

                if GetFFlagEnableAmpIDVUpsellAnalytics() then
                    authModalShown(u22, a3, "idvFailed")
                end
            end)
            return
        end

        u46(true)
        u53(u16.timeout)

        if not GetFFlagEnableAmpIDVUpsellAnalytics() then
            return
        end

        authModalShown(u22, a3, "idvFailed")
    end

    React.useEffect(
        function()
            -- Line: 191
            -- upvalues: u35 (val), GetFFlagEnableNativePersonaInquiryForAmpIDVUpsell (upval)
            -- upvalues: FacialAgeEstimationServiceWrapper (upval), GetFFlagEnableAmpIDVUpsellAnalytics (upval)
            -- upvalues: sessionId (val), authModalShown (upval), u22 (val), pollIDVStatus (val), u131 (upval)
            -- upvalues: u77 (val), u31 (val), Promise (upval)
            -- upvalues: GetFFlagEnableRoactNetworkingForChallengeInteception (upval), idvApiProvider (val), u83 (val)
            -- upvalues: authFormInteraction (upval), u41 (val), ActionStatusEnum (upval), u46 (val), u53 (val)
            -- upvalues: u16 (val)
            u35.current = true
            local u6 = GetFFlagEnableNativePersonaInquiryForAmpIDVUpsell()

            if u6 then
                u6 = FacialAgeEstimationServiceWrapper.isAvailable()
            end

            local u8 = GetFFlagEnableAmpIDVUpsellAnalytics()
            local u9 = sessionId

            ;((if not GetFFlagEnableRoactNetworkingForChallengeInteception() then idvApiProvider.startVerification() else idvApiProvider.startVerificationWithWrappedNetworking(u83)):andThen(function(a1)
                -- Line: 198
                -- upvalues: u8 (val), u9 (ref), sessionId (upval), u6 (val), authModalShown (upval), u22 (upval)
                -- upvalues: FacialAgeEstimationServiceWrapper (upval), pollIDVStatus (upval), u131 (upval), u77 (upval)
                -- upvalues: u31 (upval), Promise (upval)
                local sessionIdentifier = a1.sessionIdentifier

                if u8 then
                    u9 = ("%*_%*"):format(sessionId, sessionIdentifier)
                end

                if u6 then
                    if u8 then
                        authModalShown(u22, u9, "nativeIDV")
                    end

                    return (FacialAgeEstimationServiceWrapper.startFlow(sessionIdentifier, a1.sessionToken)):andThen(function()
                        -- Line: 209
                        -- upvalues: pollIDVStatus (upval), sessionIdentifier (val), u131 (upval), u9 (upval)
                        pollIDVStatus(sessionIdentifier, u131, u9)
                    end)
                end

                if u8 then
                    authModalShown(u22, u9, if not u77 then "idvQRCode" else "idvDirectLink")
                end

                pollIDVStatus(sessionIdentifier, u131, u9)
                u31(a1.verificationLink)

                return Promise.resolve()
            end)):catch(function(a1)
                -- Line: 227
                -- upvalues: u6 (val), u8 (val), authFormInteraction (upval), u22 (upval), u9 (ref), u41 (upval)
                -- upvalues: ActionStatusEnum (upval), u46 (upval), u53 (upval), u16 (upval), authModalShown (upval)
                if u6 and a1 and a1.resultType == Enum.FacialAgeEstimationResultType.Cancel then
                    if u8 then
                        authFormInteraction(u22, u9, "idvCancelled")
                    end

                    u41(ActionStatusEnum.Cancelled)

                    return
                end

                u46(true)
                u53(u16.retry)

                if u8 then
                    authModalShown(u22, u9, "idvFailed")
                end
            end)

            return function() -- Line: 242; upvalues: u35 (upval)
                u35.current = false
            end
        end,
        {}
    )

    local v7 = {u40}
    React.useEffect(
        function() -- Line: 248; upvalues: u40 (val), ActionStatusEnum (upval), onSuccess (val), onCancelled (val)
            if u40 == ActionStatusEnum.Success then
                onSuccess()
                return
            end

            if u40 == ActionStatusEnum.Cancelled then
                onCancelled()
            end
        end,
        v7
    )

    if v2 then
        return React.createElement(
            IDVErrorScreen,
            {
                errorTitle = u16.title,
                errorDescription = v3,
                buttonText = u16.close,
                onClose = function() -- Line: 261; upvalues: onFailure (val)
                    onFailure()
                end,
            }
        )
    end

    if v5 and u40 == ActionStatusEnum.Cancelled then
        return nil
    end

    if v5 and not v2 then
        if u40 ~= ActionStatusEnum.Unknown and u40 ~= ActionStatusEnum.Success then
            if u77 then
                return React.createElement(
                    IDVDirectLinkUpsell,
                    {
                        featureName = featureName,
                        idvLink = v1,
                        openIdvLink = openIdvLink,
                        onClose = function()
                            -- Line: 283
                            -- upvalues: GetFFlagEnableAmpIDVUpsellAnalytics (upval), authFormInteraction (upval)
                            -- upvalues: u22 (val), sessionId (val), u41 (val), ActionStatusEnum (upval)
                            if GetFFlagEnableAmpIDVUpsellAnalytics() then
                                authFormInteraction(u22, sessionId, "idvCancelled")
                            end

                            u41(ActionStatusEnum.Cancelled)
                        end,
                        openPrivacyPolicyLink = v6,
                        latestStepCompleted = v4,
                    }
                )
            end

            return React.createElement(
                IDVWithQRCodeUpsell,
                {
                    qrCodeLink = v1,
                    featureName = featureName,
                    openPrivacyPolicyLink = v6,
                    latestStepCompleted = v4,
                    onClose = function()
                        -- Line: 298
                        -- upvalues: GetFFlagEnableAmpIDVUpsellAnalytics (upval), authFormInteraction (upval), u22 (val)
                        -- upvalues: sessionId (val), u41 (val), ActionStatusEnum (upval)
                        if GetFFlagEnableAmpIDVUpsellAnalytics() then
                            authFormInteraction(u22, sessionId, "idvCancelled")
                        end

                        u41(ActionStatusEnum.Cancelled)
                    end,
                }
            )
        end

        return React.createElement(
            Loading,
            {
                size = IconSize.Large,
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
            }
        )
    end

    if u77 then
        return React.createElement(
            IDVDirectLinkUpsell,
            {
                featureName = featureName,
                idvLink = v1,
                openIdvLink = openIdvLink,
                onClose = function()
                    -- Line: 283
                    -- upvalues: GetFFlagEnableAmpIDVUpsellAnalytics (upval), authFormInteraction (upval), u22 (val)
                    -- upvalues: sessionId (val), u41 (val), ActionStatusEnum (upval)
                    if GetFFlagEnableAmpIDVUpsellAnalytics() then
                        authFormInteraction(u22, sessionId, "idvCancelled")
                    end

                    u41(ActionStatusEnum.Cancelled)
                end,
                openPrivacyPolicyLink = v6,
                latestStepCompleted = v4,
            }
        )
    end

    return React.createElement(
        IDVWithQRCodeUpsell,
        {
            qrCodeLink = v1,
            featureName = featureName,
            openPrivacyPolicyLink = v6,
            latestStepCompleted = v4,
            onClose = function()
                -- Line: 298
                -- upvalues: GetFFlagEnableAmpIDVUpsellAnalytics (upval), authFormInteraction (upval), u22 (val)
                -- upvalues: sessionId (val), u41 (val), ActionStatusEnum (upval)
                if GetFFlagEnableAmpIDVUpsellAnalytics() then
                    authFormInteraction(u22, sessionId, "idvCancelled")
                end

                u41(ActionStatusEnum.Cancelled)
            end,
        }
    )
end