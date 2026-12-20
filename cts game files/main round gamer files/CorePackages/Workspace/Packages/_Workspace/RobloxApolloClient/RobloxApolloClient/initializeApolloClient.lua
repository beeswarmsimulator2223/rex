-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxApolloClient.RobloxApolloClient.initializeApolloClient
-- Decompile time: 2.90 ms

local Parent = script:FindFirstAncestor("RobloxApolloClient").Parent
local ApolloClient_2 = require(Parent.ApolloClient)
local ApolloLocalState = require(Parent.ApolloLocalState)
local GraphQLServer = (require(Parent.GraphQLServer)).GraphQLServer
local ApolloClient = ApolloClient_2.ApolloClient
local HttpLink = ApolloClient_2.HttpLink
local InMemoryCache = ApolloClient_2.InMemoryCache
local typePolicies = ApolloLocalState.typePolicies

function initalizeApolloClient(a1)
    -- Line: 14
    -- upvalues: GraphQLServer (val), HttpLink (val), InMemoryCache (val), typePolicies (val), ApolloClient (val)
    local u4 = GraphQLServer.new(a1)
    return (ApolloClient.new({
        link = HttpLink.new({
            uri = "/api",
            fetch = function(a1, a2) -- Line: 18; upvalues: u4 (val)
                return u4:fetchLocal(a2)
            end,
        }),
        cache = InMemoryCache.new({typePolicies = typePolicies}),
    }))
end

return initalizeApolloClient