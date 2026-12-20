-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.Pages.Help
-- Decompile time: 1.72 ms

local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")
local Service = require(Chrome.Service)
local CommonIcon = require(Chrome.Integrations.CommonIcon)
local Chrome_2 = require(CorePackages.Workspace.Packages.Chrome)
local SideSheetOpenBehavior = Chrome_2.Enums.SideSheetOpenBehavior
local SideSheetPlacement = Chrome_2.Enums.SideSheetPlacement
local isPioneerLaunch = require(CorePackages.Workspace.Packages.PioneerUtils).isPioneerLaunch
local FFlagKeepSideSheetOpenBesideMenu = require(CorePackages.Workspace.Packages.SharedFlags).FFlagKeepSideSheetOpenBesideMenu
local FFlagRenameHelpToControls = require(CorePackages.Workspace.Packages.SharedFlags).FFlagRenameHelpToControls
local InGameMenuIntegrationUtils = require(script.Parent.InGameMenuIntegrationUtils)
local HelpPage = InGameMenuIntegrationUtils.createPageOpenSignal("HelpPage")
local v1 = {
    id = "help",
    initialAvailability = Service.AvailabilitySignal.Available,
    label = if not FFlagRenameHelpToControls then
        "CoreScripts.Feedback.Help.MainHeader"
    else
        "CoreScripts.InGameMenu.Controls.ControlsPage",
}
local AboveFold = if not isPioneerLaunch() then
    SideSheetPlacement.BelowFold
else
    SideSheetPlacement.AboveFold
v1.sideSheetPlacement = AboveFold
v1.sideSheetOpenBehavior = if not FFlagKeepSideSheetOpenBesideMenu then
    nil
else
    SideSheetOpenBehavior.MenuBesideSheet

function v1.activated(a1) -- Line: 27; upvalues: InGameMenuIntegrationUtils (val), HelpPage (val)
    InGameMenuIntegrationUtils.toggleIGMPage("HelpPage", HelpPage:get())
end

v1.isActivated = HelpPage
v1.components = {
    Icon = function(a1) -- Line: 32; upvalues: CommonIcon (val), FFlagRenameHelpToControls (val), HelpPage (val)
        return CommonIcon(if not FFlagRenameHelpToControls then "CircleQuestion" else "Controller", nil, HelpPage)
    end,
}

return Service:register(v1)