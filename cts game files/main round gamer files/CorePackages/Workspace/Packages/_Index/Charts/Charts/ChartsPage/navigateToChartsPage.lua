-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Charts.Charts.ChartsPage.navigateToChartsPage
-- Decompile time: 1.01 ms

local Charts = script:FindFirstAncestor("Charts")
local Parent = Charts.Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local SduiSurfaceLoadTimeTracker = (require(Parent.SduiSharedUtilities)).SduiSurfaceLoadTimeTracker
local fetchChartsPage = require(Charts.ChartsPage.fetchChartsPage)
local ChartsConstants = require(Charts.ChartsPage.ChartsConstants)

return function(a1)
    -- Line: 10
    -- upvalues: SduiSurfaceLoadTimeTracker (val), ChartsConstants (val), fetchChartsPage (val), AppPage (val)
    local v1 = SduiSurfaceLoadTimeTracker.createLoadTimerWithSurfaceLoadTime(
        ChartsConstants.ConfigKey,
        {eventName = ChartsConstants.SurfaceLoadTimeEventName, metadata = {page = "navigate"}}
    )
    v1.start("navigate")
    fetchChartsPage(v1)

    a1.navigate(
        AppPage.Games,
        {pageTimer = v1}
    )
end