-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.react.hooks.useQuery
-- Decompile time: 0.81 ms

local v1 = {}
local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent

require(Parent.GraphQL)
require(Parent_2.jsutils.typedDocumentNode)
require(script.Parent.Parent.types.types)

local useBaseQuery = require(script.Parent.utils.useBaseQuery).useBaseQuery
require(Parent_2.core)

function v1.useQuery(a1, a2) -- Line: 27; upvalues: useBaseQuery (val)
    return useBaseQuery(a1, a2, false)
end

return v1