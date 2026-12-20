-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Tile.SplitTile.ActionTile.Constants
-- Decompile time: 1.23 ms

local Parent = script.Parent.Parent.Parent.Parent
require(Parent.Style.StyleTypes)
require(Parent.Style.Fonts)

return {
    getDefaultStyleProps = function(a1) -- Line: 34
        assert(a1.Tokens ~= nil, "Design token support is not enabled!")
        return {
            backgroundColor = {
                Color = a1.Tokens.Color.Surface.Surface_300.Color3,
                Transparency = a1.Tokens.Color.Surface.Surface_300.Transparency,
            },
            border = {
                BorderColor = {
                    Color = a1.Tokens.Color.Stroke.Emphasis.Color3,
                    Transparency = a1.Tokens.Color.Stroke.Emphasis.Transparency,
                },
                CornerRadius = UDim.new(0, a1.Tokens.Radius.Medium),
                Width = a1.Tokens.Stroke.Standard,
            },
            topContentPadding = {
                Left = a1.Tokens.Padding.None,
                Right = a1.Tokens.Padding.None,
                Top = a1.Tokens.Padding.None,
                Bottom = a1.Tokens.Padding.None,
            },
            overlayColors = {},
            selectionCursorPadding = {Left = 0, Right = 0, Top = 0, Bottom = 0},
            contentGap = a1.Tokens.Size.Size_100,
            titleFont = a1.Font.Header2,
            titleTextColor = {
                Color = a1.Tokens.Color.Content.Emphasis.Color3,
                Transparency = a1.Tokens.Color.Content.Emphasis.Transparency,
            },
            iconSize = a1.Tokens.Size.Size_900,
            iconImageColor = {
                Color = a1.Tokens.Color.Content.Emphasis.Color3,
                Transparency = a1.Tokens.Color.Content.Emphasis.Transparency,
            },
            dropShadow = {
                ImageAssetName = "component_assets/dropshadow_24_6",
                Position = UDim2.new(0.5, 0, 0.5, 2),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Size = UDim2.new(1, 10, 1, 12),
                ImageColor = {
                    Color = a1.Tokens.Color.Common.Shadow.Color3,
                    Transparency = a1.Tokens.Color.Common.Shadow.Transparency,
                },
                SliceCenter = Rect.new(18, 18, 18, 18),
            },
        }
    end,
}