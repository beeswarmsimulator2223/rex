-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.FriendsRequests.Requests.GetFriendsRequests
-- Decompile time: 2.01 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpClient = require(Parent.HttpClient)
local Http = require(Parent.Http)
local UrlBuilder = require(Parent.UrlBuilder)

require(script.Parent.Parent.FriendsRequestsStoreTypes)

local FFlagAddFriendsSessionId = require(Parent.SharedFlags).FFlagAddFriendsSessionId
local FFlagFriendsRequestsRemoveRedundantParams = require(DataHydration.Flags.FFlagFriendsRequestsRemoveRedundantParams)
local fetch = HttpClient.fetch
local asPromise = HttpClient.asPromise

return function(a1, a2, a3)
    -- Line: 20
    -- upvalues: UrlBuilder (val), Http (val), FFlagFriendsRequestsRemoveRedundantParams (val)
    -- upvalues: FFlagAddFriendsSessionId (val), fetch (val), asPromise (val)
    -- types: a1: string?, a2: number?, a3: string?
    return asPromise(
        (fetch({
            method = "GET",
            analyticsKey = "friends.get-friend-requests",
            url = UrlBuilder.UrlBuilder.addQueryString(
                ("%*/my/friends/requests"):format(Http.Url.FRIEND_URL),
                {
                    uprankUnseen = "true",
                    sortOrder = if not FFlagFriendsRequestsRemoveRedundantParams then "Desc" else nil,
                    fetchMutualFriends = if not FFlagFriendsRequestsRemoveRedundantParams then "true" else nil,
                    limit = a2,
                    cursor = a1,
                    sessionId = if not FFlagAddFriendsSessionId then nil else a3,
                }
            ),
            decode = function(a1) -- Line: 38
                return a1
            end,
        }))
    )
end