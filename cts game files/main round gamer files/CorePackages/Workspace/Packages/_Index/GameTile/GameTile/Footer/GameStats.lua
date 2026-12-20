-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.Footer.GameStats
-- Decompile time: 11.49 ms

local GameTile = script:FindFirstAncestor("GameTile")
local GridTileGameStats = require(GameTile.Footer.GridTileGameStats)
local GridTileIconTextFooter = require(GameTile.Footer.GridTileIconTextFooter)
local getGameStatsRatingPercentageText = require(GameTile.Footer.getGameStatsRatingPercentageText)
local usePlayerCountText = require(GameTile.Footer.usePlayerCountText)
local getUserInputIsSelectionOnly = require(GameTile.Footer.getUserInputIsSelectionOnly)
local Parent = GameTile.Parent
local Roact = require(Parent.Roact)
local Colors = require(Parent.Style).Colors
local Cryo = require(Parent.Cryo)
local UIBlox = require(Parent.UIBlox)
local normalizeFontFace = require(Parent.Foundation).Utility.normalizeFontFace
local withStyle = UIBlox.Style.withStyle
local withTextSizeOffset = UIBlox.Core.Style.withTextSizeOffset
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Images = UIBlox.App.ImageSet.Images
local Interactable = UIBlox.Core.Control.Interactable
local TooltipOrientation = UIBlox.App.Dialog.Enum.TooltipOrientation
local withLocalization = require(Parent.Localization).withLocalization
local SponsoredTooltipHover = require(Parent.Ads).SponsoredTooltipHover
local FFlagLuaAppNarrowTileHideRating = require(Parent.SharedFlags).FFlagLuaAppNarrowTileHideRating
local FFlagLuaAppNarrowTileHidePlayerCount = require(Parent.SharedFlags).FFlagLuaAppNarrowTileHidePlayerCount
local FFlagLuaAppGenreRatingFooter = require(Parent.SharedFlags).FFlagLuaAppGenreRatingFooter
local u82 = Images["icons/status/games/rating_small"]
local u83 = Images["icons/status/games/people-playing_small"]
local v1 = Roact.PureComponent:extend("GameStats")
local u90 = nil

if not FFlagLuaAppGenreRatingFooter then
    function u90(a1, a2) -- Line: 35
        local v1 = "--"

        if a1 == nil or a1 < 0 then
            a1 = 0
        end

        if a2 == nil or a2 < 0 then
            a2 = 0
        end

        local v2 = a1 + a2

        if v2 > 0 then
            v1 = tostring((math.floor(a1 / v2 * 100)))
        end

        return v1
    end
end

function v1:renderSponsored(a2)
    -- Line: 56
    -- upvalues: Roact (val), normalizeFontFace (val), SponsoredTooltipHover (val), TooltipOrientation (val)
    -- upvalues: getUserInputIsSelectionOnly (val), Interactable (val), withLocalization (val)
    local Theme = a2.Theme
    local Font = a2.Font
    local Body = if not self.props.useLargerFont then Font.CaptionHeader else Font.Body
    local u12 = Body.RelativeSize * Font.BaseSize

    return withLocalization({sponsoredText = "Feature.GamePage.Label.Sponsored"})(function(a1)
        -- Line: 63
        -- upvalues: Roact (upval), u12 (val), Theme (val), normalizeFontFace (upval), self (val), a2 (val)
        -- upvalues: SponsoredTooltipHover (upval), TooltipOrientation (upval), getUserInputIsSelectionOnly (upval)
        -- upvalues: Interactable (upval)
        local sponsoredText = a1.sponsoredText
        local v1 = Roact.createElement(
            "Frame",
            {BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.new(1, 0, 1, 0)},
            {
                Layout = Roact.createElement(
                    "UIListLayout",
                    {
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        FillDirection = Enum.FillDirection.Horizontal,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                        Padding = UDim.new(0, 4),
                    }
                ),
                SponsoredText = Roact.createElement(
                    "TextLabel",
                    {
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        LayoutOrder = 1,
                        TextSize = u12,
                        TextColor3 = Theme.TextEmphasis.Color,
                        TextTransparency = Theme.TextEmphasis.Transparency,
                        FontFace = normalizeFontFace(if not self.props.useLargerFont then a2.Tokens.Typography.CaptionLarge.Font else a2.Tokens.Typography.BodyLarge.Font),
                        Text = sponsoredText,
                        AutomaticSize = Enum.AutomaticSize.XY,
                    }
                ),
                SponsoredTooltip = Roact.createElement(
                    SponsoredTooltipHover,
                    {
                        layoutOrder = 2,
                        tooltipOrientation = TooltipOrientation.Bottom,
                        onActivateTooltip = self.props.onActivateSponsoredTooltip,
                        size = UDim2.new(0, 16, 0, 16),
                        color = Theme.TextEmphasis.Color,
                        selectable = getUserInputIsSelectionOnly(),
                    }
                ),
            }
        )
        local v2 = math.ceil(u12)
        local createElement_5 = Roact.createElement
        local v3 = {
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 0, v2),
            Position = UDim2.new(0, 0, 1, 0),
            AnchorPoint = Vector2.new(0, 1),
            BackgroundColor3 = Theme.UIDefault.Color,
            BackgroundTransparency = Theme.UIDefault.Transparency,
        }
        local v4 = {}
        local createElement_6 = Roact.createElement
        local v5 = Interactable
        local v6 = {
            Size = UDim2.new(1, 0, 1, 0),
            BackgroundTransparency = 1,
            onStateChanged = function() -- Line: 115
            end,
        }
        v6[Roact.Event.Activated] = self.props.onActivateSponsoredTooltip
        v4.SponsoredBlock = createElement_6(
            v5,
            v6,
            {SponsoredBlockFrame = v1}
        )

        return createElement_5("Frame", v3, v4)
    end)
