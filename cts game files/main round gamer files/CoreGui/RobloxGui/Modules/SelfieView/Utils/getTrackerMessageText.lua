-- Script path: game:GetService("CoreGui").RobloxGui.Modules.SelfieView.Utils.getTrackerMessageText
-- Decompile time: 0.92 ms

local TrackerMode = Enum.TrackerMode
return function(a1, a2, a3) -- Line: 20; upvalues: TrackerMode (val); types: a3: table
    local controlMessageOn, controlMessageSound
    local controlMessageMotion = a3.controlMessageMotion
    local controlMessageOff = a3.controlMessageOff

    if a1 == TrackerMode.None then
        controlMessageOn = a3.controlMessageOff
        controlMessageSound = if a2 ~= TrackerMode.Audio then
            a3.controlMessageMotion
        else
            a3.controlMessageSound
    else
        controlMessageOn = a3.controlMessageOn
        controlMessageSound = if a1 == TrackerMode.AudioVideo then
            a3.controlMessageMotion
        else
            if a1 ~= TrackerMode.Video then
                a3.controlMessageSound
            else
                a3.controlMessageMotion
    end

    return {text = controlMessageSound, status = controlMessageOn}
end