-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.VRToggleButton
-- Decompile time: 2.42 ms

local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local CoreGui = game:GetService("CoreGui")
local isSpatial = (require(CorePackages.Workspace.Packages.AppCommonLib)).isSpatial
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local VRHub = require(CorePackages.Workspace.Packages.VrCommon).VRHub
local SettingsHub = require(RobloxGui.Modules.Settings.SettingsHub)
local Signal = require(CorePackages.Workspace.Packages.AppCommonLib).Signal
local Service = require(Chrome.Service)
local ChromeUtils = require(Chrome.ChromeShared.Service.ChromeUtils)
local CommonIcon = require(Chrome.Integrations.CommonIcon)
local MappedSignal = ChromeUtils.MappedSignal
local UIManager = require(CorePackages.Workspace.Packages.VrSpatialUi).UIManager
local Available = if not isSpatial() then
    Service.AvailabilitySignal.Unavailable
else
    Service.AvailabilitySignal.Available
local u74 = Signal.new()
local u80 = MappedSignal.new(
    u74,
    function() -- Line: 28; upvalues: VRHub (val)
        return VRHub.ShowTopBar
    end
)

VRHub.ShowTopBarChanged.Event:Connect(function() -- Line: 32; upvalues: u74 (val)
    u74:fire()
end)

return (Service:register({
    id = "vr_toggle_button",
    label = "Feature.Catalog.Label.Filter.Hide",
    initialAvailability = Available,
    isActivated = u80,
    activated = function() -- Line: 41; upvalues: VRHub (val), UIManager (val), SettingsHub (val), RbxAnalyticsService (val)
        if not VRHub.ShowTopBar then
            VRHub:SetShowTopBar(true)
        else
            UIManager.getInstance():prepareGuiToggleAnimationState()
            VRHub:SetShowTopBar(false)

            if SettingsHub:GetVisibility() then
                SettingsHub:ToggleVisibility()
            end
        end

        RbxAnalyticsService:ReportCounter("VR-BottomBar-ToggleGui")
    end,
    components = {
        Icon = function() -- Line: 55; upvalues: CommonIcon (val), u80 (val)
            return CommonIcon("rbxasset://textures/ui/MenuBar/icon_maximize.png", "rbxasset://textures/ui/MenuBar/icon_minimize.png", u80)
        end,
    },
}))