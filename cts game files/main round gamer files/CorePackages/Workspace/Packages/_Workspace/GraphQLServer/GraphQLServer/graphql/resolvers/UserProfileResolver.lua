-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GraphQLServer.GraphQLServer.graphql.resolvers.UserProfileResolver
-- Decompile time: 2.79 ms

local GraphQLServer = script:FindFirstAncestor("GraphQLServer")
local Parent = GraphQLServer.Parent

require(Parent.LuauPolyfill)

local GraphQLError = require(GraphQLServer.Parent.GraphQL).GraphQLError
local formatUserProfileFields = require(GraphQLServer.graphql.utils.formatUserProfileFields)

require(script.Parent.Parent.generatedTypes)

local FFlagUserProfileBetterErrors = require(GraphQLServer.Flags.FFlagUserProfileBetterErrors)

return {
    UserProfile = {
        id = function(a1) -- Line: 16
            return (tostring(a1.userId))
        end,
        displayName = function() -- Line: 19; upvalues: GraphQLError (val)
            return GraphQLError.new("The displayName field is not available on the UserProfile implementation of User, please use the names field instead")
        end,
    },
    Query = {
        userProfiles = function(a1, a2, a3, a4)
            -- Line: 26
            -- upvalues: formatUserProfileFields (val), FFlagUserProfileBetterErrors (val)
            return (((a3.dataLoaders.userProfiles:getLoader(a3.fetchImpl, (formatUserProfileFields(a4, a3.collectSubFieldsImpl)))):loadMany(a2.userIds)):andThen(function(a1)
                -- Line: 31
                return a1 or {}
            end)):catch(function(a1) -- Line: 34; upvalues: FFlagUserProfileBetterErrors (upval)
                if FFlagUserProfileBetterErrors then
                    return a1
                end

                return {}
            end)
        end,
    },
}