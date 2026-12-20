-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GraphQLServer.GraphQLServer.graphql.connectors.ExperienceConnector
-- Decompile time: 4.36 ms

local GraphQLServer = script:FindFirstAncestor("GraphQLServer")
require(GraphQLServer.Parent.LuauPolyfill)
require(GraphQLServer.graphql.generatedTypes)

local Promise = require(GraphQLServer.Parent.Promise)
local GraphQLError = require(GraphQLServer.Parent.GraphQL).GraphQLError
local Fetch = require(GraphQLServer.Parent.Fetch)
local fetch = Fetch.fetch
local Response = Fetch.Response
local UrlBuilder = require(GraphQLServer.Parent.UrlBuilder).UrlBuilder
local UrlBase = (require(GraphQLServer.Parent.UrlBuilder)).UrlBase
local v1 = {}
local u41 = UrlBuilder.fromString("games:games?universeIds={universeIds}")
local u48 = UrlBuilder.new({path = "games/{universeId}/media", base = UrlBase.new("games", 2)})

function v1.findExperienceDetailsByUniverseId(a1, a2)
    -- Line: 27
    -- upvalues: fetch (val), Promise (val), u41 (val), Response (val), GraphQLError (val)
    -- types: a1: string
    local u3 = if not a2 then fetch else a2
    return Promise.new(function(a1_2, a2)
        -- Line: 30
        -- upvalues: u41 (upval), a1 (val), u3 (val), Response (upval), GraphQLError (upval)
        local v1 = (u3(
            u41({universeIds = a1}),
            {method = "GET"}
        )):catch(function() -- Line: 33; upvalues: Response (upval)
            return Response.error()
        end):expect()

        if not v1.ok then
            a2(GraphQLError.new(string.format("Failed to find experience for universeId: %s.", a1)))
            return
        end

        local v2 = v1:json():catch(function() -- Line: 44
            return nil
        end):expect()

        if not v2 then
            a2(GraphQLError.new(string.format("Failed to decode HTTP response as JSON for experience with universeId: %s.", a1)))
            return
        end

        a1_2(v2.data[1])
    end)
end

function v1.findExperienceMediaByUniverseId(a1, a2)
    -- Line: 67
    -- upvalues: fetch (val), Promise (val), u48 (val), Response (val), GraphQLError (val)
    -- types: a1: string
    local u3 = if not a2 then fetch else a2
    return Promise.new(function(a1_2, a2)
        -- Line: 70
        -- upvalues: u48 (upval), a1 (val), u3 (val), Response (upval), GraphQLError (upval)
        local v1 = (u3(
            u48({universeId = a1}),
            {method = "GET"}
        )):catch(function() -- Line: 73; upvalues: Response (upval)
            return Response.error()
        end):expect()

        if not v1.ok then
            a2(GraphQLError.new(string.format("Failed to find experience media for universeId: %s.", a1)))
            return
        end

        local v2 = v1:json():catch(function() -- Line: 84
            return nil
        end):expect()

        if not v2 then
            a2(GraphQLError.new(string.format("Failed to decode HTTP response as JSON for experience media for universeId: %s.", a1)))
            return
        end

        a1_2(v2.data)
    end)
end

return v1