-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Api.fetchGamePassTrialAvailabilities
-- Decompile time: 2.65 ms

local RunService = game:GetService("RunService")
local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local Promise = require(Parent.Promise)
local Url = require(Parent.Http).Url
local HttpClient = require(Parent.HttpClient)

require(InExperienceShop.Types)

local ShopDebugLogger = require(InExperienceShop.Internal.ShopDebugLogger)
local FFlagLuaAppEnableGamePassFreeTrials = require(InExperienceShop.Flags.FFlagLuaAppEnableGamePassFreeTrials)
local parseGamePassTrialAvailabilities = require(script.Parent.parseGamePassTrialAvailabilities)
local fetch = HttpClient.fetch
local asPromise = HttpClient.asPromise

local function emptyAvailabilities() -- Line: 22
    return {available = {}, active = {}, redeemed = {}}
end

local function trialAvailabilitiesUrl(a1) -- Line: 26; upvalues: Url (val); types: a1: number
    return (("%*game-passes/v1/universes/%*/trial-availabilities"):format(Url.APIS_URL, a1))
end

return {
    fetchGamePassTrialAvailabilities = function(a1)
        -- Line: 30
        -- upvalues: FFlagLuaAppEnableGamePassFreeTrials (val), RunService (val), ShopDebugLogger (val), Promise (val)
        -- upvalues: emptyAvailabilities (val), fetch (val), Url (val), parseGamePassTrialAvailabilities (val)
        -- upvalues: asPromise (val)
        -- types: a1: number
        if FFlagLuaAppEnableGamePassFreeTrials and RunService:IsStudio() and game.GameId == 0 then
            ShopDebugLogger.logLazy(function() -- Line: 34; upvalues: a1 (val)
                return "fetchGamePassTrialAvailabilities: skipped unpublished Studio universeId="
                    .. tostring(a1)
            end)
            return Promise.resolve((emptyAvailabilities()))
        end

        return asPromise(
            (fetch({
                method = "GET",
                analyticsKey = "game-pass-trial-availabilities.get",
                url = ("%*game-passes/v1/universes/%*/trial-availabilities"):format(Url.APIS_URL, a1),
                decode = function(a1) -- Line: 44; upvalues: parseGamePassTrialAvailabilities (upval)
                    if typeof(a1) ~= "table" or typeof(a1.trialAvailabilities) ~= "table" then
                        error("fetchGamePassTrialAvailabilities: malformed response, expected { trialAvailabilities = ... }")
                    end

                    return parseGamePassTrialAvailabilities(a1.trialAvailabilities)
                end,
            }))
        )
    end,
}