-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TestHelpers.MockVRService
-- Decompile time: 0.83 ms

local u0 = {}
u0.__index = u0

function u0.GetPropertyChangedSignal(a1, a2) -- Line: 4
    if a2 == "VRDeviceAvailable" then
        return a1._vrDeviceAvailableChanged.Event
    end

    error(("%s is not a valid property name"):format((tostring(a2))))
end

function u0.toggleHeadsetConnectionState(a1) -- Line: 11
    local v1 = not a1.VRDeviceAvailable
    a1.VRDeviceAvailable = v1

    a1._vrDeviceAvailableChanged:Fire(v1)
end

function u0.new() -- Line: 18; upvalues: u0 (val)
    local v1 = {VRDeviceAvailable = true, _vrDeviceAvailableChanged = Instance.new("BindableEvent")}
    local v2 = {__index = u0}

    setmetatable(v1, v2)

    return v1
end

return u0