-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Responsive.Responsive.InputMode
-- Decompile time: 12.64 ms

local u88
local UserInputService = game:GetService("UserInputService")
local Parent = script:FindFirstAncestor("Responsive").Parent
local AppCommonLib = require(Parent.AppCommonLib)
local Signal = AppCommonLib.Signal
local SharedFlags = require(Parent.SharedFlags)
local FFlagLuaAppResponsiveEnginePreferredInput = SharedFlags.FFlagLuaAppResponsiveEnginePreferredInput
local FFlagLuaSupportMicroGamepadPreferredInput = SharedFlags.FFlagLuaSupportMicroGamepadPreferredInput
local u20 = {Pointer = "Pointer", Touch = "Touch", Directional = "Directional"}
local u21 = {}
u21[Enum.UserInputType.MouseButton1] = u20.Pointer
u21[Enum.UserInputType.MouseButton2] = u20.Pointer
u21[Enum.UserInputType.MouseButton3] = u20.Pointer
u21[Enum.UserInputType.MouseWheel] = u20.Pointer
u21[Enum.UserInputType.MouseMovement] = u20.Pointer
u21[Enum.UserInputType.Keyboard] = u20.Pointer
u21[Enum.UserInputType.TextInput] = u20.Pointer
u21[Enum.UserInputType.Gamepad1] = u20.Directional
u21[Enum.UserInputType.Gamepad2] = u20.Directional
u21[Enum.UserInputType.Gamepad3] = u20.Directional
u21[Enum.UserInputType.Gamepad4] = u20.Directional
u21[Enum.UserInputType.Gamepad5] = u20.Directional
u21[Enum.UserInputType.Gamepad6] = u20.Directional
u21[Enum.UserInputType.Gamepad7] = u20.Directional
u21[Enum.UserInputType.Gamepad8] = u20.Directional
u21[Enum.UserInputType.Touch] = u20.Touch
u21[Enum.UserInputType.None] = u20.Pointer
local u57 = Signal.new()
local u58 = {}
local u59 = {
    [Enum.Platform.XBoxOne] = true,
    [Enum.Platform.XBox360] = true,
    [Enum.Platform.WiiU] = true,
    [Enum.Platform.PS3] = true,
    [Enum.Platform.PS4] = true,
    [Enum.Platform.PS5] = true,
    [Enum.Platform.Ouya] = true,
    [Enum.Platform.AndroidTV] = true,
}
local u76 = {[Enum.Platform.IOS] = true, [Enum.Platform.Android] = true}

if not FFlagLuaAppResponsiveEnginePreferredInput then
    u88 = nil
else
    u88 = {}
    u88[Enum.PreferredInput.Gamepad] = u20.Directional
    u88[Enum.PreferredInput.Touch] = u20.Touch
    u88[Enum.PreferredInput.KeyboardAndMouse] = u20.Pointer
end

if FFlagLuaAppResponsiveEnginePreferredInput and FFlagLuaSupportMicroGamepadPreferredInput then
    u88[Enum.PreferredInput.MicroGamepad] = u20.Directional
end

function getPreferredInput()
    -- Line: 75
    -- upvalues: FFlagLuaAppResponsiveEnginePreferredInput (val), UserInputService (val), u88 (val), u20 (val)
    -- upvalues: AppCommonLib (val), u59 (val), u76 (val)
    if FFlagLuaAppResponsiveEnginePreferredInput then
        local PreferredInput = UserInputService.PreferredInput
            or Enum.PreferredInput.KeyboardAndMouse
        return u88[PreferredInput] or u20.Pointer
    end

    local Platform = UserInputService:GetPlatform()
    local v1 = AppCommonLib.isSpatial()
    local v2 = u59[Platform] or false
    local v3 = u76[Platform] or false

    if v1 then
        return u20.Pointer
    end

    if v2 then
        return u20.Directional
    end

    if v3 then
        return u20.Touch
    end

    return u20.Pointer
end

function updatePreferredInput() -- Line: 97; upvalues: u58 (val), u57 (val)
    local v1 = getPreferredInput()

    if v1 ~= u58.preferred then
        u58.preferred = v1

        if u58.last == nil then
            u58.last = u58.preferred
        end

        u57:fire()
    end
end

function updateLastInput() -- Line: 108; upvalues: u21 (val), UserInputService (val), u58 (val), u57 (val)
    local v1 = u21[UserInputService:GetLastInputType()]

    if v1 and v1 ~= u58.last then
        u58.last = v1
        u57:fire()
    end
end

function init()
    -- Line: 116
    -- upvalues: FFlagLuaAppResponsiveEnginePreferredInput (val), UserInputService (val), AppCommonLib (val)
    if FFlagLuaAppResponsiveEnginePreferredInput then
        (UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(updatePreferredInput)
    end

    UserInputService.GamepadConnected:Connect(updatePreferredInput)
    ;(UserInputService:GetPropertyChangedSignal("KeyboardEnabled")):Connect(updatePreferredInput)
    ;(UserInputService:GetPropertyChangedSignal("MouseEnabled")):Connect(updatePreferredInput)
    ;(UserInputService:GetPropertyChangedSignal("TouchEnabled")):Connect(updatePreferredInput)
    ;(UserInputService:GetPropertyChangedSignal("GamepadEnabled")):Connect(updatePreferredInput)
    AppCommonLib.connectToIsSpatialChanged(updatePreferredInput)
    UserInputService.LastInputTypeChanged:Connect(updateLastInput)
    updateLastInput()
    updatePreferredInput()
end

init()

return {
    Enum = u20,
    preferredInputRules = {
        {Key = u20.Directional, preferredInput = u20.Directional},
        {Key = u20.Pointer, preferredInput = u20.Pointer},
        {Key = u20.Touch, preferredInput = u20.Touch},
    },
    lastInputRules = {
        {Key = u20.Directional, lastInput = u20.Directional},
        {Key = u20.Pointer, lastInput = u20.Pointer},
        {Key = u20.Touch, lastInput = u20.Touch},
    },
    connect = function(a1) -- Line: 149; upvalues: u57 (val)
        return u57:connect(a1)
    end,
    preferred = function() -- Line: 152; upvalues: u58 (val)
        return u58.preferred
    end,
    last = function() -- Line: 155; upvalues: u58 (val)
        return u58.last
    end,
}