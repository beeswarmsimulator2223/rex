-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.Pages.Settings
-- Decompile time: 2.21 ms

local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")
local Service = require(Chrome.Service)
local CommonIcon = require(Chrome.Integrations.CommonIcon)
local Chrome_2 = require(CorePackages.Workspace.Packages.Chrome)
local SideSheetOpenBehavior = Chrome_2.Enums.SideSheetOpenBehavior
local SideSheetPlacement = Chrome_2.Enums.SideSheetPlacement
local FFlagKeepSideSheetOpenBesideMenu = (require(CorePackages.Workspace.Packages.SharedFlags)).FFlagKeepSideSheetOpenBesideMenu
local InGameMenuIntegrationUtils = require(script.Parent.InGameMenuIntegrationUtils)
local GameSettingsPage = InGameMenuIntegrationUtils.createPageOpenSignal("GameSettingsPage")

return Service:register({
    id = "settings",
    label = "CoreScripts.InGameMenu.PageTitle.GameSettings",
    initialAvailability = Service.AvailabilitySignal.Available,
    sideSheetPlacement = SideSheetPlacement.AboveFold,
    sideSheetOpenBehavior = if not FFlagKeepSideSheetOpenBesideMenu then nil else SideSheetOpenBehavior.MenuBesideSheet,
    activated = function(a1) -- Line: 23; upvalues: InGameMenuIntegrationUtils (val), GameSettingsPage (val)
        InGameMenuIntegrationUtils.toggleIGMPage("GameSettingsPage", GameSettingsPage:get())
    end,
    isActivated = GameSettingsPage,
    components = {
        Icon = function(a1) -- Line: 28; upvalues: CommonIcon (val), GameSettingsPage (val)
            return CommonIcon("icons/common/settings", "icons/common/settingsOn", GameSettingsPage)
        end,
    },
})