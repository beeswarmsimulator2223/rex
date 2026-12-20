-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GraphQLServer.GraphQLServer.graphql.connectors.UserConnector
-- Decompile time: 4.91 ms

local Players = game:GetService("Players")
local Parent = script:FindFirstAncestor("GraphQLServer").Parent

require(Parent.LuauPolyfill)

local UrlBuilder_3 = (require(Parent.UrlBuilder)).UrlBuilder
local UrlBase = (require(Parent.UrlBuilder)).UrlBase

require(script.Parent.Parent.generatedTypes)

local Promise = require(Parent.Promise)
local GraphQLError = require(Parent.GraphQL).GraphQLError
local fetch = (require(Parent.Fetch)).fetch
local Response = require(Parent.Fetch).Response
local v1 = {}
local u50 = UrlBuilder_3.new({path = "users/{id}", base = UrlBase.new("users", 1)})

local function findUserById(a1, a2)
    -- Line: 23
    -- upvalues: fetch (val), Promise (val), u50 (val), Response (val), GraphQLError (val)
    -- types: a1: string
    local u3 = if not a2 then fetch else a2
    return Promise.new(function(a1_2, a2)
        -- Line: 25
        -- upvalues: u50 (upval), a1 (val), u3 (val), Response (upval), GraphQLError (upval)
        local v1 = (u3(
            u50({id = a1}),
            {method = "GET"}
        )):catch(function() -- Line: 33; upvalues: Response (upval)
            return Response.error()
        end):expect()

        if not v1.ok then
            a2(GraphQLError.new(string.format("Failed to find user matching id: %s.", a1)))
            return
        end

        local v2 = v1:json():catch(function() -- Line: 45
            return nil
        end):expect()

        if not v2 then
            a2(GraphQLError.new(string.format("Failed to decode HTTP response as JSON for user matching id: %s.", a1)))
            return
        end

        a1_2({id = tostring(v2.id), displayName = v2.displayName})
    end)
end

v1.findUserById = findUserById

function v1.findMe(a1, a2)
    -- Line: 66
    -- upvalues: Players (val), Promise (val), GraphQLError (val), findUserById (val)
    -- types: a2: userdata?
    local LocalPlayer

    if not (if not a2 then Players.LocalPlayer else a2) then
        return Promise.reject(GraphQLError.new("LocalPlayer not found"))
    end

    return findUserById(tostring(LocalPlayer.UserId), a1)
end

return v1