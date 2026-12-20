-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.Pages.LeaveConfirmation
-- Decompile time: 2.31 ms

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
local LeaveGamePage = InGameMenuIntegrationUtils.createPageOpenSignal("LeaveGamePage")

return Service:register({
    label = "CoreScripts.InGameMenu.LeaveGame",
    initialAvailability = Service.AvailabilitySignal.Available,
    id = Enums_3.ActionBinding.Leave,
    sideSheetPlacement = SideSheetPlacement.SessionAction,
    sideSheetOpenBehavior = if not FFlagKeepSideSheetOpenBesideMenu then nil else SideSheetOpenBehavior.CloseSheet,
    activated = function(a1) -- Line: 26; upvalues: InGameMenuIntegrationUtils (val), LeaveGamePage (val)
        InGameMenuIntegrationUtils.toggleIGMPage("LeaveGamePage", LeaveGamePage:get())
    end,
    isActivated = LeaveGamePage,
    components = {
        Icon = function(a1) -- Line: 31; upvalues: CommonIcon (val), LeaveGamePage (val)
            return CommonIcon("icons/actions/leave", nil, LeaveGamePage)
        end,
    },
})