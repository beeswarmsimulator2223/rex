-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Home.Home.getHomePageUrl
-- Decompile time: 0.73 ms

local Home = script:FindFirstAncestor("Home")
local Parent = Home.Parent
local u21 = (require(Parent.UrlBuilder)).UrlBuilder.new({
    base = (require(Parent.Http)).Url.APIS_URL,
    path = (require(Home.HomeConstants)).ApiName,
})

return function() -- Line: 13; upvalues: u21 (val)
    return u21()
end