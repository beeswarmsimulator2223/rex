-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Home.Home.refreshHomePage
-- Decompile time: 0.82 ms

local Home = script:FindFirstAncestor("Home")
local Parent = Home.Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local fetchHomePage = require(Home.fetchHomePage)
local GetSiteMessageStore = require(Parent.SiteMessageStore).GetSiteMessageStore

return function(a1, a2, a3)
    -- Line: 11
    -- upvalues: GetSiteMessageStore (val), SduiSharedUtilities (val), AppPage (val), fetchHomePage (val)
    -- types: a1: string?, a2: table?, a3: boolean?
    if a3 ~= false then
        GetSiteMessageStore(false).refreshSiteAlertInfo()
    end

    local u13 = SduiSharedUtilities.SduiLoadTimer.createLoadTimer(AppPage.Home)
    u13.start("refresh")

    local v1 = fetchHomePage(
        u13,
        {forceRefresh = true, requestIntent = a1, contextualFeatures = a2}
    )

    if not v1 then
        return nil
    end

    return v1:finally(function() -- Line: 30; upvalues: u13 (val)
        u13.logRefreshComplete()
    end)
end