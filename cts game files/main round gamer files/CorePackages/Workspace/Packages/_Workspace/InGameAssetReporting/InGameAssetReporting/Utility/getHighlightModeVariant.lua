-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InGameAssetReporting.InGameAssetReporting.Utility.getHighlightModeVariant
-- Decompile time: 2.24 ms

local InGameAssetReporting = script:FindFirstAncestor("InGameAssetReporting")
local IXPService = game:GetService("IXPService")
local Parent = InGameAssetReporting.Parent
local SharedFlags = require(Parent.SharedFlags)
local FStringReportMenuIXPLayer = SharedFlags.FStringReportMenuIXPLayer
local FFlagHighlightModePreciseSelectionEnabled = SharedFlags.FFlagHighlightModePreciseSelectionEnabled
local FStringHighlightModePreciseSelectionIXPField = SharedFlags.FStringHighlightModePreciseSelectionIXPField
local FStringHighlightModePreciseSelectionForceVariant = SharedFlags.FStringHighlightModePreciseSelectionForceVariant
local Constants = require(InGameAssetReporting.InGameAssetReportUI.Resources.Constants)

return function()
    -- Line: 15
    -- upvalues: FFlagHighlightModePreciseSelectionEnabled (val), Constants (val)
    -- upvalues: FStringHighlightModePreciseSelectionForceVariant (val), IXPService (val)
    -- upvalues: FStringReportMenuIXPLayer (val), FStringHighlightModePreciseSelectionIXPField (val)
    if not FFlagHighlightModePreciseSelectionEnabled then
        return Constants.HighlightModeVariants.Default
    end

    if FStringHighlightModePreciseSelectionForceVariant ~= "" then
        return FStringHighlightModePreciseSelectionForceVariant
    end

    local success, err = pcall(function() -- Line: 24; upvalues: IXPService (upval), FStringReportMenuIXPLayer (upval)
        return IXPService:GetUserLayerVariables(FStringReportMenuIXPLayer)
    end)

    if success and err and err[FStringHighlightModePreciseSelectionIXPField] ~= nil then
        return err[FStringHighlightModePreciseSelectionIXPField]
    end

    return Constants.HighlightModeVariants.Default
end