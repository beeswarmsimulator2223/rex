-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.PrivatePlaytesters.IsPrivatePlaytester.fetchIsPrivatePlaytester
-- Decompile time: 1.38 ms

local Parent = script:FindFirstAncestor("DataHydration").Parent
local HttpClient = require(Parent.HttpClient)
local UrlBase = require(Parent.UrlBuilder).UrlBase

require(script.Parent.IsPrivatePlaytesterStoreTypes)

local fetch = HttpClient.fetch
local asPromise = HttpClient.asPromise

local function isPrivatePlaytesterUrl(a1, a2) -- Line: 15; types: a1: string, a2: number
    return ("%s/universes/v1/universes/%d/is-private-playtester"):format(a1, a2)
end

return function(a1, a2)
    -- Line: 21
    -- upvalues: UrlBase (val), fetch (val), asPromise (val)
    -- types: a1: number, a2: table?
    local v1 = a2 or {}
    return asPromise(
        (fetch({
            method = "GET",
            analyticsKey = "universe-private-playtester.get",
            network = v1.network,
            url = ("%s/universes/v1/universes/%d/is-private-playtester"):format(v1.baseUrl or UrlBase.APIS, a1),
            decode = function(a1) -- Line: 33
                return a1
            end,
        }))
    )
end