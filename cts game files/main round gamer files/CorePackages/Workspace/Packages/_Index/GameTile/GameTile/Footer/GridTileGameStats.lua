-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.Footer.GridTileGameStats
-- Decompile time: 10.28 ms

local GameTile = script:FindFirstAncestor("GameTile")
local Parent = GameTile.Parent
local React = require(Parent.React)
local Style = require(Parent.Style)
local useDesignTokens = Style.useDesignTokens
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local UIBlox = require(Parent.UIBlox)
local Images = UIBlox.App.ImageSet.Images
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local getGameTileMetadataFont = require(GameTile.Footer.getGameTileMetadataFont)
local useTextSizeOffset = UIBlox.Core.Style.useTextSizeOffset
local Responsive = require(Parent.Responsive)
local useBreakpointXOrSmaller = Responsive.useBreakpointXOrSmaller
local GameTileTypes = require(GameTile.GameTileTypes)
local FFlagLuaAppFixSmallScreenFooterStatsOverlap = require(Parent.SharedFlags).FFlagLuaAppFixSmallScreenFooterStatsOverlap
local FFlagLuaAppNarrowTileHideRating = require(Parent.SharedFlags).FFlagLuaAppNarrowTileHideRating
local FFlagLuaAppNarrowTileHidePlayerCount = require(Parent.SharedFlags).FFlagLuaAppNarrowTileHidePlayerCount
local u55 = Images["icons/status/games/rating_small"]
local u56 = Images["icons/status/games/people-playing_small"]
local u60 = Vector2.new((1 / 0), (1 / 0))

