-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericChallenges.GenericChallenges.Middleware.Challenges.DeviceIntegrityToken.DeviceIntegrityTokenChallenge
-- Decompile time: 8.40 ms

local HttpService = game:GetService("HttpService")
local GenericChallenges = script:FindFirstAncestor("GenericChallenges")
local Parent = GenericChallenges.Parent
local React = require(Parent.React)
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local AppLogging = require(Parent.RoactServiceTags).AppLogging
local Foundation = require(Parent.Foundation)
local IconSize = Foundation.Enums.IconSize
local Loading = Foundation.Loading
local DeviceIntegrityChallengeEvent = require(script.Parent.DeviceIntegrityChallengeEvent)
local GetFFlagEnableTransparentDeviceIntegrityChallengeSpinner = require(GenericChallenges.Middleware.Flags.GetFFlagEnableTransparentDeviceIntegrityChallengeSpinner)
local GetFFlagEnableNewDeviceIntegrityFailureHandling = require(GenericChallenges.Middleware.Flags.GetFFlagEnableNewDeviceIntegrityFailureHandling)
local useEffect = React.useEffect
local ChallengeEventConstants = require(GenericChallenges.Utils.ChallengeEventConstants)
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector

game:DefineFastInt("DeviceIntegrityNativeTimeoutMilliseconds", 450)

function constructAccountServiceParams(a1) -- Line: 21; upvalues: HttpService (val); types: a1: string
    return HttpService:JSONEncode({requestHash = a1})
end

return function(a1)
    -- Line: 54
    -- upvalues: useRoactService (val), AppLogging (val), useEffect (val), HttpService (val)
    -- upvalues: DeviceIntegrityChallengeEvent (val), ChallengeEventConstants (val)
    -- upvalues: GetFFlagEnableNewDeviceIntegrityFailureHandling (val), useSelector (val)
    -- upvalues: GetFFlagEnableTransparentDeviceIntegrityChallengeSpinner (val), React (val), Loading (val)
    -- upvalues: IconSize (val)
    -- types: a1: table
    local u3 = useRoactService(AppLogging)
    useEffect(
        function()
            -- Line: 57
            -- upvalues: HttpService (upval), a1 (val), u3 (val), DeviceIntegrityChallengeEvent (upval)
            -- upvalues: ChallengeEventConstants (upval), GetFFlagEnableNewDeviceIntegrityFailureHandling (upval)
            local v1 = HttpService:JSONDecode(a1.challengeMetadata)
            u3:logRobloxTelemetryEvent(
                DeviceIntegrityChallengeEvent,
                {},
                {
                    context = ChallengeEventConstants.ChallengeLifecycleEventConstants.ChallengeInitialized,
                    challengeId = a1.challengeId,
                    integrityType = v1.integrityType,
                }
            )

            local accountService = a1.accountService

            if accountService and accountService:DeviceIntegrityAvailable() then
                local v2

                if not GetFFlagEnableNewDeviceIntegrityFailureHandling() then
                    v2 = HttpService:JSONDecode((accountService:GetDeviceIntegrityTokenYield((constructAccountServiceParams(v1.requestHash)))))
                    a1.onChallengeCompleted(
                        HttpService:JSONEncode({redemptionToken = v2.token, integrityType = v1.integrityType})
                    )

                    u3:logRobloxTelemetryEvent(
                        DeviceIntegrityChallengeEvent,
                        {},
                        {
                            context = ChallengeEventConstants.ChallengeLifecycleEventConstants.ChallengeCompleted,
                            challengeId = a1.challengeId,
                            integrityType = v1.integrityType,
                            result = v2.result,
                        }
                    )

                    return
                end

                local DeviceIntegrityTokenYield = accountService:GetDeviceIntegrityTokenYield(
                    (HttpService:JSONEncode({
                        requestHash = v1.requestHash,
                        timeoutMillis = game:GetFastInt("DeviceIntegrityNativeTimeoutMilliseconds"),
                    }))
                )

                if DeviceIntegrityTokenYield ~= nil and DeviceIntegrityTokenYield ~= "" then
                    v2 = HttpService:JSONDecode(DeviceIntegrityTokenYield)
                    a1.onChallengeCompleted(
                        HttpService:JSONEncode({redemptionToken = v2.token, integrityType = v1.integrityType})
                    )

                    u3:logRobloxTelemetryEvent(
                        DeviceIntegrityChallengeEvent,
                        {},
                        {
                            context = ChallengeEventConstants.ChallengeLifecycleEventConstants.ChallengeCompleted,
                            challengeId = a1.challengeId,
                            integrityType = v1.integrityType,
                            result = v2.result,
                        }
                    )

                    return
                end

                u3:logRobloxTelemetryEvent(
                    DeviceIntegrityChallengeEvent,
                    {},
                    {
                        context = ChallengeEventConstants.ChallengeLifecycleEventConstants.ChallengeInvalidated,
                        challengeId = a1.challengeId,
                        integrityType = v1.integrityType,
                    }
                )

                a1.onChallengeCompleted(
                    HttpService:JSONEncode({redemptionToken = "", integrityType = v1.integrityType})
                )

                return
            end

            if GetFFlagEnableNewDeviceIntegrityFailureHandling() then
                u3:logRobloxTelemetryEvent(
                    DeviceIntegrityChallengeEvent,
                    {},
                    {
                        context = ChallengeEventConstants.ChallengeLifecycleEventConstants.ChallengeInvalidated,
                        challengeId = a1.challengeId,
                        integrityType = v1.integrityType,
                    }
                )

                a1.onChallengeCompleted(
                    HttpService:JSONEncode({redemptionToken = "", integrityType = v1.integrityType})
                )

                return
            end

            a1.onChallengeFailed()

            u3:logRobloxTelemetryEvent(
                DeviceIntegrityChallengeEvent,
                {},
                {
                    context = ChallengeEventConstants.ChallengeLifecycleEventConstants.ChallengeInvalidated,
                    challengeId = a1.challengeId,
                    integrityType = v1.integrityType,
                }
            )
        end,
        {}
    )

    local v1 = useSelector(function(a1) -- Line: 131
        return {screenSize = a1.ScreenSize}
    end)
    local v2 = UDim2.fromOffset(v1.screenSize.X, v1.screenSize.Y)

    if GetFFlagEnableTransparentDeviceIntegrityChallengeSpinner() then
        return React.createElement(
            "Frame",
            {BackgroundTransparency = 1, Active = true, Size = v2},
            {
                Spinner = React.createElement(
                    Loading,
                    {
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.fromScale(0.5, 0.5),
                        size = IconSize.Large,
                    }
                ),
            }
        )
    end

    return React.createElement(
        "Frame",
        {BackgroundTransparency = 0.2, Active = true, Size = v2},
        {
            Spinner = React.createElement(
                Loading,
                {
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    size = IconSize.Large,
                }
            ),
        }
    )
end