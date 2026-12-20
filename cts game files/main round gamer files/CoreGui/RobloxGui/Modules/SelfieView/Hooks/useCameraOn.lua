-- Script path: game:GetService("CoreGui").RobloxGui.Modules.SelfieView.Hooks.useCameraOn
-- Decompile time: 0.70 ms

local useTrackerMode = require(script.Parent.useTrackerMode)
return function() -- Line: 5; upvalues: useTrackerMode (val)
    local v1 = useTrackerMode()
    local v2 = true

    if v1 ~= Enum.TrackerMode.Video then
        v2 = v1 == Enum.TrackerMode.AudioVideo
    end

    return v2
end