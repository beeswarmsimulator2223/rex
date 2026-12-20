-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.cache.core.types.common
-- Decompile time: 1.27 ms

local v1 = {}
local Parent_2 = script.Parent.Parent.Parent.Parent
local Parent = Parent_2.Parent
local Error = require(Parent.LuauPolyfill).Error

require(Parent.GraphQL)
require(Parent_2.utilities.graphql.types)

local v2 = {__index = Error}
local u22 = setmetatable(
    {},
    v2
)
u22.__index = u22

function u22.new(a1, a2, a3, a4) -- Line: 62; upvalues: Error (val), u22 (val); types: a1: string, a4: table?
    local v1 = Error.new(a1)
    v1.message = a1
    v1.path = a2
    v1.query = a3
    v1.variables = a4

    return (setmetatable(v1, u22))
end

v1.MissingFieldError = u22

return v1