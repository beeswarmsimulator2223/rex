-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.ProfileInsights.Requests.MultiGetProfileInsights
-- Decompile time: 1.27 ms

local Parent = script:FindFirstAncestor("DataHydration").Parent
local HttpClient = require(Parent.HttpClient)
local Http = require(Parent.Http)

require(script.Parent.Parent.ProfileInsightsStoreTypes)

local fetch = HttpClient.fetch
local asPromise = HttpClient.asPromise

return function(a1, a2) -- Line: 18; upvalues: fetch (val), Http (val), asPromise (val)
    return asPromise(
        (fetch({
            method = "POST",
            analyticsKey = "profile-insights.multi-profile-insights",
            url = ("%*profile-insights-api/v1/multiProfileInsights"):format(Http.Url.APIS_URL),
            body = {
                userIds = a1.userIds,
                count = a1.count,
                rankingStrategy = a1.rankingStrategy,
            },
            network = a2,
            decode = function(a1) -- Line: 32
                return a1
            end,
        }))
    )
end