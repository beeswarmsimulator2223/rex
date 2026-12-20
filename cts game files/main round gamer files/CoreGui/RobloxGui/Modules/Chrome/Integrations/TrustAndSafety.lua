-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.TrustAndSafety
-- Decompile time: 2.84 ms

local Chrome = script:FindFirstAncestor("Chrome")
local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagKeepSideSheetOpenBesideMenu = SharedFlags.FFlagKeepSideSheetOpenBesideMenu
local Service = require(Chrome.Service)
local CommonIcon = require(Chrome.Integrations.CommonIcon)
local Signal = (require(CorePackages.Workspace.Packages.AppCommonLib)).Signal
local Chrome_2 = require(CorePackages.Workspace.Packages.Chrome)
local SideSheetOpenBehavior = Chrome_2.Enums.SideSheetOpenBehavior
local SideSheetPlacement = Chrome_2.Enums.SideSheetPlacement
local MappedSignal = (require(Chrome.ChromeShared.Service.ChromeUtils)).MappedSignal
local InGameMenuIntegrationUtils = require(Chrome.Integrations.Pages.InGameMenuIntegrationUtils)
local FFlagStandardizeSafetyIcon = SharedFlags.FFlagStandardizeSafetyIcon
local u59 = false
local u61 = Signal.new()
local u65 = MappedSignal.new(
    u61,
    function() -- Line: 29; upvalues: u59 (ref)
        return u59
    end
)

task.defer(function() -- Line: 34; upvalues: RobloxGui (val), u59 (ref), u61 (val)
    local SettingsHub = require(RobloxGui.Modules.Settings.SettingsHub)
    SettingsHub.CurrentPageSignal:connect(function(a1)
        -- Line: 36
        -- upvalues: u59 (upval), SettingsHub (val), u61 (upval)
        u59 = a1 == SettingsHub.Instance.ReportAbusePage.Page.Name
        u61:fire()
    end)
end)

return (Service:register({
    id = "trust_and_safety",
    label = "CoreScripts.InGameMenu.QuickActions.Report",
    initialAvailability = Service.AvailabilitySignal.Available,
    sideSheetPlacement = SideSheetPlacement.AboveFold,
    sideSheetOpenBehavior = if not FFlagKeepSideSheetOpenBesideMenu then nil else SideSheetOpenBehavior.MenuBesideSheet,
    activated = function(a1)
        -- Line: 48
        -- upvalues: FFlagKeepSideSheetOpenBesideMenu (val), InGameMenuIntegrationUtils (val), u59 (ref)
        -- upvalues: RobloxGui (val)
        if FFlagKeepSideSheetOpenBesideMenu then
            InGameMenuIntegrationUtils.toggleIGMPage("ReportAbusePage", u59)
            return
        end

        local SettingsHub = require(RobloxGui.Modules.Settings.SettingsHub)

        if not SettingsHub:GetVisibility() then
            SettingsHub:SetVisibility(true, false, SettingsHub.Instance.ReportAbusePage)
            return
        end

        if u59 then
            SettingsHub:SetVisibility(false)
            return
        end

        SettingsHub:SwitchToPage(SettingsHub.Instance.ReportAbusePage, true)
    end,
    isActivated = u65,
    components = {
        Icon = function(a1) -- Line: 66; upvalues: FFlagStandardizeSafetyIcon (val), CommonIcon (val), u65 (val)
            if FFlagStandardizeSafetyIcon then
                return CommonIcon("Flag", nil, u65)
            end

            return CommonIcon("icons/menu/safety_off", "icons/menu/safety_on", u65)
        end,
    },
}))