-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SearchResults.SearchResults.SduiSearchResultsPage.getSearchResultsPageUrl
-- Decompile time: 1.14 ms

local Parent = script:FindFirstAncestor("SearchResults").Parent
local Url = (require(Parent.Http)).Url
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local AddSystemInfoToArgs = require(Parent.DiscoveryUtils).AddSystemInfoToArgs
local u21 = UrlBuilder.new({path = "search-api/v1/search-results-page-stream", base = Url.APIS_URL})

return function(a1, a2, a3)
    -- Line: 22
    -- upvalues: AddSystemInfoToArgs (val), UrlBuilder (val), u21 (val)
    -- types: a1: string, a2: string, a3: string
    local v1 = {searchQuery = a1, sessionId = a2, globalSessionId = a3}
    AddSystemInfoToArgs(v1)

    return UrlBuilder.addQueryString(u21(), v1)
end