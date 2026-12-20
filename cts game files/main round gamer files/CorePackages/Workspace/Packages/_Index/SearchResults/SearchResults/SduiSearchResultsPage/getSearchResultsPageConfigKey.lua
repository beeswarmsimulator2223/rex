-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SearchResults.SearchResults.SduiSearchResultsPage.getSearchResultsPageConfigKey
-- Decompile time: 1.06 ms

local Parent = (script:FindFirstAncestor("SearchResults")).Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage

return function(a1) -- Line: 6; upvalues: AppPage (val); types: a1: string
    return AppPage.SearchPage .. "-" .. a1
end