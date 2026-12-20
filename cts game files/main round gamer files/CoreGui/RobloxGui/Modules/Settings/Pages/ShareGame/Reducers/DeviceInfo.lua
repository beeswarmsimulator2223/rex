-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ShareGame.Reducers.DeviceInfo
-- Decompile time: 1.60 ms

local CorePackages = game:GetService("CorePackages")
local ShareGame = game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ShareGame
local Immutable = require(CorePackages.Workspace.Packages.AppCommonLib).Immutable
local Constants = require(ShareGame.Constants)
local SetDeviceLayout = require(ShareGame.Actions.SetDeviceLayout)
local SetDeviceOrientation = require(CorePackages.Workspace.Packages.DeviceOrientationRodux).Actions.SetDeviceOrientation
local SetIsSmallTouchScreen = require(ShareGame.Actions.SetIsSmallTouchScreen)

return function(a1, a2)
    -- Line: 14
    -- upvalues: Constants (val), SetDeviceOrientation (val), Immutable (val), SetDeviceLayout (val)
    -- upvalues: SetIsSmallTouchScreen (val)
    local v1 = a1
        or {
            IsSmallTouchScreen = false,
            DeviceLayout = Constants.DeviceLayout.DESKTOP,
            DeviceOrientation = Constants.DeviceOrientation.INVALID,
        }

    if a2.type == SetDeviceOrientation.name then
        return (Immutable.Set(v1, "DeviceOrientation", a2.deviceOrientation))
    end

    if a2.type == SetDeviceLayout.name then
        return (Immutable.Set(v1, "DeviceLayout", a2.deviceLayout))
    end

    if a2.type == SetIsSmallTouchScreen.name then
        v1 = Immutable.Set(v1, "IsSmallTouchScreen", a2.isSmallTouchScreen)
    end

    return v1
end