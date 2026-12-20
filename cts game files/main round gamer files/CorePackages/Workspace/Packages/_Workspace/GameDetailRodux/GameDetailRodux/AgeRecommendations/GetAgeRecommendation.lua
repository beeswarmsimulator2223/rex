-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameDetailRodux.GameDetailRodux.AgeRecommendations.GetAgeRecommendation
-- Decompile time: 1.63 ms

local Parent = script:FindFirstAncestor("GameDetailRodux").Parent
local Url = (require(Parent.Http)).Url
local UrlBuilder_3 = (require(Parent.UrlBuilder)).UrlBuilder
local HttpService = game:GetService("HttpService")
local u22 = UrlBuilder_3.new({
    path = "experience-guidelines-api/experience-guidelines/get-age-recommendation",
    base = Url.APIS_URL,
})

return function(a1, a2) -- Line: 29; upvalues: u22 (val), HttpService (val); types: a2: string
    return a1(
        u22(),
        "POST",
        {postBody = HttpService:JSONEncode({universeId = a2})}
    )
end