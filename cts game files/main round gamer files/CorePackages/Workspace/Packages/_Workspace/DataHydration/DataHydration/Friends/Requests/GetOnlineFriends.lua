-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Friends.Requests.GetOnlineFriends
-- Decompile time: 3.39 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local Promise = require(Parent.Promise)
local Url = require(Parent.Http).Url
local FFlagFriendsSignalMigrationTelemetry = require(Parent.SharedFlags).FFlagFriendsSignalMigrationTelemetry
local FFlagFriendsSkipInvalidUserIdFetches = require(DataHydration.Flags.FFlagFriendsSkipInvalidUserIdFetches)
local Friends = DataHydration.Friends
local isInvalidUserId = require(Friends.isInvalidUserId)
local myHttpRequest = require(Friends.Networking.myHttpRequest)
local FriendsRequestTelemetry = require(script.Parent.FriendsRequestTelemetry)

local function collectFriendIdsFromResponse(a1) -- Line: 35; types: a1: table?
    local v1 = {}

    for i, j in a1 and a1.data or {} do
        if j.id ~= nil then
            table.insert(v1, (tostring(j.id)))
        end
    end

    return v1
end

return function(a1, a2)
    -- Line: 45
    -- upvalues: FFlagFriendsSkipInvalidUserIdFetches (val), isInvalidUserId (val), Promise (val)
    -- upvalues: FFlagFriendsSignalMigrationTelemetry (val), FriendsRequestTelemetry (val), Url (val)
    -- upvalues: myHttpRequest (val), collectFriendIdsFromResponse (val)
    -- types: a2: boolean?
    local u23

    if FFlagFriendsSkipInvalidUserIdFetches then
        if isInvalidUserId(a1) then
            return Promise.reject((("GetOnlineFriends called with invalid userId: %*"):format(a1)))
        end

        u23 = if not FFlagFriendsSignalMigrationTelemetry then
            nil
        else
            FriendsRequestTelemetry.generateRequestId(a2)

        return (myHttpRequest(string.format("%s/users/%s/friends/online", Url.FRIEND_URL, (tostring(a1))), "GET", if not FFlagFriendsSignalMigrationTelemetry then nil else FriendsRequestTelemetry.getRequestOptions(u23))):andThen(function(a1)
            -- Line: 64
            -- upvalues: FFlagFriendsSignalMigrationTelemetry (upval), u23 (val), FriendsRequestTelemetry (upval)
            -- upvalues: collectFriendIdsFromResponse (upval)
            local responseBody = if not a1 then nil else a1.responseBody

            if FFlagFriendsSignalMigrationTelemetry and u23 and responseBody then
                FriendsRequestTelemetry.emitGetAllOnlineFriendsResponse(u23, (collectFriendIdsFromResponse(responseBody)))
            end

            return responseBody
        end)
    end

    if a1 ~= nil and tostring(a1) ~= "" then
        u23 = if not FFlagFriendsSignalMigrationTelemetry then
            nil
        else
            FriendsRequestTelemetry.generateRequestId(a2)
        return (myHttpRequest(string.format("%s/users/%s/friends/online", Url.FRIEND_URL, (tostring(a1))), "GET", if not FFlagFriendsSignalMigrationTelemetry then nil else FriendsRequestTelemetry.getRequestOptions(u23))):andThen(function(a1)
            -- Line: 64
            -- upvalues: FFlagFriendsSignalMigrationTelemetry (upval), u23 (val), FriendsRequestTelemetry (upval)
            -- upvalues: collectFriendIdsFromResponse (upval)
            local responseBody = if not a1 then nil else a1.responseBody

            if FFlagFriendsSignalMigrationTelemetry and u23 and responseBody then
                FriendsRequestTelemetry.emitGetAllOnlineFriendsResponse(u23, (collectFriendIdsFromResponse(responseBody)))
            end

            return responseBody
        end)
    end

    return Promise.reject("GetOnlineFriends called with nil userId")
end