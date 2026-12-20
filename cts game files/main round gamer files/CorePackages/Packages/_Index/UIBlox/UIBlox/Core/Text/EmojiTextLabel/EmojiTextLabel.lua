-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Core.Text.EmojiTextLabel.EmojiTextLabel
-- Decompile time: 2.32 ms

local Parent = script.Parent.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local React = require(Parent_2.React)
local Cryo = require(Parent_2.Cryo)

require(Parent.App.Style.StyleTypes)
require(Parent.Core.Style.Validator.validateFontInfo)
require(Parent.Core.Style.Validator.validateColorInfo)

local useStyle = require(Parent.Core.Style.useStyle)
local GetTextSize = require(Parent.Core.Text.GetTextSize)
local GetFontFromFontStyle = require(Parent.Core.Text.GetFontFromFontStyle)
local Emoji_3 = Parent.Core.Emoji
local Emoji = require(Emoji_3.Emoji)
local Emoji_2 = require(Emoji_3.Enum.Emoji)
local GenericTextLabel = require(Parent.Core.Text.GenericTextLabel.GenericTextLabel)
local u59 = {fluidSizing = false}
u59.maxSize = Vector2.new(10000, 10000)

return function(a1)
    -- Line: 48
    -- upvalues: Cryo (val), u59 (val), useStyle (val), Emoji_2 (val), GetFontFromFontStyle (val), GetTextSize (val)
    -- upvalues: React (val), GenericTextLabel (val), Emoji (val)
    -- types: a1: table
    local v1 = Cryo.Dictionary.join(u59, a1)
    local v2 = useStyle()
    local v3 = Emoji_2.isEnumValue(v1.emoji)
    local BaseSize = v2.Font.BaseSize
    local colorStyle = v1.colorStyle
    local fontStyle = v1.fontStyle
    local v4 = GetFontFromFontStyle(fontStyle)
    local FontSize = if not fontStyle.RelativeSize then
        fontStyle.FontSize
    else
        BaseSize * fontStyle.RelativeSize
    local maxSize = v1.maxSize
    local v5 = GetTextSize(v1.Text, FontSize, v4, maxSize)

    return React.createElement(
        GenericTextLabel,
        Cryo.Dictionary.join(
            v1,
            {
                emoji = Cryo.None,
                emojiOnActivated = Cryo.None,
                colorStyle = colorStyle,
                Size = UDim2.fromOffset(math.min(v5.X, maxSize.X - FontSize), v5.Y),
            }
        ),
        {
            Emoji = v3
                and React.createElement(
                    Emoji,
                    {
                        emoji = v1.emoji,
                        onActivated = v1.emojiOnActivated,
                        textFont = v4,
                        textSize = FontSize,
                        Position = UDim2.fromScale(1, 0),
                    }
                ),
        }
    )
end