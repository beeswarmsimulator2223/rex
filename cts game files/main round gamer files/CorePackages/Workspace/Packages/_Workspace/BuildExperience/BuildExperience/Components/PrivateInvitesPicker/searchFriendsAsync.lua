-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.PrivateInvitesPicker.searchFriendsAsync
-- Decompile time: 2.21 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local HttpClient = require(Parent.HttpClient)
local Promise = require(Parent.Promise)
local UrlBase = (require(Parent.UrlBuilder)).UrlBase
local fetch = HttpClient.fetch
local asPromise = HttpClient.asPromise

return function(a1, a2, a3, a4)
    -- Line: 39
    -- upvalues: Players (val), Promise (val), UrlBase (val), HttpService (val), fetch (val), asPromise (val)
    -- types: a1: string, a2: string?, a3: number?, a4: number?
    local UserId = a4

    if UserId == nil then
        local LocalPlayer = Players.LocalPlayer

        if LocalPlayer == nil then
            return Promise.reject("searchFriendsAsync: no local player")
        end

        UserId = LocalPlayer.UserId
    end

    local v1 = string.format("%s/users/%d/friends/search?query=%s&limit=%d", UrlBase.FRIENDS, UserId, HttpService:UrlEncode(a1), a3 or 20)

    if a2 ~= nil and a2 ~= "" then
        v1 = string.format("%s&cursor=%s", v1, HttpService:UrlEncode(a2))
    end

    return asPromise(
        (fetch({
            method = "GET",
            analyticsKey = "build-experience.friends-search",
            url = v1,
            decode = function(a1) -- Line: 64
                return a1
            end,
        }))
    ):andThen(function(a1) -- Line: 69; types: a1: table?
        local v1
        local v2 = {}
        local PageItems = a1 and a1.PageItems or {}
        local v3 = nil
        local v4 = nil

        for i, j in PageItems, v3, v4 do
            v1 = if j.id == nil then nil else tonumber(j.id)

            if v1 ~= nil then
                table.insert(v2, v1)
            end
        end

        local NextCursor = a1 and a1.NextCursor

        if NextCursor == "" then
            NextCursor = nil
        end

        return {ids = v2, nextCursor = NextCursor}
    end)
end