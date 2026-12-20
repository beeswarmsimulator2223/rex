-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppCommonLib.AppCommonLib.getDeviceType
-- Decompile time: 4.67 ms

local UserInputService = game:GetService("UserInputService")
local Parent = (script:FindFirstAncestor("AppCommonLib")).Parent
local IsVRAppBuild = require(script.Parent.IsVRAppBuild)
local isTenFootInterface = require(script.Parent.isTenFootInterface)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local DeviceOrientationMode = RobloxAppEnums.DeviceOrientationMode
local DeviceType = RobloxAppEnums.DeviceType

return function(a1)
    -- Line: 16
    -- upvalues: IsVRAppBuild (val), DeviceType (val), isTenFootInterface (val), UserInputService (val)
    -- upvalues: DeviceOrientationMode (val)
    if IsVRAppBuild() then
        return DeviceType.VR
    end

    if isTenFootInterface() then
        return DeviceType.Console
    end

    local None = Enum.Platform.None
    pcall(function() -- Line: 26; upvalues: None (ref), UserInputService (upval)
        None = UserInputService:GetPlatform()
    end)

    if None ~= Enum.Platform.Windows
        and None ~= Enum.Platform.OSX
        and None ~= Enum.Platform.UWP then
        if None ~= Enum.Platform.IOS and None ~= Enum.Platform.Android then
            return DeviceType.Unknown
        end

        if a1 == DeviceOrientationMode.Landscape then
            return DeviceType.Tablet
        end

        if a1 == DeviceOrientationMode.Portrait then
            return DeviceType.Phone
        end

        return DeviceType.Unknown
    end

    return DeviceType.Desktop
end