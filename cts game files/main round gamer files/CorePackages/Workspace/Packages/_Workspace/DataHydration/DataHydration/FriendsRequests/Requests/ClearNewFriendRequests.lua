-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.FriendsRequests.Requests.ClearNewFriendRequests
-- Decompile time: 1.02 ms

local Parent = script:FindFirstAncestor("DataHydration").Parent
local HttpClient = require(Parent.HttpClient)
local Http = require(Parent.Http)
local fetch = HttpClient.fetch
local asPromise = HttpClient.asPromise

return function() -- Line: 13; upvalues: fetch (val), Http (val), asPromise (val)
    return asPromise(
        (fetch({
            method = "DELETE",
            analyticsKey = "friends.clear-new-friend-requests",
            url = ("%*/my/new-friend-requests"):format(Http.Url.FRIEND_URL),
            decode = function(a1) -- Line: 18
                return nil
            end,
        }))
    )
end