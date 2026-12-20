-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialCommon.SocialCommon.Components.CarouselGenericSquareTile
-- Decompile time: 8.37 ms

local Parent = script:FindFirstAncestor("SocialCommon").Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local Dash = require(Parent.Dash)
local Text = require(Parent.AppCommonLib).Text
local useStyle = UIBlox.Core.Style.useStyle
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local ImageSetButton = UIBlox.Core.ImageSet.ImageSetButton
local StyledTextLabel = UIBlox.App.Text.StyledTextLabel
local IconSize = UIBlox.App.Constant.IconSize
local Badge = UIBlox.App.Indicator.Badge
local Colors = UIBlox.App.Style.Colors
local useImpressionsTagger = require(Parent.Impressions).useImpressionsTagger
local u44 = {icon = "", labelText = "", tileSize = 100, borderThickness = 0}

function u44.onActivated() -- Line: 62
end

u44.iconSize = IconSize.Large
u44.cornerRadius = UDim.new(0, 8)
u44.styleProps = {containFooterInTileSize = false, textXAlignment = Enum.TextXAlignment.Center}

return function(a1)
    -- Line: 73
    -- upvalues: Dash (val), u44 (val), useStyle (val), Text (val), React (val), useImpressionsTagger (val)
    -- upvalues: ImageSetButton (val), ImageSetLabel (val), Colors (val), Badge (val), StyledTextLabel (val)
    local v1 = Dash.join(
        u44,
        a1 or {}
    )
    local v2 = useStyle()
    local Font = v2.Font
    local styleProps = v1.styleProps
    local font = if not styleProps.font then Font.CaptionHeader else styleProps.font
    local v3 = Text.GetTextHeight(v1.labelText, font.Font, Font.BaseSize * font.RelativeSize)
    local v4 = v1.tileSize - v1.borderThickness
    local v5 = v4

    if v1.styleProps.containFooterInTileSize then
        v5 = v4 - v3 * 2 - 8
    end

    if v1.impressionsTag then
        useImpressionsTagger(React.useRef(nil), v1.impressionsTag, v1.LayoutOrder)
    end

    local createElement = React.createElement
    local v6 = {
        BackgroundTransparency = 1,
        LayoutOrder = v1.LayoutOrder,
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.fromOffset(v5, 0),
        ref = nil,
    }
    local v7 = {
        UIPadding = React.createElement(
            "UIPadding",
            {PaddingTop = UDim.new(0, v1.borderThickness)}
        ),
        UIListLayout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Vertical,
                VerticalAlignment = Enum.VerticalAlignment.Bottom,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 8),
            }
        ),
    }
    local createElement_4 = React.createElement
    local v8 = {
        Size = UDim2.fromOffset(v5, v5),
        BackgroundColor3 = v2.Theme.BackgroundUIDefault.Color,
        BackgroundTransparency = v2.Theme.BackgroundUIDefault.Transparency,
    }
    v8[React.Event.Activated] = v1.onActivated
    v8.LayoutOrder = 1
    local v9 = {
        UICorner = React.createElement(
            "UICorner",
            {CornerRadius = v1.cornerRadius}
        ),
        UIStroke = React.createElement(
            "UIStroke",
            {
                Color = v2.Theme.Divider.Color,
                Transparency = v2.Theme.Divider.Transparency,
                Thickness = v1.borderThickness,
            }
        ),
        Icon = React.createElement(
            ImageSetLabel,
            {
                BackgroundTransparency = 1,
                AnchorPoint = Vector2.new(0.5, 0.5),
                ImageTransparency = v2.Theme.IconEmphasis.Transparency,
                ImageColor3 = Colors.White,
                Image = v1.icon,
                Size = UDim2.fromOffset(v1.iconSize, v1.iconSize),
                Position = UDim2.fromScale(0.5, 0.5),
            }
        ),
    }
    local badgeValue = v1.badgeValue
        and React.createElement(
            Badge,
            {
                anchorPoint = Vector2.new(1, 0),
                position = UDim2.fromOffset(v1.tileSize - 8, 8),
                value = v1.badgeValue,
            }
        )
    v9.Badge = badgeValue
    v7.Tile = createElement_4(ImageSetButton, v8, v9)
    local createElement_9 = React.createElement
    v8 = {
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.fromScale(1, 0),
    }
    v8[React.Event.Activated] = v1.onActivated
    v8.LayoutOrder = 2
    v7.Label = createElement_9(
        ImageSetButton,
        v8,
        {
            Text = React.createElement(
                StyledTextLabel,
                {
                    fluidSizing = false,
                    richText = false,
                    lineHeight = 1,
                    text = v1.labelText,
                    fontStyle = font,
                    colorStyle = v2.Theme.TextEmphasis,
                    size = UDim2.fromOffset(v5, v3 * 2),
                    textTruncate = Enum.TextTruncate.AtEnd,
                    textXAlignment = styleProps.textXAlignment,
                    textYAlignment = Enum.TextYAlignment.Top,
                }
            ),
        }
    )

    return createElement("Frame", v6, v7)
end