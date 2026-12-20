-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.MessageList.isScrollInput
-- Decompile time: 0.66 ms

local u0 = {
    [Enum.UserInputType.MouseWheel] = true,
    [Enum.UserInputType.MouseButton1] = true,
    [Enum.UserInputType.Touch] = true,
}
local u7 = {
    [Enum.UserInputType.Gamepad1] = true,
    [Enum.UserInputType.Gamepad2] = true,
    [Enum.UserInputType.Gamepad3] = true,
    [Enum.UserInputType.Gamepad4] = true,
    [Enum.UserInputType.Gamepad5] = true,
    [Enum.UserInputType.Gamepad6] = true,
    [Enum.UserInputType.Gamepad7] = true,
    [Enum.UserInputType.Gamepad8] = true,
}
local u24 = {[Enum.KeyCode.Thumbstick1] = true, [Enum.KeyCode.Thumbstick2] = true}

return function(a1, a2) -- Line: 28; upvalues: u0 (val), u7 (val), u24 (val); types: a1: userdata, a2: boolean
    if u0[a1.UserInputType] then
        return true
    end

    if not u7[a1.UserInputType] then
        return false
    end

    if not a2 then
        return true
    end

    local v1 = false

    if u24[a1.KeyCode] == true then
        v1 = 0.2 < a1.Position.Magnitude
    end

    return v1
end