-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.getIconForKeyCode.KeyCodeIconMappings
-- Decompile time: 5.39 ms

local v1, v2, v3, v4, v5
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local InputPlatform = require(Foundation.Enums.InputPlatform)
local v6 = {
    ButtonA = "PsX",
    ButtonB = "PsCircle",
    ButtonX = "PsSquare",
    ButtonY = "PsTriagle",
    ButtonL1 = "PsL1",
    ButtonL2 = "PsL2",
    ButtonL3 = "PsL3",
    ButtonR1 = "PsR1",
    ButtonR2 = "PsR2",
    ButtonR3 = "PsR3",
    Thumbstick1 = "PsStickLeft",
    Thumbstick2 = "PsStickRight",
    DPadDown = "PsDpadDown",
    DPadUp = "PsDpadUp",
    DPadLeft = "PsDpadLeft",
    DPadRight = "PsDpadRight",
    ButtonDown = "PsDpadDown",
    ButtonUp = "PsDpadUp",
    ButtonLeft = "PsDpadLeft",
    ButtonRight = "PsDpadRight",
}

local function merge(a1, a2) -- Line: 47; types: a1: table, a2: table
    local v1 = table.clone(a1)

    for i, j in a2 do
        v1[i] = j
    end

    return v1
end

local v7 = {}
local PS4 = InputPlatform.PS4
local v8 = table.clone(v6)

for i, j in {ButtonStart = "Ps4Options", ButtonSelect = "Ps4Share", ButtonBack = "Ps4Share"} do
    v8[i] = j
end

v7[PS4] = v8
local PS5 = InputPlatform.PS5
v8 = table.clone(v6)

for k, n in {ButtonStart = "Ps5Options", ButtonSelect = "Ps5Share", ButtonBack = "Ps5Share"} do
    v8[k] = n
end

v7[PS5] = v8
v7[InputPlatform.Xbox] = {
    ButtonA = "XboxA",
    ButtonB = "XboxB",
    ButtonX = "XboxX",
    ButtonY = "XboxY",
    ButtonL1 = "XboxLb",
    ButtonL2 = "XboxLt",
    ButtonL3 = "XboxStickLeft",
    ButtonR1 = "XboxRb",
    ButtonR2 = "XboxRt",
    ButtonR3 = "XboxStickRight",
    ButtonStart = "XboxMenu",
    ButtonSelect = "XboxView",
    ButtonBack = "XboxView",
    Thumbstick1 = "XboxStickLeftDirectional",
    Thumbstick2 = "XboxStickRightDirectional",
    DPadDown = "XboxDpadDown",
    DPadUp = "XboxDpadUp",
    DPadLeft = "XboxDpadLeft",
    DPadRight = "XboxDpadRight",
    ButtonDown = "XboxDpadDown",
    ButtonUp = "XboxDpadUp",
    ButtonLeft = "XboxDpadLeft",
    ButtonRight = "XboxDpadRight",
}
v7[InputPlatform.Default] = {
    Backspace = "KeyBackspace",
    CapsLock = "KeyCapsLock",
    Escape = "SquareTextEsc",
    Return = "KeyReturn",
    KeypadEnter = "KeyReturn",
    Space = "KeySpace",
    Tab = "KeyTab",
    Down = "KeyArrowDown",
    Left = "KeyArrowLeft",
    Right = "KeyArrowRight",
    Up = "KeyArrowUp",
    LeftAlt = "KeyAlt",
    RightAlt = "KeyAlt",
    LeftControl = "KeyControl",
    RightControl = "KeyControl",
    LeftMeta = "KeyCommand",
    RightMeta = "KeyCommand",
    LeftSuper = "KeyCommand",
    RightSuper = "KeyCommand",
    LeftShift = "KeyShift",
    RightShift = "KeyShift",
    Asterisk = "KeyAsterisk",
    KeypadMultiply = "KeyAsterisk",
    Backquote = "KeyGraveAccent",
    Caret = "KeyCaret",
    Comma = "KeyComma",
    Period = "KeyPeriod",
    KeypadPeriod = "KeyPeriod",
    Quote = "KeyApostrophe",
    MouseLeftButton = "MouseButtonLeft",
    MouseMiddleButton = "MouseButtonCenter",
    MouseRightButton = "MouseButtonRight",
    MouseWheel = "MouseScrollwheel",
}

local function resolveIconAsset(a1) -- Line: 132; upvalues: BuilderIcons (val); types: a1: string
    local v1 = BuilderIcons.Icon[a1]

    if typeof(v1) == "string" and v1 ~= "" then
        return v1
    end

    return nil
end

local u153 = {}
local v9 = nil
local v10 = nil

for m, i5 in v7, v9, v10 do
    v1 = {}
    v2 = nil
    v3 = nil

    for i6, i7 in i5, v2, v3 do
        v5 = BuilderIcons.Icon[i7]
        v4 = if typeof(v5) ~= "string" then nil else if v5 ~= "" then v5 else nil

        if v4 then
            v1[i6] = v4
        end
    end

    u153[m] = v1
end

local function getFallbackPlatform(a1) -- Line: 153; upvalues: InputPlatform (val); types: a1: string
    if a1 == InputPlatform.Default then
        return InputPlatform.Xbox
    end

    return InputPlatform.Default
end

return {
    getIconForKeyName = function(a1, a2) -- Line: 157; upvalues: u153 (val), InputPlatform (val); types: a1: string, a2: string
        local v1 = u153[a2][a1]

        if v1 then
            return v1
        end

        local Xbox = if a2 ~= InputPlatform.Default then
            InputPlatform.Default
        else
            InputPlatform.Xbox

        return u153[Xbox][a1]
    end,
    iconKeysByPlatform = v7,
}