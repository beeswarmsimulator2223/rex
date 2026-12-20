-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Components.Presentation.GamepadMenu.MenuCell
-- Decompile time: 4.43 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local t = require(CorePackages.Packages.t)
local UIBlox = require(CorePackages.Packages.UIBlox)
local normalizeFontFace = require(CorePackages.Packages.Foundation).Utility.normalizeFontFace
local withStyle = UIBlox.Core.Style.withStyle
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local v1 = Roact.PureComponent:extend("MenuCell")
v1.validateProps = t.strictInterface({
    layoutOrder = t.integer,
    icon = t.optional(t.union(t.table, t.string)),
    iconComponent = t.optional(t.table),
    localizationKey = t.string,
    height = t.numberPositive,
    hasDivider = t.boolean,
    isSelected = t.boolean,
})

function v1.render(a1)
    -- Line: 35
    -- upvalues: withStyle (val), RobloxTranslator (val), Roact (val), ImageSetLabel (val), normalizeFontFace (val)
    return withStyle(function(a1_2)
        -- Line: 36
        -- upvalues: RobloxTranslator (upval), a1 (val), Roact (upval), ImageSetLabel (upval), normalizeFontFace (upval)
        local Theme = a1_2.Theme
        local Font = a1_2.Font
        local v1 = RobloxTranslator:FormatByKey(a1.props.localizationKey)
        local createElement = Roact.createElement
        local v2 = {
            BackgroundTransparency = 1,
            LayoutOrder = a1.props.layoutOrder,
            Size = UDim2.new(1, 0, 0, a1.props.height),
        }
        local v3 = {}
        local isSelected = a1.props.isSelected
            and Roact.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 4, 1, 4),
                    Position = UDim2.fromScale(0.5, 0.5),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                },
                {
                    TopBorder = Roact.createElement(
                        "Frame",
                        {
                            BorderSizePixel = 0,
                            Size = UDim2.new(1, 0, 0, 2),
                            BackgroundTransparency = Theme.SystemPrimaryOnHover.Transparency,
                            BackgroundColor3 = Theme.SystemPrimaryOnHover.Color,
                        }
                    ),
                    LeftBorder = Roact.createElement(
                        "Frame",
                        {
                            BorderSizePixel = 0,
                            Size = UDim2.new(0, 2, 1, 0),
                            BackgroundTransparency = Theme.SystemPrimaryOnHover.Transparency,
                            BackgroundColor3 = Theme.SystemPrimaryOnHover.Color,
                        }
                    ),
                    RightBorder = Roact.createElement(
                        "Frame",
                        {
                            BorderSizePixel = 0,
                            Size = UDim2.new(0, 2, 1, 0),
                            Position = UDim2.fromScale(1, 0),
                            AnchorPoint = Vector2.new(1, 0),
                            BackgroundTransparency = Theme.SystemPrimaryOnHover.Transparency,
                            BackgroundColor3 = Theme.SystemPrimaryOnHover.Color,
                        }
                    ),
                    BottomBorder = Roact.createElement(
                        "Frame",
                        {
                            BorderSizePixel = 0,
                            Size = UDim2.new(1, 0, 0, 2),
                            Position = UDim2.fromScale(0, 1),
                            AnchorPoint = Vector2.new(0, 1),
                            BackgroundTransparency = Theme.SystemPrimaryOnHover.Transparency,
                            BackgroundColor3 = Theme.SystemPrimaryOnHover.Color,
                        }
                    ),
                }
            )
        v3.SelectedFrame = isSelected
        local createElement_7 = Roact.createElement
        local v4 = {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)}
        local v5 = {
            Layout = Roact.createElement(
                "UIListLayout",
                {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    Padding = UDim.new(0, 12),
                }
            ),
            Padding = Roact.createElement(
                "UIPadding",
                {PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12)}
            ),
        }
        local createElement_10 = Roact.createElement
        local v6 = {BackgroundTransparency = 1, LayoutOrder = 1, Size = UDim2.fromOffset(36, 36)}
        local v7 = {}
        local v8 = false

        if a1.props.icon ~= nil then
            v8 = Roact.createElement(
                ImageSetLabel,
                {
                    BackgroundTransparency = 1,
                    Image = a1.props.icon,
                    Size = UDim2.fromScale(1, 1),
                    ImageTransparency = Theme.IconEmphasis.Transparency,
                    ImageColor3 = Theme.IconEmphasis.Color,
                }
            )
        end

        v7.IconLabel = v8
        v8 = false

        if a1.props.iconComponent ~= nil then
            v8 = Roact.createElement(a1.props.iconComponent)
        end

        v7.IconComponent = v8
        v5.IconFrame = createElement_10("Frame", v6, v7)
        v5.Text = Roact.createElement(
            "TextLabel",
            {
                BackgroundTransparency = 1,
                LayoutOrder = 2,
                Size = UDim2.new(1, -48, 1, 0),
                Text = v1,
                FontFace = normalizeFontFace(a1_2.Tokens.Typography.TitleLarge.Font),
                TextSize = Font.BaseSize * Font.Header2.RelativeSize,
                TextColor3 = Theme.TextEmphasis.Color,
                TextTransparency = Theme.TextEmphasis.TextTransparency,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Center,
                TextTruncate = Enum.TextTruncate.AtEnd,
            }
        )
        v3.CellContents = createElement_7("Frame", v4, v5)
        local hasDivider = a1.props.hasDivider
            and Roact.createElement(
                "Frame",
                {
                    BorderSizePixel = 0,
                    Size = UDim2.new(1, 0, 0, 1),
                    Position = UDim2.fromScale(0, 1),
                    AnchorPoint = Vector2.new(0, 1),
                    BackgroundTransparency = Theme.Divider.Transparency,
                    BackgroundColor3 = Theme.Divider.Color,
                }
            )
        v3.Divider = hasDivider

        return createElement("Frame", v2, v3)
    end)
end

return v1