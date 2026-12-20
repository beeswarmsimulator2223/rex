-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Indicator.StatGroup
-- Decompile time: 4.09 ms

local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent
local Core = Parent_2.Core
local Parent_3 = Parent_2.Parent
local React = require(Parent_3.React)
local normalizeFontFace = require(Parent_3.Foundation).Utility.normalizeFontFace
local Images = require(Parent.ImageSet.Images)
local ImageSetComponent = require(Core.ImageSet.ImageSetComponent)
local useStyle = require(Core.Style.useStyle)

require(Parent.Style.Fonts)

local function renderStatItem(a1, a2, a3, a4)
    -- Line: 28
    -- upvalues: React (val), ImageSetComponent (val), Images (val), normalizeFontFace (val)
    local Tokens = a4.Tokens
    local Font = a4.Font
    local v1 = Font.BaseSize * Font.Body.RelativeSize
    local v2 = v1 + Tokens.Size.Size_200
    local Size_50 = Tokens.Size.Size_50
    local Size_400 = Tokens.Size.Size_400
    local Default = Tokens.Color.Content.Default
    local Default_2 = Tokens.Color.Content.Default

    return React.createElement(
        "Frame",
        a1,
        {
            UIListLayout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Horizontal,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    Padding = UDim.new(0, Size_50),
                }
            ),
            Icon = React.createElement(
                ImageSetComponent.Label,
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    Size = UDim2.fromOffset(Size_400, Size_400),
                    Image = Images[a2],
                    ImageTransparency = Default.Transparency,
                    ImageColor3 = Default.Color3,
                    AnchorPoint = Vector2.new(0, 0.5),
                }
            ),
            Label = React.createElement(
                "TextLabel",
                {
                    BackgroundTransparency = 1,
                    TextWrapped = false,
                    LayoutOrder = 2,
                    Size = UDim2.fromScale(0, 0),
                    AutomaticSize = Enum.AutomaticSize.XY,
                    Text = a3,
                    FontFace = normalizeFontFace(Font.Body.Font),
                    TextSize = v1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Center,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                    TextColor3 = Default_2.Color3,
                    TextTransparency = Default_2.Transparency,
                },
                {
                    UISizeConstraint = React.createElement(
                        "UISizeConstraint",
                        {MaxSize = Vector2.new(Tokens.Size.Size_1400, (1 / 0))}
                    ),
                    UiTextSizeConstraint = React.createElement(
                        "UITextSizeConstraint",
                        {MaxTextSize = v2}
                    ),
                }
            ),
        }
    )
end

return function(a1) -- Line: 80; upvalues: useStyle (val), React (val), renderStatItem (val); types: a1: table
    local v1 = useStyle()
    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 1, 0),
            AutomaticSize = Enum.AutomaticSize.X,
        },
        {
            UIListLayout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Horizontal,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    Padding = UDim.new(0, v1.Tokens.Size.Size_200),
                }
            ),
            RatingStats = renderStatItem(
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    Size = UDim2.fromScale(0, 0),
                    AutomaticSize = Enum.AutomaticSize.XY,
                },
                "icons/status/games/rating_small",
                a1.ratingText,
                v1
            ),
            PlayingStats = if a1.playingText == nil then
                nil
            else
                renderStatItem(
                    {
                        BackgroundTransparency = 1,
                        LayoutOrder = 2,
                        Size = UDim2.fromScale(0, 0),
                        AutomaticSize = Enum.AutomaticSize.XY,
                    },
                    "icons/status/games/people-playing_small",
                    a1.playingText,
                    v1
                ),
        }
    )
end