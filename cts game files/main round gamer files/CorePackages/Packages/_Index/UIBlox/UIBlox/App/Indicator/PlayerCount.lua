-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Indicator.PlayerCount
-- Decompile time: 6.59 ms

local App = script:FindFirstAncestor("App")
local Parent = App.Parent
local Parent_2 = Parent.Parent
local React = require(Parent_2.React)

require(App.ImageSet.ImagesTypes)

local IconSize = require(App.ImageSet.Enum.IconSize)
local getIconSize = require(App.ImageSet.getIconSize)
local StatWidget = require(App.Indicator.StatWidget)

require(App.Style.Fonts)

local useStyle = require(Parent.Core.Style.useStyle)
local GetTextSize = require(Parent.Core.Text.GetTextSize)
local GetFontFromFontStyle = require(Parent.Core.Text.GetFontFromFontStyle)
local UIBloxConfig = require(Parent.UIBloxConfig)

require(Parent.App.Style.StyleTypes)

local u56 = getIconSize(IconSize.Large)

local function getTextWidth(a1, a2, a3) -- Line: 33; upvalues: GetFontFromFontStyle (val), GetTextSize (val)
    local v1 = a2.RelativeSize * a3.Font.BaseSize
    local v2 = Vector2.new(10000, 10000)

    return GetTextSize(a1, v1, GetFontFromFontStyle(a2), v2).X
end

local function getMeasuredSectionWidth(a1, a2)
    -- Line: 41
    -- upvalues: UIBloxConfig (val), getIconSize (val), IconSize (val), u56 (val), GetFontFromFontStyle (val)
    -- upvalues: GetTextSize (val)
    local v1 = if not UIBloxConfig.enableScalingForSomeEdpIcons then
        u56
    else
        getIconSize(IconSize.Large, a2)
    local countText = a1.countText
    local Title = a2.Font.Title
    local v2 = Title.RelativeSize * a2.Font.BaseSize
    local v3 = Vector2.new(10000, 10000)
    local X = (GetTextSize(countText, v2, GetFontFromFontStyle(Title), v3)).X
    local labelText = a1.labelText
    local CaptionHeader = a2.Font.CaptionHeader
    v3 = CaptionHeader.RelativeSize * a2.Font.BaseSize
    local v4 = Vector2.new(10000, 10000)

    return math.max(X, (GetTextSize(labelText, v3, GetFontFromFontStyle(CaptionHeader), v4)).X)
        + v1
        + 12
end

return function(a1)
    -- Line: 48
    -- upvalues: useStyle (val), UIBloxConfig (val), getIconSize (val), IconSize (val), u56 (val)
    -- upvalues: GetFontFromFontStyle (val), GetTextSize (val), React (val), StatWidget (val)
    -- types: a1: table
    local v1 = useStyle()
    local countLeft = a1.countLeft
    local v2 = if not UIBloxConfig.enableScalingForSomeEdpIcons then
        u56
    else
        getIconSize(IconSize.Large, v1)
    local countText = countLeft.countText
    local Title = v1.Font.Title
    local v3 = Title.RelativeSize * v1.Font.BaseSize
    local v4 = Vector2.new(10000, 10000)
    local X = (GetTextSize(countText, v3, GetFontFromFontStyle(Title), v4)).X
    local labelText = countLeft.labelText
    local CaptionHeader = v1.Font.CaptionHeader
    v4 = CaptionHeader.RelativeSize * v1.Font.BaseSize
    local v5 = Vector2.new(10000, 10000)
    local v6 = math.max(X, (GetTextSize(labelText, v4, GetFontFromFontStyle(CaptionHeader), v5)).X)
        + v2
        + 12
    local countRight = a1.countRight
    local v7 = if not UIBloxConfig.enableScalingForSomeEdpIcons then
        u56
    else
        getIconSize(IconSize.Large, v1)
    local countText_2 = countRight.countText
    local Title_2 = v1.Font.Title
    v4 = Title_2.RelativeSize * v1.Font.BaseSize
    v5 = Vector2.new(10000, 10000)
    local X_3 = (GetTextSize(countText_2, v4, GetFontFromFontStyle(Title_2), v5)).X
    local labelText_2 = countRight.labelText
    local CaptionHeader_2 = v1.Font.CaptionHeader
    v5 = CaptionHeader_2.RelativeSize * v1.Font.BaseSize
    local v8 = Vector2.new(10000, 10000)
    v2 = v6
        / (v6
            + (math.max(X_3, (GetTextSize(labelText_2, v5, GetFontFromFontStyle(CaptionHeader_2), v8)).X)
                + v7
                + 12))
    local countLeft_2 = a1.countLeft
    local countRight_2 = a1.countRight

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 1, 0),
            LayoutOrder = a1.layoutOrder,
            AutomaticSize = Enum.AutomaticSize.Y,
        },
        {
            LeftSection = React.createElement(
                StatWidget,
                {
                    layoutOrder = 1,
                    countText = countLeft_2.countText,
                    labelText = countLeft_2.labelText,
                    icon = countLeft_2.icon,
                    position = UDim2.new(0, 0, 0, 0),
                    anchorPoint = Vector2.new(0, 0),
                    size = UDim2.new(v2, 0, 1, 0),
                    horizontalAlignment = Enum.HorizontalAlignment.Left,
                    styleProps = if not UIBloxConfig.enableScalingForSomeEdpIcons then
                        nil
                    else
                        {iconSize = math.floor((getIconSize(IconSize.Large, v1)))},
                }
            ),
            RightSection = React.createElement(
                StatWidget,
                {
                    layoutOrder = 2,
                    countText = countRight_2.countText,
                    labelText = countRight_2.labelText,
                    icon = countRight_2.icon,
                    position = UDim2.new(1, 0, 0, 0),
                    anchorPoint = Vector2.new(1, 0),
                    size = UDim2.new(1 - v2, 0, 1, 0),
                    horizontalAlignment = Enum.HorizontalAlignment.Right,
                    styleProps = if not UIBloxConfig.enableScalingForSomeEdpIcons then
                        nil
                    else
                        {iconSize = math.floor((getIconSize(IconSize.Large, v1)))},
                }
            ),
        }
    )
end