return function(a1)
    -- Line: 59
    -- upvalues: useDesignTokens (val), useTextSizeOffset (val), useTokens (val)
    -- upvalues: FFlagLuaAppFixSmallScreenFooterStatsOverlap (val), useBreakpointXOrSmaller (val), Responsive (val)
    -- upvalues: GameTileTypes (val), getGameTileMetadataFont (val), React (val), FFlagLuaAppNarrowTileHideRating (val)
    -- upvalues: Style (val), u60 (val), ImageSetLabel (val), u55 (val), normalizeFontFace (val)
    -- upvalues: FFlagLuaAppNarrowTileHidePlayerCount (val), u56 (val)
    -- types: a1: table
    local v1
    local v2 = useDesignTokens()
    local v3 = useTextSizeOffset()
    local v4 = useTokens()
    local v5 = if not FFlagLuaAppFixSmallScreenFooterStatsOverlap then
        false
    else
        useBreakpointXOrSmaller(Responsive.Keys.XSmall)
            and a1.gameTileLayoutType == GameTileTypes.GameTileLayoutType.Narrow
    local v6 = useBreakpointXOrSmaller(Responsive.Keys.Small)
        and a1.gameTileLayoutType == GameTileTypes.GameTileLayoutType.Narrow
    local compactMetadataFormat = v5 or a1.compactMetadataFormat
    local Size_500 = if not a1.isUnifiedGameTile then
        v2.Size.Size_500
    else
        v4.Size.Size_500
    local XXSmall = if not a1.isUnifiedGameTile then
        v2.Size.Size_100
    else
        if not compactMetadataFormat then v4.Gap.XSmall else v4.Gap.XXSmall
    local XXSmall_2 = if not a1.isUnifiedGameTile then
        v2.Size.Size_200
    else
        if not v5 then v4.Gap.Small else v4.Gap.XXSmall
    local Default = if not a1.isUnifiedGameTile then
        v2.Color.Content.Default
    else
        v4.Color.Content.Default
    local v7 = getGameTileMetadataFont(a1.useLargerFont, v2, v4 or nil, if not a1.isUnifiedGameTile then nil else true, a1.compactMetadataFormat)
    local FontSize = v7.FontSize
    local Font = v7.Font
    local v8 = false

    if v3 > 0 then
        v8 = v6
    end

    local v9 = FontSize / 1.26
    local ratingText = a1.ratingText
    local useMemo = React.useMemo
    local v10 = {}
    local hideRating = if not FFlagLuaAppNarrowTileHideRating then nil else a1.hideRating
    v10[1] = ratingText
    v10[2] = FontSize
    v10[3] = Font
    v10[4] = v3
    v10[5] = hideRating
    local v11 = useMemo(
        function()
            -- Line: 101
            -- upvalues: FFlagLuaAppNarrowTileHideRating (upval), a1 (val), ratingText (val), Style (upval)
            -- upvalues: FontSize (val), Font (val), u60 (upval)
            if FFlagLuaAppNarrowTileHideRating and a1.hideRating then
                return 0
            end

            if ratingText ~= nil and ratingText ~= "" then
                return Style.GetTextSize(
                    ratingText,
                    FontSize,
                    Font,
                    u60,
                    {addTemporaryPadding = false}
                ).X
            end

            return 0
        end,
        v10
    )
    local v12 = v9 + XXSmall + v11 + XXSmall_2
    local createElement = React.createElement
    local v13 = {
        ClipsDescendants = false,
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, if not v8 then 0 else 1, if not v8 then Size_500 + v3 else 0),
        Position = a1.Position,
        LayoutOrder = a1.LayoutOrder,
    }
    local v14 = {}
    local createElement_2 = React.createElement
    local v15 = {
        FillDirection = if not v8 then Enum.FillDirection.Horizontal else Enum.FillDirection.Vertical,
        SortOrder = Enum.SortOrder.LayoutOrder,
        HorizontalAlignment = Enum.HorizontalAlignment.Left,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        Padding = if not v8 then UDim.new(0, XXSmall_2) else nil,
    }
    v14.UIListLayout = createElement_2("UIListLayout", v15)
    v14.RatingsFrame = if not FFlagLuaAppNarrowTileHideRating or not a1.hideRating then
        React.createElement(
            "Frame",
            {
                LayoutOrder = 1,
                BackgroundTransparency = 1,
                Size = UDim2.new(0, v11 + v9 + XXSmall, 0, Size_500 + v3),
            },
            {
                RatingIconSlot = React.createElement(
                    "Frame",
                    {
                        LayoutOrder = 1,
                        ClipsDescendants = false,
                        BackgroundTransparency = 1,
                        Size = UDim2.fromOffset(v9, v9),
                        Position = UDim2.fromScale(0, 0.5),
                        AnchorPoint = Vector2.new(0, 0.5),
                    },
                    {
                        Icon = React.createElement(
                            ImageSetLabel,
                            {
                                ImageTransparency = 0,
                                BackgroundTransparency = 1,
                                Image = u55,
                                ImageColor3 = Default.Color3,
                                Position = UDim2.fromScale(0.5, 0.5),
                                Size = UDim2.fromOffset(v9, v9),
                                AnchorPoint = Vector2.new(0.5, 0.5),
                            }
                        ),
                    }
                ),
                RatingText = React.createElement(
                    "TextLabel",
                    {
                        LayoutOrder = 2,
                        BackgroundTransparency = 1,
                        TextWrapped = false,
                        Text = ratingText,
                        Size = UDim2.new(0, v11 + XXSmall, 0, FontSize + v3),
                        Position = UDim2.new(0, v9 + XXSmall, 0.5, 0),
                        AnchorPoint = Vector2.new(0, 0.5),
                        TextSize = FontSize,
                        FontFace = normalizeFontFace(v7.Font),
                        TextTransparency = Default.Transparency,
                        TextColor3 = Default.Color3,
                        TextTruncate = Enum.TextTruncate.AtEnd,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        TextYAlignment = Enum.TextYAlignment.Center,
                    }
                ),
            }
        )
    else
        nil

    if not FFlagLuaAppNarrowTileHidePlayerCount or not a1.hidePlayerCount then
        local createElement_7 = React.createElement
        v15 = {LayoutOrder = 2, BackgroundTransparency = 1}
        local v16 = if not v8 then
            if not FFlagLuaAppNarrowTileHideRating then
                UDim2.new(1, -v12, 0, Size_500 + v3)
            else
                if not a1.hideRating then
                    UDim2.new(1, -v12, 0, Size_500 + v3)
                else
                    UDim2.new(1, 0, 0, Size_500 + v3)
        else
            UDim2.new(1, 0, 0, Size_500 + v3)
        v15.Size = v16
        v1 = createElement_7(
            "Frame",
            v15,
            {
                PlayerCountIconSlot = React.createElement(
                    "Frame",
                    {
                        LayoutOrder = 1,
                        ClipsDescendants = false,
                        BackgroundTransparency = 1,
                        Position = UDim2.new(0, 0, 0.5, 0),
                        Size = UDim2.fromOffset(v9, v9),
                        AnchorPoint = Vector2.new(0, 0.5),
                    },
                    {
                        Icon = React.createElement(
                            ImageSetLabel,
                            {
                                ImageTransparency = 0,
                                BackgroundTransparency = 1,
                                Image = u56,
                                ImageColor3 = Default.Color3,
                                Position = UDim2.fromScale(0.5, 0.5),
                                Size = UDim2.fromOffset(v9, v9),
                                AnchorPoint = Vector2.new(0.5, 0.5),
                            }
                        ),
                    }
                ),
                PlayerCountText = React.createElement(
                    "TextLabel",
                    {
                        LayoutOrder = 2,
                        BackgroundTransparency = 1,
                        TextWrapped = false,
                        Text = a1.playerCountText,
                        Size = UDim2.new(1, -v9 - XXSmall, 0, FontSize + v3),
                        Position = UDim2.new(0, v9 + XXSmall, 0.5, 0),
                        AnchorPoint = Vector2.new(0, 0.5),
                        TextSize = v7.FontSize,
                        FontFace = normalizeFontFace(v7.Font),
                        TextTransparency = Default.Transparency,
                        TextColor3 = Default.Color3,
                        TextTruncate = Enum.TextTruncate.AtEnd,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        TextYAlignment = Enum.TextYAlignment.Center,
                    }
                ),
            }
        )
    else
        v1 = nil
    end

    v14.PlayerCountFrame = v1

    return createElement("Frame", v13, v14)
end