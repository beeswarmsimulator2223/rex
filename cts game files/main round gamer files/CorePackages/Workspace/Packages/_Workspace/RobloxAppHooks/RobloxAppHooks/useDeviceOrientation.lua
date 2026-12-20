-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxAppHooks.RobloxAppHooks.useDeviceOrientation
-- Decompile time: 1.58 ms

local RobloxAppHooks = script:FindFirstAncestor("RobloxAppHooks")
local Parent = RobloxAppHooks.Parent
local useCurrentCamera = require(RobloxAppHooks.useCurrentCamera)
local useProperty = require(Parent.GuiObjectUtils).useProperty
local DeviceOrientationMode = (require(Parent.RobloxAppEnums)).DeviceOrientationMode

return function() -- Line: 10; upvalues: useCurrentCamera (val), useProperty (val), DeviceOrientationMode (val)
    local v1 = useProperty(useCurrentCamera(), "ViewportSize")

    if v1 and 1 < v1.X and 1 < v1.Y then
        return v1.Y < v1.X and DeviceOrientationMode.Landscape
            or DeviceOrientationMode.Portrait
    end

    return nil
end