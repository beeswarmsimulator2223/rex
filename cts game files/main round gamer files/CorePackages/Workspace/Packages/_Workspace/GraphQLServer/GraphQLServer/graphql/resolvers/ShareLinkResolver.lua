-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GraphQLServer.GraphQLServer.graphql.resolvers.ShareLinkResolver
-- Decompile time: 1.84 ms

local Parent = script:FindFirstAncestor("GraphQLServer").Parent
require(Parent.LuauPolyfill)

local generatedTypes = require(script.Parent.Parent.generatedTypes)
local ShareLinkConnector = require(script.Parent.Parent.connectors.ShareLinkConnector)
local Cryo = require(Parent.Cryo)

return {
    ExperienceDetailsLink = {
        linkType = function() -- Line: 14; upvalues: generatedTypes (val)
            return generatedTypes.ShareLinkType.ExperienceDetails
        end,
        linkId = function(a1) -- Line: 17
            return a1.linkId
        end,
        shortUrl = function(a1) -- Line: 20
            return a1.shortUrl
        end,
        universeId = function(a1, a2, a3, a4) -- Line: 23
            return a4.variableValues.universeId
        end,
    },
    Query = {
        experienceDetailsLinkByUniverseId = function(a1, a2, a3, a4) -- Line: 28; upvalues: ShareLinkConnector (val), Cryo (val), generatedTypes (val)
            return ShareLinkConnector.fetchShareLink(
                Cryo.Dictionary.join({linkType = generatedTypes.ShareLinkType.ExperienceDetails, data = a2}),
                a3.fetchImpl
            )
        end,
    },
}