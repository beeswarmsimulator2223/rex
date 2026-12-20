-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.Pages.People
-- Decompile time: 2.34 ms

local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")
local Service = require(Chrome.Service)
local CommonIcon = require(Chrome.Integrations.CommonIcon)
local Chrome_2 = require(CorePackages.Workspace.Packages.Chrome)
local SideSheetOpenBehavior = Chrome_2.Enums.SideSheetOpenBehavior
local SideSheetPlacement = Chrome_2.Enums.SideSheetPlacement
local FFlagKeepSideSheetOpenBesideMenu = (require(CorePackages.Workspace.Packages.SharedFlags)).FFlagKeepSideSheetOpenBesideMenu
local InGameMenuIntegrationUtils = require(script.Parent.InGameMenuIntegrationUtils)
local IntegrationIds = (require(CorePackages.Workspace.Packages.InExperienceSideSheet)).Constants.IntegrationIds
local PlayersPage = InGameMenuIntegrationUtils.createPageOpenSignal("PlayersPage")

return Service:register({
    label = "CoreScripts.InGameMenu.PageTitle.Players",
    initialAvailability = Service.AvailabilitySignal.Available,
    id = IntegrationIds.People,
    sideSheetPlacement = SideSheetPlacement.AboveFold,
    sideSheetOpenBehavior = if not FFlagKeepSideSheetOpenBesideMenu then nil else SideSheetOpenBehavior.MenuBesideSheet,
    activated = function(a1) -- Line: 26; upvalues: InGameMenuIntegrationUtils (val), PlayersPage (val)
        InGameMenuIntegrationUtils.toggleIGMPage("PlayersPage", PlayersPage:get())
    end,
    isActivated = PlayersPage,
    components = {
        Icon = function(a1) -- Line: 31; upvalues: CommonIcon (val), PlayersPage (val)
            return CommonIcon("icons/menu/friends", "icons/menu/friendsOn", PlayersPage)
        end,
    },
})