-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Moderation.deleteMoment
-- Decompile time: 1.72 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local Http = require(Parent.Http)
local HttpClient = require(Parent.HttpClient)
local Promise = require(Parent.Promise)
local u18 = Http.Url.APIS_URL .. "content-captures-api/v2/moments/"

return function(a1, a2) -- Line: 13; upvalues: Promise (val), HttpClient (val), u18 (val); types: a1: string?
    if a1 ~= nil and a1 ~= "" then
        return HttpClient.asPromise(
            HttpClient.fetch({
                method = "DELETE",
                analyticsKey = "moments.delete-moment",
                url = u18 .. "by-feed-item/" .. a1,
                network = a2,
                decode = function(a1) -- Line: 24
                    return {ok = true}
                end,
            })
        )
    end

    return Promise.reject("feedItemId is required to delete a Moment")
end