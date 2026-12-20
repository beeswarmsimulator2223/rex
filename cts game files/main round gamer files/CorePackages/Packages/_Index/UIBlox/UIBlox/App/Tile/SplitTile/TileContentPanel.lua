-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Tile.SplitTile.TileContentPanel
-- Decompile time: 6.10 ms

local Parent = script.Parent.Parent.Parent.Parent
local Core = Parent.Core
local Parent_2 = Parent.Parent
local normalizeFontFace = require(Parent_2.Foundation).Utility.normalizeFontFace
local React = require(Parent_2.React)
local useStyle = require(Core.Style.useStyle)
local useTextSizeOffset = require(Parent.Core.Style.useTextSizeOffset)

require(Parent.App.Style.Fonts)
require(Parent.App.Style.StyleTypes)

local setDefault = require(Parent.Utility.setDefault)

return function(a1)
    -- Line: 46
    -- upvalues: useStyle (val), useTextSizeOffset (val), setDefault (val), React (val), normalizeFontFace (val)
    -- types: a1: table
    local v1, v2, v3, v4, v5
    local v6 = useStyle()
    local Settings = v6.Settings
    local v7 = useTextSizeOffset()
    local v8 = if not Settings.ReducedMotion then 8 else 6
    local contentTitle = a1.contentTitle
    local contentFooter = a1.contentFooter
    local v9 = setDefault(a1.textLineCount, 2)
    local v10 = setDefault(a1.hasSidePadding, true)

    if a1.outerPadding == nil then
        v4 = setDefault(a1.outerPadding, v8)
        v5 = v4
        v1 = v4
        v2 = v4
        v3 = v4
    elseif type(a1.outerPadding) ~= "number" then
        v5 = setDefault(a1.outerPadding.Left, v8)
        v1 = setDefault(a1.outerPadding.Right, v8)
        v2 = setDefault(a1.outerPadding.Top, v8)
        v3 = setDefault(a1.outerPadding.Bottom, v8)
    else
        v4 = setDefault(a1.outerPadding, v8)
        v5 = v4
        v1 = v4
        v2 = v4
        v3 = v4
    end

    v4 = setDefault(a1.titlePadding, v8)
    local panelHeight = a1.panelHeight
    local footerHeight = a1.footerHeight
    local Font = v6.Font
    local v11 = setDefault(a1.titleFont, Font.Header2)
    local Theme = v6.Theme
    local v12 = (Font.BaseSize + v7) * v11.RelativeSize * v9
    local TextEmphasis = Theme.TextEmphasis
    local createElement = React.createElement
    local v13 = {BackgroundTransparency = 1, Size = UDim2.new(UDim.new(1, 0), panelHeight)}
    local v14 = {
        UIListLayout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Vertical,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, v4),
            }
        ),
    }
    v14.Padding = React.createElement(
        "UIPadding",
        {
            PaddingLeft = if not v10 then nil else UDim.new(0, v5),
            PaddingRight = if not v10 then nil else UDim.new(0, v1),
            PaddingTop = UDim.new(0, v2),
            PaddingBottom = UDim.new(0, v3),
        }
    )
    v14.TitleText = if not (v9 > 0)
        or not contentTitle or not (0 < (string.len(contentTitle))) then
        nil
    else
        React.createElement(
            "TextLabel",
            {
                BackgroundTransparency = 1,
                TextWrapped = true,
                LayoutOrder = 1,
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                Text = contentTitle,
                FontFace = normalizeFontFace(v11.Font),
                TextSize = Font.BaseSize * v11.RelativeSize,
                TextTransparency = TextEmphasis.Transparency,
                TextColor3 = TextEmphasis.Color,
                TextTruncate = Enum.TextTruncate.AtEnd,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Top,
            },
            {
                UISizeConstraint = React.createElement(
                    "UISizeConstraint",
                    {MaxSize = Vector2.new((1 / 0), v12)}
                ),
            }
        )
    v14.ContentFooter = if not contentFooter then
        nil
    else
        React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                LayoutOrder = 2,
                Size = UDim2.new(UDim.new(1, 0), footerHeight),
            },
            {contentFooter}
        )

    return createElement("Frame", v13, v14)
end