-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Friends.Requests.DeclineFriendRequestFromUserId
-- Decompile time: 1.09 ms

local HttpService = game:GetService("HttpService")
local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local Url = require(Parent.Http).Url
local Friends = DataHydration.Friends
local myHttpRequest = require(Friends.Networking.myHttpRequest)
local normalizeFriendRequestError = require(Friends.Networking.normalizeFriendRequestError)

return function(a1)
    -- Line: 17
    -- upvalues: Url (val), myHttpRequest (val), HttpService (val), normalizeFriendRequestError (val)
    return ((myHttpRequest(
        string.format("%s/users/%s/decline-friend-request", Url.FRIEND_URL, (tostring(a1))),
        "POST",
        {postBody = HttpService:JSONEncode({})}
    )):andThen(function() -- Line: 20
        return nil
    end)):catch(function(a1) -- Line: 23; upvalues: normalizeFriendRequestError (upval)
        error(normalizeFriendRequestError(a1))
    end)
end