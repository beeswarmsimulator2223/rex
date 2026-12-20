-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Game.GameMedia.fetchGameMedia
-- Decompile time: 1.50 ms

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
        UrlBuilder.new({path = "v2/games/{universeId}/media", base = Url.GAME_URL})({universeId = a1}),
        "GET"
    )
end