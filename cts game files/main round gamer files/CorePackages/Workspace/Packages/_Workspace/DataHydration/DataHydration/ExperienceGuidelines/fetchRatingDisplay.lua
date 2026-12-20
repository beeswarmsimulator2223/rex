-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.ExperienceGuidelines.fetchRatingDisplay
-- Decompile time: 2.18 ms

local Parent = script:FindFirstAncestor("DataHydration").Parent
local HttpClient = require(Parent.HttpClient)
local UrlBase = require(Parent.UrlBuilder).UrlBase

require(script.Parent.ExperienceGuidelinesStoreTypes)

local fetch = HttpClient.fetch
local asPromise = HttpClient.asPromise

return {
    fetchBatchRatingDisplay = function(a1, a2)
        -- Line: 21
        -- upvalues: fetch (val), UrlBase (val), asPromise (val)
        -- types: a1: table, a2: table?
        local v1 = a2 or {}
        local v2 = {
            method = "POST",
            analyticsKey = "experience-guidelines.rating-display.batch-get",
            network = v1.network,
        }
        local baseUrl = v1.baseUrl or UrlBase.APIS
        v2.url = baseUrl .. "/experience-guidelines-service/v2beta1/batch-rating-display"
        v2.body = {universeIds = a1}

        function v2.decode(a1_2) -- Line: 29; upvalues: a1 (val)
            local v1
            local v2 = {}

            for i, j in a1 do
                v2[(tostring(j))] = {}
            end

            for k, n in a1_2.displayRating or {} do
                v1 = tostring((tonumber(n.universeId)))

                if v2[v1] ~= nil then
                    v2[v1] = {displayRating = n}
                end
            end

            return v2
        end

        return asPromise((fetch(v2)))
    end,
}