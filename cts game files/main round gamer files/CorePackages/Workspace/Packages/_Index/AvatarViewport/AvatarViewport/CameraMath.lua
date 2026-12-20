-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarViewport.AvatarViewport.CameraMath
-- Decompile time: 2.11 ms

local Constants = require(script.Parent.Constants)
local u5 = {}

function u5.clampYRotDeg(a1) -- Line: 10; upvalues: Constants (val); types: a1: number
    return (math.clamp(a1, -Constants.YRotMaxDeg, Constants.YRotMaxDeg))
end

function u5.clampDistanceScale(a1) -- Line: 14; upvalues: Constants (val); types: a1: number
    return (math.clamp(a1, Constants.ZoomMinScale, Constants.ZoomMaxScale))
end

function u5.getSliderValueFromYRotDeg(a1) -- Line: 18; upvalues: Constants (val); types: a1: number
    return (math.clamp(a1 * Constants.SliderMax / Constants.YRotMaxDeg, -Constants.SliderMax, Constants.SliderMax))
end

function u5.getYRotDegFromSliderValue(a1) -- Line: 26; upvalues: Constants (val); types: a1: number
    return (math.clamp(a1 * Constants.YRotMaxDeg / Constants.SliderMax, -Constants.YRotMaxDeg, Constants.YRotMaxDeg))
end

function u5.getCameraDistanceScaleFromSliderValue(a1) -- Line: 35; upvalues: Constants (val); types: a1: number
    local v1 = -a1 / Constants.SliderMax + 1
    return (1 - Constants.ZoomMinScale) * v1 * v1 + Constants.ZoomMinScale
end

function u5.getSliderValueFromCameraDistanceScale(a1) -- Line: 40; upvalues: Constants (val); types: a1: number
    return (math.clamp((math.sqrt((math.max(0, (a1 - Constants.ZoomMinScale) / (1 - Constants.ZoomMinScale)))) - 1) * -Constants.SliderMax, -Constants.SliderMax, Constants.SliderMax))
end

function u5.adjustDistanceScaleByZoomGesture(a1, a2)
    -- Line: 47
    -- upvalues: u5 (val), Constants (val)
    -- types: a1: number, a2: number
    return u5.clampDistanceScale(u5.getCameraDistanceScaleFromSliderValue((math.clamp(u5.getSliderValueFromCameraDistanceScale(a1) + a2 * 2, -Constants.SliderMax, Constants.SliderMax))))
end

function u5.adjustDistanceScaleBySliderStep(a1, a2)
    -- Line: 55
    -- upvalues: u5 (val), Constants (val)
    -- types: a1: number, a2: number
    return u5.clampDistanceScale(u5.getCameraDistanceScaleFromSliderValue((math.clamp((u5.getSliderValueFromCameraDistanceScale(a1)) + a2, -Constants.SliderMax, Constants.SliderMax))))
end

u5.PINCH_DELTA_TO_ZOOM_DELTA = 0.05

return u5