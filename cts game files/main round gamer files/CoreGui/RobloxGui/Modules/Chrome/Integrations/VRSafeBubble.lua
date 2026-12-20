-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.VRSafeBubble
-- Decompile time: 2.11 ms

local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local isSpatial = (require(CorePackages.Workspace.Packages.AppCommonLib)).isSpatial
local VRHub = require(CorePackages.Workspace.Packages.VrCommon).VRHub
local Signal = require(CorePackages.Workspace.Packages.AppCommonLib).Signal
local Service = require(Chrome.Service)
local ChromeUtils = require(Chrome.ChromeShared.Service.ChromeUtils)
local CommonIcon = require(Chrome.Integrations.CommonIcon)
local MappedSignal = ChromeUtils.MappedSignal
local Available = if not isSpatial() then
    Service.AvailabilitySignal.Unavailable
else
    Service.AvailabilitySignal.Available
local u54 = Signal.new()
local u60 = MappedSignal.new(
    u54,
    function() -- Line: 22; upvalues: VRHub (val)
        return VRHub.SafetyBubble and VRHub.SafetyBubble.enabled
    end
)

if VRHub.SafetyBubble then
    VRHub.SafetyBubble.Toggled.Event:Connect(function() -- Line: 27; upvalues: u54 (val)
        u54:fire()
    end)
end

return (Service:register({
    id = "vr_safety_bubble",
    label = "CoreScripts.VRFTUX.Heading.SafetyBubble.Title",
    initialAvailability = Available,
    isActivated = u60,
    activated = function() -- Line: 37; upvalues: VRHub (val), RbxAnalyticsService (val)
        VRHub:ToggleSafetyBubble()
        RbxAnalyticsService:ReportCounter("VR-BottomBar-Safety")
    end,
    components = {
        Icon = function() -- Line: 42; upvalues: CommonIcon (val), u60 (val)
            return CommonIcon("rbxasset://textures/ui/MenuBar/icon_safety_off.png", "rbxasset://textures/ui/MenuBar/icon_safety_on.png", u60)
        end,
    },
}))