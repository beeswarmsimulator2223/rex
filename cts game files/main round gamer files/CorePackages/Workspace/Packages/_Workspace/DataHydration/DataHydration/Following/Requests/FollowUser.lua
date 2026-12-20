-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Following.Requests.FollowUser
-- Decompile time: 1.61 ms

local Parent = script:FindFirstAncestor("DataHydration").Parent
local HttpClient = require(Parent.HttpClient)
local Http = require(Parent.Http)

require(script.Parent.Parent.FollowingStoreTypes)

local fetch = HttpClient.fetch
local asPromise = HttpClient.asPromise

return function(a1, a2) -- Line: 16; upvalues: fetch (val), Http (val), asPromise (val)
    return asPromise(
        (fetch({
            method = "POST",
            analyticsKey = "friends.follow-user",
            legacy = true,
            url = ("%*/users/%*/follow"):format(Http.Url.FRIEND_URL, a1),
            body = {},
            network = a2,
            decode = function() -- Line: 25
                return nil
            end,
        }))
    )
end