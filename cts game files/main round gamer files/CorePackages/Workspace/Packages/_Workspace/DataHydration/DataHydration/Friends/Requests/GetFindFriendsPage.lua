-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Friends.Requests.GetFindFriendsPage
-- Decompile time: 3.91 ms

local HttpService = game:GetService("HttpService")
local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local Promise = require(Parent.Promise)
local Url = require(Parent.Http).Url
local FFlagFriendsSignalMigrationTelemetry = (require(Parent.SharedFlags)).FFlagFriendsSignalMigrationTelemetry
local FFlagFriendsSkipInvalidUserIdFetches = require(DataHydration.Flags.FFlagFriendsSkipInvalidUserIdFetches)
local Friends = DataHydration.Friends
local isInvalidUserId = require(Friends.isInvalidUserId)
local myHttpRequest = require(Friends.Networking.myHttpRequest)
local FriendsRequestTelemetry = require(script.Parent.FriendsRequestTelemetry)

local function collectFriendIdsFromResponse(a1) -- Line: 35; types: a1: table?
    local v1 = {}

    for i, j in a1 and a1.PageItems or {} do
        if j.id ~= nil then
            table.insert(v1, (tostring(j.id)))
        end
    end

    return v1
end

return function(a1, a2)
    -- Line: 45
    -- upvalues: FFlagFriendsSkipInvalidUserIdFetches (val), isInvalidUserId (val), Promise (val), Url (val)
    -- upvalues: HttpService (val), FFlagFriendsSignalMigrationTelemetry (val), FriendsRequestTelemetry (val)
    -- upvalues: myHttpRequest (val), collectFriendIdsFromResponse (val)
    -- types: a2: table
    local cursor, limit, sort, u53, v1

    if FFlagFriendsSkipInvalidUserIdFetches then
        if isInvalidUserId(a1) then
            return Promise.reject((("GetFindFriendsPage called with invalid userId: %*"):format(a1)))
        end

        limit = a2.limit
        v1 = string.format("%s/users/%s/friends/find?limit=%d", Url.FRIEND_URL, tostring(a1), limit)
        cursor = a2.cursor

        if cursor and cursor ~= "" then
            v1 = string.format("%s&cursor=%s", v1, HttpService:UrlEncode(cursor))
        end

        sort = a2.sort

        if sort ~= nil then
            v1 = string.format("%s&userSort=%d", v1, sort)
        end

        u53 = if not FFlagFriendsSignalMigrationTelemetry then
            nil
        else
            FriendsRequestTelemetry.generateRequestId()

        return (myHttpRequest(v1, "GET", if not FFlagFriendsSignalMigrationTelemetry then nil else FriendsRequestTelemetry.getRequestOptions(u53))):andThen(function(a1)
            -- Line: 77
            -- upvalues: FFlagFriendsSignalMigrationTelemetry (upval), u53 (val), FriendsRequestTelemetry (upval)
            -- upvalues: collectFriendIdsFromResponse (upval)
            local responseBody = if not a1 then nil else a1.responseBody

            if FFlagFriendsSignalMigrationTelemetry and u53 and responseBody then
                FriendsRequestTelemetry.emitFindFriendsResponse(u53, (collectFriendIdsFromResponse(responseBody)))
            end

            return responseBody
        end)
    end

    if a1 ~= nil and tostring(a1) ~= "" then
        limit = a2.limit
        v1 = string.format("%s/users/%s/friends/find?limit=%d", Url.FRIEND_URL, tostring(a1), limit)
        cursor = a2.cursor

        if cursor and cursor ~= "" then
            v1 = string.format("%s&cursor=%s", v1, HttpService:UrlEncode(cursor))
        end

        sort = a2.sort

        if sort ~= nil then
            v1 = string.format("%s&userSort=%d", v1, sort)
        end

        u53 = if not FFlagFriendsSignalMigrationTelemetry then
            nil
        else
            FriendsRequestTelemetry.generateRequestId()

        return (myHttpRequest(v1, "GET", if not FFlagFriendsSignalMigrationTelemetry then nil else FriendsRequestTelemetry.getRequestOptions(u53))):andThen(function(a1)
            -- Line: 77
            -- upvalues: FFlagFriendsSignalMigrationTelemetry (upval), u53 (val), FriendsRequestTelemetry (upval)
            -- upvalues: collectFriendIdsFromResponse (upval)
            local responseBody = if not a1 then nil else a1.responseBody

            if FFlagFriendsSignalMigrationTelemetry and u53 and responseBody then
                FriendsRequestTelemetry.emitFindFriendsResponse(u53, (collectFriendIdsFromResponse(responseBody)))
            end

            return responseBody
        end)
    end

    return Promise.reject("GetFindFriendsPage called with nil userId")
end