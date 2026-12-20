-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GraphQLServer.GraphQLServer.graphql.connectors.ShareLinkConnector
-- Decompile time: 4.17 ms

local HttpService = game:GetService("HttpService")
local Parent = script:FindFirstAncestor("GraphQLServer").Parent

require(Parent.LuauPolyfill)

local UrlBuilder = require(Parent.UrlBuilder)
local Promise = require(Parent.Promise)
local Fetch = require(Parent.Fetch)
local UrlBuilder_2 = UrlBuilder.UrlBuilder
local UrlBase = UrlBuilder.UrlBase
local GraphQLError = require(Parent.GraphQL).GraphQLError
local fetch = Fetch.fetch
local Response = Fetch.Response

require(script.Parent.Parent.generatedTypes)

local u42 = UrlBuilder_2.new({path = "sharelinks/v1/get-or-create-link", base = UrlBase.APIS})()

return {
    fetchShareLink = function(a1, a2)
        -- Line: 40
        -- upvalues: fetch (val), HttpService (val), Promise (val), u42 (val), Response (val), GraphQLError (val)
        -- types: a1: table
        local u3 = if not a2 then fetch else a2
        local u15 = HttpService:JSONEncode({linkType = a1.linkType, data = HttpService:JSONEncode(a1.data)})

        return Promise.new(function(a1, a2)
            -- Line: 50
            -- upvalues: u3 (val), u42 (upval), u15 (val), Response (upval), GraphQLError (upval)
            local v1 = (u3(
                u42,
                {
                    method = "POST",
                    body = u15,
                    headers = {["Content-Type"] = "application/json", Accept = "application/json"},
                }
            )):catch(function(a1) -- Line: 59; upvalues: Response (upval)
                local v1 = Response.error()
                v1.statusText = a1.message

                return v1
            end):expect()

            if not v1.ok then
                print(v1.statusText .. " " .. v1.status)

                a2(
                    GraphQLError.new(
                        v1.statusText,
                        nil,
                        nil,
                        nil,
                        nil,
                        {extensions = {status = v1.status, statusText = v1.statusText}}
                    )
                )

                return
            end

            local v2 = v1:json():catch(function() -- Line: 83
                return nil
            end):expect()

            if not v1 then
                a2(GraphQLError.new((("Failed to decode HTTP response as JSON for share link matching type: %*"):format(type))))
                return
            end

            a1(v2)
        end)
    end,
}