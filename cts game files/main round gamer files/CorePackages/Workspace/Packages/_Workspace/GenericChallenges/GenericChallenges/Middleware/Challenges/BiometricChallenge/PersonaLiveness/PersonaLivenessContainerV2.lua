-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericChallenges.GenericChallenges.Middleware.Challenges.BiometricChallenge.PersonaLiveness.PersonaLivenessContainerV2
-- Decompile time: 20.19 ms

local GenericChallenges = script:FindFirstAncestor("GenericChallenges")
local Parent = GenericChallenges.Parent
local Players = game:GetService("Players")
local React = require(Parent.React)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local Foundation = require(Parent.Foundation)
local IconSize = Foundation.Enums.IconSize
local Loading = Foundation.Loading
local FullscreenPageWithSafeArea = require(Parent.AppBlox).FullscreenPageWithSafeArea
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local FocusNavigableSurfaceWrapper = FocusNavigationUtils.FocusNavigableSurfaceWrapper
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local PersonaLivenessContainer = require(script.Parent.PersonaLivenessContainer)
local PersonaLivenessServiceWrapper = require(script.Parent.PersonaLivenessServiceWrapper)
local QRDeepLinkDialog = require(Parent.IdentityVerification).QRDeepLinkDialog
local BiometricTypeEnum = require(script.Parent.Parent.Common.Enums).BiometricTypeEnum
local TelemetryReasons = require(script.Parent.Parent.Common.TelemetryReasons)
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local AppLogging = require(Parent.RoactServiceTags).AppLogging
local RoactNetworking = require(Parent.RoactServiceTags).RoactNetworking
local BiometricChallengeEvent = require(script.Parent.Parent.Common.BiometricChallengeEvent)
local ChallengeEventConstants = require(GenericChallenges.Utils.ChallengeEventConstants)
local GetFFlagEnhancedPersonaLivenessEvents = require(Parent.SharedFlags).GetFFlagEnhancedPersonaLivenessEvents
local FFlagUseSignalsForUserAccess = require(Parent.SharedFlags).FFlagUseSignalsForUserAccess
local useSignalState = require(Parent.SignalsReact).useSignalState
local GetUserAccessStore = if not FFlagUseSignalsForUserAccess then
    nil
else
    require(Parent.UserAccessStore).GetUserAccessStore
local u120 = game:DefineFastInt("PersonaLivenessV2QrPollDelaySec", 6)
local u126 = game:DefineFastInt("PersonaLivenessV2QrPollMaxRetries", 60)

local function defaultGetLocalUserId() -- Line: 72; upvalues: Players (val)
    local LocalPlayer = Players.LocalPlayer

    if not LocalPlayer then
        return nil
    end

    return LocalPlayer.UserId
end

local function buildDeeplink(a1) -- Line: 82; types: a1: number
    return "https://ro.blox.com/Ebh5"
        .. "?pid=QR_code&c=liveness_onelink"
            .. "&is_retargeting=false"
                .. "&af_dp="
                    .. "roblox%3A%2F%2Fnavigation%2Faccount_unlock%3Fuser_id="
                        .. (tostring(a1))
                            .. "&deep_link_value="
                                .. "roblox%3A%2F%2Fnavigation%2Faccount_unlock%3Fuser_id=" .. tostring(a1)
end

