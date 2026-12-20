-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualCursorModular.VirtualCursorModular.Properties
-- Decompile time: 1.86 ms

local v1 = {
    SpeedAdjustmentTarget = 0.5,
    CursorRadius = 40,
    SelectionRadius = 40,
    MoveAssistRadius = 80,
    OcclusionRadiusScale = 0.7,
    MaxSpeedRelative = 0.7,
    ThumbstickDeadzone = 0.2,
    ScrollingRadius = 15,
    ScrollingSlowDown = 0.25,
    ScrollingSpeed = 1000,
    MoveAssistExpireTime = 0.5,
    MoveAssistMinInputMagnitude = 0.35,
}
local v2 = {
    __index = function(a1, a2) -- Line: 27
        error(string.format("%q is not a valid member of properties", (tostring(a2))), 2)
    end,
}

setmetatable(v1, v2)

return v1