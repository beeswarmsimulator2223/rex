-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericChallenges.GenericChallenges.Middleware.Challenges.BiometricChallenge.PersonaLiveness.PersonaLivenessContainer
-- Decompile time: 21.14 ms

local GenericChallenges = script:FindFirstAncestor("GenericChallenges")
local Parent = GenericChallenges.Parent
local HttpService = game:GetService("HttpService")
local React = require(Parent.React)
local Promise = require(Parent.Promise)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useAppPolicy = require(Parent.UniversalAppPolicy).useAppPolicy
local NavigateDown = require(Parent.NavigationRodux).Thunks.NavigateDown
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local IdentityVerification = require(Parent.IdentityVerification)
local IDVApiProvider = IdentityVerification.IDVApiProvider
local usePollIDVStatus = IdentityVerification.usePollIDVStatus
local Foundation = require(Parent.Foundation)
local IconSize = Foundation.Enums.IconSize
local Loading = Foundation.Loading
local PersonaLivenessServiceWrapper = require(script.Parent.PersonaLivenessServiceWrapper)
local PersonaLivenessHosted = require(script.Parent.PersonaLivenessHosted)
local BiometricTypeEnum = require(script.Parent.Parent.Common.Enums).BiometricTypeEnum
local TelemetryReasons = require(script.Parent.Parent.Common.TelemetryReasons)
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local AppLogging = require(Parent.RoactServiceTags).AppLogging
local BiometricChallengeEvent = require(script.Parent.Parent.Common.BiometricChallengeEvent)
local ChallengeEventConstants = require(GenericChallenges.Utils.ChallengeEventConstants)
local GetFFlagEnhancedPersonaLivenessEvents = require(Parent.SharedFlags).GetFFlagEnhancedPersonaLivenessEvents
local u111 = game:DefineFastInt("LivenessWithCallbackPollDelay", 2)
local u117 = game:DefineFastInt("LivenessWithCallbackPollMaxRetries", 5)
local u123 = game:DefineFastInt("LivenessBackgroundOnlyPollDelay", 6)
local u129 = game:DefineFastInt("LivenessBackgroundOnlyPollMaxRetries", 30)

