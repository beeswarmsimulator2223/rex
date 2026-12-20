-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.PlaceMedia.fetchPlaceMedia
-- Decompile time: 1.68 ms

local Parent = script:FindFirstAncestor("DataHydration").Parent
local HttpClient = require(Parent.HttpClient)
local UrlBase = require(Parent.UrlBuilder).UrlBase

require(script.Parent.PlaceMediaStoreTypes)

local fetch = HttpClient.fetch
local asPromise = HttpClient.asPromise

local function mediaUrl(a1, a2) -- Line: 17; types: a1: string, a2: number
    return ("%s/v1/places/%d/media"):format(a1, a2)
end

return {
    fetchMedia = function(a1, a2)
        -- Line: 23
        -- upvalues: UrlBase (val), fetch (val), asPromise (val)
        -- types: a1: number, a2: table?
        local v1 = a2 or {}
        return asPromise(
            (fetch({
                method = "GET",
                analyticsKey = "place-media.get",
                legacy = true,
                network = v1.network,
                url = ("%s/v1/places/%d/media"):format(v1.baseUrl or UrlBase.new("develop"), a1),
                decode = function(a1) -- Line: 32
                    return a1
                end,
            }))
        )
    end,
}