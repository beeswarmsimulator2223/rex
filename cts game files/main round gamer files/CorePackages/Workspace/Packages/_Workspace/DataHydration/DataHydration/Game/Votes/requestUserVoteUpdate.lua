-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Game.Votes.requestUserVoteUpdate
-- Decompile time: 1.78 ms

local Parent = script:FindFirstAncestor("DataHydration").Parent
local Http = require(Parent.Http)
local HttpRequest = require(Parent.HttpRequest)
local HttpService = game:GetService("HttpService")
local UrlBuilder = (require(Parent.UrlBuilder)).UrlBuilder
local Url = Http.Url

return function(a1, a2)
    -- Line: 13
    -- upvalues: UrlBuilder (val), Url (val), HttpRequest (val), HttpService (val)
    -- types: a1: string, a2: boolean?
    return HttpRequest.config({
        requestFunction = function(a1, a2, a3) -- Line: 22; upvalues: HttpRequest (upval); types: a1: string, a2: string
            return HttpRequest.requestFunctions.RequestInternal(a1, a2, a3)
        end,
    })(
        UrlBuilder.new({path = "v1/games/{universeId}/user-votes", base = Url.GAME_URL})({universeId = a1}),
        "PATCH",
        {postBody = HttpService:JSONEncode({vote = if a2 ~= nil then a2 else "null"})}
    )
end