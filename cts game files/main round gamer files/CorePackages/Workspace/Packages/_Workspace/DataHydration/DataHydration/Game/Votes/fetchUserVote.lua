-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Game.Votes.fetchUserVote
-- Decompile time: 1.69 ms

local Parent = script:FindFirstAncestor("DataHydration").Parent
local Http = require(Parent.Http)
local HttpRequest = require(Parent.HttpRequest)
local UrlBuilder = (require(Parent.UrlBuilder)).UrlBuilder
local Url = Http.Url

return function(a1) -- Line: 12; upvalues: UrlBuilder (val), Url (val), HttpRequest (val); types: a1: string
    return HttpRequest.config({
        requestFunction = function(a1, a2, a3) -- Line: 21; upvalues: HttpRequest (upval); types: a1: string, a2: string
            return HttpRequest.requestFunctions.HttpRbxApi(a1, a2, a3)
        end,
    })(
        UrlBuilder.new({path = "v1/games/{universeId}/votes/user", base = Url.GAME_URL})({universeId = a1}),
        "GET"
    )
end