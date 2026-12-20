-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.react.hooks.useApolloClient
-- Decompile time: 1.15 ms

local Parent_2 = script.Parent.Parent.Parent
local v1 = {}
local React = require(Parent_2.Parent.React)
local invariant = require(Parent_2.jsutils.invariant).invariant
local getApolloContext = require(Parent_2.react.context).getApolloContext

require(Parent_2.core)

function useApolloClient() -- Line: 21; upvalues: React (val), getApolloContext (val), invariant (val)
    local client = React.useContext(getApolloContext()).client
    invariant(client, "No Apollo Client instance can be found. Please ensure that you have called `ApolloProvider` higher up in your tree.")

    return client
end

v1.useApolloClient = useApolloClient

return v1