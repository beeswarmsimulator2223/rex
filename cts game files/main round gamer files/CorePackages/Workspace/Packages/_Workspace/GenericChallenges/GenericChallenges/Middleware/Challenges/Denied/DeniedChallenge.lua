-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericChallenges.GenericChallenges.Middleware.Challenges.Denied.DeniedChallenge
-- Decompile time: 3.29 ms

local GenericChallenges = script:FindFirstAncestor("GenericChallenges")
local Parent = GenericChallenges.Parent
local React = require(Parent.React)
local LoggingProtocol = require(Parent.LoggingProtocol)
local ChallengeEventConstants = require(GenericChallenges.Utils.ChallengeEventConstants)
local DeniedChallengeView = require(script.Parent.DeniedChallengeView)
local DeniedChallengeEvent = require(script.Parent.DeniedChallengeEvent)
local ChallengeLifecycleEventConstants = ChallengeEventConstants.ChallengeLifecycleEventConstants
local default = LoggingProtocol.default

return function(a1)
    -- Line: 44
    -- upvalues: default (val), React (val), DeniedChallengeEvent (val), ChallengeLifecycleEventConstants (val)
    -- upvalues: DeniedChallengeView (val)
    -- types: a1: table
    local logging = a1.logging

    if not logging then
        logging = default
    end

    local challengeId = a1.challengeId
    local reason = a1.reason
    local prompt = a1.prompt
    local u10 = React.useRef(a1.onChallengeAbandoned)
    u10.current = a1.onChallengeAbandoned
    local u15 = React.useRef(a1.onChallengeLoaded)
    u15.current = a1.onChallengeLoaded
    local v1 = {logging, challengeId, reason, prompt}
    local u26 = React.useCallback(
        function(a1)
            -- Line: 55
            -- upvalues: logging (val), DeniedChallengeEvent (upval), challengeId (val), reason (val), prompt (val)
            logging:logRobloxTelemetryEvent(
                DeniedChallengeEvent,
                {},
                {context = a1, challengeId = challengeId, reason = reason, prompt = prompt}
            )
        end,
        v1
    )
    local v2 = {u26}

    React.useEffect(
        function() -- Line: 65; upvalues: u26 (val), ChallengeLifecycleEventConstants (upval), u15 (val)
            u26(ChallengeLifecycleEventConstants.ChallengeInitialized)
            u26(ChallengeLifecycleEventConstants.ChallengeDisplayed)

            if u15.current then
                u15.current(true)
            end
        end,
        v2
    )

    return React.createElement(
        DeniedChallengeView,
        {
            prompt = prompt,
            onAcknowledge = React.useCallback(
                function() -- Line: 73; upvalues: u26 (val), ChallengeLifecycleEventConstants (upval), u10 (val)
                    u26(ChallengeLifecycleEventConstants.ChallengeAbandoned)

                    if u10.current then
                        u10.current()
                    end
                end,
                {u26}
            ),
            opaqueBackdrop = a1.opaqueBackdrop,
        }
    )
end