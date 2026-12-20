-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppNavBar.AppNavBar.Constants
-- Decompile time: 1.46 ms

local Parent = script.Parent.Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local SharedFlags = require(Parent.SharedFlags)
local FFlagAppIaHomeSubTab = SharedFlags.FFlagAppIaHomeSubTab
local FFlagAppIaHomeCampaignSubTab = SharedFlags.FFlagAppIaHomeCampaignSubTab
local FFlagEnableIsChartsInSubTab = SharedFlags.FFlagEnableIsChartsInSubTab
local FlyoutSidePanelIXP = require(Parent.SharedExperimentDefinition).FlyoutSidePanelIXP
local v1 = {
    STUDIO_CTA_EVENT_CONTEXT = "StudioCTA",
    STUDIO_CTA_EVENT_NAME_OPEN = "OpenStudioCreatePage",
    STUDIO_CTA_EVENT_NAME_MOUNT = "MountStudioButton",
    HOME_CONTAINER_SUB_TAB_PAGES = if not FFlagAppIaHomeSubTab then nil else {AppPage.Home, AppPage.Games},
}

if FFlagEnableIsChartsInSubTab and FFlagAppIaHomeSubTab and not FlyoutSidePanelIXP.isChartsInSubTab() then
    table.remove(v1.HOME_CONTAINER_SUB_TAB_PAGES, 2)
end

if FFlagAppIaHomeCampaignSubTab and FFlagAppIaHomeSubTab then
    table.insert(v1.HOME_CONTAINER_SUB_TAB_PAGES, AppPage.Campaign)
end

return v1