-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.utils.downloadGeneratedImageAsync
-- Decompile time: 2.35 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local HttpClient = require(Parent.HttpClient)
local Promise = require(Parent.Promise)
local FFlagBuildExperienceMonetizationFailureCauses = require(BuildExperience.Flags.FFlagBuildExperienceMonetizationFailureCauses)
local getThumbnailUrlAsync = require(script.Parent.getThumbnailUrlAsync)
local monetizationFailureCauses = require(script.Parent.monetizationFailureCauses)
local asPromise = HttpClient.asPromise
local fetch = HttpClient.fetch

return function(a1)
    -- Line: 22
    -- upvalues: getThumbnailUrlAsync (val), Promise (val), monetizationFailureCauses (val), fetch (val)
    -- upvalues: asPromise (val), FFlagBuildExperienceMonetizationFailureCauses (val)
    -- types: a1: number
    return (getThumbnailUrlAsync(a1)):andThen(function(a1_2)
        -- Line: 23
        -- upvalues: Promise (upval), monetizationFailureCauses (upval), fetch (upval), asPromise (upval)
        -- upvalues: FFlagBuildExperienceMonetizationFailureCauses (upval), a1 (val)
        if a1_2.status ~= "completed" then
            return Promise.reject(monetizationFailureCauses.MESSAGES.imageInReview)
        end

        local v1 = fetch({
            method = "GET",
            analyticsKey = "build-experience.download-developer-product-image",
            responseEncoding = "protobuf",
            url = a1_2.imageUrl,
            decode = function(a1) -- Line: 33; types: a1: buffer
                return a1
            end,
        })

        return (asPromise(v1)):andThen(function(a1_2)
            -- Line: 37
            -- upvalues: Promise (upval), FFlagBuildExperienceMonetizationFailureCauses (upval)
            -- upvalues: monetizationFailureCauses (upval), a1 (upval)
            -- types: a1_2: buffer
            if 5242880 < (buffer.len(a1_2)) then
                return (Promise.reject(if not FFlagBuildExperienceMonetizationFailureCauses then "The generated image exceeds the 5 MB developer-product limit." else monetizationFailureCauses.MESSAGES.imageTooLarge))
            end

            return {
                contentType = "image/png",
                content = buffer.tostring(a1_2),
                fileName = ("generated-%*.png"):format(a1),
            }
        end)
    end)
end