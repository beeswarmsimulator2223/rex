-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Charts.Charts.ChartsSortDetailPage.getChartsSortDetailPostUrl
-- Decompile time: 0.48 ms

local Parent = script:FindFirstAncestor("Charts").Parent
local u17 = (require(Parent.UrlBuilder)).UrlBuilder.new({
    path = "charts-api/v1/charts-sort-detail",
    base = (require(Parent.Http)).Url.APIS_URL,
})

return function() -- Line: 15; upvalues: u17 (val)
    return u17()
end