-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.KeyLabel
-- Decompile time: 8.72 ms

local TextService = game:GetService("TextService")
local UserInputService = game:GetService("UserInputService")
local CorePackages = game:GetService("CorePackages")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local UIBlox = InGameMenuDependencies.UIBlox
local t = InGameMenuDependencies.t
local withStyle = UIBlox.Core.Style.withStyle
local Parent = script.Parent.Parent
local Assets = require(Parent.Resources.Assets)
local GlobalConfig = require(Parent.GlobalConfig)
local ThemedTextLabel = require(Parent.Components.ThemedTextLabel)
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local u42 = {[Enum.KeyCode.Escape] = {text = "ESC", fontKey = "Footer", width = 36}}
u42[Enum.KeyCode.Space] = {text = "Space", width = 92}
local LeftShift = Enum.KeyCode.LeftShift
u42[LeftShift] = {text = "Shift", width = 66, alignment = Enum.TextXAlignment.Left}
local LeftControl = Enum.KeyCode.LeftControl
u42[LeftControl] = {text = "Ctrl", width = 66, alignment = Enum.TextXAlignment.Left}
u42[Enum.KeyCode.LeftSuper] = {text = "Command"}
u42[Enum.KeyCode.LeftMeta] = {text = "fn"}
u42[Enum.KeyCode.LeftAlt] = {text = "Opt"}
u42[Enum.KeyCode.Tilde] = {text = "~", fontKey = "CaptionHeader"}
u42[Enum.KeyCode.F10] = {fontKey = "CaptionHeader", width = 36}
u42[Enum.KeyCode.F11] = {fontKey = "CaptionHeader", width = 36}
local Up = Enum.KeyCode.Up
u42[Up] = {image = Assets.Images.UpArrow}
local Down = Enum.KeyCode.Down
u42[Down] = {image = Assets.Images.DownArrow}
local Left = Enum.KeyCode.Left
u42[Left] = {image = Assets.Images.LeftArrow}
local Right = Enum.KeyCode.Right
u42[Right] = {image = Assets.Images.RightArrow}
local u104 = t.strictInterface({
    input = t.enum(Enum.KeyCode),
    borderThemeKey = t.optional(t.string),
    textThemeKey = t.optional(t.string),
    AnchorPoint = t.optional(t.Vector2),
    Position = t.optional(t.UDim2),
    LayoutOrder = t.optional(t.integer),
    ZIndex = t.optional(t.integer),
})

local function getLabelWidthAndContent(a1, a2, a3)
    -- Line: 71
    -- upvalues: u42 (val), Roact (val), ImageSetLabel (val), UserInputService (val), TextService (val)
    -- upvalues: ThemedTextLabel (val)
    local text, v1, width
    local v2 = u42[a1]

    if v2 and v2.image then
        return 36,
            (Roact.createElement(
                ImageSetLabel,
                {
                    BackgroundTransparency = 1,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Image = v2.image,
                    ImageColor3 = a2.Theme.IconEmphasis.Color,
                    ImageTransparency = a2.Theme.IconEmphasis.Transparency,
                    Position = UDim2.new(0.5, 0, 0.5, -1),
                    Size = UDim2.new(0, 16, 0, 16),
                }
            ))
    end

    local alignment = nil
    local StringForKeyCode = UserInputService:GetStringForKeyCode(a1)
    local v3 = ((if not v2 then if not StringForKeyCode then a1.Name else if StringForKeyCode == "" then a1.Name else StringForKeyCode else if not v2.text then if not StringForKeyCode then a1.Name else if StringForKeyCode == "" then a1.Name else StringForKeyCode else v2.text):len())
        < 3
    local fontKey = if not v2 or not v2.fontKey then
        if not v3 then "Footer" else "CaptionHeader"
    else
        v2.fontKey

    if not v2 then
        if not v3 then
            v1 = a2.Font[fontKey]
            width = TextService:GetTextSize(text, v1.RelativeSize * a2.Font.BaseSize, v1.Font, (Vector2.new((1 / 0), 36))).X
                + 28
        else
            width = 36
        end
    elseif v2.width then
        width = v2.width
    elseif not v3 then
        v1 = a2.Font[fontKey]
        width = TextService:GetTextSize(text, v1.RelativeSize * a2.Font.BaseSize, v1.Font, (Vector2.new((1 / 0), 36))).X
            + 28
    else
        width = 36
    end

    if v2 and v2.alignment then
        alignment = v2.alignment
    end

    return width,
        (Roact.createElement(
            ThemedTextLabel,
            {
                fontKey = fontKey,
                themeKey = a3 or "TextEmphasis",
                Text = text,
                Size = UDim2.new(1, 0, 1, 0),
                Position = UDim2.new(0, 0, 0, -1),
                TextXAlignment = alignment,
            }
        )), alignment
end

return function(a1)
    -- Line: 142
    -- upvalues: GlobalConfig (val), u104 (val), withStyle (val), getLabelWidthAndContent (val), Roact (val)
    -- upvalues: ImageSetLabel (val), Assets (val)
    if GlobalConfig.propValidation then
        assert((u104(a1)))
    end

    return withStyle(function(a1_2)
        -- Line: 147
        -- upvalues: a1 (val), getLabelWidthAndContent (upval), Roact (upval), ImageSetLabel (upval), Assets (upval)
        local v1 = a1_2.Theme[a1.borderThemeKey or "UIEmphasis"]
        local v2, v3, v4 = getLabelWidthAndContent(a1.input, a1_2, a1.textThemeKey)
        local v5 = nil

        if v4 then
            v5 = 9
        end

        return Roact.createElement(
            ImageSetLabel,
            {
                BackgroundTransparency = 1,
                ImageTransparency = v1.Transparency,
                ImageColor3 = v1.Color,
                Image = Assets.Images.KeyBorder,
                ScaleType = Enum.ScaleType.Slice,
                SliceCenter = Rect.new(Vector2.new(9, 7), Vector2.new(26, 26)),
                Size = UDim2.new(0, v2, 0, 36),
                Position = a1.Position,
                AnchorPoint = a1.AnchorPoint,
                LayoutOrder = a1.LayoutOrder,
                ZIndex = a1.ZIndex,
            },
            {
                Padding = v5
                    and Roact.createElement(
                        "UIPadding",
                        {
                            PaddingLeft = UDim.new(0, v5),
                            PaddingRight = UDim.new(0, v5),
                        }
                    ),
                LabelContent = v3,
            }
        )
    end)
end