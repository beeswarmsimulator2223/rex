-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.BuildChatPage.creatorCreditCardTelemetry
-- Decompile time: 8.98 ms

local HttpService = game:GetService("HttpService")
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)

require(BuildExperience.Components.CreatorCreditSheet.useOpenBuyRobuxWebView)

local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local u23 = {FreeTrialExhausted = true, DailyLimitReached = true, InsufficientRobuxBalance = true}
local u24 = {}

local function getContext(a1) -- Line: 51; types: a1: table?
    if a1 ~= nil then
        return a1.context
    end

    return "chat_card"
end

local function getGranularity(a1) -- Line: 55; upvalues: u24 (val); types: a1: table?
    if a1 ~= nil then
        return a1.granularity
    end

    return u24
end

local function getCardParameters(a1, a2, a3, a4)
    -- Line: 59
    -- upvalues: u23 (val)
    -- types: a1: string, a2: string?, a3: string?, a4: number?
    local v1 = {context = a1}
    v1.isInExperience = if game.GameId ~= 0 then "true" else "false"
    v1.reason = if a2 == nil then "generic" else if not u23[a2] then "generic" else a2
    v1.tier = a3 or "default"

    if a4 ~= nil then
        v1.requiredRobux = tostring(a4)
    end

    return v1
end

local function withParameter(a1, a2, a3) -- Line: 77; types: a1: table, a2: string, a3: string
    local v1 = table.clone(a1)
    v1[a2] = a3

    return v1
end

return {
    useCardBuyRobux = function(a1, a2, a3, a4, a5)
        -- Line: 84
        -- upvalues: React (val), u24 (val), HttpService (val), sendBuildExperienceEvent (val), getCardParameters (val)
        -- types: a1: table?, a2: string?, a3: string?, a4: number?
        return React.useCallback(
            function()
                -- Line: 91
                -- upvalues: a1 (val), u24 (upval), HttpService (upval), sendBuildExperienceEvent (upval)
                -- upvalues: getCardParameters (upval), a2 (val), a3 (val), a4 (val), a5 (val)
                local context = if a1 == nil then "chat_card" else a1.context
                local granularity = if a1 == nil then u24 else a1.granularity
                local v1 = HttpService:GenerateGUID(false)
                local v2 = sendBuildExperienceEvent
                local v3 = table.clone((getCardParameters(context, a2, a3, a4)))
                v3.buyRobuxAttemptId = v1

                v2("BUY_ROBUX_CLICK", granularity, v3)
                a5({id = v1, context = context, granularity = granularity})
            end,
            {a1, a2, a3, a4, a5}
        )
    end,
    useCardEvents = function(a1)
        -- Line: 106
        -- upvalues: u24 (val), React (val), getCardParameters (val), sendBuildExperienceEvent (val)
        -- types: a1: table
        local telemetry = a1.telemetry
        local context = if telemetry == nil then "chat_card" else telemetry.context
        local granularity = if telemetry == nil then u24 else telemetry.granularity
        local isCardVisible = a1.isCardVisible

        if isCardVisible then
            isCardVisible = true

            if telemetry ~= nil then
                isCardVisible = telemetry.isSurfaceVisible ~= false
            end
        end

        local reason = a1.reason
        local useMemo = React.useMemo
        local v1 = {context, reason, a1.namedTier, a1.requiredRobux}
        local u28 = useMemo(
            function() -- Line: 112; upvalues: getCardParameters (upval), context (val), reason (val), a1 (val)
                return (getCardParameters(context, reason, a1.namedTier, a1.requiredRobux))
            end,
            v1
        )
        local u31 = if not a1.isPromptFailure then "quota" else "prompt_failure"
        local u35 = React.useRef(nil)
        local v2 = {isCardVisible, reason, u28, granularity, u31}

        React.useEffect(
            function()
                -- Line: 118
                -- upvalues: isCardVisible (val), u35 (val), reason (val), sendBuildExperienceEvent (upval)
                -- upvalues: granularity (val), u28 (val), u31 (val)
                if not isCardVisible then
                    u35.current = nil
                    return
                end

                if u35.current == reason then
                    return
                end

                u35.current = reason
                local v1 = sendBuildExperienceEvent
                local v2 = table.clone(u28)
                v2.trigger = u31

                v1("CREATOR_CREDIT_CARD_IMPRESSION", granularity, v2)
            end,
            v2
        )

        local primaryAction = a1.primaryAction
        local onPrimaryAction = a1.onPrimaryAction
        local secondaryAction = a1.secondaryAction
        local onSecondaryAction = a1.onSecondaryAction
        local v3 = {granularity, u28, primaryAction, onPrimaryAction}
        local v4 = {granularity, u28, secondaryAction, onSecondaryAction}

        return {
            onPrimaryAction = React.useCallback(
                function()
                    -- Line: 138
                    -- upvalues: sendBuildExperienceEvent (upval), granularity (val), u28 (val), primaryAction (val)
                    -- upvalues: onPrimaryAction (val)
                    local v1 = sendBuildExperienceEvent
                    local v2 = table.clone(u28)
                    v2.action = primaryAction

                    v1("CREATOR_CREDIT_CARD_CLICK", granularity, v2)
                    onPrimaryAction()
                end,
                v3
            ),
            onSecondaryAction = React.useCallback(
                function()
                    -- Line: 146
                    -- upvalues: sendBuildExperienceEvent (upval), granularity (val), u28 (val), secondaryAction (val)
                    -- upvalues: onSecondaryAction (val)
                    local v1 = sendBuildExperienceEvent
                    local v2 = table.clone(u28)
                    v2.action = secondaryAction

                    v1("CREATOR_CREDIT_CARD_CLICK", granularity, v2)
                    onSecondaryAction()
                end,
                v4
            ),
        }
    end,
}