-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GraphQLServer.GraphQLServer.schemaUtils.buildTypeResolver
-- Decompile time: 1.05 ms

local Parent = script:FindFirstAncestor("GraphQLServer").Parent
require(Parent.GraphQL)
require(Parent.LuauPolyfill)

return function(a1) -- Line: 8
    return function(a1_2, a2, a3, a4) -- Line: 9; upvalues: a1 (val)
        local v1 = a1[a4.name]

        if type(v1) == "table" and type(v1.__resolveType) == "function" then
            return v1.__resolveType(a1_2, a2, a3, a4)
        end

        return a4.name
    end
end