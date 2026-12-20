-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualCursor.VirtualCursor.Properties
-- Decompile time: 0.82 ms

local v1 = {
    SpeedAdjustmentTarget = 0.5,
    CursorRadius = 40,
    SelectionRadius = 40,
    OcclusionRadiusScale = 0.7,
    MaxSpeedRelative = 0.7,
    ThumbstickDeadzone = 0.2,
    ScrollingRadius = 15,
    ScrollingSlowDown = 0.25,
    ScrollingSpeed = 1000,
}
local v2 = {
    __index = function(a1, a2) -- Line: 20
        error(string.format("%q is not a valid member of properties", (tostring(a2))), 2)
    end,
}

setmetatable(v1, v2)

return v1