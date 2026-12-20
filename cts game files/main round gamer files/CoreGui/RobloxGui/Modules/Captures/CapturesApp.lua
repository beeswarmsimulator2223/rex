-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Captures.CapturesApp
-- Decompile time: 2.20 ms

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local Enabled = (require(CorePackages.Workspace.Packages.Chrome)).Enabled
local CapturesInExperience = require(CorePackages.Workspace.Packages.CapturesInExperience)
local openCapturesGallery = require(script.Parent.openCapturesGallery)
local v1 = CapturesInExperience.App.createApp()
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.DisplayOrder = CapturesInExperience.Constants.CarouselDisplayOrder
ScreenGui.Name = "ScreenshotsCarousel"
ScreenGui.ResetOnSpawn = false
ScreenGui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = CoreGui
local ScreenGui_2 = Instance.new("ScreenGui")
ScreenGui_2.DisplayOrder = CapturesInExperience.Constants.CarouselDisplayOrder
ScreenGui_2.Name = "CaptureManager"
ScreenGui_2.ResetOnSpawn = false
ScreenGui_2.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui_2.Parent = CoreGui
local ScreenGui_3 = Instance.new("ScreenGui")
ScreenGui_3.DisplayOrder = CapturesInExperience.Constants.OverlayDisplayOrder
ScreenGui_3.Name = CapturesInExperience.Constants.OverlayName
ScreenGui_3.ResetOnSpawn = false
ScreenGui_3.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui_3.Parent = CoreGui
local ScreenGui_4 = Instance.new("ScreenGui")
ScreenGui_4.DisplayOrder = CapturesInExperience.Constants.CreationFlowDisplayOrder
ScreenGui_4.Name = "MomentsCreationFlow"
ScreenGui_4.ResetOnSpawn = false
ScreenGui_4.ScreenInsets = Enum.ScreenInsets.None
ScreenGui_4.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui_4.Parent = CoreGui

v1.mountCaptureManager(ScreenGui_2)
v1.mountCarousel(ScreenGui)

v1.mountCoreUI(
    RobloxGui,
    Enabled(),
    if not CapturesInExperience.Flags.FFlagCapturesControlsGalleryButton then
        nil
    else
        function() -- Line: 47; upvalues: RobloxGui (val), openCapturesGallery (val)
            return openCapturesGallery((require(RobloxGui.Modules.Settings.SettingsHub)))
        end
)

v1.mountCaptureOverlay(ScreenGui_3)
v1.mountMomentsCreationFlow(ScreenGui_4)

return v1