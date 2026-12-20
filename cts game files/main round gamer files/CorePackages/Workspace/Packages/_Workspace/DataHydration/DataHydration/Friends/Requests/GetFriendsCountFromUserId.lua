-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Friends.Requests.GetFriendsCountFromUserId
-- Decompile time: 0.75 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local Promise = require(Parent.Promise)
local Url = require(Parent.Http).Url
local Friends = DataHydration.Friends
local myHttpRequest = require(Friends.Networking.myHttpRequest)

return function(a1) -- Line: 20; upvalues: Promise (val), Url (val), myHttpRequest (val)
    if a1 ~= nil and tostring(a1) ~= "" then
        return (myHttpRequest(string.format("%s/users/%s/friends/count", Url.FRIEND_URL, (tostring(a1))), "GET")):andThen(function(a1)
            -- Line: 27
            if a1 then
                return a1.responseBody
            end

            return nil
        end)
    end

    return Promise.reject("GetFriendsCountFromUserId called with nil userId")
end