-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericChallenges.GenericChallenges.Middleware.Challenges.DeviceAccessToken.DeviceAccessTokenChallenge
-- Decompile time: 7.17 ms

local HttpService = game:GetService("HttpService")
local GenericChallenges = script:FindFirstAncestor("GenericChallenges")
local Parent = GenericChallenges.Parent
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local React = require(Parent.React)
local useState = React.useState
local useEffect = React.useEffect
local Roact = require(Parent.Roact)
local RoactNavigation = require(Parent.RoactNavigation)
local AppLogging = require(Parent.RoactServiceTags).AppLogging
local Foundation = require(Parent.Foundation)
local IconSize = Foundation.Enums.IconSize
local Loading = Foundation.Loading
local DeviceAccessChallengeEvent = require(script.Parent.DeviceAccessChallengeEvent)
local ChallengeEventConstants = require(GenericChallenges.Utils.ChallengeEventConstants)
local GetFFlagLuaAppChallengeMoreTelemetryEnabled = require(GenericChallenges.Middleware.Flags.GetFFlagLuaAppChallengeMoreTelemetryEnabled)

return function(a1)
    -- Line: 34
    -- upvalues: useRoactService (val), AppLogging (val), HttpService (val)
    -- upvalues: GetFFlagLuaAppChallengeMoreTelemetryEnabled (val), useState (val), useEffect (val)
    -- upvalues: DeviceAccessChallengeEvent (val), ChallengeEventConstants (val), useSelector (val), Roact (val)
    -- upvalues: Loading (val), IconSize (val), RoactNavigation (val)
    -- types: a1: table
    local v1
    local u3 = useRoactService(AppLogging)
    local u19 = nil
    local u20 = nil
    local u25 = nil
    local u26 = nil
    local u12 = HttpService:JSONDecode(a1.challengeMetadata)

    if GetFFlagLuaAppChallengeMoreTelemetryEnabled() then
        local v2
        v1, v2 = useState(false)
        u19 = v1
        u20 = v2
        v1, v2 = useState(false)
        u25 = v1
        u26 = v2
    end

    useEffect(
        function()
            -- Line: 46
            -- upvalues: u3 (val), DeviceAccessChallengeEvent (upval), ChallengeEventConstants (upval), a1 (val)
            -- upvalues: u12 (val), HttpService (upval), GetFFlagLuaAppChallengeMoreTelemetryEnabled (upval), u20 (ref)
            -- upvalues: u26 (ref)
            u3:logRobloxTelemetryEvent(
                DeviceAccessChallengeEvent,
                {},
                {
                    context = ChallengeEventConstants.ChallengeLifecycleEventConstants.ChallengeInitialized,
                    challengeId = a1.challengeId,
                    tokenType = u12.tokenType,
                }
            )

            local accountService = a1.accountService
            local errorCode = nil

            if accountService and accountService:DeviceAccessTokenAvailable() then
                local v1 = HttpService:JSONDecode((accountService:GetDeviceAccessToken()))
                errorCode = v1.errorCode

                if errorCode ~= nil and errorCode ~= "" then
                    if GetFFlagLuaAppChallengeMoreTelemetryEnabled() then
                        u26(true)
                    end

                    a1.onChallengeFailed(errorCode)

                    u3:logRobloxTelemetryEvent(
                        DeviceAccessChallengeEvent,
                        {},
                        {
                            context = ChallengeEventConstants.ChallengeLifecycleEventConstants.ChallengeInvalidated,
                            challengeId = a1.challengeId,
                            tokenType = u12.tokenType,
                            errorCode = errorCode,
                        }
                    )

                    return
                end

                v1.accessToken.tokenType = u12.tokenType

                if GetFFlagLuaAppChallengeMoreTelemetryEnabled() then
                    u20(true)
                end

                a1.onChallengeCompleted(HttpService:JSONEncode(v1.accessToken))

                u3:logRobloxTelemetryEvent(
                    DeviceAccessChallengeEvent,
                    {},
                    {
                        context = ChallengeEventConstants.ChallengeLifecycleEventConstants.ChallengeCompleted,
                        challengeId = a1.challengeId,
                        tokenType = u12.tokenType,
                    }
                )

                return
            end

            if GetFFlagLuaAppChallengeMoreTelemetryEnabled() then
                u26(true)
            end

            a1.onChallengeFailed(errorCode)

            u3:logRobloxTelemetryEvent(
                DeviceAccessChallengeEvent,
                {},
                {
                    context = ChallengeEventConstants.ChallengeLifecycleEventConstants.ChallengeInvalidated,
                    challengeId = a1.challengeId,
                    tokenType = u12.tokenType,
                    errorCode = errorCode,
                }
            )
        end,
        {}
    )

    v1 = useSelector(function(a1) -- Line: 86
        return {screenSize = a1.ScreenSize}
    end)

    return (Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 0.2,
            Active = true,
            Size = UDim2.fromOffset(v1.screenSize.X, v1.screenSize.Y),
        },
        {
            Spinner = Roact.createElement(
                Loading,
                {
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    size = IconSize.Large,
                }
            ),
            NavigationEvents = if not GetFFlagLuaAppChallengeMoreTelemetryEnabled() then
                nil
            else
                Roact.createElement(
                    RoactNavigation.NavigationEvents,
                    {
                        onWillBlur = function()
                            -- Line: 106
                            -- upvalues: u19 (ref), u25 (ref), u3 (val), DeviceAccessChallengeEvent (upval)
                            -- upvalues: ChallengeEventConstants (upval), a1 (val), u12 (val)
                            if not u19 and not u25 then
                                u3:logRobloxTelemetryEvent(
                                    DeviceAccessChallengeEvent,
                                    {},
                                    {
                                        context = ChallengeEventConstants.ChallengeLifecycleEventConstants.ChallengeAbandoned,
                                        challengeId = a1.challengeId,
                                        tokenType = u12.tokenType,
                                    }
                                )
                            end
                        end,
                    }
                ),
        }
    ))
end