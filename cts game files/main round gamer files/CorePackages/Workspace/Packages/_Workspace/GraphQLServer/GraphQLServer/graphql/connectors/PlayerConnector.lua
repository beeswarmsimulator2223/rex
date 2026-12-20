-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GraphQLServer.GraphQLServer.graphql.connectors.PlayerConnector
-- Decompile time: 2.38 ms

local Parent = script:FindFirstAncestor("GraphQLServer").Parent
require(Parent.LuauPolyfill)

local Promise = require(Parent.Promise)
local GraphQLError = require(Parent.GraphQL).GraphQLError
local fetch = (require(Parent.Fetch)).fetch
local UrlBuilder_3 = (require(Parent.UrlBuilder)).UrlBuilder
local v1 = {}
local u36 = UrlBuilder_3.new({
    path = "users/avatar-headshot",
    base = (require(Parent.UrlBuilder)).UrlBase.new("thumbnails", 1),
    query = {userIds = "{userIds}", size = "48x48", format = "Png", isCircular = "true"},
})

function v1.findAvatarHeadshotById(a1, a2)
    -- Line: 25
    -- upvalues: fetch (val), Promise (val), u36 (val), GraphQLError (val)
    -- types: a1: string
    local u3 = if not a2 then fetch else a2
    return Promise.new(function(a1_2, a2) -- Line: 28; upvalues: u36 (upval), a1 (val), u3 (val), GraphQLError (upval)
        local v1 = u3(
            u36({userIds = a1}),
            {method = "GET"}
        ):expect()

        if not v1.ok then
            a2(GraphQLError.new(string.format("Http error occurred while trying to fetch avatarHeadshot for user %s.", a1)))
            return
        end

        local v2 = v1:json():catch(function() -- Line: 48
            return nil
        end):expect()

        if not v2 then
            a2(GraphQLError.new(string.format("Failed to parse avatarHeadshot HttpResponse for user %s.", a1)))
            return
        end

        a1_2(v2.data[1].imageUrl)
    end)
end

return v1