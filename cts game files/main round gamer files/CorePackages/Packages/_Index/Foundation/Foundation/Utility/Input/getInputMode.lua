-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.Input.getInputMode
-- Decompile time: 0.86 ms

local Foundation = script:FindFirstAncestor("Foundation")
local InputMode = require(Foundation.Utility.Input.InputMode)
local u10 = {}
u10[Enum.UserInputType.MouseButton1] = InputMode.Pointer
u10[Enum.UserInputType.MouseButton2] = InputMode.Pointer
u10[Enum.UserInputType.MouseButton3] = InputMode.Pointer
u10[Enum.UserInputType.MouseMovement] = InputMode.Pointer
u10[Enum.UserInputType.MouseWheel] = InputMode.Pointer
u10[Enum.UserInputType.None] = InputMode.Pointer
u10[Enum.UserInputType.TextInput] = InputMode.Pointer
u10[Enum.UserInputType.Gamepad1] = InputMode.Directional
u10[Enum.UserInputType.Gamepad2] = InputMode.Directional
u10[Enum.UserInputType.Gamepad3] = InputMode.Directional
u10[Enum.UserInputType.Gamepad4] = InputMode.Directional
u10[Enum.UserInputType.Gamepad5] = InputMode.Directional
u10[Enum.UserInputType.Gamepad6] = InputMode.Directional
u10[Enum.UserInputType.Gamepad7] = InputMode.Directional
u10[Enum.UserInputType.Gamepad8] = InputMode.Directional
u10[Enum.UserInputType.Keyboard] = InputMode.Directional
u10[Enum.UserInputType.Touch] = InputMode.Touch

return function(a1) -- Line: 28; upvalues: u10 (val)
    return u10[a1]
end