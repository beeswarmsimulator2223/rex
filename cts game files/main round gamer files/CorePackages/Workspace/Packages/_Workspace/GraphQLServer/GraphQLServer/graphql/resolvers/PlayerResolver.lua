-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GraphQLServer.GraphQLServer.graphql.resolvers.PlayerResolver
-- Decompile time: 1.06 ms

local v1 = {}
local findAvatarHeadshotById = require(script.Parent.Parent.connectors.PlayerConnector).findAvatarHeadshotById

require(script.Parent.Parent.generatedTypes)

v1.default = {
    Player = {
        avatarHeadshot = function(a1, a2, a3, a4) -- Line: 9; upvalues: findAvatarHeadshotById (val)
            return findAvatarHeadshotById(a1.id, a3.fetchImpl)
        end,
    },
}

return v1