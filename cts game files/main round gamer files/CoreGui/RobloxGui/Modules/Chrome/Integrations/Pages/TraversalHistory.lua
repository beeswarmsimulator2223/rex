-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.Pages.TraversalHistory
-- Decompile time: 1.99 ms

local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")
local Service = require(Chrome.Service)
local CommonIcon = require(Chrome.Integrations.CommonIcon)
local Chrome_2 = require(CorePackages.Workspace.Packages.Chrome)
local SideSheetOpenBehavior = Chrome_2.Enums.SideSheetOpenBehavior
local SideSheetPlacement = Chrome_2.Enums.SideSheetPlacement
local FFlagKeepSideSheetOpenBesideMenu = (require(CorePackages.Workspace.Packages.SharedFlags)).FFlagKeepSideSheetOpenBesideMenu
local InGameMenuIntegrationUtils = require(script.Parent.InGameMenuIntegrationUtils)
local TraversalHistoryPage = InGameMenuIntegrationUtils.createPageOpenSignal("TraversalHistoryPage")

return Service:register({
    id = "traversal_history",
    label = "CoreScripts.TopBar.Traversal.History",
    initialAvailability = Service.AvailabilitySignal.Available,
    sideSheetPlacement = SideSheetPlacement.BelowFold,
    sideSheetOpenBehavior = if not FFlagKeepSideSheetOpenBesideMenu then nil else SideSheetOpenBehavior.MenuBesideSheet,
    activated = function(a1) -- Line: 22; upvalues: InGameMenuIntegrationUtils (val), TraversalHistoryPage (val)
        InGameMenuIntegrationUtils.toggleIGMPage("TraversalHistoryPage", TraversalHistoryPage:get())
    end,
    isActivated = TraversalHistoryPage,
    components = {
        Icon = function(a1) -- Line: 27; upvalues: CommonIcon (val), TraversalHistoryPage (val)
            return CommonIcon("Clock", nil, TraversalHistoryPage)
        end,
    },
})