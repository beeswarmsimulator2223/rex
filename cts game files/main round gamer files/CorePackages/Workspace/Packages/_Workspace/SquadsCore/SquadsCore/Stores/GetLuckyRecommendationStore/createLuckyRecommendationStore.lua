-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Stores.GetLuckyRecommendationStore.createLuckyRecommendationStore
-- Decompile time: 13.93 ms

local HttpService = game:GetService("HttpService")
local SquadsCore = script:FindFirstAncestor("SquadsCore")
local Parent = SquadsCore.Parent
local Signals = require(Parent.Signals)
local getLuckyRecommendation = require(SquadsCore.NetworkRequests).getLuckyRecommendation
local SquadLuckyRecommendationError = require(SquadsCore.Enums.SquadLuckyRecommendationError)
local SquadLuckyRecommendationPhase = require(SquadsCore.Enums.SquadLuckyRecommendationPhase)
local SquadLuckyRecommendationRevealType = require(SquadsCore.Enums.SquadLuckyRecommendationRevealType)

require(SquadsCore.Types)

return function()
    -- Line: 46
    -- upvalues: Signals (val), SquadLuckyRecommendationPhase (val), SquadLuckyRecommendationRevealType (val)
    -- upvalues: getLuckyRecommendation (val), HttpService (val), SquadLuckyRecommendationError (val)
    local u5, u6 = Signals.createSignal({phase = SquadLuckyRecommendationPhase.Idle})
    local u7 = nil
    local u8 = nil

    local function u10(a1, a2)
        -- Line: 60
        -- upvalues: u7 (ref), SquadLuckyRecommendationRevealType (upval), u8 (ref), u6 (val)
        -- upvalues: SquadLuckyRecommendationPhase (upval), getLuckyRecommendation (upval)
        -- types: a1: string, a2: string
        if u7 then
            u7()

            u7 = nil
        end

        local u6_2 = {pickRequestId = a1, squadId = a2}
        u6_2.revealType = SquadLuckyRecommendationRevealType.Default
        u8 = u6_2

        u6({phase = SquadLuckyRecommendationPhase.Rolling})

        u7 = getLuckyRecommendation(
            a1,
            function(a1) -- Line: 71; upvalues: u7 (upval), u6_2 (val)
                u7 = nil
                u6_2.result = {isSuccess = true, recommendation = a1}
            end,
            function(a1) -- Line: 74; upvalues: u7 (upval), u6_2 (val)
                u7 = nil
                u6_2.result = {isSuccess = false, error = a1}
            end
        )
    end

    return {
        getState = u5,
        getAnalyticsContext = function() -- Line: 119; upvalues: u8 (ref)
            return {
                pickRequestId = if not u8 then nil else u8.pickRequestId,
                revealType = if not u8 then nil else u8.revealType,
            }
        end,
        startRoll = function(a1, a2)
            -- Line: 80
            -- upvalues: u8 (ref), u5 (val), SquadLuckyRecommendationPhase (upval)
            -- upvalues: SquadLuckyRecommendationRevealType (upval), HttpService (upval), u10 (val)
            -- types: a1: string, a2: boolean?
            if a2 and u8 ~= nil and u8.squadId == a1 then
                if u5(false).phase == SquadLuckyRecommendationPhase.Revealed then
                    u8.revealType = SquadLuckyRecommendationRevealType.Restored
                    return
                end

                if u8.result ~= nil and u8.result.isSuccess then
                    u8.revealType = SquadLuckyRecommendationRevealType.Preloaded
                    return
                end
            end

            u10(HttpService:GenerateGUID(false), a1)
        end,
        endRoll = function()
            -- Line: 95
            -- upvalues: u5 (val), SquadLuckyRecommendationPhase (upval), u7 (ref), u8 (ref), u6 (val)
            -- upvalues: SquadLuckyRecommendationError (upval)
            local result

            if u5(false).phase ~= SquadLuckyRecommendationPhase.Rolling then
                return
            end

            if u7 then
                u7()

                u7 = nil
            end

            if (if u8 == nil then nil else u8.result) == nil then
                u6({
                    phase = SquadLuckyRecommendationPhase.Errored,
                    error = SquadLuckyRecommendationError.Timeout,
                })
                return
            end

            if result.isSuccess then
                u6({
                    phase = SquadLuckyRecommendationPhase.Revealed,
                    recommendation = result.recommendation,
                })
                return
            end

            u6({phase = SquadLuckyRecommendationPhase.Errored, error = result.error})
        end,
        cancelFetch = function() -- Line: 53; upvalues: u7 (ref)
            if u7 then
                u7()

                u7 = nil
            end
        end,
    }
end