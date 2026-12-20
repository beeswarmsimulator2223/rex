-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GraphQLServer.GraphQLServer.Server
-- Decompile time: 6.29 ms

local HttpService = game:GetService("HttpService")
local Parent = script:FindFirstAncestor("GraphQLServer").Parent
local GraphQL = require(Parent.GraphQL)
local Promise = require(Parent.Promise)
local Object = require(Parent.LuauPolyfill).Object
local fetch = (require(Parent.Fetch)).fetch

require(Parent.DataLoader)

local Response = require(script.Parent.Response)
local graphql = require(script.Parent.graphql)
local typeDefs = graphql.typeDefs
local resolvers = graphql.resolvers
local dataLoaders = graphql.dataLoaders
local buildTypeResolver = require(script.Parent.schemaUtils.buildTypeResolver)
local buildRootValue = require(script.Parent.schemaUtils.buildRootValue)
local buildFieldResolver = require(script.Parent.schemaUtils.buildFieldResolver)
local addMockResolvers = require(script.Parent.schemaUtils.addMockResolvers)
local getFFlagUserProfilesDataLoaderEnabled = require(Parent.SharedFlags).getFFlagUserProfilesDataLoaderEnabled
local u69 = {}
u69.__index = u69

function u69.new(a1)
    -- Line: 71
    -- upvalues: GraphQL (val), typeDefs (val), resolvers (val), addMockResolvers (val), buildRootValue (val)
    -- upvalues: buildTypeResolver (val), buildFieldResolver (val), fetch (val)
    -- upvalues: getFFlagUserProfilesDataLoaderEnabled (val), Object (val), dataLoaders (val), u69 (val)
    -- types: a1: table
    local v1 = {port = if not a1.port then 4000 else a1.port}
    local v2 = false
    local v3 = nil

    if not a1.typeDefs then
        local success, err = pcall(function() -- Line: 78
            return require(script.Parent.compiled_schema)
        end)
        v2 = success
        v3 = err
    end

    if not v2 or not v3 then
        v1.schema = GraphQL.buildSchema(if not a1.typeDefs then typeDefs else a1.typeDefs)
    else
        v1.schema = GraphQL.buildASTSchema(
            v3,
            {assumeValid = true, assumeValidSDL = true}
        )
    end

    local resolvers_2 = if not a1.resolvers then resolvers else a1.resolvers

    if type(a1.mockResolvers) == "table" then
        resolvers_2 = addMockResolvers(resolvers_2, a1.mockResolvers)
    end

    v1.rootValue = buildRootValue(resolvers_2)
    v1.typeResolver = buildTypeResolver(resolvers_2)
    v1.fieldResolver = buildFieldResolver(resolvers_2)
    v1.fetchImpl = if not a1.fetchImpl then fetch else a1.fetchImpl

    if getFFlagUserProfilesDataLoaderEnabled() then
        v1.clientLoaders = Object.assign(
            {},
            {userProfiles = dataLoaders.userProfilesDataLoader.new()},
            a1.dataLoaderInitializers or {}
        )
    end

    setmetatable(v1, u69)

    return v1
end

function u69.fetchLocal(a1, a2)
    -- Line: 115
    -- upvalues: HttpService (val), Promise (val), GraphQL (val), getFFlagUserProfilesDataLoaderEnabled (val)
    -- upvalues: Object (val), Response (val)
    -- types: a1: table, a2: table
    local u7 = if not a2 then {} else HttpService:JSONDecode(a2.body)
    local u8 = {}

    return Promise.new(function(a1_2, a2)
        -- Line: 119
        -- upvalues: GraphQL (upval), a1 (val), u7 (val), getFFlagUserProfilesDataLoaderEnabled (upval), Object (upval)
        -- upvalues: u8 (val), Response (upval)
        local graphql = GraphQL.graphql
        local v1 = {schema = a1.schema}
        local query = u7.query or u7.mutation
        v1.source = query
        v1.rootValue = a1.rootValue
        v1.contextValue = {
            fetchImpl = a1.fetchImpl,
            dataLoaders = if not getFFlagUserProfilesDataLoaderEnabled() then
                u8
            else
                Object.assign(
                    {},
                    u8,
                    a1.clientLoaders
                ),
        }
        v1.typeResolver = a1.typeResolver
        v1.fieldResolver = a1.fieldResolver
        v1.variableValues = u7.variables

        ;(graphql(v1)):andThen(function(a1) -- Line: 133; upvalues: a1_2 (val), Response (upval)
            a1_2(Response.new(a1))
        end)
    end)
end

return u69