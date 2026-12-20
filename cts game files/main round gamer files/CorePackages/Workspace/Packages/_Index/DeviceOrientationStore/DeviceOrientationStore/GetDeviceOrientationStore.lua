-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DeviceOrientationStore.DeviceOrientationStore.GetDeviceOrientationStore
-- Decompile time: 1.63 ms

local Parent = script:FindFirstAncestor("DeviceOrientationStore").Parent
local Signals = require(Parent.Signals)
local DeviceOrientationMode = (require(Parent.RobloxAppEnums)).DeviceOrientationMode
local IsVRAppBuild = (require(Parent.AppCommonLib)).IsVRAppBuild

return Signals.createComputed(function()
    -- Line: 20
    -- upvalues: Signals (val), DeviceOrientationMode (val), IsVRAppBuild (val)
    local u3, u4 = Signals.createSignal(nil)
    local u8 = Signals.createComputed(function(a1) -- Line: 24; upvalues: u3 (val), DeviceOrientationMode (upval)
        return (u3(a1)) == DeviceOrientationMode.Portrait
    end)

    return {
        getDeviceOrientation = u3,
        getIsPortrait = u8,
        getIsAvatarScenePortrait = Signals.createComputed(function(a1) -- Line: 28; upvalues: IsVRAppBuild (upval), u8 (val)
            return IsVRAppBuild() or u8(a1)
        end),
        setDeviceOrientation = u4,
        reset = function() -- Line: 32; upvalues: u4 (val)
            u4(nil)
        end,
    }
end)