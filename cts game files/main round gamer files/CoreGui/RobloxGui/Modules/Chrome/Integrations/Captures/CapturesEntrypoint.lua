-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.Captures.CapturesEntrypoint
-- Decompile time: 4.11 ms

local Chrome = script:FindFirstAncestor("Chrome")
local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local StarterGui = game:GetService("StarterGui")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local CapturesApp = require(RobloxGui.Modules.Captures.CapturesApp)
local CapturesPolicy = require(CorePackages.Workspace.Packages.CapturesInExperience).CapturesPolicy
local Service = require(Chrome.Service)
local ChromeUtils = require(Chrome.ChromeShared.Service.ChromeUtils)
local CommonIcon = require(Chrome.Integrations.CommonIcon)
local MappedSignal = ChromeUtils.MappedSignal
local FFlagEnableConsoleExpControls = SharedFlags.FFlagEnableConsoleExpControls
local FFlagUseUIOverlayForCloudPlay = SharedFlags.FFlagUseUIOverlayForCloudPlay
local FFlagAllowGrayUnsupportedFeatures = SharedFlags.FFlagAllowGrayUnsupportedFeatures
local InExperienceCloudPlay = require(CorePackages.Workspace.Packages.InExperienceCloudPlay)
local FFlagKeepSideSheetOpenBesideMenu = SharedFlags.FFlagKeepSideSheetOpenBesideMenu
local FFlagUnibarCapturesToggle = require(Chrome.Flags.FFlagUnibarCapturesToggle)
local Chrome_2 = require(CorePackages.Workspace.Packages.Chrome)
local SideSheetOpenBehavior = Chrome_2.Enums.SideSheetOpenBehavior
local SideSheetPlacement = Chrome_2.Enums.SideSheetPlacement
local Available = Service.AvailabilitySignal.Available
local Unavailable = if StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.All) then
    Service.AvailabilitySignal.Available
else
    if not StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.Captures) then
        Service.AvailabilitySignal.Unavailable
    else
        Service.AvailabilitySignal.Available
local v1 = if not FFlagUseUIOverlayForCloudPlay then
    nil
else
    if not FFlagAllowGrayUnsupportedFeatures then nil else InExperienceCloudPlay.getCloudClientService()
local IsCloudClient = false

if v1 ~= nil then
    IsCloudClient = v1.IsCloudClient
end

local function showUnsupportedSnackbar() -- Line: 38; upvalues: InExperienceCloudPlay (val)
    InExperienceCloudPlay.showUnsupportedFeatureSnackbar("Captures")
end

local u119 = MappedSignal.new(
    CapturesApp.onIsActiveChanged,
    function() -- Line: 42; upvalues: CapturesApp (val)
        return CapturesApp.getIsActive()
    end
)
local v2 = Service:register({
    id = "camera_entrypoint",
    label = "Feature.SettingsHub.Label.Captures",
    initialAvailability = Unavailable,
    sideSheetPlacement = SideSheetPlacement.BelowFold,
    sideSheetOpenBehavior = if not FFlagKeepSideSheetOpenBesideMenu then nil else SideSheetOpenBehavior.CloseSheet,
    activated = function(a1) -- Line: 52; upvalues: CapturesApp (val)
        CapturesApp.onToggleActivationFromChrome()
    end,
    disabledActivated = if not IsCloudClient then nil else showUnsupportedSnackbar,
    isActivated = u119,
    isDisabled = if not IsCloudClient then nil else true,
    components = {
        Icon = function(a1) -- Line: 59; upvalues: CommonIcon (val), u119 (val)
            return CommonIcon("icons/controls/cameraOff", "icons/controls/cameraOn", u119)
        end,
    },
})

ChromeUtils.setCoreGuiAvailability(v2, Enum.CoreGuiType.Captures)

if FFlagEnableConsoleExpControls and not IsCloudClient then
    local v3 = CapturesPolicy.PolicyImplementation.read()

    if not (if not v3 then false else CapturesPolicy.Mapper(v3).eligibleForCapturesFeature()) then
        v2.availability:forceUnavailable()
    end
end

if FFlagUnibarCapturesToggle then
    local availability = v2.availability
    local u284 = Service:register({
        id = "captures_unibar_toggle",
        label = "Feature.SettingsHub.Label.Captures",
        initialAvailability = availability:get(),
        sideSheetPlacement = SideSheetPlacement.None,
        activated = function(a1) -- Line: 88; upvalues: CapturesApp (val)
            CapturesApp.onToggleActivationFromChrome()
        end,
        disabledActivated = if not IsCloudClient then nil else showUnsupportedSnackbar,
        isActivated = u119,
        isDisabled = if not IsCloudClient then nil else true,
        components = {
            Icon = function(a1) -- Line: 95; upvalues: CommonIcon (val), u119 (val)
                return CommonIcon("PhotoCamera", nil, u119)
            end,
        },
    })

    availability:connect(function() -- Line: 101; upvalues: u284 (val), availability (val)
        u284.availability:set((availability:get()))
    end)
end

return v2