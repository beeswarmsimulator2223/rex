-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.SystemMessage
-- Decompile time: 5.50 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local Roact = require(Parent.Roact)
local memoize = require(Parent.AppCommonLib).memoize
local UIBlox = require(Parent.UIBlox)
local Foundation = require(Parent.Foundation)
local GetTextSize = require(Parent.Style).GetTextSize
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local withStyle = UIBlox.Style.withStyle
local v1 = Roact.PureComponent:extend("SystemMessage")
v1.defaultProps = {Text = "PLACEHOLDER This message could not be displayed", maxWidth = 250}

function v1.init(a1) -- Line: 27; upvalues: memoize (val), GetTextSize (val)
    a1.calculateSize = memoize(function(a1, a2, a3, a4) -- Line: 28; upvalues: GetTextSize (upval)
        return GetTextSize(a1, a4, a3, Vector2.new(a2, 1000))
    end)
end

function v1.render(a1) -- Line: 33; upvalues: withStyle (val), Roact (val), normalizeFontFace (val)
    return withStyle(function(a1_2) -- Line: 34; upvalues: a1 (val), Roact (upval), normalizeFontFace (upval)
        local v1 = a1_2.Font.BaseSize * a1_2.Font.CaptionBody.RelativeSize
        local v2 = a1.calculateSize(a1.props.Text, a1.props.maxWidth, a1_2.Tokens.Typography.BodySmall.Font, v1)

        return Roact.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                LayoutOrder = a1.props.LayoutOrder,
                Size = UDim2.new(1, 0, 0, 30 + v2.Y + 8),
            },
            {
                UiListLayout = Roact.createElement(
                    "UIListLayout",
                    {
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                    }
                ),
                Padding = Roact.createElement(
                    "UIPadding",
                    {PaddingTop = UDim.new(0, 20)}
                ),
                GreyBox = Roact.createElement(
                    "ImageLabel",
                    {
                        BorderSizePixel = 0,
                        Image = "rbxasset://textures/ui/LuaChat/9-slice/system-message.png",
                        ImageTransparency = 1,
                        BackgroundTransparency = 1,
                        LayoutOrder = 2,
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.new(0.5, 0, 0.5, 0),
                        ScaleType = Enum.ScaleType.Slice,
                        Size = UDim2.new(0, math.min(a1.props.maxWidth, v2.X) + 12, 0, v2.Y + 8),
                        SliceCenter = Rect.new(3, 3, 4, 4),
                    },
                    {
                        SystemText = Roact.createElement(
                            "TextLabel",
                            {
                                BackgroundTransparency = 1,
                                BorderSizePixel = 0,
                                TextWrapped = true,
                                AnchorPoint = Vector2.new(0.5, 0.5),
                                FontFace = normalizeFontFace(a1_2.Tokens.Typography.BodySmall.Font),
                                Position = UDim2.new(0.5, 0, 0.5, 0),
                                Size = UDim2.new(1, 0, 1, 0),
                                Text = a1.props.Text,
                                TextColor3 = a1_2.Theme.TextDefault.Color,
                                TextSize = v1,
                                TextTransparency = a1_2.Theme.TextDefault.Transparency,
                            }
                        ),
                    }
                ),
            }
        )
    end)
end

return v1