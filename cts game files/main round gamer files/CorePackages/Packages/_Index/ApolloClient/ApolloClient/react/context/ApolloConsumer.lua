-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.react.context.ApolloConsumer
-- Decompile time: 1.00 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local getApolloContext = require(script.Parent.ApolloContext).getApolloContext
local invariant = require(Parent_2.jsutils.invariant).invariant

require(Parent_2.core.ApolloClient)

function ApolloConsumer(a1)
    -- Line: 21
    -- upvalues: getApolloContext (val), React (val), invariant (val)
    -- types: a1: table
    return React.createElement(
        (getApolloContext()).Consumer,
        nil,
        function(a1_2) -- Line: 23; upvalues: invariant (upval), a1 (val)
            invariant(a1_2 and a1_2.client, "Could not find \"client\" in the context of ApolloConsumer. Wrap the root component in an <ApolloProvider>.")
            return a1.children(a1_2.client)
        end
    )
end

return {ApolloConsumer = ApolloConsumer}