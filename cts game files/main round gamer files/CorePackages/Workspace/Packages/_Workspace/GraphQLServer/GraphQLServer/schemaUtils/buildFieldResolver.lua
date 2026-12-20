-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GraphQLServer.GraphQLServer.schemaUtils.buildFieldResolver
-- Decompile time: 1.43 ms

local Parent = script:FindFirstAncestor("GraphQLServer").Parent
local GraphQL = require(Parent.GraphQL)

require(Parent.LuauPolyfill)

local function getFieldResolver(a1, a2) -- Line: 7; upvalues: GraphQL (val)
    if a1
        and a1.parentType
        and a1.fieldName
        and type(a1.parentType.name) == "string"
        and type(a2[a1.parentType.name]) == "table"
        and type(a2[a1.parentType.name][a1.fieldName]) == "function" then
        return a2[a1.parentType.name][a1.fieldName]
    end

    return GraphQL.defaultFieldResolver
end

return function(a1) -- Line: 22; upvalues: getFieldResolver (val)
    return function(a1_2, a2, a3, a4) -- Line: 23; upvalues: getFieldResolver (upval), a1 (val)
        return getFieldResolver(a4, a1)(a1_2, a2, a3, a4)
    end
end