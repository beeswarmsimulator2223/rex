-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Inspiration.getBuildInspirationPageUrl
-- Decompile time: 1.44 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Url = (require(Parent.Http)).Url
local u17 = (require(Parent.UrlBuilder)).UrlBuilder.new({path = "landing-page-api/v1/build-page", base = Url.APIS_URL})

return function() -- Line: 12; upvalues: u17 (val)
    return u17()
end