return function(a1)
    -- Line: 58
    -- upvalues: useDispatch (val), useAppPolicy (val), useRoactService (val), AppLogging (val), React (val)
    -- upvalues: GetFFlagEnhancedPersonaLivenessEvents (val), BiometricChallengeEvent (val)
    -- upvalues: ChallengeEventConstants (val), BiometricTypeEnum (val), TelemetryReasons (val), HttpService (val)
    -- upvalues: AppPage (val), FFlagSignalsNavP3Dispatch (val), NavigationCommands (val), NavigateDown (val)
    -- upvalues: PersonaLivenessServiceWrapper (val), u111 (val), u117 (val), u123 (val), u129 (val)
    -- upvalues: usePollIDVStatus (val), Promise (val), IDVApiProvider (val), PersonaLivenessHosted (val), Loading (val)
    -- upvalues: IconSize (val)
    -- types: a1: table
    local u2 = useDispatch()
    local u5 = useAppPolicy(function(a1) -- Line: 62
        return a1.getHasWebViewSupportForFAE()
    end)
    local u8 = useRoactService(AppLogging)
    local v1, u13 = React.useState(nil)
    local Persona = React.useRef("Persona")
    local u21 = React.useRef(nil)
    local useCallback = React.useCallback
    local v2 = {u8, a1.challengeId, a1.onChallengeFailed}
    local u29 = useCallback(
        function(a1_2, a2)
            -- Line: 76
            -- upvalues: a1 (val), GetFFlagEnhancedPersonaLivenessEvents (upval), u8 (val)
            -- upvalues: BiometricChallengeEvent (upval), ChallengeEventConstants (upval), BiometricTypeEnum (upval)
            -- upvalues: u21 (val)
            -- types: a1_2: string
            a1.onChallengeFailed(a1_2)

            if GetFFlagEnhancedPersonaLivenessEvents() then
                u8:logRobloxTelemetryEvent(
                    BiometricChallengeEvent,
                    {},
                    {
                        context = ChallengeEventConstants.ChallengeLifecycleEventConstants.ChallengeInvalidated,
                        challengeId = a1.challengeId,
                        biometricType = BiometricTypeEnum.PersonaLiveness,
                        reason = a2,
                        inquiryId = u21.current,
                    }
                )
                return
            end

            u8:logRobloxTelemetryEvent(
                BiometricChallengeEvent,
                {},
                {
                    context = ChallengeEventConstants.ChallengeLifecycleEventConstants.ChallengeInvalidated,
                    challengeId = a1.challengeId,
                    biometricType = BiometricTypeEnum.PersonaLiveness,
                }
            )
        end,
        v2
    )
    local useCallback_2 = React.useCallback
    local v3 = {u8, a1.challengeId, a1.onChallengeAbandoned}
    local u37 = useCallback_2(
        function()
            -- Line: 95
            -- upvalues: a1 (val), GetFFlagEnhancedPersonaLivenessEvents (upval), Persona (val)
            -- upvalues: TelemetryReasons (upval), u8 (val), BiometricChallengeEvent (upval)
            -- upvalues: ChallengeEventConstants (upval), BiometricTypeEnum (upval), u21 (val)
            a1.onChallengeAbandoned("")

            if not GetFFlagEnhancedPersonaLivenessEvents() then
                u8:logRobloxTelemetryEvent(
                    BiometricChallengeEvent,
                    {},
                    {
                        context = ChallengeEventConstants.ChallengeLifecycleEventConstants.ChallengeAbandoned,
                        challengeId = a1.challengeId,
                        biometricType = BiometricTypeEnum.PersonaLiveness,
                    }
                )
                return
            end

            local HostedUserAbandon = if Persona.current ~= "Hosted" then
                TelemetryReasons.PersonaUserAbandon
            else
                TelemetryReasons.HostedUserAbandon
            u8:logRobloxTelemetryEvent(
                BiometricChallengeEvent,
                {},
                {
                    context = ChallengeEventConstants.ChallengeLifecycleEventConstants.ChallengeAbandoned,
                    challengeId = a1.challengeId,
                    biometricType = BiometricTypeEnum.PersonaLiveness,
                    reason = HostedUserAbandon,
                    inquiryId = u21.current,
                }
            )
        end,
        v3
    )
    local useCallback_3 = React.useCallback
    local v4 = {u8, a1.challengeId, a1.onChallengeCompleted}
    local u45 = useCallback_3(
        function()
            -- Line: 117
            -- upvalues: a1 (val), HttpService (upval), BiometricTypeEnum (upval)
            -- upvalues: GetFFlagEnhancedPersonaLivenessEvents (upval), Persona (val), TelemetryReasons (upval)
            -- upvalues: u8 (val), BiometricChallengeEvent (upval), ChallengeEventConstants (upval), u21 (val)
            a1.onChallengeCompleted(
                HttpService:JSONEncode({biometricType = BiometricTypeEnum.PersonaLiveness})
            )

            if not GetFFlagEnhancedPersonaLivenessEvents() then
                u8:logRobloxTelemetryEvent(
                    BiometricChallengeEvent,
                    {},
                    {
                        context = ChallengeEventConstants.ChallengeLifecycleEventConstants.ChallengeCompleted,
                        challengeId = a1.challengeId,
                        biometricType = BiometricTypeEnum.PersonaLiveness,
                    }
                )
                return
            end

            local HostedCompleted = if Persona.current ~= "Hosted" then
                TelemetryReasons.PersonaCompleted
            else
                TelemetryReasons.HostedCompleted
            u8:logRobloxTelemetryEvent(
                BiometricChallengeEvent,
                {},
                {
                    context = ChallengeEventConstants.ChallengeLifecycleEventConstants.ChallengeCompleted,
                    challengeId = a1.challengeId,
                    biometricType = BiometricTypeEnum.PersonaLiveness,
                    reason = HostedCompleted,
                    inquiryId = u21.current,
                }
            )
        end,
        v4
    )
    local v5 = {u2}
    local u51 = React.useCallback(
        function(a1, a2)
            -- Line: 141
            -- upvalues: AppPage (upval), FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), u2 (val)
            -- upvalues: NavigateDown (upval)
            local v1 = {
                name = AppPage.GenericWebPage,
                detail = a1,
                extraProps = {
                    title = "",
                    onClose = function() -- Line: 147; upvalues: a2 (val)
                        a2()
                    end,
                },
            }

            if FFlagSignalsNavP3Dispatch then
                NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
                return
            end

            u2(NavigateDown(v1))
        end,
        v5
    )
    v4 = React.useMemo(function()
        -- Line: 159
        -- upvalues: PersonaLivenessServiceWrapper (upval), u5 (val), u111 (upval), u117 (upval), u123 (upval)
        -- upvalues: u129 (upval)
        if not PersonaLivenessServiceWrapper.isAvailable() and not u5 then
            return {delay = u123, retries = u129}
        end

        return {delay = u111, retries = u117}
    end)
    local u60, u61 = usePollIDVStatus({delay = v4.delay, retries = v4.retries})
    local useCallback_5 = React.useCallback
    local v6 = {u5, u51, u8, a1.challengeId}
    local u70 = useCallback_5(
        function(a1_2)
            -- Line: 176
            -- upvalues: u21 (val), PersonaLivenessServiceWrapper (upval), Persona (val)
            -- upvalues: GetFFlagEnhancedPersonaLivenessEvents (upval), u8 (val), BiometricChallengeEvent (upval)
            -- upvalues: ChallengeEventConstants (upval), a1 (val), BiometricTypeEnum (upval), TelemetryReasons (upval)
            -- upvalues: u5 (val), Promise (upval), u51 (val), u13 (val)
            local sessionIdentifier = a1_2.sessionIdentifier
            local sessionToken = a1_2.sessionToken
            u21.current = sessionIdentifier

            if PersonaLivenessServiceWrapper.isAvailable() then
                Persona.current = "Persona"

                if GetFFlagEnhancedPersonaLivenessEvents() then
                    u8:logRobloxTelemetryEvent(
                        BiometricChallengeEvent,
                        {},
                        {
                            context = ChallengeEventConstants.ChallengeLifecycleEventConstants.ChallengeDisplayed,
                            challengeId = a1.challengeId,
                            biometricType = BiometricTypeEnum.PersonaLiveness,
                            reason = TelemetryReasons.PersonaDisplayed,
                            inquiryId = sessionIdentifier,
                        }
                    )
                end

                return PersonaLivenessServiceWrapper.startFlow(sessionIdentifier, sessionToken)
            end

            if u5 then
                Persona.current = "Hosted"

                if GetFFlagEnhancedPersonaLivenessEvents() then
                    u8:logRobloxTelemetryEvent(
                        BiometricChallengeEvent,
                        {},
                        {
                            context = ChallengeEventConstants.ChallengeLifecycleEventConstants.ChallengeDisplayed,
                            challengeId = a1.challengeId,
                            biometricType = BiometricTypeEnum.PersonaLiveness,
                            reason = TelemetryReasons.HostedDisplayed,
                            inquiryId = sessionIdentifier,
                        }
                    )
                end

                return Promise.new(function(a1)
                    -- Line: 208
                    -- upvalues: sessionIdentifier (val), u51 (upval), a1_2 (val)
                    u51(
                        a1_2.verificationLink,
                        function() -- Line: 209; upvalues: a1 (val), sessionIdentifier (upval)
                            a1(sessionIdentifier)
                        end
                    )
                end)
            end

            Persona.current = "Hosted"

            if GetFFlagEnhancedPersonaLivenessEvents() then
                u8:logRobloxTelemetryEvent(
                    BiometricChallengeEvent,
                    {},
                    {
                        context = ChallengeEventConstants.ChallengeLifecycleEventConstants.ChallengeDisplayed,
                        challengeId = a1.challengeId,
                        biometricType = BiometricTypeEnum.PersonaLiveness,
                        reason = TelemetryReasons.HostedDisplayed,
                        inquiryId = sessionIdentifier,
                    }
                )
            end

            u13(a1_2.verificationLink)

            return Promise.resolve(sessionIdentifier)
        end,
        v6
    )

    React.useEffect(
        function()
            -- Line: 236
            -- upvalues: IDVApiProvider (upval), u70 (val), u60 (val), u45 (val), u37 (val)
            -- upvalues: GetFFlagEnhancedPersonaLivenessEvents (upval), Persona (val), TelemetryReasons (upval)
            -- upvalues: u29 (val), u61 (val)
            ((((IDVApiProvider.startLivenessVerification():andThen(function(a1) -- Line: 238
                return a1
            end)):andThen(function(a1) -- Line: 241; upvalues: u70 (upval)
                return u70(a1)
            end)):andThen(function(a1) -- Line: 244; upvalues: u60 (upval)
                return u60(a1)
            end)):andThen(function() -- Line: 247; upvalues: u45 (upval)
                return u45()
            end)):catch(function(a1)
                -- Line: 250
                -- upvalues: u37 (upval), GetFFlagEnhancedPersonaLivenessEvents (upval), Persona (upval)
                -- upvalues: TelemetryReasons (upval), u29 (upval)
                if a1 and a1.resultType == Enum.FacialAgeEstimationResultType.Cancel then
                    u37()
                    return
                end

                if not GetFFlagEnhancedPersonaLivenessEvents() then
                    u29("Persona error")
                    return
                end

                local HostedPollingTimeout = if not a1 then
                    TelemetryReasons.StartLivenessFailed
                else
                    if a1.sessionStatus == nil then
                        TelemetryReasons.StartLivenessFailed
                    else
                        if Persona.current ~= "Hosted" then
                            TelemetryReasons.PersonaPollingTimeout
                        else
                            TelemetryReasons.HostedPollingTimeout
                u29("Persona error", HostedPollingTimeout)
            end)
            return function() -- Line: 268; upvalues: u61 (upval)
                u61()
            end
        end,
        {}
    )

    if v1 then
        return React.createElement(
            PersonaLivenessHosted,
            {
                sessionId = "",
                webLink = v1,
                onCancel = function() -- Line: 277; upvalues: u37 (val)
                    u37()
                end,
            }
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