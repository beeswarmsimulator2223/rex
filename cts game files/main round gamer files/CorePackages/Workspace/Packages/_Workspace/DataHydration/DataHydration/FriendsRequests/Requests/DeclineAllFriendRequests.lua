-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.FriendsRequests.Requests.DeclineAllFriendRequests
-- Decompile time: 0.98 ms

local Parent = script:FindFirstAncestor("DataHydration").Parent
local HttpClient = require(Parent.HttpClient)
local Http = require(Parent.Http)

require(script.Parent.Parent.FriendsRequestsStoreTypes)

local fetch = HttpClient.fetch
local asPromise = HttpClient.asPromise

return function() -- Line: 15; upvalues: fetch (val), Http (val), asPromise (val)
    return asPromise(
        (fetch({
            method = "POST",
            analyticsKey = "friends.decline-all-friend-requests",
            url = ("%*/user/friend-requests/decline-all"):format(Http.Url.FRIEND_URL),
            body = {},
            decode = function(a1) -- Line: 21
                return a1
            end,
        }))
    )
end