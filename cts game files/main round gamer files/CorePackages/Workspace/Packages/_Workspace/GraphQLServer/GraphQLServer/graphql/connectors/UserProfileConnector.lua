-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GraphQLServer.GraphQLServer.graphql.connectors.UserProfileConnector
-- Decompile time: 8.86 ms

local fetchProfilesByIds
local HttpService = game:GetService("HttpService")
local GraphQLServer = script:FindFirstAncestor("GraphQLServer")
local Parent = GraphQLServer.Parent
local FFlagUserProfileBetterErrors = require(GraphQLServer.Flags.FFlagUserProfileBetterErrors)
local FFlagUserProfilePlatformProfile = require(Parent.SharedFlags).FFlagUserProfilePlatformProfile
local FFlagUserProfileMergeCachedNames = require(Parent.SharedFlags).FFlagUserProfileMergeCachedNames
local FIntUserProfileStoreBatchSize = require(Parent.SharedFlags).FIntUserProfileStoreBatchSize
local PlatformProfileRequest = require(GraphQLServer.PlatformProfileRequest)
local fillRequestedNames = require(GraphQLServer.fillRequestedNames)

require(Parent.LuauPolyfill)

local UrlBuilder = require(Parent.UrlBuilder)
local Promise = require(Parent.Promise)
local Fetch = require(Parent.Fetch)
local Url = (require(Parent.Http)).Url
local UrlBuilder_2 = UrlBuilder.UrlBuilder
local GraphQLError = require(Parent.GraphQL).GraphQLError
local fetch = Fetch.fetch
local Response = Fetch.Response

require(script.Parent.Parent.generatedTypes)

local u67 = UrlBuilder_2.new({path = "user-profile-api/v1/user/profiles/get-profiles", base = Url.APIS_URL})()

function fetchProfilesByIds(a1, a2, a3)
    -- Line: 38
    -- upvalues: fetch (val), Promise (val), FFlagUserProfilePlatformProfile (val), FIntUserProfileStoreBatchSize (val)
    -- upvalues: fetchProfilesByIds (val), PlatformProfileRequest (val), u67 (val), HttpService (val)
    -- upvalues: FFlagUserProfileBetterErrors (val), Response (val), GraphQLError (val)
    -- upvalues: FFlagUserProfileMergeCachedNames (val), fillRequestedNames (val)
    -- types: a1: table, a2: table
    local u4 = if not a3 then fetch else a3
    return Promise.new(function(a1_2, a2_2)
        -- Line: 44
        -- upvalues: FFlagUserProfilePlatformProfile (upval), a1 (val), FIntUserProfileStoreBatchSize (upval)
        -- upvalues: fetchProfilesByIds (upval), a2 (val), u4 (val), PlatformProfileRequest (upval), u67 (upval)
        -- upvalues: HttpService (upval), FFlagUserProfileBetterErrors (upval), Response (upval), GraphQLError (upval)
        -- upvalues: FFlagUserProfileMergeCachedNames (upval), fillRequestedNames (upval)
        local v1, v2, v3

        if FFlagUserProfilePlatformProfile then
            v1 = #a1

            if FIntUserProfileStoreBatchSize < v1 then
                local v4, v5
                v1 = {}
                v2 = #a1
                v3 = FIntUserProfileStoreBatchSize

                for i = 1, v2, v3 do
                    v4 = {}
                    v5 = math.min(i + FIntUserProfileStoreBatchSize - 1, #a1)

                    for j = i, v5 do
                        table.insert(v4, a1[j])
                    end

                    for k, n in (fetchProfilesByIds(v4, a2, u4):expect()) do
                        table.insert(v1, n)
                    end
                end

                a1_2(v1)

                return
            end
        end

        v1 = nil

        if FFlagUserProfilePlatformProfile and PlatformProfileRequest.hasPlatformFields(a2) then
            v1 = true
        end

        v2 = (u4(
            u67,
            {
                method = "POST",
                body = HttpService:JSONEncode({UserIds = a1, Fields = a2, includePlatformProfile = v1}),
                headers = {["Content-Type"] = "application/json", Accept = "application/json"},
            }
        )):catch(function(a1) -- Line: 76; upvalues: FFlagUserProfileBetterErrors (upval), Response (upval)
            if not FFlagUserProfileBetterErrors then
                return Response.error()
            end

            local v1 = Response.error()
            v1.statusText = a1.message

            return v1
        end):expect()

        if not v2.ok then
            if FFlagUserProfileBetterErrors then
                a2_2(
                    GraphQLError.new(
                        v2.statusText,
                        nil,
                        nil,
                        nil,
                        nil,
                        {extensions = {status = v2.status, statusText = v2.statusText}}
                    )
                )
                return
            end

            a2_2(GraphQLError.new((("Failed to fetch user profiles. Error code: %*"):format(v2.status))))

            return
        end

        v3 = v2:json():catch(function() -- Line: 107
            return nil
        end):expect()

        if not v2 then
            a2_2(GraphQLError.new((("Failed to decode HTTP response as JSON for user matching id: %*"):format(a1[1]))))
            return
        end

        local profileDetails = v3.profileDetails

        if FFlagUserProfilePlatformProfile then
            profileDetails = PlatformProfileRequest.normalizeProfiles(profileDetails, a2)
        end

        if FFlagUserProfileMergeCachedNames then
            profileDetails = fillRequestedNames(profileDetails, a2)
        end

        a1_2(profileDetails)
    end)
end

return {fetchProfilesByIds = fetchProfilesByIds}