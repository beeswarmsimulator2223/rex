-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Integrations.Utils
-- Decompile time: 0.95 ms

local CorePackages = game:GetService("CorePackages")
local RobloxAppEnums = require(CorePackages.Workspace.Packages.RobloxAppEnums)
local AppCommonLib = require(CorePackages.Workspace.Packages.AppCommonLib)
local DeviceOrientationMode = RobloxAppEnums.DeviceOrientationMode

return {
    getDeviceType = function() -- Line: 26; upvalues: AppCommonLib (val), DeviceOrientationMode (val)
        local getDeviceType = AppCommonLib.getDeviceType
        local ViewportSize = workspace.CurrentCamera.ViewportSize

        return getDeviceType(if not (ViewportSize.Y < ViewportSize.X) then DeviceOrientationMode.Portrait else DeviceOrientationMode.Landscape)
    end,
    DeviceTypes = RobloxAppEnums.DeviceType,
    getDeviceOrientation = function() -- Line: 19; upvalues: DeviceOrientationMode (val)
        local ViewportSize = workspace.CurrentCamera.ViewportSize

        if ViewportSize.Y < ViewportSize.X then
            return DeviceOrientationMode.Landscape
        end

        return DeviceOrientationMode.Portrait
    end,
    getViewportSize = function() -- Line: 14
        return workspace.CurrentCamera.ViewportSize
    end,
}