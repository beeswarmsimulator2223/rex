-- Script path: game:GetService("CorePackages").Packages._Index.BuilderIcons.BuilderIcons.builderIconPlatformUtils.KeycodeMappings
-- Decompile time: 1.91 ms

local Platform = require(script.Parent.Platform)
local Icon = require(script.Parent.Parent.Icon)

local function merge(a1, a2) -- Line: 4; types: a1: table, a2: table
    for i, j in a2 do
        a1[i] = j
    end

    return a1
end

local v1 = {
    ButtonA = Icon.PsX,
    ButtonB = Icon.PsCircle,
    ButtonX = Icon.PsSquare,
    ButtonY = Icon.PsTriagle,
    ButtonL1 = Icon.PsL1,
    ButtonL2 = Icon.PsL2,
    ButtonL3 = Icon.PsL3,
    ButtonR1 = Icon.PsR1,
    ButtonR2 = Icon.PsR2,
    ButtonR3 = Icon.PsR3,
    Thumbstick1 = Icon.PsStickLeft,
    Thumbstick2 = Icon.PsStickRight,
    DPadDown = Icon.PsDpadDown,
    DPadUp = Icon.PsDpadUp,
    DPadLeft = Icon.PsDpadLeft,
    DPadRight = Icon.PsDpadRight,
}
local v2 = {}
local PS4 = Platform.PS4

for i, j in {ButtonStart = Icon.Ps4Options, ButtonSelect = Icon.Ps4Share} do
    v1[i] = j
end

v2[PS4] = v1
local PS5 = Platform.PS5

for k, n in {ButtonStart = Icon.Ps5Options, ButtonSelect = Icon.Ps5Share} do
    v1[k] = n
end

v2[PS5] = v1
v2[Platform.Xbox] = {
    ButtonA = Icon.XboxA,
    ButtonB = Icon.XboxB,
    ButtonX = Icon.XboxX,
    ButtonY = Icon.XboxY,
    ButtonL1 = Icon.XboxLb,
    ButtonL2 = Icon.XboxLt,
    ButtonL3 = Icon.XboxStickLeft,
    ButtonR1 = Icon.XboxRb,
    ButtonR2 = Icon.XboxRt,
    ButtonR3 = Icon.XboxStickRight,
    ButtonStart = Icon.XboxMenu,
    ButtonSelect = Icon.XboxView,
    Thumbstick1 = Icon.XboxStickLeftDirectional,
    Thumbstick2 = Icon.XboxStickRightDirectional,
    DPadDown = Icon.XboxDpadDown,
    DPadUp = Icon.XboxDpadUp,
    DPadLeft = Icon.XboxDpadLeft,
    DPadRight = Icon.XboxDpadRight,
}
v2[Platform.Default] = {
    LeftAlt = Icon.KeyAlt,
    RightAlt = Icon.KeyAlt,
    Down = Icon.KeyArrowDown,
    Up = Icon.KeyArrowUp,
    Left = Icon.KeyArrowLeft,
    Right = Icon.KeyArrowRight,
    Asterisk = Icon.KeyAsterisk,
    Backspace = Icon.KeyBackspace,
    CapsLock = Icon.KeyCapsLock,
    Caret = Icon.KeyCaret,
    Comma = Icon.KeyComma,
    LeftControl = Icon.KeyControl,
    RightControl = Icon.KeyControl,
    Backquote = Icon.KeyGraveAccent,
    Period = Icon.KeyPeriod,
    Return = Icon.KeyReturn,
    LeftShift = Icon.KeyShift,
    RightShift = Icon.KeyShift,
    Space = Icon.KeySpace,
    Tab = Icon.KeyTab,
    Thumbstick1Down = Icon.GenericStickLDown,
    Thumbstick1Left = Icon.GenericStickLLeft,
    Thumbstick1Right = Icon.GenericStickLRight,
    Thumbstick1Up = Icon.GenericStickLUp,
    Thumbstick2Down = Icon.GenericStickRDown,
    Thumbstick2Left = Icon.GenericStickRLeft,
    Thumbstick2Right = Icon.GenericStickRRight,
    Thumbstick2Up = Icon.GenericStickRUp,
}

return v2