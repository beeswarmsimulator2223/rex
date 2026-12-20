-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Components.OverscanWrapper
-- Decompile time: 1.28 ms

local CorePackages = game:GetService("CorePackages")
local CoreScriptsRootProvider = require(CorePackages.Workspace.Packages.CoreScriptsRoactCommon).CoreScriptsRootProvider
local FocusRoot = require(CorePackages.Workspace.Packages.FocusNavigationUtils).FocusRoot
local React = require(CorePackages.Packages.React)
local RobloxAppEnums = require(CorePackages.Workspace.Packages.RobloxAppEnums)
local FocusNavigableSurfaceIdentifierEnum = (require(CorePackages.Workspace.Packages.FocusNavigationUtils)).FocusNavigableSurfaceIdentifierEnum
local DeviceType = RobloxAppEnums.DeviceType

function OverscanWrapper(a1)
    -- Line: 15
    -- upvalues: DeviceType (val), React (val), CoreScriptsRootProvider (val), FocusRoot (val)
    -- upvalues: FocusNavigableSurfaceIdentifierEnum (val)
    return function(a1_2)
        -- Line: 16
        -- upvalues: DeviceType (upval), React (upval), CoreScriptsRootProvider (upval), FocusRoot (upval)
        -- upvalues: FocusNavigableSurfaceIdentifierEnum (upval), a1 (val)
        return React.createElement(
            CoreScriptsRootProvider,
            {styleOverride = {deviceType = DeviceType.Console}},
            {
                FocusNavigationCoreScriptsWrapper = React.createElement(
                    FocusRoot,
                    {
                        isIsolated = true,
                        isAutoFocusRoot = true,
                        surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.CentralOverlay,
                    },
                    {Overscan = React.createElement(a1, a1_2)}
                ),
            }
        )
    end
end

return OverscanWrapper