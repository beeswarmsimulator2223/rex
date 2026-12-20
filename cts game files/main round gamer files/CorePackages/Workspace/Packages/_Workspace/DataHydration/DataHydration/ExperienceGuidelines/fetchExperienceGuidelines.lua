-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.ExperienceGuidelines.fetchExperienceGuidelines
-- Decompile time: 1.30 ms

local Parent = script:FindFirstAncestor("DataHydration").Parent
local HttpClient = require(Parent.HttpClient)
local UrlBase = require(Parent.UrlBuilder).UrlBase

require(script.Parent.ExperienceGuidelinesStoreTypes)

local fetch = HttpClient.fetch
local asPromise = HttpClient.asPromise

return {
    fetchDetailedGuidelines = function(a1, a2)
        -- Line: 21
        -- upvalues: UrlBase (val), fetch (val), asPromise (val)
        -- types: a1: number, a2: table?
        local v1 = a2 or {}
        return asPromise(
            (fetch({
                method = "POST",
                analyticsKey = "experience-guidelines.get",
                network = v1.network,
                url = (v1.baseUrl or UrlBase.APIS)
                    .. "/experience-guidelines-service/v1beta1/detailed-guidelines",
                body = {universeId = a1},
                decode = function(a1) -- Line: 33
                    return a1
                end,
            }))
        )
    end,
}