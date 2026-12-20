-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.Footer.GridTileIconTextFooter
-- Decompile time: 4.15 ms

local GameTile = script:FindFirstAncestor("GameTile")
local Parent = GameTile.Parent
local React = require(Parent.React)
local useDesignTokens = require(Parent.Style).useDesignTokens
local UIBlox = require(Parent.UIBlox)
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local getGameTileMetadataFont = require(GameTile.Footer.getGameTileMetadataFont)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local useTextSizeOffset = UIBlox.Core.Style.useTextSizeOffset
local GameTileTypes = require(GameTile.GameTileTypes)

return function(a1)
    -- Line: 50
    -- upvalues: useDesignTokens (val), useTextSizeOffset (val), useTokens (val), GameTileTypes (val)
    -- upvalues: getGameTileMetadataFont (val), React (val), ImageSetLabel (val), normalizeFontFace (val)
    -- types: a1: table
    local Size_500_2, iconSize
    local v1 = useDesignTokens()
    local v2 = useTextSizeOffset()
    local v3 = useTokens()
    local Size_500 = if not a1.isUnifiedGameTile then
        v1.Size.Size_500
    else
        v3.Size.Size_500
    local XXSmall = if not a1.isUnifiedGameTile then
        v1.Size.Size_100
    else
        if not a1.isNarrowScreenXSmall then
            v3.Gap.XSmall
        else
            if a1.gameTileLayoutType ~= GameTileTypes.GameTileLayoutType.Narrow then
                v3.Gap.XSmall
            else
                v3.Gap.XXSmall
    local Default = if not a1.isUnifiedGameTile then
        v1.Color.Content.Default
    else
        v3.Color.Content.Default
    local v4 = getGameTileMetadataFont(a1.useLargerFont, v1, v3 or nil, if not a1.isUnifiedGameTile then nil else true)
    local FontSize = v4.FontSize

    if not a1.iconSize then
        Size_500_2 = FontSize / 1.26
    else
        iconSize = a1.iconSize
        Size_500_2 = v1.Size.Size_500
    end

    local createElement = React.createElement
    local v5 = {
        ClipsDescendants = false,
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, Size_500 + v2),
        AutomaticSize = Enum.AutomaticSize.None,
        Position = a1.Position,
    }
    local v6 = {}
    local createElement_2 = React.createElement
    local v7 = {
        LayoutOrder = 1,
        ClipsDescendants = false,
        BackgroundTransparency = 1,
        Size = UDim2.fromOffset(Size_500_2, Size_500_2),
        Position = UDim2.fromScale(0, 0.5),
        AnchorPoint = Vector2.new(0, 0.5),
    }
    local v8 = {}
    local iconElement = if not a1.iconElement then
        React.createElement(
            ImageSetLabel,
            {
                ImageTransparency = 0,
                BackgroundTransparency = 1,
                Image = a1.icon,
                ImageColor3 = Default.Color3,
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromOffset(iconSize, iconSize),
                AnchorPoint = Vector2.new(0.5, 0.5),
            }
        )
    else
        a1.iconElement
    v8.Icon = iconElement
    v6.IconSlot = createElement_2("Frame", v7, v8)
    v6.Text = React.createElement(
        "TextLabel",
        {
            LayoutOrder = 2,
            BackgroundTransparency = 1,
            TextWrapped = false,
            Text = a1.text,
            Size = UDim2.new(1, -(Size_500_2 + XXSmall), 0, FontSize + v2),
            AutomaticSize = Enum.AutomaticSize.None,
            Position = UDim2.new(0, Size_500_2 + XXSmall, 0.5, 0),
            AnchorPoint = Vector2.new(0, 0.5),
            TextSize = FontSize,
            FontFace = normalizeFontFace(v4.Font),
            TextTransparency = Default.Transparency,
            TextColor3 = Default.Color3,
            TextTruncate = Enum.TextTruncate.AtEnd,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Center,
        }
    )

    return createElement("Frame", v5, v6)
end