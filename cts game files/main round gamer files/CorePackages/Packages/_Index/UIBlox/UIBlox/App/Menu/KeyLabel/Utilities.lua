-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Menu.KeyLabel.Utilities
-- Decompile time: 4.18 ms

local Parent_4 = script.Parent
local Parent = Parent_4.Parent
local Parent_2 = Parent.Parent
local Parent_3 = Parent_2.Parent

require(Parent_4.Types)

local Constants = require(Parent_4.Constants)
require(Parent_2.Style.Fonts)

local Images = require(Parent_2.ImageSet.Images)
local GetTextSize = require(Parent_3.Core.Text.GetTextSize)
local GetFontFromFontStyle = require(Parent_3.Core.Text.GetFontFromFontStyle)
local platformIconMap = require(Parent.platformIconMap)
local UserInputService = game:GetService("UserInputService")
local DIRECTIONAL_GAMEPAD_ICONS = platformIconMap.DIRECTIONAL_GAMEPAD_ICONS
local GAMEPAD_ICONS = platformIconMap.GAMEPAD_ICONS
local u39 = {
    [Enum.KeyCode.Escape] = "Esc",
    [Enum.KeyCode.Print] = "Prt Sc",
    [Enum.KeyCode.ScrollLock] = "Sc Lock",
    [Enum.KeyCode.Pause] = "Pause",
    [Enum.KeyCode.Insert] = "Ins",
    [Enum.KeyCode.PageUp] = "PgUp",
    [Enum.KeyCode.NumLock] = "Num Lock",
    [Enum.KeyCode.Delete] = "Del",
    [Enum.KeyCode.End] = "End",
    [Enum.KeyCode.PageDown] = "PgDn",
    [Enum.KeyCode.CapsLock] = "Caps",
    [Enum.KeyCode.Return] = "Enter",
    [Enum.KeyCode.LeftShift] = "Shift",
    [Enum.KeyCode.LeftControl] = "Ctrl",
    [Enum.KeyCode.LeftAlt] = "Alt",
    [Enum.KeyCode.Space] = "Space",
    [Enum.KeyCode.LeftMeta] = "Fn",
    [Enum.KeyCode.LeftSuper] = "Cmd",
    [Enum.KeyCode.Tilde] = "~",
}
u39[Enum.KeyCode.Up] = Images["icons/controls/keys/arrowUp"]
u39[Enum.KeyCode.Down] = Images["icons/controls/keys/arrowDown"]
u39[Enum.KeyCode.Left] = Images["icons/controls/keys/arrowLeft"]
u39[Enum.KeyCode.Right] = Images["icons/controls/keys/arrowRight"]

local function getKeyCodeContent(a1)
    -- Line: 47
    -- upvalues: DIRECTIONAL_GAMEPAD_ICONS (val), GAMEPAD_ICONS (val), UserInputService (val), u39 (val)
    if type(a1) == "table" then
        return {
            inputType = "gamepad",
            content = DIRECTIONAL_GAMEPAD_ICONS[a1.key][a1.axis],
        }
    end

    if GAMEPAD_ICONS[a1] then
        return {inputType = "gamepad", content = GAMEPAD_ICONS[a1]}
    end

    local StringForKeyCode = UserInputService:GetStringForKeyCode(a1)
    local v1 = {inputType = "keyboard"}
    local Name = u39[a1] or (if StringForKeyCode == "" then a1.Name else StringForKeyCode)
    v1.content = Name

    return v1
end

local function getWidthFromContent(a1, a2)
    -- Line: 64
    -- upvalues: GetFontFromFontStyle (val), GetTextSize (val), Constants (val)
    if a1.inputType ~= "keyboard" then
        if a1.inputType == "gamepad" then
            local DEFAULT_GAMEPAD_ICON_SIZE = if typeof(a1.content) ~= "string" then
                a1.content.ImageRectSize
            else
                Constants.DEFAULT_GAMEPAD_ICON_SIZE
            return DEFAULT_GAMEPAD_ICON_SIZE.X * Constants.HEIGHT / DEFAULT_GAMEPAD_ICON_SIZE.Y
        end

        assert(false, (string.format("Unreachable: Invalid inputType value: %q", a1.inputType)))

        return
    end

    if type(a1.content) == "string" then
        local BaseSize = a2.BaseSize
        local CaptionBody = a2.CaptionBody
        local X = GetTextSize(a1.content, BaseSize * CaptionBody.RelativeSize, GetFontFromFontStyle(CaptionBody), Vector2.zero).X

        if Constants.PREFERRED_WIDTH < X + 2 * Constants.MIN_SIDE_PADDING then
            return X + 2 * Constants.SIDE_PADDING
        end
    end

    return Constants.PREFERRED_WIDTH
end

function getKeyLabelWidth(a1, a2) -- Line: 89; upvalues: getKeyCodeContent (val), getWidthFromContent (val)
    return getWidthFromContent(getKeyCodeContent(a1), a2)
end

return {
    getKeyLabelWidth = getKeyLabelWidth,
    getKeyCodeContent = getKeyCodeContent,
    getWidthFromContent = getWidthFromContent,
}