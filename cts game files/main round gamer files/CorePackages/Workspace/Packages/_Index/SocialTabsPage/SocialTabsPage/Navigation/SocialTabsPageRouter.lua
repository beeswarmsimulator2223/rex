-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialTabsPage.SocialTabsPage.Navigation.SocialTabsPageRouter
-- Decompile time: 0.97 ms

local v1
local SocialTabsPage = script:FindFirstAncestor("SocialTabsPage")
local v2 = {}

for i, j in (require(SocialTabsPage.Common.TabConfig)).routeOrder do
    v1 = {}
    v1[j.id] = {getScreen = j.getScreen}

    table.insert(v2, v1)
end

return v2