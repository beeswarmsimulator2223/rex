-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GraphQLServer.GraphQLServer.graphql.resolvers.OmniFeed.OmniFeedResolver
-- Decompile time: 6.87 ms

local Parent = (script:FindFirstAncestor("GraphQLServer")).Parent
local Array = (require(Parent.LuauPolyfill)).Array
local v1 = {}
local OmniFeedConnector = require(script.Parent.Parent.Parent.connectors.OmniFeed.OmniFeedConnector)
local findOmniFeedBySessionId = OmniFeedConnector.findOmniFeedBySessionId
local fetchMoreOmniRecommendationMetadata = OmniFeedConnector.fetchMoreOmniRecommendationMetadata

require(script.Parent.Parent.Parent.generatedTypes)

v1.default = {
    OmniFeedItem = {
        experiences = function(a1) -- Line: 35; types: a1: table
            if a1.metadata and a1.metadata.Game and a1.recommendations then
                local EncryptedAdTrackingData, contentMetadata, v1, v2, v3
                local v4 = {}
                local v5 = nil
                local v6 = nil

                for i, j in a1.recommendations, v5, v6 do
                    if j.contentId then
                        v3 = a1.metadata.Game[tostring(j.contentId)]
                        contentMetadata = j.contentMetadata
                        EncryptedAdTrackingData = if not contentMetadata then
                            nil
                        else
                            if not contentMetadata.EncryptedAdTrackingData then
                                nil
                            else
                                contentMetadata.EncryptedAdTrackingData

                        if v3 and v3.universeId then
                            v1 = {
                                placeId = if not v3.rootPlaceId then nil else tostring(v3.rootPlaceId),
                                name = v3.name,
                                universeId = tostring(v3.universeId),
                                totalUpVotes = v3.totalUpVotes,
                                totalDownVotes = v3.totalDownVotes,
                                playerCount = v3.playerCount,
                                under9 = if not v3.under9 then false else v3.under9,
                                under13 = if not v3.under13 then false else v3.under13,
                                adId = EncryptedAdTrackingData or "",
                            }
                            v2 = false

                            if EncryptedAdTrackingData ~= nil then
                                v2 = EncryptedAdTrackingData ~= ""
                            end

                            v1.isSponsored = v2
                            table.insert(v4, v1)
                        end
                    end
                end

                return v4
            end

            return nil
        end,
    },
    OmniFeedMetadata = {
        GameJSON = function(a1) -- Line: 73
            return a1.Game
        end,
        CatalogAssetJSON = function(a1) -- Line: 76
            return a1.CatalogAsset
        end,
        CatalogBundleJSON = function(a1) -- Line: 79
            return a1.CatalogBundle
        end,
        RecommendedFriendJSON = function(a1) -- Line: 82
            return a1.RecommendedFriend
        end,
    },
    OmniFeed = {
        metadata = function(a1) -- Line: 87
            return a1.contentMetadata
        end,
        sortsExpirationTime = function(a1) -- Line: 90
            if not a1.sortsRefreshInterval then
                return nil
            end

            return (math.floor((tick()))) + a1.sortsRefreshInterval
        end,
        recommendationsId = function(a1) -- Line: 96
            return a1.requestId
        end,
        globalLayoutData = function(a1) -- Line: 99
            return a1.globalLayoutData
        end,
        sorts = function(a1) -- Line: 102; upvalues: Array (val)
            if not a1.sorts then
                return nil
            end

            return (Array.map(
                a1.sorts,
                function(a1_2) -- Line: 107; upvalues: a1 (val)
                    return {
                        topic = a1_2.topic,
                        topicId = a1_2.topicId,
                        treatmentType = a1_2.treatmentType,
                        recommendations = a1_2.recommendationList,
                        metadata = a1.contentMetadata,
                    }
                end
            ))
        end,
    },
    OmniFeedItemWithMetadata = {
        metadata = function(a1) -- Line: 121
            return a1.contentMetadata
        end,
        sort = function(a1) -- Line: 124
            return {
                topicId = a1.topicId,
                metadata = a1.contentMetadata,
                recommendations = a1.recommendations,
            }
        end,
    },
    Query = {
        omniFeed = function(a1, a2, a3) -- Line: 135; upvalues: findOmniFeedBySessionId (val)
            return findOmniFeedBySessionId(a2, a3.fetchImpl)
        end,
        refreshOmniFeedItem = function(a1, a2, a3) -- Line: 138; upvalues: fetchMoreOmniRecommendationMetadata (val)
            return fetchMoreOmniRecommendationMetadata(a2, a3.fetchImpl)
        end,
    },
}

return v1