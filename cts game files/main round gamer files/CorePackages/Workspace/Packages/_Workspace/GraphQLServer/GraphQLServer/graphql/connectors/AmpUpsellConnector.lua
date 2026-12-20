-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GraphQLServer.GraphQLServer.graphql.connectors.AmpUpsellConnector
-- Decompile time: 6.73 ms

local GraphQLServer = script:FindFirstAncestor("GraphQLServer")
local UrlBuilder = require(GraphQLServer.Parent.UrlBuilder).UrlBuilder
local UrlBase = require(GraphQLServer.Parent.UrlBuilder).UrlBase

require(GraphQLServer.Parent.LuauPolyfill)

local Promise = require(GraphQLServer.Parent.Promise)
local GraphQLError = require(GraphQLServer.Parent.GraphQL).GraphQLError

require(GraphQLServer.graphql.generatedTypes)

local Fetch = require(GraphQLServer.Parent.Fetch)
local fetch = Fetch.fetch
local Response = Fetch.Response
local v1 = {}
local u43 = UrlBuilder.new({
    path = "access-management/v1/feature-access",
    base = UrlBase.APIS,
    query = {featureNames = "{featureNames}"},
})

function v1.getFeatureAccessFromFeatureNamesList(a1, a2)
    -- Line: 27
    -- upvalues: fetch (val), Promise (val), u43 (val), Response (val), GraphQLError (val)
    -- types: a1: table
    local u3 = if not a2 then fetch else a2
    return Promise.new(function(a1_2, a2)
        -- Line: 33
        -- upvalues: a1 (val), u43 (upval), u3 (val), Response (upval), GraphQLError (upval)
        local v1 = table.concat(a1, ",")
        local v2 = (u3(
            u43({featureNames = v1}),
            {method = "GET"}
        )):catch(function() -- Line: 37; upvalues: Response (upval)
            return Response.error()
        end):expect()

        if v2.status == 304 then
            a2(GraphQLError.new("Got Response: 304, using cached data instead"))
            return
        end

        if not v2.ok then
            a2(GraphQLError.new("Failed to find feature access values"))
            return
        end

        local v3 = v2:json():catch(function() -- Line: 55
            return nil
        end):expect()

        if not v3 then
            a2(GraphQLError.new("Failed to decode HTTP response as JSON for AMP Feature Access API"))
            return
        end

        local v4 = {}

        for i, j in v3.features do
            table.insert(
                v4,
                {featureName = j.featureName, access = j.access}
            )
        end

        a1_2({features = v4})
    end)
end

local u53 = UrlBuilder.new({
    path = "access-management/v1/upsell-feature-access",
    base = UrlBase.APIS,
    query = {
        {name = "featureName", value = "{featureName}", optional = false},
        {name = "successfulActions", value = "{successfulActions}", optional = false},
        {name = "nameSpace", value = "{nameSpace}", optional = true},
        {name = "extraParameters", value = "{extraParameters}", optional = true},
    },
})

function v1.getUpsellFeatureAccessFromFeatureName(a1, a2, a3, a4, a5)
    -- Line: 93
    -- upvalues: fetch (val), Promise (val), u53 (val), Response (val), GraphQLError (val)
    -- types: a1: string, a2: table, a4: string?, a5: string?
    local u6 = if not a3 then fetch else a3
    return Promise.new(function(a1_2, a2_2)
        -- Line: 102
        -- upvalues: a2 (val), u53 (upval), a1 (val), a4 (val), a5 (val), u6 (val), Response (upval)
        -- upvalues: GraphQLError (upval)
        local v1 = table.concat(a2, ",")
        local v2 = (u6(
            u53({featureName = a1, successfulActions = v1, nameSpace = a4, extraParameters = a5}),
            {method = "GET"}
        )):catch(function() -- Line: 111; upvalues: Response (upval)
            return Response.error()
        end):expect()

        if v2.status == 304 then
            a2_2(GraphQLError.new("Got Response: 304, using cached data instead"))
            return
        end

        if not v2.ok then
            a2_2(GraphQLError.new("Failed to find upsell feature access values"))
            return
        end

        local v3 = v2:json():catch(function() -- Line: 129
            return nil
        end):expect()

        if not v3 then
            a2_2(GraphQLError.new("Failed to decode HTTP response as JSON for AMP Upsell Feature Access API"))
            return
        end

        a1_2({
            featureName = v3.featureName,
            access = v3.access,
            recourse = v3.recourse,
            recourses = v3.recourses,
            shouldPrompt = v3.shouldPrompt,
        })
    end)
end

return v1