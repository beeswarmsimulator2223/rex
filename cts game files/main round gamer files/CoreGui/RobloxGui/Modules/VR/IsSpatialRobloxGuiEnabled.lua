-- Script path: game:GetService("CoreGui").RobloxGui.Modules.VR.IsSpatialRobloxGuiEnabled
-- Decompile time: 2.76 ms

local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local CorePackages = game:GetService("CorePackages")

if require(CorePackages.Workspace.Packages.SharedExperimentDefinition).isInExperienceUIVREnabled then
    return true
end

if not require(RobloxGui.Modules.Flags.FFlagEnableSpatialRobloxGui) then
    return false
end

local IXPServiceWrapper = (require(CorePackages.Workspace.Packages.IxpServiceWrapper)).IXPServiceWrapper
local FStringSpatialRobloxUIIXPLayerName = require(RobloxGui.Modules.Flags.FStringSpatialRobloxUIIXPLayerName)
local FStringSpatialRobloxUIIXPUITypeVariableName = require(RobloxGui.Modules.Flags.FStringSpatialRobloxUIIXPUITypeVariableName)
local FStringSpatialRobloxUIIXPSpatialUIVariantValue = require(RobloxGui.Modules.Flags.FStringSpatialRobloxUIIXPSpatialUIVariantValue)

return IXPServiceWrapper:GetLayerData(FStringSpatialRobloxUIIXPLayerName)[FStringSpatialRobloxUIIXPUITypeVariableName]
    == FStringSpatialRobloxUIIXPSpatialUIVariantValue