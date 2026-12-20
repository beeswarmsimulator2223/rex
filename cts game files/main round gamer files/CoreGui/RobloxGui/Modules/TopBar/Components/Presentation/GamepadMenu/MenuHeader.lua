-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Components.Presentation.GamepadMenu.MenuHeader
-- Decompile time: 4.78 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local t = require(CorePackages.Packages.t)
local UIBlox = require(CorePackages.Packages.UIBlox)
local normalizeFontFace = require(CorePackages.Packages.Foundation).Utility.normalizeFontFace
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local withStyle = UIBlox.Core.Style.withStyle
local Images = UIBlox.App.ImageSet.Images
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local u36 = Images["icons/imageUnavailable"]
local u37 = Images["component_assets/circle_17"]
local u43 = Rect.new(8, 8, 9, 9)
local v1 = Roact.PureComponent:extend("MenuHeader")
v1.validateProps = t.strictInterface({gameName = t.string, layoutOrder = t.integer, height = t.numberPositive})

function v1.render(a1)
    -- Line: 40
    -- upvalues: withStyle (val), Roact (val), ImageSetLabel (val), u37 (val), u43 (val), u36 (val)
    -- upvalues: normalizeFontFace (val)
    return withStyle(function(a1_2)
        -- Line: 41
        -- upvalues: Roact (upval), ImageSetLabel (upval), u37 (upval), u43 (upval), u36 (upval), a1 (val)
        -- upvalues: normalizeFontFace (upval)
        local v1
        local Theme = a1_2.Theme
        local Font = a1_2.Font

        if game.GameId ~= 0 then
            local v2 = ("rbxthumb://type=GameIcon&id=%d&w=%d&h=%d"):format(game.GameId, 128, 128)
            v1 = Roact.createElement(
                "ImageLabel",
                {
                    LayoutOrder = 1,
                    BackgroundTransparency = 1,
                    Size = UDim2.fromOffset(80, 80),
                    Image = v2,
                }
            )
        else
            v1 = Roact.createElement(
                ImageSetLabel,
                {
                    BackgroundTransparency = 1,
                    Image = u37,
                    SliceCenter = u43,
                    ScaleType = Enum.ScaleType.Slice,
                    Size = UDim2.fromOffset(80, 80),
                    ImageColor3 = a1_2.Theme.PlaceHolder.Color,
                    ImageTransparency = a1_2.Theme.PlaceHolder.Transparency,
                },
                {
                    PlaceholderIcon = Roact.createElement(
                        ImageSetLabel,
                        {
                            BackgroundTransparency = 1,
                            Size = UDim2.fromOffset(44, 44),
                            Position = UDim2.fromScale(0.5, 0.5),
                            Image = u36,
                            ImageColor3 = a1_2.Theme.UIDefault.Color,
                            ImageTransparency = a1_2.Theme.UIDefault.Transparency,
                            AnchorPoint = Vector2.new(0.5, 0.5),
                        }
                    ),
                }
            )
        end

        return Roact.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                LayoutOrder = a1.props.layoutOrder,
                Size = UDim2.new(1, 0, 0, a1.props.height),
            },
            {
                ContentsFrame = Roact.createElement(
                    "Frame",
                    {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)},
                    {
                        Layout = Roact.createElement(
                            "UIListLayout",
                            {
                                SortOrder = Enum.SortOrder.LayoutOrder,
                                FillDirection = Enum.FillDirection.Horizontal,
                                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                                VerticalAlignment = Enum.VerticalAlignment.Center,
                                Padding = UDim.new(0, 20),
                            }
                        ),
                        Padding = Roact.createElement(
                            "UIPadding",
                            {
                                PaddingLeft = UDim.new(0, 20),
                                PaddingRight = UDim.new(0, 20),
                            }
                        ),
                        GameIcon = v1,
                        TextFrame = Roact.createElement(
                            "Frame",
                            {
                                LayoutOrder = 2,
                                BackgroundTransparency = 1,
                                Size = UDim2.new(1, -100, 1, 0),
                            },
                            {
                                TextLabel = Roact.createElement(
                                    "TextLabel",
                                    {
                                        BackgroundTransparency = 1,
                                        TextWrapped = true,
                                        Size = UDim2.new(1, 0, 1, -45),
                                        Position = UDim2.fromOffset(0, 25),
                                        FontFace = normalizeFontFace(a1_2.Tokens.Typography.HeadingSmall.Font),
                                        Text = a1.props.gameName,
                                        TextSize = Font.BaseSize * Font.Header1.RelativeSize,
                                        TextColor3 = Theme.TextEmphasis.Color,
                                        TextTransparency = Theme.TextEmphasis.TextTransparency,
                                        TextXAlignment = Enum.TextXAlignment.Left,
                                        TextYAlignment = Enum.TextYAlignment.Top,
                                        TextTruncate = Enum.TextTruncate.AtEnd,
                                    }
                                ),
                            }
                        ),
                    }
                ),
                Divider = Roact.createElement(
                    "Frame",
                    {
                        BorderSizePixel = 0,
                        Size = UDim2.new(1, 0, 0, 1),
                        Position = UDim2.fromScale(0, 1),
                        AnchorPoint = Vector2.new(0, 1),
                        BackgroundTransparency = Theme.Divider.Transparency,
                        BackgroundColor3 = Theme.Divider.Color,
                    }
                ),
            }
        )
    end)
end

return RoactRodux.UNSTABLE_connect2(
    function(a1) -- Line: 139
        return {gameName = a1.gameInfo.name}
    end,
    nil
)(v1)