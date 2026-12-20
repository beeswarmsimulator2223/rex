-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GraphQLServer.GraphQLServer.graphql.resolvers.UserResolver
-- Decompile time: 1.22 ms

local v1 = {}
local UserConnector = require(script.Parent.Parent.connectors.UserConnector)
local findUserById = UserConnector.findUserById
local findMe = UserConnector.findMe
v1.default = {
    User = {
        __resolveType = function() -- Line: 8
            return "Player"
        end,
    },
    Query = {
        me = function(a1, a2, a3) -- Line: 14; upvalues: findMe (val)
            return findMe(a3.fetchImpl)
        end,
        user = function(a1, a2, a3) -- Line: 17; upvalues: findUserById (val)
            return findUserById(a2.id, a3.fetchImpl)
        end,
    },
}

return v1