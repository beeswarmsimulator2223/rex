-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.react.hooks.useLazyQuery
-- Decompile time: 0.71 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent

require(Parent.GraphQL)
require(Parent_2.jsutils.typedDocumentNode)
require(Parent_2.react.types.types)

local useBaseQuery = require(script.Parent.utils.useBaseQuery).useBaseQuery
require(Parent_2.core)

return {
    useLazyQuery = function(a1, a2) -- Line: 26; upvalues: useBaseQuery (val)
        return useBaseQuery(a1, a2, true)
    end,
}