-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.Footer.GridTileTextFooter
-- Decompile time: 4.26 ms

local GameTile = script:FindFirstAncestor("GameTile")
local Parent = GameTile.Parent
local React = require(Parent.React)
local useDesignTokens = require(Parent.Style).useDesignTokens
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local useTextSizeOffset = require(Parent.UIBlox).Core.Style.useTextSizeOffset
local getGameTileMetadataFont = require(GameTile.Footer.getGameTileMetadataFont)

local function v1(a1, a2) -- Line: 45; types: a1: number, a2: number?
    return a1 * (a2 or 1)
end

return function(a1)
    -- Line: 49
    -- upvalues: useDesignTokens (val), useTextSizeOffset (val), useTokens (val), getGameTileMetadataFont (val)
    -- upvalues: React (val), normalizeFontFace (val)
    -- types: a1: table
    local v1 = useDesignTokens()
    local v2 = useTextSizeOffset()
    local v3 = useTokens()
    local Size_500 = if not a1.isUnifiedGameTile then
        v1.Size.Size_500
    else
        v3.Size.Size_500
    local Default = if not a1.isUnifiedGameTile then
        v1.Color.Content.Default
    else
        v3.Color.Content.Default
    local v4 = getGameTileMetadataFont(a1.useLargerFont, v1, v3, if not a1.isUnifiedGameTile then nil else true)
    local createElement = React.createElement
    local v5 = {
        ClipsDescendants = false,
        BackgroundTransparency = 1,
        LayoutOrder = a1.LayoutOrder,
        Size = UDim2.new(if not a1.shouldSizeToContentWidth then 1 else 0, 0, 0, (Size_500 + v2) * (a1.linesOfText or 1)),
        AutomaticSize = if not a1.shouldSizeToContentWidth then
            Enum.AutomaticSize.None
        else
            Enum.AutomaticSize.X,
        Position = a1.Position,
        AnchorPoint = a1.AnchorPoint,
    }
    local v6 = {}
    local createElement_2 = React.createElement
    local v7 = {
        BackgroundTransparency = 1,
        Text = a1.text,
        Size = UDim2.new(if not a1.shouldSizeToContentWidth then 1 else 0, 0, 0, (v4.FontSize + v2) * (a1.linesOfText or 1)),
        AutomaticSize = if not a1.shouldSizeToContentWidth then
            Enum.AutomaticSize.None
        else
            Enum.AutomaticSize.X,
        Position = UDim2.new(0, 0, 0.5, 0),
        AnchorPoint = Vector2.new(0, 0.5),
        TextSize = v4.FontSize,
        FontFace = normalizeFontFace(v4.Font),
        TextTransparency = Default.Transparency,
        TextColor3 = Default.Color3,
        TextWrapped = a1.TextWrapped or false,
        TextTruncate = Enum.TextTruncate.AtEnd,
        TextXAlignment = Enum.TextXAlignment.Left,
    }
    local TextYAlignment = a1.TextYAlignment or Enum.TextYAlignment.Center
    v7.TextYAlignment = TextYAlignment
    v7.ClipsDescendants = a1.ClipsDescendants
    v7.RichText = a1.RichText
    v6.Text = createElement_2("TextLabel", v7)

    return createElement("Frame", v5, v6)
end