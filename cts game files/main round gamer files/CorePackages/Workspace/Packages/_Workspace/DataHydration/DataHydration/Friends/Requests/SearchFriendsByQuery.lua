-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Friends.Requests.SearchFriendsByQuery
-- Decompile time: 1.03 ms

local Parent = script:FindFirstAncestor("DataHydration").Parent
local Http = require(Parent.Http)
local HttpClient = require(Parent.HttpClient)
local Promise = require(Parent.Promise)
local UrlBuilder = require(Parent.UrlBuilder)
local fetch = HttpClient.fetch
local asPromise = HttpClient.asPromise

return function(a1, a2)
    -- Line: 29
    -- upvalues: Promise (val), fetch (val), UrlBuilder (val), Http (val), asPromise (val)
    -- types: a2: table
    if a1 ~= nil and tostring(a1) ~= "" then
        return asPromise(
            (fetch({
                method = "GET",
                analyticsKey = "friends.search-friends",
                url = UrlBuilder.UrlBuilder.addQueryString(
                    ("%*/users/%*/friends/search"):format(Http.Url.FRIEND_URL, a1),
                    {query = a2.query, limit = a2.limit, cursor = a2.cursor}
                ),
                decode = function(a1) -- Line: 42
                    return a1
                end,
            }))
        )
    end

    return Promise.reject("SearchFriendsByQuery called with nil userId")
end