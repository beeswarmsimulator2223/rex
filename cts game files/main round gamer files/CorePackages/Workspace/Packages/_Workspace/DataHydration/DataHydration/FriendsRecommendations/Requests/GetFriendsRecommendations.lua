-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.FriendsRecommendations.Requests.GetFriendsRecommendations
-- Decompile time: 1.16 ms

local Parent = script:FindFirstAncestor("DataHydration").Parent
local HttpClient = require(Parent.HttpClient)
local Http = require(Parent.Http)
local UrlBuilder = require(Parent.UrlBuilder)

require(script.Parent.Parent.FriendsRecommendationsStoreTypes)

local fetch = HttpClient.fetch
local asPromise = HttpClient.asPromise

return function(a1, a2)
    -- Line: 16
    -- upvalues: UrlBuilder (val), Http (val), fetch (val), asPromise (val)
    -- types: a1: string, a2: string?
    return asPromise(
        (fetch({
            method = "GET",
            analyticsKey = "friends.get-friend-recommendations",
            url = UrlBuilder.UrlBuilder.addQueryString(
                ("%*/users/%*/friends/recommendations"):format(Http.Url.FRIEND_URL, a1),
                {source = a2}
            ),
            decode = function(a1) -- Line: 29
                return a1
            end,
        }))
    )
end