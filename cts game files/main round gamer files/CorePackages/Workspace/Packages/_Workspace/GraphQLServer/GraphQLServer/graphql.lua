-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GraphQLServer.GraphQLServer.graphql
-- Decompile time: 1.40 ms

local Parent = script:FindFirstAncestor("GraphQLServer").Parent
local mergeTypeDefs = require(Parent.GraphqlToolsMerge).mergeTypeDefs
local GraphQL = require(Parent.GraphQL)
local resolvers = require(script.resolvers)
local generatedTypes = require(script.generatedTypes)
local luaTypeDefs = require(script.luaTypeDefs)
local dataLoaders = require(script.dataLoaders)
local mocks = require(script.mocks)

return {
    typeDefs = "",
    generateTypeDefs = function() -- Line: 35; upvalues: mergeTypeDefs (val), luaTypeDefs (val), GraphQL (val)
        return (GraphQL.print((mergeTypeDefs(luaTypeDefs))))
    end,
    resolvers = resolvers,
    generatedTypes = generatedTypes,
    dataLoaders = dataLoaders,
    mocks = mocks,
}