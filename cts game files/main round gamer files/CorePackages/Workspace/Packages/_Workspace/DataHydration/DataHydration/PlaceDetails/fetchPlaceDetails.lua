-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.PlaceDetails.fetchPlaceDetails
-- Decompile time: 1.49 ms

local Parent = script:FindFirstAncestor("DataHydration").Parent
local HttpClient = require(Parent.HttpClient)
local Url = require(Parent.Http).Url

require(script.Parent.PlaceDetailsStoreTypes)

local fetch = HttpClient.fetch
local asPromise = HttpClient.asPromise

local function placeDetailsUrl(a1, a2) -- Line: 17; types: a1: string, a2: table
    return ("%sv1/games/multiget-place-details?placeIds=%s"):format(a1, (table.concat(a2, "&placeIds=")))
end

return function(a1, a2) -- Line: 22; upvalues: fetch (val), Url (val), asPromise (val); types: a1: table, a2: table?
    local v1 = a2 or {}
    return asPromise(
        (fetch({
            method = "GET",
            analyticsKey = "place-details.multiget",
            legacy = true,
            network = v1.network,
            url = ("%sv1/games/multiget-place-details?placeIds=%s"):format(v1.baseUrl or Url.GAME_URL, (table.concat(a1, "&placeIds="))),
            decode = function(a1) -- Line: 33
                return a1
            end,
        }))
    )
end