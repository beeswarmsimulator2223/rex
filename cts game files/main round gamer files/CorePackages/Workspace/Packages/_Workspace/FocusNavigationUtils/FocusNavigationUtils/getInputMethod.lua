-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FocusNavigationUtils.FocusNavigationUtils.getInputMethod
-- Decompile time: 0.72 ms

local u0 = {
    [Enum.UserInputType.MouseButton1] = "Mouse",
    [Enum.UserInputType.MouseButton2] = "Mouse",
    [Enum.UserInputType.MouseButton3] = "Mouse",
    [Enum.UserInputType.MouseWheel] = "Mouse",
    [Enum.UserInputType.MouseMovement] = "Mouse",
    [Enum.UserInputType.Touch] = "Touch",
    [Enum.UserInputType.Keyboard] = "Keyboard",
    [Enum.UserInputType.Focus] = nil,
    [Enum.UserInputType.Accelerometer] = nil,
    [Enum.UserInputType.Gyro] = nil,
    [Enum.UserInputType.Gamepad1] = "Gamepad",
    [Enum.UserInputType.Gamepad2] = "Gamepad",
    [Enum.UserInputType.Gamepad3] = "Gamepad",
    [Enum.UserInputType.Gamepad4] = "Gamepad",
    [Enum.UserInputType.Gamepad5] = "Gamepad",
    [Enum.UserInputType.Gamepad6] = "Gamepad",
    [Enum.UserInputType.Gamepad7] = "Gamepad",
    [Enum.UserInputType.Gamepad8] = "Gamepad",
    [Enum.UserInputType.TextInput] = nil,
    [Enum.UserInputType.InputMethod] = nil,
    [Enum.UserInputType.None] = nil,
}
return function(a1) -- Line: 38; upvalues: u0 (val)
    return u0[a1]
end