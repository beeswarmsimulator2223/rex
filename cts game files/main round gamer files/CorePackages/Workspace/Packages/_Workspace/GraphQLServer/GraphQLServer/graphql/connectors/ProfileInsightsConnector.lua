-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GraphQLServer.GraphQLServer.graphql.connectors.ProfileInsightsConnector
-- Decompile time: 7.19 ms

local Parent = script:FindFirstAncestor("GraphQLServer").Parent
local HttpService = game:GetService("HttpService")
local UrlBuilder_3 = (require(Parent.UrlBuilder)).UrlBuilder
local UrlBase = (require(Parent.UrlBuilder)).UrlBase
local Promise = require(Parent.Promise)
local GraphQLError = require(Parent.GraphQL).GraphQLError
local Response = require(Parent.Fetch).Response
local fetch = require(Parent.Fetch).fetch

require(Parent.LuauPolyfill)
require(script.Parent.Parent.generatedTypes)

local FFlagPlayerSearchEnableOnlineFrequents = (require(Parent.SharedFlags)).FFlagPlayerSearchEnableOnlineFrequents
local u50 = UrlBuilder_3.new({path = "profile-insights-api/v1/multiProfileInsights", base = UrlBase.APIS})

return {
    findProfileInsightsByUserIds = function(a1, a2, a3, a4)
        -- Line: 113
        -- upvalues: fetch (val), Promise (val), u50 (val), HttpService (val), Response (val), GraphQLError (val)
        -- types: a1: table, a2: number?, a3: string?
        local u5 = if not a4 then fetch else a4
        return Promise.new(function(a1_2, a2_2)
            -- Line: 121
            -- upvalues: u5 (val), u50 (upval), HttpService (upval), a1 (val), a3 (val), a2 (val), Response (upval)
            -- upvalues: GraphQLError (upval)
            local v1 = (u5(
                u50(),
                {
                    method = "POST",
                    body = HttpService:JSONEncode({
                        userIds = a1,
                        count = if not a3 then a2 or 2 else nil,
                        rankingStrategy = a3,
                    }),
                    headers = {["Content-Type"] = "application/json", Accept = "application/json"},
                }
            )):catch(function() -- Line: 135; upvalues: Response (upval)
                return Response.error()
            end):expect()

            if not v1.ok then
                a2_2(GraphQLError.new(string.format("Failed to fetch profile insights. Error code: %d", v1.status)))
                return
            end

            local v2 = v1:json():catch(function() -- Line: 151
                return nil
            end):expect()

            if not v2 then
                a2_2(GraphQLError.new(string.format("Failed to decode HTTP response as JSON for profile insights: %s.", HttpService:JSONEncode(a1))))
                return
            end

            a1_2(v2.userInsights)
        end)
    end,
    findProfileInsightsByUserIdsFeed = function(a1, a2, a3, a4, a5)
        -- Line: 173
        -- upvalues: FFlagPlayerSearchEnableOnlineFrequents (val), fetch (val), Promise (val), u50 (val)
        -- upvalues: HttpService (val), Response (val), GraphQLError (val)
        -- types: a1: table, a2: number?, a3: string?, a4: string?
        local u7 = if not FFlagPlayerSearchEnableOnlineFrequents then nil else a4
        local u10 = if not a5 then fetch else a5

        return ((Promise.new(function(a1_2, a2_2)
            -- Line: 121
            -- upvalues: u10 (val), u50 (upval), HttpService (upval), a1 (val), u7 (val), a2 (val), Response (upval)
            -- upvalues: GraphQLError (upval)
            local v1 = (u10(
                u50(),
                {
                    method = "POST",
                    body = HttpService:JSONEncode({
                        userIds = a1,
                        count = if not u7 then a2 or 2 else nil,
                        rankingStrategy = u7,
                    }),
                    headers = {["Content-Type"] = "application/json", Accept = "application/json"},
                }
            )):catch(function() -- Line: 135; upvalues: Response (upval)
                return Response.error()
            end):expect()

            if not v1.ok then
                a2_2(GraphQLError.new(string.format("Failed to fetch profile insights. Error code: %d", v1.status)))
                return
            end

            local v2 = v1:json():catch(function() -- Line: 151
                return nil
            end):expect()

            if not v2 then
                a2_2(GraphQLError.new(string.format("Failed to decode HTTP response as JSON for profile insights: %s.", HttpService:JSONEncode(a1))))
                return
            end

            a1_2(v2.userInsights)
        end)):andThen(function(a1) -- Line: 185; upvalues: a3 (val)
            return {pageId = a3, profileInsights = a1}
        end))
    end,
}