end

function v1:renderGameStats(a2, a3, a4)
    -- Line: 128
    -- upvalues: FFlagLuaAppGenreRatingFooter (val), getGameStatsRatingPercentageText (val), u90 (ref), Roact (val)
    -- upvalues: GridTileGameStats (val), FFlagLuaAppNarrowTileHideRating (val)
    -- upvalues: FFlagLuaAppNarrowTileHidePlayerCount (val), withLocalization (val), GridTileIconTextFooter (val)
    -- upvalues: Images (val)
    -- types: self: table, a4: number?
    local stats = a3.stats
    local v1 = if not FFlagLuaAppGenreRatingFooter then
        u90(stats.totalUpVotes, stats.totalDownVotes)
    else
        getGameStatsRatingPercentageText(stats.totalUpVotes, stats.totalDownVotes)

    if not not (stats.playerCount == nil) then
        return withLocalization({longRatingText = {"Feature.GameDetails.RatingPercentOnly", percentRating = v1}})(function(a1)
            -- Line: 156
            -- upvalues: Roact (upval), GridTileIconTextFooter (upval), Images (upval), self (val), a3 (val)
            return Roact.createElement(
                GridTileIconTextFooter,
                {
                    icon = Images["icons/status/games/rating_small"],
                    text = a1.longRatingText,
                    styleProps = {iconSize = 15, padding = 4},
                    useLargerFont = self.props.useLargerFont,
                    isUnifiedGameTile = a3.isUnifiedGameTile,
                }
            )
        end)
    end

    if 0 < stats.totalUpVotes + stats.totalDownVotes then
        v1 = v1 .. "%"
    end

    if not a3.isGridTile and not a3.isUnifiedGameTile then
        return self:renderFullGameStats(a2, a3, v1, a4)
    end

    return Roact.createElement(
        GridTileGameStats,
        {
            playerCountText = a3.playerCountText,
            ratingText = v1,
            useLargerFont = self.props.useLargerFont,
            isUnifiedGameTile = a3.isUnifiedGameTile,
            gameTileLayoutType = a3.gameTileLayoutType,
            LayoutOrder = self.props.LayoutOrder,
            compactMetadataFormat = a3.compactMetadataFormat,
            hideRating = if not FFlagLuaAppNarrowTileHideRating then nil else a3.hideRating,
            hidePlayerCount = if not FFlagLuaAppNarrowTileHidePlayerCount then nil else a3.hidePlayerCount,
        }
    )
end

function v1.renderFullGameStats(a1, a2, a3, a4, a5)
    -- Line: 171
    -- upvalues: Roact (val), ImageSetLabel (val), u82 (val), normalizeFontFace (val), u83 (val)
    -- types: a1: table, a5: number?
    local playerCountText = nil

    if a3.stats.playerCount then
        playerCountText = a3.playerCountText
    end

    local Theme = a2.Theme
    local Font = a2.Font
    local v1 = Font.BaseSize * Font.CaptionSubHeader.RelativeSize
    local v2 = math.ceil(v1)
    local v3 = v1 + a2.Tokens.Size.Size_150
    v2 = math.min(v2 + (a5 or 0), v3)

    return Roact.createElement(
        "Frame",
        {BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.new(1, 0, 1, 0)},
        {
            VoteIcon = Roact.createElement(
                ImageSetLabel,
                {
                    BackgroundTransparency = 1,
                    Size = UDim2.new(0.125, 0, 0, v2),
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.fromScale(0, 0.5),
                    Image = u82,
                    ImageColor3 = Theme.TextDefault.Color,
                    ImageTransparency = Theme.TextDefault.Transparency,
                    ScaleType = Enum.ScaleType.Fit,
                }
            ),
            Vote = Roact.createElement(
                "TextLabel",
                {
                    BackgroundTransparency = 1,
                    Size = UDim2.new(0.35, 0, 0, v2),
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.fromScale(0.15, 0.5),
                    Text = a4,
                    FontFace = normalizeFontFace(a2.Tokens.Typography.CaptionLarge.Font),
                    TextColor3 = Theme.TextDefault.Color,
                    TextTransparency = Theme.TextDefault.Transparency,
                    TextSize = v1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Bottom,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                },
                {
                    UiTextSizeConstraint = Roact.createElement(
                        "UITextSizeConstraint",
                        {MaxTextSize = v3}
                    ),
                }
            ),
            PlayerIcon = if playerCountText == nil then
                nil
            else
                Roact.createElement(
                    ImageSetLabel,
                    {
                        BackgroundTransparency = 1,
                        Size = UDim2.new(0.125, 0, 0, v2),
                        Position = UDim2.fromScale(0.5, 0.5),
                        AnchorPoint = Vector2.new(0, 0.5),
                        Image = u83,
                        ImageColor3 = Theme.TextDefault.Color,
                        ImageTransparency = Theme.TextDefault.Transparency,
                        ScaleType = Enum.ScaleType.Fit,
                    }
                ),
            PlayerCount = if playerCountText == nil then
                nil
            else
                Roact.createElement(
                    "TextLabel",
                    {
                        BackgroundTransparency = 1,
                        Size = UDim2.new(0.35, 0, 0, v2),
                        AnchorPoint = Vector2.new(0, 0.5),
                        Position = UDim2.fromScale(0.65, 0.5),
                        Text = playerCountText,
                        FontFace = normalizeFontFace(a2.Tokens.Typography.CaptionLarge.Font),
                        TextColor3 = Theme.TextDefault.Color,
                        TextTransparency = Theme.TextDefault.Transparency,
                        TextSize = v1,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        TextYAlignment = Enum.TextYAlignment.Bottom,
                        TextTruncate = Enum.TextTruncate.AtEnd,
                    },
                    {
                        UiTextSizeConstraint = Roact.createElement(
                            "UITextSizeConstraint",
                            {MaxTextSize = v3}
                        ),
                    }
                ),
        }
    )
