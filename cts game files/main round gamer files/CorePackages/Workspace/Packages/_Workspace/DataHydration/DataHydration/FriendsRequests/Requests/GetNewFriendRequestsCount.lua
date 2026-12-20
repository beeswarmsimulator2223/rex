-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.FriendsRequests.Requests.GetNewFriendRequestsCount
-- Decompile time: 1.20 ms

local Parent = script:FindFirstAncestor("DataHydration").Parent
local HttpClient = require(Parent.HttpClient)
local Http = require(Parent.Http)

require(script.Parent.Parent.FriendsRequestsStoreTypes)

local fetch = HttpClient.fetch
local asPromise = HttpClient.asPromise

return function() -- Line: 15; upvalues: fetch (val), Http (val), asPromise (val)
    return asPromise(
        (fetch({
            method = "GET",
            analyticsKey = "friends.get-new-friend-requests-count",
            url = ("%*/my/new-friend-requests/count"):format(Http.Url.FRIEND_URL),
            decode = function(a1) -- Line: 20
                return a1
            end,
        }))
    )
end