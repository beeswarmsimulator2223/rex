-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Game.AgeRecommendations.fetchAgeRecommendation
-- Decompile time: 2.08 ms

local Parent = script:FindFirstAncestor("DataHydration").Parent
local Http = require(Parent.Http)
local HttpRequest = require(Parent.HttpRequest)
local HttpService = game:GetService("HttpService")
local u27 = (require(Parent.UrlBuilder)).UrlBuilder.new({
    path = "experience-guidelines-api/experience-guidelines/get-age-recommendation",
    base = Http.Url.APIS_URL,
})()

return function(a1) -- Line: 20; upvalues: HttpService (val), HttpRequest (val), u27 (val); types: a1: string
    return HttpRequest.config({
        requestFunction = function(a1, a2, a3) -- Line: 23; upvalues: HttpRequest (upval); types: a1: string, a2: string
            return HttpRequest.requestFunctions.HttpRbxApi(a1, a2, a3)
        end,
    })(
        u27,
        "POST",
        {postBody = HttpService:JSONEncode({universeId = a1})}
    )
end