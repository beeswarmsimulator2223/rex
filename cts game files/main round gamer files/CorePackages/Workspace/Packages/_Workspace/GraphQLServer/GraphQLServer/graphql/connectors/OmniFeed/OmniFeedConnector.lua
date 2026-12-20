-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GraphQLServer.GraphQLServer.graphql.connectors.OmniFeed.OmniFeedConnector
-- Decompile time: 5.00 ms

local HttpService = game:GetService("HttpService")
local Parent = script:FindFirstAncestor("GraphQLServer").Parent
local Object = require(Parent.LuauPolyfill).Object
local Promise = require(Parent.Promise)
local v1 = {}
local Fetch = require(Parent.Fetch)
local fetch = Fetch.fetch
local Response = Fetch.Response
local GraphQLError = require(Parent.GraphQL).GraphQLError
local UrlBuilder_3 = (require(Parent.UrlBuilder)).UrlBuilder
local buildOmniRecommendationsRequest = require(script.Parent.buildOmniRecommendationsRequest)

require(script.Parent.Parent.Parent.generatedTypes)

local u47 = UrlBuilder_3.fromString("apis:discovery-api/omni-recommendation-metadata")

function v1.findOmniFeedBySessionId(a1, a2)
    -- Line: 52
    -- upvalues: fetch (val), buildOmniRecommendationsRequest (val), Promise (val), Response (val), GraphQLError (val)
    -- upvalues: Object (val)
    local u7 = buildOmniRecommendationsRequest(if not a2 then fetch else a2)
    return Promise.new(function(a1_2, a2)
        -- Line: 59
        -- upvalues: u7 (val), a1 (val), Response (upval), GraphQLError (upval), Object (upval)
        local v1 = (u7(a1.pageType, a1.sessionId, a1.nextPageToken, a1.supportedTreatmentTypes)):catch(function()
            -- Line: 65
            -- upvalues: Response (upval)
            return Response.error()
        end):expect()

        if not v1.ok then
            a2(GraphQLError.new(string.format("Failed to fetch omni recommendations. Error code: %d", v1.status)))
            return nil
        end

        local v2 = v1:json():catch(function() -- Line: 80
            return nil
        end):expect()

        if not v2 then
            a2(GraphQLError.new("Failed to decode HTTP response as JSON for omni-recommendation fetch"))
        end

        a1_2(
            Object.assign(
                {omniSessionId = a1.sessionId, pageType = a1.pageType},
                v2
            )
        )

        return nil
    end)
end

function v1.fetchMoreOmniRecommendationMetadata(a1, a2)
    -- Line: 100
    -- upvalues: fetch (val), Promise (val), u47 (val), HttpService (val), Response (val), GraphQLError (val)
    -- upvalues: Object (val)
    local u3 = if not a2 then fetch else a2
    return Promise.new(function(a1_2, a2)
        -- Line: 103
        -- upvalues: u47 (upval), u3 (val), HttpService (upval), a1 (val), Response (upval), GraphQLError (upval)
        -- upvalues: Object (upval)
        local v1 = (u3(
            u47(),
            {
                method = "POST",
                body = HttpService:JSONEncode({sessionId = a1.sessionId, contents = a1.recommendations}),
                headers = {["Content-Type"] = "application/json", Accept = "application/json"},
            }
        )):catch(function() -- Line: 117; upvalues: Response (upval)
            return Response.error()
        end):expect()

        if not v1.ok then
            a2(GraphQLError.new(string.format("Failed to fetch additional metadata for topicId: %s", a1.topicId)))
            return
        end

        local v2 = v1:json():catch(function() -- Line: 129
            return nil
        end):expect()

        if not v2 then
            a2(GraphQLError.new(string.format("Failed to decode HTTP response as JSON for topicId: %s", a1.topicId)))
            return
        end

        a1_2(
            Object.assign(
                v2,
                {topicId = a1.topicId, recommendations = a1.recommendations}
            )
        )
    end)
end

return v1