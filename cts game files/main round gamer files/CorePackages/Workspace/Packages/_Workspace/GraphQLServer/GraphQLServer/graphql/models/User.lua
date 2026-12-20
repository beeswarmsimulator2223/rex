-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GraphQLServer.GraphQLServer.graphql.models.User
-- Decompile time: 0.68 ms

local v1 = {}
local UserConnector = require(script.Parent.Parent.connectors.UserConnector)
local findUserById = UserConnector.findUserById
local findMe = UserConnector.findMe
v1.default = {
    findUserById = function(a1, a2) -- Line: 7; upvalues: findUserById (val); types: a2: string
        return findUserById(a2)
    end,
    findMe = function(a1) -- Line: 10; upvalues: findMe (val)
        return findMe()
    end,
}

return v1