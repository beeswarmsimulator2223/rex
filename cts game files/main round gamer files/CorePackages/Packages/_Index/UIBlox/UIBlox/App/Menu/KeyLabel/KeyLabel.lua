-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Menu.KeyLabel.KeyLabel
-- Decompile time: 4.92 ms

local Parent_4 = script.Parent
local Parent = Parent_4.Parent.Parent
local Parent_2 = Parent.Parent
local Parent_3 = Parent_2.Parent
local normalizeFontFace = require(Parent_3.Foundation).Utility.normalizeFontFace
local React = require(Parent_3.React)
local LuauPolyfill = require(Parent_3.LuauPolyfill)

require(Parent_4.Types)

local Constants = require(Parent_4.Constants)
local Utilities = require(Parent_4.Utilities)
local useStyle = require(Parent_2.Core.Style.useStyle)
local GetFontFromFontStyle = require(Parent_2.Core.Text.GetFontFromFontStyle)
local Images = require(Parent.ImageSet.Images)
local Label = (require(Parent_2.Core.ImageSet.ImageSetComponent)).Label

return function(a1)
    -- Line: 43
    -- upvalues: useStyle (val), Constants (val), Utilities (val), React (val), Images (val), Label (val)
    -- upvalues: LuauPolyfill (val), normalizeFontFace (val), GetFontFromFontStyle (val)
    -- types: a1: table
    local v1 = useStyle()
    local Theme = v1.Theme
    local iconThemeKey = a1.iconThemeKey or Constants.DEFAULT_ICON_THEME
    local v2 = Theme[iconThemeKey]
    local v3 = Utilities.getKeyCodeContent(a1.keyCode)
    local v4 = Utilities.getWidthFromContent(v3, v1.Font)
    local v5 = {
        AnchorPoint = a1.AnchorPoint,
        Position = a1.Position,
        LayoutOrder = a1.LayoutOrder,
        ZIndex = a1.ZIndex,
    }
    v5[React.Change.AbsoluteSize] = a1[React.Change.AbsoluteSize]
    v5.Size = UDim2.fromOffset(v4, Constants.HEIGHT)

    if v3.inputType ~= "keyboard" then
        if v3.inputType == "gamepad" then
            return React.createElement(
                Label,
                LuauPolyfill.Object.assign(
                    v5,
                    {
                        BackgroundTransparency = 1,
                        Image = v3.content,
                        ImageColor3 = v2.Color,
                        ImageTransparency = v2.Transparency,
                    }
                )
            )
        end

        assert(false, (string.format("Unreachable: Invalid inputType value: \"%s\"", v3.inputType)))

        return
    end

    local Theme_2 = v1.Theme
    local textThemeKey = a1.textThemeKey or Constants.DEFAULT_TEXT_THEME
    local v6 = Theme_2[textThemeKey]
    local Font = v1.Font
    local BaseSize = Font.BaseSize
    local CaptionHeader = Font.CaptionHeader
    local v7 = BaseSize * CaptionHeader.RelativeSize
    local content_2 = ""
    local v8 = nil

    if type(v3.content) ~= "string" then
        local v9 = v3.content.ImageRectSize / Images.ImagesResolutionScale
        v8 = React.createElement(
            Label,
            {
                BackgroundTransparency = 1,
                Image = v3.content,
                ImageColor3 = v6.Color,
                ImageTransparency = v6.Transparency,
                Size = UDim2.fromOffset(v9.X, v9.Y),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
            }
        )
    else
        content_2 = v3.content
    end

    return React.createElement(
        Label,
        LuauPolyfill.Object.assign(
            v5,
            {
                BackgroundTransparency = 1,
                ImageTransparency = v2.Transparency,
                ImageColor3 = v2.Color,
                Image = Images["icons/controls/keys/key_single"],
                ScaleType = Enum.ScaleType.Slice,
                SliceCenter = Rect.new(Vector2.new(10, 9), Vector2.new(25, 25)),
            }
        ),
        {
            LabelContent = React.createElement(
                "TextLabel",
                {
                    BackgroundTransparency = 1,
                    RichText = false,
                    Text = content_2,
                    TextColor3 = v6.Color,
                    TextTransparency = v6.Transparency,
                    TextXAlignment = Enum.TextXAlignment.Center,
                    TextYAlignment = Enum.TextYAlignment.Center,
                    TextSize = v7,
                    FontFace = normalizeFontFace(GetFontFromFontStyle(CaptionHeader)),
                    Position = UDim2.fromOffset(0, Constants.TEXT_CENTER_OFFSET),
                    Size = UDim2.fromScale(1, 1),
                },
                {Icon = v8}
            ),
        }
    )
end