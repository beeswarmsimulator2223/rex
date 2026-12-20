-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.SduiOverlayEntryPoint
-- Decompile time: 0.92 ms

local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent
local React = require(Parent.React)
local SduiFeatureEntryPoint = require(SduiSharedUtilities.SduiFeatureEntryPoint)

return function(a1) -- Line: 12; upvalues: React (val), SduiFeatureEntryPoint (val); types: a1: table
    return React.createElement(
        SduiFeatureEntryPoint,
        {
            shouldDisplayLoading = false,
            shouldDisplayError = false,
            configKey = a1.configKey,
            identifier = a1.identifier,
            appPage = a1.appPage or "Unknown",
        }
    )
end