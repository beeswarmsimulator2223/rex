-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericChallenges.GenericChallenges.Middleware.Challenges.RoCaptcha.RoCaptchaChallenge
-- Decompile time: 5.14 ms

local GenericChallenges = script:FindFirstAncestor("GenericChallenges")
local Parent = GenericChallenges.Parent
local HttpService = game:GetService("HttpService")
local React = require(Parent.React)
local RoCaptchaChallengeView = require(script.Parent.RoCaptchaChallengeView)
local RoCaptchaChallengeEvent = require(script.Parent.RoCaptchaChallengeEvent)
local RoCaptchaChallengeContext = require(script.Parent.RoCaptchaChallengeContext)

require(GenericChallenges.Types.ChallengeMetadata)

local ExperienceService = require(Parent.ExperienceService).ExperienceService
local default = (require(Parent.LoggingProtocol)).default

return function(a1)
    -- Line: 60
    -- upvalues: ExperienceService (val), default (val), React (val), RoCaptchaChallengeEvent (val)
    -- upvalues: RoCaptchaChallengeContext (val), HttpService (val), RoCaptchaChallengeView (val)
    -- types: a1: table
    local experienceService = a1.experienceService

    if not experienceService then
        experienceService = ExperienceService
    end

    local desiredPlaceId = a1.desiredPlaceId

    if not desiredPlaceId then
        desiredPlaceId = game.PlaceId
    end

    local logging = a1.logging

    if not logging then
        logging = default
    end

    local challengeId = a1.challengeId
    local useMemo = React.useMemo
    local v1 = {a1.challengeMetadata}
    local u17 = useMemo(
        function() -- Line: 68; upvalues: a1 (val)
            local challengeMetadata = a1.challengeMetadata

            if challengeMetadata then
                return (tonumber(challengeMetadata.challengePlaceId))
            end

            return nil
        end,
        v1
    )
    local u21 = React.useRef(a1.onChallengeFailed)
    u21.current = a1.onChallengeFailed
    local u26 = React.useRef(a1.onChallengeAbandoned)
    u26.current = a1.onChallengeAbandoned
    local u31 = React.useRef(a1.onChallengeLoaded)
    u31.current = a1.onChallengeLoaded
    local v2 = {logging, challengeId, u17}
    local u41 = React.useCallback(
        function(a1)
            -- Line: 80
            -- upvalues: logging (val), RoCaptchaChallengeEvent (upval), challengeId (val), u17 (val)
            logging:logRobloxTelemetryEvent(
                RoCaptchaChallengeEvent,
                {},
                {context = a1, challengeId = challengeId, challengePlaceId = u17}
            )
        end,
        v2
    )
    local v3 = {u41, u17}

    React.useEffect(
        function()
            -- Line: 90
            -- upvalues: u41 (val), RoCaptchaChallengeContext (upval), u17 (val), u31 (val), u21 (val)
            u41(RoCaptchaChallengeContext.ChallengeInitialized)

            if u17 ~= nil then
                u41(RoCaptchaChallengeContext.ChallengeDisplayed)

                if u31.current then
                    u31.current(true)
                end

                return
            end

            u41(RoCaptchaChallengeContext.ChallengeInvalidated)

            if u31.current then
                u31.current(false)
            end

            if not u21.current then
                return
            end

            u21.current()
        end,
        v3
    )

    v3 = {u41, experienceService, challengeId, u17, desiredPlaceId}
    local v4 = React.useCallback(
        function()
            -- Line: 108
            -- upvalues: u41 (val), RoCaptchaChallengeContext (upval), experienceService (val), u17 (val)
            -- upvalues: HttpService (upval), challengeId (val), desiredPlaceId (val)
            u41(RoCaptchaChallengeContext.ChallengeLaunched)

            experienceService:LaunchExperience(
                {
                    placeId = u17,
                    launchData = HttpService:JSONEncode({challengeId = challengeId, desiredPlaceId = desiredPlaceId}),
                },
                "RoCaptchaChallenge"
            )
        end,
        v3
    )
    local v5 = {u41}
    v2 = React.useCallback(
        function() -- Line: 121; upvalues: u41 (val), RoCaptchaChallengeContext (upval), u26 (val)
            u41(RoCaptchaChallengeContext.ChallengeAbandoned)

            if u26.current then
                u26.current()
            end
        end,
        v5
    )

    if u17 == nil then
        return nil
    end

    return React.createElement(
        RoCaptchaChallengeView,
        {onJoin = v4, onAbandon = v2, waitForFrame = a1.waitForFrame}
    )
end