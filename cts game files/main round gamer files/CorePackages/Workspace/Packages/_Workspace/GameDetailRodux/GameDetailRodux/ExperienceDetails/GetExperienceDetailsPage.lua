-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameDetailRodux.GameDetailRodux.ExperienceDetails.GetExperienceDetailsPage
-- Decompile time: 1.78 ms

local Parent = script:FindFirstAncestor("GameDetailRodux").Parent
local Url = (require(Parent.Http)).Url
local u18 = (require(Parent.UrlBuilder)).UrlBuilder.new({
    path = "experience-details-api/v1/get-experience-details",
    base = Url.APIS_URL,
    query = {universeId = "{universeId}"},
})

return function(a1, a2) -- Line: 23; upvalues: u18 (val)
    assert(type(a2) == "string", "GetExperienceDetailsPage request expects universeId to be a string")
    return a1(
        u18({universeId = a2}),
        "GET"
    )
end