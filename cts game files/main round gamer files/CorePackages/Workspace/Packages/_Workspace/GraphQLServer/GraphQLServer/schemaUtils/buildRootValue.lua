-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GraphQLServer.GraphQLServer.schemaUtils.buildRootValue
-- Decompile time: 0.68 ms

local Parent = (script:FindFirstAncestor("GraphQLServer")).Parent
local Object = require(Parent.LuauPolyfill).Object

return function(a1) -- Line: 6; upvalues: Object (val)
    return (Object.assign(
        {},
        a1.Query or {},
        a1.Mutation or {}
    ))
end