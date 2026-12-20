-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Inspiration.getBuildInspirationSeeMorePageUrl
-- Decompile time: 0.93 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Url = (require(Parent.Http)).Url
local u17 = (require(Parent.UrlBuilder)).UrlBuilder.new({path = "landing-page-api/spotlight-collection", base = Url.APIS_URL})

return function() -- Line: 12; upvalues: u17 (val)
    return u17()
end