-- Script path: game:GetService("CorePackages").Packages._Index.Utils.Utils.errors
-- Decompile time: 1.12 ms

local Parent = script.Parent.Parent
require(Parent.LuauPolyfill)

local v1 = {}
local GraphQL = require(Parent.GraphQL)
local GraphQLError = GraphQL.GraphQLError
local versionInfo = GraphQL.versionInfo

require(script.Parent.types)

local function createGraphQLError(a1, a2)
    -- Line: 37
    -- upvalues: versionInfo (val), GraphQLError (val)
    -- types: a1: string, a2: table?
    if 17 <= versionInfo.major then
        return GraphQLError.new(a1, a2)
    end

    return GraphQLError.new(a1, if typeof(a2) ~= "table" then nil else a2.nodes, if typeof(a2) ~= "table" then nil else a2.source, if typeof(a2) ~= "table" then nil else a2.positions, if typeof(a2) ~= "table" then nil else a2.path, if typeof(a2) ~= "table" then nil else a2.originalError, if typeof(a2) ~= "table" then nil else a2.extensions)
end

v1.createGraphQLError = createGraphQLError

function v1.relocatedError(a1, a2) -- Line: 55; upvalues: createGraphQLError (val)
    return createGraphQLError(
        a1.message,
        {
            nodes = a1.nodes,
            source = a1.source,
            positions = a1.positions,
            path = if a2 ~= nil then a2 else a1.path,
            originalError = a1,
            extensions = a1.extensions,
        }
    )
end

return v1