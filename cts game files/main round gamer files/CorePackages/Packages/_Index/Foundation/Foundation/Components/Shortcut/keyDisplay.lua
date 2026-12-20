-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Shortcut.keyDisplay
-- Decompile time: 5.15 ms

local Foundation = script:FindFirstAncestor("Foundation")
local UserInputService = require(Foundation.Utility.Wrappers.Services).UserInputService

require(Foundation.Enums.InputPlatform)

local getIconForKeyCode = require(Foundation.Utility.getIconForKeyCode)
local u19 = {}

for i, j in Enum.KeyCode:GetEnumItems() do
    u19[j.Name] = j
end

local u33 = {
    RightAlt = "LeftAlt",
    RightControl = "LeftControl",
    RightMeta = "LeftMeta",
    RightShift = "LeftShift",
    RightSuper = "LeftSuper",
}
local u34 = {
    BackSlash = "\\",
    Backquote = "`",
    Comma = ",",
    Equals = "=",
    LeftBracket = "[",
    Minus = "-",
    PageDown = "Page Down",
    PageUp = "Page Up",
    Period = ".",
    Quote = "'",
    RightBracket = "]",
    Semicolon = ";",
    Slash = "/",
    QuotedDouble = "\"",
    Hash = "#",
    Dollar = "$",
    Percent = "%",
    Ampersand = "&",
    LeftParenthesis = "(",
    RightParenthesis = ")",
    Plus = "+",
    LessThan = "<",
    GreaterThan = ">",
    Question = "?",
    At = "@",
    Underscore = "_",
    Colon = ":",
    Pipe = "|",
    LeftCurly = "{",
    RightCurly = "}",
    Tilde = "~",
    Euro = "€",
    MouseLeftButton = "Left mouse button",
    MouseMiddleButton = "Middle mouse button",
    MouseRightButton = "Right mouse button",
    MouseWheel = "Mouse wheel",
    Thumbstick1Up = "Left stick up",
    Thumbstick1Down = "Left stick down",
    Thumbstick1Left = "Left stick left",
    Thumbstick1Right = "Left stick right",
    Thumbstick2Up = "Right stick up",
    Thumbstick2Down = "Right stick down",
    Thumbstick2Left = "Right stick left",
    Thumbstick2Right = "Right stick right",
}
local u79 = {
    MouseDelta = true,
    MousePosition = true,
    None = true,
    TouchPosition = true,
    TrackpadPan = true,
    TrackpadPinch = true,
    Unknown = true,
}

local function isGamepadKeyCode(a1) -- Line: 93
    local Name = a1.Name
    local v1 = true

    if Name:match("^Button") == nil then
        v1 = true

        if Name:match("^DPad") == nil then
            v1 = Name:match("^Thumbstick") ~= nil
        end
    end

    return v1
end

local function normalizeModifier(a1) -- Line: 98; upvalues: u33 (val), u19 (val)
    local v1 = u33[a1.Name]

    if v1 == nil then
        return a1
    end

    return u19[v1] or a1
end

local function getStringForKeyCode(a1) -- Line: 108; upvalues: UserInputService (val)
    local success, err = pcall(function() -- Line: 109; upvalues: UserInputService (upval), a1 (val)
        return UserInputService:GetStringForKeyCode(a1)
    end)

    if success and typeof(err) == "string" and err ~= "" then
        return err
    end

    return nil
end

return {
    isNonDisplayable = function(a1) -- Line: 120; upvalues: u79 (val)
        return u79[a1.Name] == true
    end,
    resolveKey = function(a1, a2)
        -- Line: 124
        -- upvalues: u79 (val), u33 (val), u19 (val), getIconForKeyCode (val), u34 (val), UserInputService (val)
        local v1

        if u79[a1.Name] == true then
            return nil
        end

        local v2 = u33[a1.Name]
        local u16 = v2 ~= nil and u19[v2] or a1
        v2 = getIconForKeyCode(u16, a2)

        if not v2 then
            v1 = u34[u16.Name]

            if v1 then
                return {kind = "Text", text = v1}
            end

            local v3 = {kind = "Text"}
            local success, err = pcall(function() -- Line: 109; upvalues: UserInputService (upval), u16 (val)
                return UserInputService:GetStringForKeyCode(u16)
            end)
            v3.text = (if not success then
                nil
            else
                if typeof(err) ~= "string" then nil else if err == "" then nil else err)
                or u16.Name

            return v3
        end

        local Name = u16.Name
        v1 = true

        if Name:match("^Button") == nil then
            v1 = true

            if Name:match("^DPad") == nil then
                v1 = Name:match("^Thumbstick") ~= nil
            end
        end

        if v1 then
            return {kind = "GamepadIcon", icon = v2}
        end

        return {kind = "Icon", icon = v2}
    end,
}