local function PersonaLivenessQRFlow(a1)
    -- Line: 94
    -- upvalues: useDispatch (val), useRoactService (val), AppLogging (val), RoactNetworking (val)
    -- upvalues: FFlagUseSignalsForUserAccess (val), useSignalState (val), GetUserAccessStore (val), useSelector (val)
    -- upvalues: defaultGetLocalUserId (val), useLocalization (val), React (val)
    -- upvalues: GetFFlagEnhancedPersonaLivenessEvents (val), BiometricChallengeEvent (val)
    -- upvalues: ChallengeEventConstants (val), BiometricTypeEnum (val), TelemetryReasons (val), u126 (val), u120 (val)
    -- upvalues: Loading (val), IconSize (val), FullscreenPageWithSafeArea (val), FocusNavigableSurfaceWrapper (val)
    -- upvalues: FocusNavigableSurfaceIdentifierEnum (val), QRDeepLinkDialog (val)
    -- types: a1: table
    local u2 = useDispatch()
    local u5 = useRoactService(AppLogging)
    local u8 = useRoactService(RoactNetworking)
    local u18 = if not FFlagUseSignalsForUserAccess then
        useSelector(function(a1) -- Line: 101
            return a1.UserAccess and a1.UserAccess.restrictionDetail
        end)
    else
        useSignalState(GetUserAccessStore(false).getUserAccessRestrictionDetail)
    local v1 = (a1.getLocalUserId or defaultGetLocalUserId)()
    local u40 = if not v1 or not (v1 > 0) then
        nil
    else
        "https://ro.blox.com/Ebh5"
            .. "?pid=QR_code&c=liveness_onelink"
                .. "&is_retargeting=false"
                    .. "&af_dp="
                        .. "roblox%3A%2F%2Fnavigation%2Faccount_unlock%3Fuser_id="
                            .. (tostring(v1))
                                .. "&deep_link_value="
                                    .. "roblox%3A%2F%2Fnavigation%2Faccount_unlock%3Fuser_id=" .. tostring(v1)
    local v2 = useLocalization({
        title = "Feature.BiometricChallenge.Title.QRHandoff",
        description = "Feature.BiometricChallenge.Content.ScanQR",
        footer = {
            "Feature.BiometricChallenge.Content.QRHelpFull",
            prompt = "<b>"
                .. (useLocalization({prompt = "Feature.BiometricChallenge.Content.QRHelpPrompt"})).prompt
                    .. "</b>",
        },
    })
    local u56 = React.useRef(false)
    local useCallback = React.useCallback
    local v3 = {u5, a1.challengeId, a1.onChallengeAbandoned}
    local u71 = useCallback(
        function(a1_2)
            -- Line: 127
            -- upvalues: u56 (val), a1 (val), GetFFlagEnhancedPersonaLivenessEvents (upval), u5 (val)
            -- upvalues: BiometricChallengeEvent (upval), ChallengeEventConstants (upval), BiometricTypeEnum (upval)
            if u56.current then
                return
            end

            u56.current = true
            a1.onChallengeAbandoned("")

            if GetFFlagEnhancedPersonaLivenessEvents() then
                u5:logRobloxTelemetryEvent(
                    BiometricChallengeEvent,
                    {},
                    {
                        context = ChallengeEventConstants.ChallengeLifecycleEventConstants.ChallengeAbandoned,
                        challengeId = a1.challengeId,
                        biometricType = BiometricTypeEnum.PersonaLiveness,
                        reason = a1_2,
                    }
                )
                return
            end

            u5:logRobloxTelemetryEvent(
                BiometricChallengeEvent,
                {},
                {
                    context = ChallengeEventConstants.ChallengeLifecycleEventConstants.ChallengeAbandoned,
                    challengeId = a1.challengeId,
                    biometricType = BiometricTypeEnum.PersonaLiveness,
                }
            )
        end,
        v3
    )
    local u76 = React.useCallback(
        function(a1_2, a2)
            -- Line: 150
            -- upvalues: u56 (val), a1 (val), GetFFlagEnhancedPersonaLivenessEvents (upval), u5 (val)
            -- upvalues: BiometricChallengeEvent (upval), ChallengeEventConstants (upval), BiometricTypeEnum (upval)
            -- types: a1_2: string
            if u56.current then
                return
            end

            u56.current = true
            a1.onChallengeFailed(a1_2)

            if GetFFlagEnhancedPersonaLivenessEvents() then
                u5:logRobloxTelemetryEvent(
                    BiometricChallengeEvent,
                    {},
                    {
                        context = ChallengeEventConstants.ChallengeLifecycleEventConstants.ChallengeInvalidated,
                        challengeId = a1.challengeId,
                        biometricType = BiometricTypeEnum.PersonaLiveness,
                        reason = a2,
                    }
                )
                return
            end

            u5:logRobloxTelemetryEvent(
                BiometricChallengeEvent,
                {},
                {
                    context = ChallengeEventConstants.ChallengeLifecycleEventConstants.ChallengeInvalidated,
                    challengeId = a1.challengeId,
                    biometricType = BiometricTypeEnum.PersonaLiveness,
                }
            )
        end,
        {}
    )
    local v4 = {u40, u76}

    React.useEffect(
        function()
            -- Line: 173
            -- upvalues: u40 (val), GetFFlagEnhancedPersonaLivenessEvents (upval), u76 (val), TelemetryReasons (upval)
            if not u40 then
                if GetFFlagEnhancedPersonaLivenessEvents() then
                    u76("MissingLocalUserId", TelemetryReasons.NullUserId)
                    return
                end

                u76("MissingLocalUserId")
            end
        end,
        v4
    )

    local useEffect_2 = React.useEffect
    v4 = {u18, u40, u71, u5, a1.challengeId, a1.onChallengeAbandoned}

    useEffect_2(
        function()
            -- Line: 185
            -- upvalues: u40 (val), u18 (val), GetFFlagEnhancedPersonaLivenessEvents (upval), u56 (val), u5 (val)
            -- upvalues: BiometricChallengeEvent (upval), ChallengeEventConstants (upval), a1 (val)
            -- upvalues: BiometricTypeEnum (upval), TelemetryReasons (upval), u71 (val)
            if u40 and u18 == nil then
                if not GetFFlagEnhancedPersonaLivenessEvents() then
                    u71()
                    return
                end

                if u56.current then
                    return
                end

                u56.current = true
                u5:logRobloxTelemetryEvent(
                    BiometricChallengeEvent,
                    {},
                    {
                        context = ChallengeEventConstants.ChallengeLifecycleEventConstants.ChallengeCompleted,
                        challengeId = a1.challengeId,
                        biometricType = BiometricTypeEnum.PersonaLiveness,
                        reason = TelemetryReasons.QRCompleted,
                    }
                )

                a1.onChallengeAbandoned("")
            end
        end,
        v4
    )

    React.useEffect(
        function()
            -- Line: 216
            -- upvalues: u40 (val), GetFFlagEnhancedPersonaLivenessEvents (upval), u5 (val)
            -- upvalues: BiometricChallengeEvent (upval), ChallengeEventConstants (upval), a1 (val)
            -- upvalues: BiometricTypeEnum (upval), TelemetryReasons (upval), u126 (upval), u120 (upval), u2 (val)
            -- upvalues: u8 (val), u76 (val)
            if not u40 then
                return
            end

            if GetFFlagEnhancedPersonaLivenessEvents() then
                u5:logRobloxTelemetryEvent(
                    BiometricChallengeEvent,
                    {},
                    {
                        context = ChallengeEventConstants.ChallengeLifecycleEventConstants.ChallengeDisplayed,
                        challengeId = a1.challengeId,
                        biometricType = BiometricTypeEnum.PersonaLiveness,
                        reason = TelemetryReasons.QRDisplayed,
                    }
                )
            end

            local u19 = false
            task.spawn(function()
                -- Line: 231
                -- upvalues: u126 (upval), u120 (upval), u19 (ref), a1 (upval), u2 (upval), u8 (upval)
                -- upvalues: GetFFlagEnhancedPersonaLivenessEvents (upval), u76 (upval), TelemetryReasons (upval)
                local v1 = u126

                for i = 1, v1 do
                    task.wait(u120)

                    if u19 then
                        return
                    end

                    if a1.ApiFetchAccessStatus then
                        u2(a1.ApiFetchAccessStatus(u8))
                    end
                end

                if not u19 then
                    if GetFFlagEnhancedPersonaLivenessEvents() then
                        u76("Timeout", TelemetryReasons.QRPollingTimeout)
                        return
                    end

                    u76("Timeout")
                end
            end)

            return function() -- Line: 252; upvalues: u19 (ref)
                u19 = true
            end
        end,
        {}
    )

    if not u40 then
        return React.createElement(
            Loading,
            {
                size = IconSize.Medium,
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
            }
        )
    end

    return React.createElement(
        "ScreenGui",
        {
            DisplayOrder = 200,
            IgnoreGuiInset = true,
            ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        },
        {
            Overlay = React.createElement(
                FullscreenPageWithSafeArea,
                {includeStatusBar = false, useFullScalePage = true},
                {
                    FocusNavigableSurface = React.createElement(
                        FocusNavigableSurfaceWrapper,
                        {
                            isIsolated = true,
                            surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.ModerationOverlay,
                        },
                        {
                            Dialog = React.createElement(
                                QRDeepLinkDialog,
                                {
                                    deeplink = u40,
                                    title = v2.title,
                                    description = v2.description,
                                    footer = v2.footer,
                                    onClose = if not GetFFlagEnhancedPersonaLivenessEvents() then
                                        u71
                                    else
                                        function() -- Line: 290; upvalues: u71 (val), TelemetryReasons (upval)
                                            u71(TelemetryReasons.QRUserAbandon)
                                        end,
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end

return function(a1)
    -- Line: 300
    -- upvalues: PersonaLivenessServiceWrapper (val), React (val), PersonaLivenessContainer (val)
    -- upvalues: PersonaLivenessQRFlow (val)
    -- types: a1: table
    if PersonaLivenessServiceWrapper.isAvailable() then
        return React.createElement(
            PersonaLivenessContainer,
            {
                challengeId = a1.challengeId,
                onChallengeCompleted = a1.onChallengeCompleted,
                onChallengeAbandoned = a1.onChallengeAbandoned,
                onChallengeFailed = a1.onChallengeFailed,
            }
        )
    end

    return React.createElement(PersonaLivenessQRFlow, a1)
end