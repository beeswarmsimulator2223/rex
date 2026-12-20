-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.SuggestedContentRatingCard.useSuggestedContentRatingCardViewModel
-- Decompile time: 7.08 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local BuildContentRating = require(Parent.DataHydration.BuildContentRating)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local ConfigurationActionTelemetry = require(BuildExperience.Telemetry.ConfigurationActionTelemetry)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local refreshPublishEligibility = require(BuildExperience.utils.refreshPublishEligibility)
local FFlagBuildExperienceActionOutcomeTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceActionOutcomeTelemetry)
local Action = ConfigurationActionTelemetry.Action
local Context = ConfigurationActionTelemetry.Context
local FailureReason = ConfigurationActionTelemetry.FailureReason
local u35 = {
    stale = FailureReason.Stale,
    forbidden = FailureReason.Forbidden,
    error = FailureReason.RequestFailed,
}
local u39 = {}

local function startAcceptTelemetry(a1)
    -- Line: 36
    -- upvalues: u39 (val), ConfigurationActionTelemetry (val), Action (val), Context (val), u35 (val)
    -- types: a1: number
    local u1 = {universeId = a1}
    local u5 = (u39[a1] or 0) + 1
    u39[a1] = u5
    local u8 = os.clock()

    ConfigurationActionTelemetry.sendClick(
        Action.AcceptSuggestedRating,
        u1,
        Context.SuggestedRatingCard,
        {attempt = tostring(u5)}
    )

    return function(a1_2, a2)
        -- Line: 47
        -- upvalues: u5 (val), u8 (val), u39 (upval), a1 (val), ConfigurationActionTelemetry (upval), Action (upval)
        -- upvalues: u1 (val), Context (upval), u35 (upval)
        local v1 = {
            attempt = tostring(u5),
            elapsedMs = tostring((math.max(0, (math.round(((os.clock()) - u8) * 1000))))),
        }

        if a1_2 ~= "accepted" then
            ConfigurationActionTelemetry.sendFailure(
                Action.AcceptSuggestedRating,
                u1,
                {reason = u35[a1_2], error = {response = {statusCode = a2}}},
                Context.SuggestedRatingCard,
                v1
            )
            return
        end

        u39[a1] = nil
        ConfigurationActionTelemetry.sendSuccess(Action.AcceptSuggestedRating, u1, Context.SuggestedRatingCard, v1)
    end
end

return function(a1)
    -- Line: 69
    -- upvalues: BuildContentRating (val), React (val), SignalsReact (val), refreshPublishEligibility (val)
    -- upvalues: FFlagBuildExperienceActionOutcomeTelemetry (val), startAcceptTelemetry (val)
    -- upvalues: sendBuildExperienceEvent (val), ConfigurationActionTelemetry (val)
    -- types: a1: number
    local u4 = BuildContentRating.getBuildContentRatingStore(false)
    local v1 = {u4, a1}

    React.useEffect(
        function() -- Line: 73; upvalues: u4 (val), a1 (val)
            local u3 = u4.watch(a1)
            return function() -- Line: 75; upvalues: u3 (val), u4 (upval), a1 (upval)
                u3()
                u4.refresh(a1)
            end
        end,
        v1
    )

    v1 = {u4, a1}
    local u22 = SignalsReact.useSignalState(
        (React.useMemo(
            function() -- Line: 82; upvalues: u4 (val), a1 (val)
                return u4.getRating(a1)
            end,
            v1
        )).data
    )
    local u26 = SignalsReact.useSignalState(u4.getIsAccepting)
    local v2 = SignalsReact.useSignalState(u4.getIsForbidden)
    local v3 = {u22, u4, a1}

    React.useEffect(
        function() -- Line: 93; upvalues: u22 (val), u4 (val), a1 (val), refreshPublishEligibility (upval)
            if u22 ~= nil and u22.state == "applied" and u4.takeAppliedAfterAccept(a1) then
                refreshPublishEligibility(a1)
            end
        end,
        v3
    )

    v3 = {u4, a1, u26}
    local v4 = React.useCallback(
        function()
            -- Line: 99
            -- upvalues: u26 (val), a1 (val), u4 (val), FFlagBuildExperienceActionOutcomeTelemetry (upval)
            -- upvalues: startAcceptTelemetry (upval)
            if u26[a1] then
                return
            end

            u4.accept(a1, if not FFlagBuildExperienceActionOutcomeTelemetry then nil else startAcceptTelemetry(a1))
        end,
        v3
    )
    local v5 = false

    if v2[a1] ~= true then
        v5 = false

        if u22 ~= nil then
            v5 = true

            if u22.state ~= "ready" then
                v5 = u22.state == "applying"
            end
        end
    end

    if FFlagBuildExperienceActionOutcomeTelemetry then
        local state = if not v5 then nil else if u22 == nil then nil else u22.state
        local u63 = React.useRef(nil)
        local v6 = {state, a1}

        React.useEffect(
            function()
                -- Line: 122
                -- upvalues: state (val), u63 (val), a1 (val), sendBuildExperienceEvent (upval)
                -- upvalues: ConfigurationActionTelemetry (upval)
                if state ~= nil and u63.current ~= a1 then
                    u63.current = a1
                    sendBuildExperienceEvent(
                        "SUGGESTED_RATING_CARD_SHOWN",
                        {universeId = a1},
                        {
                            state = state,
                            isInExperience = ConfigurationActionTelemetry.getIsInExperience(),
                        }
                    )
                end
            end,
            v6
        )
    end

    v3 = {displayName = if not v5 then nil else if u22 == nil then nil else u22.displayName}
    local v7 = true

    if u26[a1] ~= true then
        v7 = false

        if u22 ~= nil then
            v7 = u22.state == "applying"
        end
    end

    v3.isAccepting = v7
    v3.onAccept = v4

    return v3
end