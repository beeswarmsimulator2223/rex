-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SearchResults.SearchResults.SduiSearchResultsPage.navigateToSearchResults
-- Decompile time: 1.28 ms

local Parent = script:FindFirstAncestor("SearchResults").Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local SduiLoadTimer = (require(Parent.SduiSharedUtilities)).SduiLoadTimer
local fetchSearchResultsPageIfNeeded = require(script.Parent.fetchSearchResultsPageIfNeeded)

return function(a1, a2, a3, a4)
    -- Line: 25
    -- upvalues: SduiLoadTimer (val), AppPage (val), fetchSearchResultsPageIfNeeded (val)
    -- types: a1: string, a2: string, a3: string, a4: function
    if a1 ~= nil and a1 ~= "" then
        local v1 = SduiLoadTimer.createLoadTimer(AppPage.SearchPage)
        v1.start("navigate")
        fetchSearchResultsPageIfNeeded(a1, a2, a3, v1)
    end

    a4()
end