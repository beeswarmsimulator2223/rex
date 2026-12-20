-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Friends.Requests.RequestFriendshipFromContactId
-- Decompile time: 1.64 ms

local HttpService = game:GetService("HttpService")
local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local Url = require(Parent.Http).Url
local Friends = DataHydration.Friends
local myHttpRequest = require(Friends.Networking.myHttpRequest)
local normalizeFriendRequestError = require(Friends.Networking.normalizeFriendRequestError)

return function(a1, a2)
    -- Line: 18
    -- upvalues: myHttpRequest (val), Url (val), HttpService (val), normalizeFriendRequestError (val)
    return (((if not a2 then myHttpRequest else a2)(
        string.format("%s/contacts/%s/request-friendship", Url.FRIEND_URL, (tostring(a1))),
        "POST",
        {postBody = HttpService:JSONEncode({})}
    )):andThen(function() -- Line: 22
        return nil
    end)):catch(function(a1) -- Line: 25; upvalues: normalizeFriendRequestError (upval)
        error(normalizeFriendRequestError(a1))
    end)
end