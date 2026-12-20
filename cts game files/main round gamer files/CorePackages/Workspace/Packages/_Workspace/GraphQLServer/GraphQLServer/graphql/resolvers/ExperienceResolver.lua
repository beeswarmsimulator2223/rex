-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GraphQLServer.GraphQLServer.graphql.resolvers.ExperienceResolver
-- Decompile time: 1.64 ms

local Parent = script:FindFirstAncestor("GraphQLServer").Parent
local Promise = require(Parent.Promise)
local Array = (require(Parent.LuauPolyfill)).Array

require(script.Parent.Parent.generatedTypes)

return {
    Experience = {
        thumbnails = function(a1, a2, a3) -- Line: 10; upvalues: Promise (val)
            local thumbnails = a3.dataLoaders.thumbnails

            if not thumbnails then
                return Promise.resolve({})
            end

            return (((thumbnails:load(a1.universeId)):andThen(function(a1) -- Line: 17
                if not a1 then
                    return {}
                end

                return {{url = a1.imageUrl}}
            end)):catch(function() -- Line: 23
                return {}
            end))
        end,
    },
    Query = {
        experienceThumbnails = function(a1, a2) -- Line: 30; upvalues: Array (val)
            return Array.map(
                a2.universeIds,
                function(a1) -- Line: 31
                    return {universeId = a1}
                end
            )
        end,
    },
}