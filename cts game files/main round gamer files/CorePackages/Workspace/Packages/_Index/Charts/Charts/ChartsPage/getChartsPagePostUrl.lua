-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Charts.Charts.ChartsPage.getChartsPagePostUrl
-- Decompile time: 0.47 ms

local Parent = script:FindFirstAncestor("Charts").Parent
local u17 = (require(Parent.UrlBuilder)).UrlBuilder.new({path = "charts-api/v1/charts-page", base = (require(Parent.Http)).Url.APIS_URL})

return function() -- Line: 15; upvalues: u17 (val)
    return u17()
end