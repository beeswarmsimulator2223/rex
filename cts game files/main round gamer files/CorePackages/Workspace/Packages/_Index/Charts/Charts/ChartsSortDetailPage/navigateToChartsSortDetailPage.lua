-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Charts.Charts.ChartsSortDetailPage.navigateToChartsSortDetailPage
-- Decompile time: 1.91 ms

local Charts = script:FindFirstAncestor("Charts")
local Parent = Charts.Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local SduiSurfaceLoadTimeTracker = SduiSharedUtilities.SduiSurfaceLoadTimeTracker
local getSduiClientPageScope = SduiSharedUtilities.getSduiClientPageScope
local ChartsConstants = require(Charts.ChartsPage.ChartsConstants)
local ChartsPageScopeFields = require(Charts.ChartsPage.ChartsPageScopeFields)
local ChartsSortDetailConstants = require(Charts.ChartsSortDetailPage.ChartsSortDetailConstants)
local fetchChartsSortDetail = require(Charts.ChartsSortDetailPage.fetchChartsSortDetail)
local getChartsSortDetailPageKey = require(Charts.ChartsSortDetailPage.getChartsSortDetailPageKey)

return function(a1, a2)
    -- Line: 14
    -- upvalues: getSduiClientPageScope (val), ChartsConstants (val), ChartsPageScopeFields (val)
    -- upvalues: getChartsSortDetailPageKey (val), SduiSurfaceLoadTimeTracker (val), ChartsSortDetailConstants (val)
    -- upvalues: fetchChartsSortDetail (val), AppPage (val)
    -- types: a2: table
    local v1 = SduiSurfaceLoadTimeTracker.createLoadTimerWithSurfaceLoadTime(
        getChartsSortDetailPageKey(a2.sortId, nil, (getSduiClientPageScope(ChartsConstants.ConfigKey).get(ChartsPageScopeFields.FilterSelections))),
        {
            eventName = ChartsSortDetailConstants.SurfaceLoadTimeEventName,
            metadata = {page = "navigate"},
        }
    )
    v1.start("navigate")
    fetchChartsSortDetail(a2.sortId, v1)

    a1.navigate(
        AppPage.GamesList,
        {
            detail = a2.sortId,
            extraProps = {pageContext = a2.pageContext, pageTimer = v1},
        }
    )
end