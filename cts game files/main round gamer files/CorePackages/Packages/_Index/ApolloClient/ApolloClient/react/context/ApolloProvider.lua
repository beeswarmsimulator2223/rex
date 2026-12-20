-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.react.context.ApolloProvider
-- Decompile time: 1.26 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent

require(Parent.LuauPolyfill)

local React = require(Parent.React)
local getApolloContext = require(script.Parent.ApolloContext).getApolloContext
local invariant = require(Parent_2.jsutils.invariant).invariant

require(Parent_2.core.ApolloClient)

function ApolloProvider(a1)
    -- Line: 29
    -- upvalues: getApolloContext (val), React (val), invariant (val)
    -- types: a1: table
    local u2 = getApolloContext()
    return React.createElement(
        u2.Consumer,
        nil,
        function(a1_2) -- Line: 31; upvalues: a1 (val), invariant (upval), React (upval), u2 (val)
            if a1_2 == nil then
                a1_2 = {}
            end

            if a1.client and a1_2.client ~= a1.client then
                a1_2.client = a1.client
            end

            invariant(a1_2.client, "ApolloProvider was not passed a client instance. Make sure you pass in your client via the \"client\" prop.")

            return React.createElement(
                u2.Provider,
                {value = a1_2},
                a1.children
            )
        end
    )
end

return {ApolloProvider = ApolloProvider}