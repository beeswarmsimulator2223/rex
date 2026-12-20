-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorEligibility.fetchCreatorEligibility
-- Decompile time: 1.43 ms

local Parent = script:FindFirstAncestor("DataHydration").Parent
local HttpClient = require(Parent.HttpClient)
local UrlBase = require(Parent.UrlBuilder).UrlBase

require(script.Parent.CreatorEligibilityStoreTypes)

local fetch = HttpClient.fetch
local asPromise = HttpClient.asPromise

return {
    fetchEligibility = function(a1, a2)
        -- Line: 19
        -- upvalues: UrlBase (val), fetch (val), asPromise (val)
        -- types: a1: number, a2: table?
        local v1 = a2 or {}
        return asPromise(
            (fetch({
                method = "GET",
                analyticsKey = "creator-eligibility.get",
                network = v1.network,
                url = ("%s/core-content/v1/creator-eligibility/%d"):format(v1.baseUrl or UrlBase.APIS, a1),
                decode = function(a1) -- Line: 30
                    return a1
                end,
            }))
        )
    end,
    isFlagPresent = function(a1, a2) -- Line: 37
        return table.find(a1.creatorEligibility, a2) ~= nil
    end,
}