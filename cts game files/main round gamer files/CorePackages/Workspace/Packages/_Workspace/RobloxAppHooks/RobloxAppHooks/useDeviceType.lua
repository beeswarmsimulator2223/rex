-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxAppHooks.RobloxAppHooks.useDeviceType
-- Decompile time: 1.89 ms

local Parent = script:FindFirstAncestor("RobloxAppHooks").Parent
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local useSignalState = require(Parent.SignalsReact).useSignalState

require(Parent.RobloxAppEnums)

local getDeviceType = require(Parent.AppCommonLib).getDeviceType
local FFlagUseSignalsForDeviceOrientation = require(Parent.SharedFlags).FFlagUseSignalsForDeviceOrientation
local GetDeviceOrientationStore = if not FFlagUseSignalsForDeviceOrientation then
    nil
else
    require(Parent.DeviceOrientationStore).GetDeviceOrientationStore

return function()
    -- Line: 21
    -- upvalues: FFlagUseSignalsForDeviceOrientation (val), useSignalState (val), GetDeviceOrientationStore (val)
    -- upvalues: useSelector (val), getDeviceType (val)
    return getDeviceType(
        if not FFlagUseSignalsForDeviceOrientation then
            useSelector(function(a1) -- Line: 24
                return a1.DeviceOrientation
            end)
        else
            useSignalState(GetDeviceOrientationStore(false).getDeviceOrientation)
    )
end