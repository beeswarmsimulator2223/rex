-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GraphQLServer.GraphQLServer.graphql.resolvers.AmpUpsellResolver
-- Decompile time: 1.36 ms

local GraphQLServer = script:FindFirstAncestor("GraphQLServer")
local AmpUpsellConnector = require(GraphQLServer.graphql.connectors.AmpUpsellConnector)

return {
    default = {
        UpsellFeatureAccessResponse = {
            featureAccess = function(a1) -- Line: 7
                return {
                    featureName = a1.featureName,
                    access = a1.access,
                    recourse = a1.recourse,
                    recourses = a1.recourses,
                }
            end,
        },
        Query = {
            getFeatureAccess = function(a1, a2, a3) -- Line: 18; upvalues: AmpUpsellConnector (val)
                return AmpUpsellConnector.getFeatureAccessFromFeatureNamesList(a2.featureNames, a3.fetchImpl)
            end,
            getUpsellFeatureAccess = function(a1, a2, a3) -- Line: 21; upvalues: AmpUpsellConnector (val)
                return AmpUpsellConnector.getUpsellFeatureAccessFromFeatureName(a2.featureName, a2.successfulActions, a3.fetchImpl, a2.nameSpace, a2.extraParameters)
            end,
        },
    },
}