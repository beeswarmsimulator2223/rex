-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.NetworkRequests.getLuckyRecommendation
-- Decompile time: 5.72 ms

local HttpService = game:GetService("HttpService")
local SquadsCore = script:FindFirstAncestor("SquadsCore")
local Parent = SquadsCore.Parent
local UrlBuilder_2 = require(Parent.UrlBuilder)
local Logger = require(SquadsCore.Logger)
local serializeTable = require(SquadsCore.Utils.serializeTable)
local SquadLuckyRecommendationError = require(SquadsCore.Enums.SquadLuckyRecommendationError)

require(SquadsCore.Types)

local UrlBuilder = UrlBuilder_2.UrlBuilder
local UrlBase = UrlBuilder_2.UrlBase

return function(a1, a2, a3)
    -- Line: 20
    -- upvalues: UrlBuilder (val), UrlBase (val), HttpService (val), Logger (val), serializeTable (val)
    -- upvalues: SquadLuckyRecommendationError (val)
    -- types: a1: string, a2: function?, a3: function?
    local v1 = UrlBuilder.new({
        path = "group-up/v1/get-lucky-recommendation",
        base = UrlBase.APIS,
        query = {pickRequestId = a1},
    })()
    local u18 = HttpService:RequestInternal({
        Method = "GET",
        Headers = {["Content-Type"] = "application/json", Accept = "application/json"},
        Url = v1,
    })
    local u19 = false

    u18:Start(function(a1, a2_2)
        -- Line: 44
        -- upvalues: u19 (ref), HttpService (upval), Logger (upval), serializeTable (upval), a3 (val)
        -- upvalues: SquadLuckyRecommendationError (upval), a2 (val)
        if u19 then
            return
        end

        if a2_2 ~= nil and a2_2.StatusCode == 200 then
            local recommendations = HttpService:JSONDecode(a2_2.Body).recommendations
            local v1 = if not recommendations then nil else recommendations[1]

            Logger:debug("Response: {}", (serializeTable(a2_2.Body)))

            if v1 == nil then
                if not a3 then
                    return
                end

                a3(SquadLuckyRecommendationError.NoRecommendations)

                return
            end

            if not a2 then
                return
            end

            a2({
                universeId = v1.universeId,
                rootPlaceId = v1.rootPlaceId,
                universeName = v1.universeName,
            })

            return
        end

        local StatusCode = if a2_2 == nil then nil else a2_2.StatusCode

        if a3 then
            a3(if StatusCode ~= 404 then SquadLuckyRecommendationError.Failed else SquadLuckyRecommendationError.NoRecommendations)
        end

        Logger:error("Error getting lucky recommendation: {}", if a2_2 == nil then "request aborted" else a2_2.StatusMessage)
    end)

    return function() -- Line: 84; upvalues: u19 (ref), u18 (val)
        u19 = true
        u18:Cancel()
    end
end