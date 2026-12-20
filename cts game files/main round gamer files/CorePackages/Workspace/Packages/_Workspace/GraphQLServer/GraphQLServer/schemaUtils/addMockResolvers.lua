-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GraphQLServer.GraphQLServer.schemaUtils.addMockResolvers
-- Decompile time: 1.27 ms

local Parent = (script:FindFirstAncestor("GraphQLServer")).Parent
local Object = require(Parent.LuauPolyfill).Object

return function(a1, a2) -- Line: 6; upvalues: Object (val)
    local v1 = Object.assign(
        {},
        a1,
        a2
    )
    Object.assign(
        v1,
        {
            Query = Object.assign(
                {},
                a1.Query or {},
                a2.Query or {}
            ),
            Mutation = Object.assign(
                {},
                a1.Mutation or {},
                a2.Mutation or {}
            ),
        }
    )

    return v1
end