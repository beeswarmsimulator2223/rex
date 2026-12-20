-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxAppHooks.RobloxAppHooks.useUiModeInfo
-- Decompile time: 1.91 ms

local Parent = script:FindFirstAncestor("RobloxAppHooks").Parent
local React = require(Parent.React)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local DeviceType = RobloxAppEnums.DeviceType
local UiMode = RobloxAppEnums.UiMode
local useDeviceType = require(script.Parent.useDeviceType)
local u19 = {}
u19[DeviceType.Desktop] = UiMode.Unknown
u19[DeviceType.Tablet] = UiMode.Unknown
u19[DeviceType.Phone] = UiMode.Unknown
u19[DeviceType.Console] = UiMode.TenFoot
u19[DeviceType.VR] = UiMode.VR

return function() -- Line: 36; upvalues: useDeviceType (val), u19 (val), UiMode (val), React (val)
    local u1 = useDeviceType()
    local Unknown = u19[u1]

    if not Unknown then
        Unknown = UiMode.Unknown
    end

    return (React.useMemo(
        function() -- Line: 40; upvalues: u1 (val), Unknown (val)
            return {deviceType = u1, uiMode = Unknown}
        end,
        {u1, Unknown}
    ))
end