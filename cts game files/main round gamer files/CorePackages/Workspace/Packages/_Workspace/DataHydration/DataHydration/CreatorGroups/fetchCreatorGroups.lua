-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorGroups.fetchCreatorGroups
-- Decompile time: 1.13 ms

local Parent = script:FindFirstAncestor("DataHydration").Parent
local HttpClient = require(Parent.HttpClient)
local UrlBase = require(Parent.UrlBuilder).UrlBase

require(script.Parent.CreatorGroupsStoreTypes)

local fetch = HttpClient.fetch
local asPromise = HttpClient.asPromise

return function(a1, a2) -- Line: 17; upvalues: UrlBase (val), fetch (val), asPromise (val); types: a2: table?
    local v1 = a2 or {}
    return asPromise(
        (fetch({
            method = "GET",
            analyticsKey = "creator-home.groups",
            network = v1.network,
            url = ("%s/creator-home-api/v1/groups?surface=%s"):format(v1.baseUrl or UrlBase.APIS, a1),
            decode = function(a1) -- Line: 25
                return a1
            end,
        }))
    )
end