end

function v1.renderConcurrentUsersPill(a1, a2, a3)
    -- Line: 255
    -- upvalues: Roact (val), Colors (val), ImageSetLabel (val), u83 (val), normalizeFontFace (val)
    local playerCountText = a3.playerCountText
    local Font = a2.Font

    return Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 0,
            Size = UDim2.new(0, 0, 0, 23),
            Position = UDim2.new(1, -8, 1, -8),
            AnchorPoint = Vector2.new(1, 1),
            AutomaticSize = Enum.AutomaticSize.X,
            BackgroundColor3 = Colors.Black,
        },
        {
            Corner = Roact.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0, 8)}
            ),
            Padding = Roact.createElement(
                "UIPadding",
                {
                    PaddingTop = UDim.new(0, 2),
                    PaddingRight = UDim.new(0, 8),
                    PaddingBottom = UDim.new(0, 2),
                    PaddingLeft = UDim.new(0, 15),
                }
            ),
            Layout = Roact.createElement(
                "UIListLayout",
                {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    FillDirection = Enum.FillDirection.Horizontal,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    HorizontalAlignment = Enum.HorizontalAlignment.Right,
                    Padding = UDim.new(0.15, 0),
                }
            ),
            PillIcon = Roact.createElement(
                ImageSetLabel,
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    ImageTransparency = 0,
                    Size = UDim2.new(0.7, 0, 0.7, 0),
                    SizeConstraint = Enum.SizeConstraint.RelativeYY,
                    Image = u83,
                    ImageColor3 = Colors.White,
                    ScaleType = Enum.ScaleType.Fit,
                }
            ),
            PillPlayerCount = Roact.createElement(
                "TextLabel",
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = 2,
                    TextTransparency = 0,
                    Size = UDim2.new(0, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.XY,
                    Text = playerCountText,
                    FontFace = normalizeFontFace(a2.Tokens.Typography.CaptionSmall.Font),
                    TextColor3 = Colors.White,
                    TextSize = Font.BaseSize * Font.Footer.RelativeSize,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Bottom,
                }
            ),
        }
    )
end

function v1.render(a1) -- Line: 310; upvalues: withTextSizeOffset (val), withStyle (val)
    local stats = a1.props.stats

    if stats == nil then
        return nil
    end

    local function u4(a1_2, a2) -- Line: 316; upvalues: stats (val), a1 (val); types: a2: number?
        local isSponsored = stats.isSponsored and stats.isShowSponsoredLabel

        if isSponsored then
            return a1:renderSponsored(a1_2)
        end

        if stats.displayConcurrentUsersPill then
            return a1:renderConcurrentUsersPill(a1_2, a1.props)
        end

        if a1.props.hideGameStats then
            return nil
        end

        return a1:renderGameStats(a1_2, a1.props, a2)
    end

    return withTextSizeOffset(function(a1) -- Line: 331; upvalues: withStyle (upval), u4 (val)
        return withStyle(function(a1_2) -- Line: 332; upvalues: u4 (upval), a1 (val)
            return u4(a1_2, a1)
        end)
    end)
end

local u118 = v1

return function(a1) -- Line: 339; upvalues: usePlayerCountText (val), Roact (val), u118 (val), Cryo (val)
    return Roact.createElement(
        u118,
        Cryo.Dictionary.join(
            a1,
            {
                playerCountText = usePlayerCountText(a1.stats and a1.stats.playerCount or nil),
            }
        )
    )
end