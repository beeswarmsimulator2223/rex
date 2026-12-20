-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.Pages.RespawnConfirmation
-- Decompile time: 1.82 ms

local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")
local Service = require(Chrome.Service)
local CommonIcon = require(Chrome.Integrations.CommonIcon)
local Chrome_2 = require(CorePackages.Workspace.Packages.Chrome)
local SideSheetOpenBehavior = Chrome_2.Enums.SideSheetOpenBehavior
local SideSheetPlacement = Chrome_2.Enums.SideSheetPlacement
local FFlagKeepSideSheetOpenBesideMenu = (require(CorePackages.Workspace.Packages.SharedFlags)).FFlagKeepSideSheetOpenBesideMenu
local InGameMenuIntegrationUtils = require(script.Parent.InGameMenuIntegrationUtils)
local Enums_3 = (require(CorePackages.Workspace.Packages.InExperienceSideSheet)).Enums
local ResetCharacterPage = InGameMenuIntegrationUtils.createPageOpenSignal("ResetCharacterPage")

return Service:register({
    label = "CoreScripts.InGameMenu.QuickActions.Respawn",
    initialAvailability = Service.AvailabilitySignal.Available,
    id = Enums_3.ActionBinding.Respawn,
    sideSheetPlacement = SideSheetPlacement.SessionAction,
    sideSheetOpenBehavior = if not FFlagKeepSideSheetOpenBesideMenu then nil else SideSheetOpenBehavior.CloseSheet,
    activated = function(a1) -- Line: 26; upvalues: InGameMenuIntegrationUtils (val), ResetCharacterPage (val)
        InGameMenuIntegrationUtils.toggleIGMPage("ResetCharacterPage", ResetCharacterPage:get())
    end,
    isActivated = ResetCharacterPage,
    components = {
        Icon = function(a1) -- Line: 31; upvalues: CommonIcon (val), ResetCharacterPage (val)
            return CommonIcon("icons/actions/respawn", nil, ResetCharacterPage)
        end,
    },
})