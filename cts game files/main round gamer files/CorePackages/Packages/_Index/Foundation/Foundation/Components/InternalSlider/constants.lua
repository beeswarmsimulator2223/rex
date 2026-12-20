-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InternalSlider.constants
-- Decompile time: 0.67 ms

local v1 = {
    Enum.KeyCode.Return,
    Enum.KeyCode.KeypadEnter,
    Enum.KeyCode.ButtonA,
}
return {
    thumbstickDeadzone = 0.8,
    enter = v1,
    exit = {Enum.KeyCode.Backspace, Enum.KeyCode.ButtonB},
    stepIncrement = {
        horizontal = {Enum.KeyCode.Right, Enum.KeyCode.DPadRight},
        vertical = {Enum.KeyCode.Up, Enum.KeyCode.DPadUp},
    },
    stepDecrement = {
        horizontal = {Enum.KeyCode.Left, Enum.KeyCode.DPadLeft},
        vertical = {Enum.KeyCode.Down, Enum.KeyCode.DPadDown},
    },
    thumbSwitch = v1,
    coarseIncrement = {Enum.KeyCode.ButtonR1},
    coarseDecrement = {Enum.KeyCode.ButtonL1},
    analogStep = {Enum.KeyCode.Thumbstick1},
}