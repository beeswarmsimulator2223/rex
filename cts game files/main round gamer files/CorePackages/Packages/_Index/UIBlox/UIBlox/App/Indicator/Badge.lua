-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Indicator.Badge
-- Decompile time: 6.12 ms

local Parent = script.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local Roact = require(Parent_2.Roact)
local t = require(Parent_2.t)
local withStyle = require(Parent.Core.Style.withStyle)
local GetTextSize = require(Parent.Core.Text.GetTextSize)
local GetFontFromFontStyle = require(Parent.Core.Text.GetFontFromFontStyle)
local GenericTextLabel = require(Parent.Core.Text.GenericTextLabel.GenericTextLabel)
local Images = require(Parent.App.ImageSet.Images)
local ImageSetComponent = require(Parent.Core.ImageSet.ImageSetComponent)
local BadgeStates = require(script.Parent.Enum.BadgeStates)
local BadgeVariant = require(script.Parent.Enum.BadgeVariant)
local divideTransparency = require(Parent.Utility.divideTransparency)
local u58 = Images["component_assets/circle_25"]
local u59 = Images["component_assets/circle_21"]
local v1 = Roact.PureComponent:extend("Badge")
v1.validateProps = t.strictInterface({
    position = t.optional(t.UDim2),
    anchorPoint = t.optional(t.Vector2),
    disabled = t.optional(t.boolean),
    hasShadow = t.optional(t.boolean),
    value = t.union(t.string, t.integer, BadgeStates.isEnumValue),
    badgeVariant = t.optional(BadgeVariant.isEnumValue),
    layoutOrder = t.optional(t.integer),
})
v1.defaultProps = {
    disabled = false,
    hasShadow = false,
    position = UDim2.new(0, 0, 0, 0),
    anchorPoint = Vector2.new(0, 0),
    badgeVariant = BadgeVariant.Default,
}

function v1.render(a1)
    -- Line: 66
    -- upvalues: withStyle (val), t (val), BadgeStates (val), GetFontFromFontStyle (val), GetTextSize (val)
    -- upvalues: BadgeVariant (val), Roact (val), ImageSetComponent (val), Images (val), divideTransparency (val)
    -- upvalues: u58 (val), u59 (val), GenericTextLabel (val)
    return withStyle(function(a1_2)
        -- Line: 67
        -- upvalues: a1 (val), t (upval), BadgeStates (upval), GetFontFromFontStyle (upval), GetTextSize (upval)
        -- upvalues: BadgeVariant (upval), Roact (upval), ImageSetComponent (upval), Images (upval)
        -- upvalues: divideTransparency (upval), u58 (upval), u59 (upval), GenericTextLabel (upval)
        local Theme = a1_2.Theme
        local Font = a1_2.Font
        local v1 = tostring(a1.props.value)

        if not t.number(a1.props.value) then
            if t.string(a1.props.value)
                and 4 < (utf8.len(utf8.nfcnormalize(a1.props.value))) then
                v1 = (string.sub(a1.props.value, 1, (utf8.offset(a1.props.value, 4)) - 1))
                    .. "..."
            end
        elseif 99 < a1.props.value then
            v1 = "99+"
        elseif t.string(a1.props.value)
            and 4 < (utf8.len(utf8.nfcnormalize(a1.props.value))) then
            v1 = (string.sub(a1.props.value, 1, (utf8.offset(a1.props.value, 4)) - 1))
                .. "..."
        end

        if a1.props.value == BadgeStates.isEmpty then
            v1 = ""
        end

        local v2 = Font.CaptionBody.RelativeSize * a1_2.Font.BaseSize
        local v3 = GetFontFromFontStyle(Font.CaptionBody)
        local v4 = GetTextSize(v1, v2, v3, Vector2.new(10000, 10000)).X + 10 + 4

        if v4 < 24 then
            v4 = 24
        end

        local v5 = 24

        if a1.props.value == BadgeStates.isEmpty then
            v4 = 12
            v5 = 12
        end

        local Contrast = a1_2.Tokens.Color.System.Contrast
        local v6 = {
            Color = a1_2.Tokens.Inverse.Content.Emphasis.Color3,
            Transparency = a1_2.Tokens.Inverse.Content.Emphasis.Transparency,
        }

        if a1.props.badgeVariant == BadgeVariant.Alert then
            Contrast = a1_2.Tokens.Color.System.Alert
            v6 = {
                Color = a1_2.Tokens.Color.Extended.White.White_100.Color3,
                Transparency = a1_2.Tokens.Inverse.Content.Emphasis.Transparency,
            }
        end

        local createElement = Roact.createElement
        local v7 = {
            BackgroundTransparency = 1,
            Position = a1.props.position,
            AnchorPoint = a1.props.anchorPoint,
            Size = UDim2.fromOffset(v4, v5),
            LayoutOrder = a1.props.layoutOrder,
        }
        local v8 = {}
        local hasShadow = a1.props.hasShadow
            and Roact.createElement(
                ImageSetComponent.Label,
                {
                    ZIndex = 1,
                    BackgroundTransparency = 1,
                    Position = UDim2.fromScale(0.5, 0.5),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Size = UDim2.new(1, 12, 1, 12),
                    Image = Images["component_assets/dropshadow_25"],
                    ScaleType = Enum.ScaleType.Slice,
                    SliceCenter = Rect.new(18, 18, 19, 19),
                }
            )
        v8.Shadow = hasShadow
        v8.Background = Roact.createElement(
            ImageSetComponent.Label,
            {
                ZIndex = 2,
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 1),
                ImageColor3 = Theme.BackgroundDefault.Color,
                ImageTransparency = divideTransparency(Theme.BackgroundDefault.Transparency, if not a1.props.disabled then 1 else 2),
                Image = u58,
                ScaleType = Enum.ScaleType.Slice,
                SliceCenter = Rect.new(14, 14, 15, 15),
            }
        )
        v8.Inner = Roact.createElement(
            ImageSetComponent.Label,
            {
                ZIndex = 3,
                BackgroundTransparency = 1,
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Size = UDim2.new(1, -4, 1, -4),
                ImageColor3 = Contrast.Color3,
                ImageTransparency = divideTransparency(Contrast.Transparency, if not a1.props.disabled then 1 else 2),
                Image = u59,
                ScaleType = Enum.ScaleType.Slice,
                SliceCenter = Rect.new(12, 12, 13, 13),
            },
            {
                TextLabel = Roact.createElement(
                    GenericTextLabel,
                    {
                        BackgroundTransparency = 1,
                        fontStyle = Font.CaptionBody,
                        colorStyle = v6,
                        Text = v1,
                        Position = UDim2.fromScale(0.5, 0.5),
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Size = UDim2.fromScale(1, 1),
                        TextXAlignment = Enum.TextXAlignment.Center,
                        TextYAlignment = Enum.TextYAlignment.Center,
                    }
                ),
            }
        )

        return createElement("Frame", v7, v8)
    end)
end

return v1