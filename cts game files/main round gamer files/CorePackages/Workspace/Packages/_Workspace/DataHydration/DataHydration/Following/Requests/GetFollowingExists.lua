-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Following.Requests.GetFollowingExists
-- Decompile time: 0.97 ms

local Parent = script:FindFirstAncestor("DataHydration").Parent
local HttpClient = require(Parent.HttpClient)
local Http = require(Parent.Http)

require(script.Parent.Parent.FollowingStoreTypes)

local fetch = HttpClient.fetch
local asPromise = HttpClient.asPromise

return function(a1) -- Line: 15; upvalues: fetch (val), Http (val), asPromise (val); types: a1: table
    return asPromise(
        (fetch({
            method = "POST",
            analyticsKey = "friends.get-following-exists",
            url = ("%*/user/following-exists"):format(Http.Url.FRIEND_URL),
            body = {targetUserIds = a1},
            decode = function(a1) -- Line: 23
                return a1
            end,
        }))
    )
end