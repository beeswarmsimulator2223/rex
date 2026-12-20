-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.Footer.ExperienceFooter
-- Decompile time: 12.81 ms

local GameTile = script:FindFirstAncestor("GameTile")
local CoPlayFooter = require(GameTile.Footer.CoPlayFooter)
local usePlayerCountText = require(GameTile.Footer.usePlayerCountText)

require(GameTile.GameTileTypes)

local Parent = GameTile.Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local normalizeFontFace = require(Parent.Foundation).Utility.normalizeFontFace
local useStyle = UIBlox.Core.Style.useStyle
local StyledTextLabel = UIBlox.App.Text.StyledTextLabel
local StatGroup = UIBlox.App.Indicator.StatGroup
local TextFooter = UIBlox.App.Tile.ExperienceTileMetadata.TextFooter
local CoPlayFooter_2 = UIBlox.App.Tile.ExperienceTileMetadata.CoPlayFooter
local SocialProofFooter = UIBlox.App.Tile.ExperienceTileMetadata.SocialProofFooter
local TooltipOrientation = UIBlox.App.Dialog.Enum.TooltipOrientation
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local Colors = require(Parent.Style).Colors
local useDesignTokens = require(Parent.Style).useDesignTokens
local SponsoredTooltipHover = require(Parent.Ads).SponsoredTooltipHover
local ArgCheck = require(Parent.ArgCheck)
local getUserInputIsSelectionOnly = require(GameTile.Footer.getUserInputIsSelectionOnly)
local u80 = UDim2.fromScale(1, 1)

return function(a1)
    -- Line: 30
    -- upvalues: ArgCheck (val), usePlayerCountText (val), useStyle (val), useDesignTokens (val), useLocalization (val)
    -- upvalues: getUserInputIsSelectionOnly (val), React (val), StyledTextLabel (val), SponsoredTooltipHover (val)
    -- upvalues: TooltipOrientation (val), normalizeFontFace (val), u80 (val), CoPlayFooter_2 (val), Colors (val)
    -- upvalues: CoPlayFooter (val), TextFooter (val), SocialProofFooter (val), StatGroup (val)
    local v1, v2

    if a1.automaticSize then
        ArgCheck.isNotNil(a1.size, "If props.automaticSize is defined, props.size should also be defined.  Otherwise size falls back to a 1, 1 scale for this component.")
    end

    local isSponsored = a1.isSponsored and a1.isShowSponsoredLabel
    local isStatsOnly = a1.isStatsOnly
    local isPlayable = a1.isPlayable
    local requiresPurchase = a1.requiresPurchase
    local v3 = a1.rating or ""
    local v4 = a1.playingCount or 0
    local coPlayFriends = a1.coPlayFriends
    local showAgeRating = a1.showAgeRating
    local ageRatingTextLabel = a1.ageRatingTextLabel
    local useExperienceTileMetadata = a1.useExperienceTileMetadata
    local onActivateSponsoredTooltip = a1.onActivateSponsoredTooltip
    local v5 = usePlayerCountText(v4)
    local v6 = useStyle()
    local Font = v6.Font
    local Theme = v6.Theme
    local Size = useDesignTokens().Size
    local v7 = useLocalization({
        sponsoredText = "Feature.GamePage.Label.Sponsored",
        notPlayableText = "Feature.ExperienceDetails.Label.NotPlayable",
        ageRatingText = ageRatingTextLabel or nil,
        friendsText = if not useExperienceTileMetadata then nil else "CommonUI.Features.Label.Friends",
    })

    if not isStatsOnly then
        if isSponsored then
            v1 = getUserInputIsSelectionOnly()
            local v8 = React.createElement(
                "Frame",
                {BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.new(1, 0, 1, 0)},
                {
                    Layout = React.createElement(
                        "UIListLayout",
                        {
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            FillDirection = Enum.FillDirection.Horizontal,
                            VerticalAlignment = Enum.VerticalAlignment.Center,
                            HorizontalAlignment = Enum.HorizontalAlignment.Center,
                            Padding = UDim.new(0, 4),
                        }
                    ),
                    SponsoredText = React.createElement(
                        StyledTextLabel,
                        {
                            lineHeight = 1,
                            richText = false,
                            layoutOrder = 1,
                            colorStyle = Theme.TextEmphasis,
                            fontStyle = Font.CaptionHeader,
                            textXAlignment = Enum.TextXAlignment.Center,
                            textYAlignment = Enum.TextYAlignment.Center,
                            automaticSize = Enum.AutomaticSize.X,
                            size = UDim2.new(0, 0, 1, 0),
                            text = v7.sponsoredText,
                            textTruncate = Enum.TextTruncate.AtEnd,
                        }
                    ),
                    SponsoredTooltip = React.createElement(
                        SponsoredTooltipHover,
                        {
                            layoutOrder = 2,
                            tooltipOrientation = TooltipOrientation.Bottom,
                            onActivateTooltip = onActivateSponsoredTooltip,
                            size = UDim2.new(0, 16, 0, 16),
                            color = Theme.TextEmphasis.Color,
                            selectable = v1,
                        }
                    ),
                }
            )

            if useExperienceTileMetadata then
                return (React.createElement(
                    "Frame",
                    {
                        BorderSizePixel = 0,
                        Size = UDim2.fromScale(1, 1),
                        BackgroundColor3 = v6.Tokens.Color.Shift.Shift_200.Color3,
                        BackgroundTransparency = v6.Tokens.Color.Shift.Shift_200.Transparency,
                    },
                    {
                        Layout = React.createElement(
                            "UIListLayout",
                            {
                                SortOrder = Enum.SortOrder.LayoutOrder,
                                FillDirection = Enum.FillDirection.Horizontal,
                                VerticalAlignment = Enum.VerticalAlignment.Center,
                                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                                Padding = UDim.new(0, 4),
                            }
                        ),
                        Text = React.createElement(
                            "TextLabel",
                            {
                                BackgroundTransparency = 1,
                                BorderSizePixel = 0,
                                LayoutOrder = 1,
                                Size = UDim2.new(0, 0, 1, 0),
                                AutomaticSize = Enum.AutomaticSize.X,
                                Text = v7.sponsoredText,
                                TextXAlignment = Enum.TextXAlignment.Center,
                                TextYAlignment = Enum.TextYAlignment.Center,
                                FontFace = normalizeFontFace(v6.Tokens.Typography.CaptionLarge.Font),
                                TextSize = v6.Font.BaseSize * v6.Font.CaptionHeader.RelativeSize,
                                TextColor3 = v6.Tokens.Color.Content.Emphasis.Color3,
                                TextTransparency = v6.Tokens.Color.Content.Emphasis.Transparency,
                            }
                        ),
                        SponsoredTooltip = React.createElement(
                            SponsoredTooltipHover,
                            {
                                layoutOrder = 2,
                                supportTenFootUi = true,
                                tooltipOrientation = TooltipOrientation.Bottom,
                                onActivateTooltip = onActivateSponsoredTooltip,
                                size = UDim2.new(0, 16, 0, 16),
                                color = v6.Tokens.Color.Content.Emphasis.Color3,
                                selectable = v1,
                            }
                        ),
                    },
                    {
                        UICorner = React.createElement(
                            "UICorner",
                            {
                                CornerRadius = UDim.new(0, v6.Tokens.Radius.Small),
                            }
                        ),
                    }
                ))
            end

            local createElement_10 = React.createElement
            local v9 = {}
            local size = a1.size or u80
            v9.Size = size
            v9.Position = a1.position
            v9.AnchorPoint = a1.anchorPoint
            v9.LayoutOrder = a1.layoutOrder
            v9.BackgroundTransparency = Theme.UIDefault.Transparency
            v9.BackgroundColor3 = Theme.UIDefault.Color
            v9.AutomaticSize = a1.automaticSize

            return createElement_10(
                "Frame",
                v9,
                {
                    UICorner = React.createElement(
                        "UICorner",
                        {CornerRadius = UDim.new(0, 4)}
                    ),
                    SponsoredLabel = v8,
                }
            )
        end

        if coPlayFriends and next(coPlayFriends) then
            if useExperienceTileMetadata then
                return React.createElement(
                    CoPlayFooter_2,
                    {
                        showEmphasisBorder = true,
                        faceGroupCount = 2,
                        users = coPlayFriends,
                        labelText = v7.friendsText,
                        styleProps = {
                            badgeBorderWidth = 3,
                            faceWidth = Size.Size_500,
                            faceHeight = Size.Size_500,
                            faceGroupGap = -Size.Size_150,
                            containerGap = Size.Size_100,
                            badgeHeight = Size.Size_500,
                            fontStyle = v6.Font.CaptionHeader,
                            badgeSpacingLeading = Size.Size_100,
                            badgeSpacingTrailing = Size.Size_100,
                            badgeBackgroundColor = {Transparency = 0, Color = Colors.Smoke},
                            badgeContentColor = {Transparency = 0, Color = Colors.White},
                        },
                    }
                )
            end

            v1 = React.createElement(
                CoPlayFooter,
                {friends = coPlayFriends}
            )
            local createElement_14 = React.createElement
            v2 = {BackgroundTransparency = 1}
            local size_2 = a1.size or u80
            v2.Size = size_2
            v2.Position = a1.position
            v2.AnchorPoint = a1.anchorPoint
            v2.LayoutOrder = a1.layoutOrder
            v2.AutomaticSize = a1.automaticSize

            return createElement_14(
                "Frame",
                v2,
                {CoPlayFooter = v1}
            )
        end

        if showAgeRating then
            local localizedAgeRatingTextLabel = if not a1.localizedAgeRatingTextLabel then
                v7.ageRatingText
            else
                a1.localizedAgeRatingTextLabel

            if useExperienceTileMetadata then
                return React.createElement(
                    TextFooter,
                    {text = localizedAgeRatingTextLabel}
                )
            end

            local createElement_16 = React.createElement
            v2 = {BackgroundTransparency = 1}
            local size_3 = a1.size or u80
            v2.Size = size_3
            v2.Position = a1.position
            v2.AnchorPoint = a1.anchorPoint
            v2.LayoutOrder = a1.layoutOrder
            v2.AutomaticSize = a1.automaticSize

            return createElement_16(
                "Frame",
                v2,
                {
                    UIPadding = React.createElement(
                        "UIPadding",
                        {
                            PaddingTop = UDim.new(0, 2),
                            PaddingRight = UDim.new(0, 0),
                            PaddingBottom = UDim.new(0, 2),
                            PaddingLeft = UDim.new(0, 0),
                        }
                    ),
                    AgeRatingLabel = React.createElement(
                        StyledTextLabel,
                        {
                            lineHeight = 1,
                            richText = false,
                            colorStyle = Theme.TextEmphasis,
                            fontStyle = Font.CaptionHeader,
                            textXAlignment = Enum.TextXAlignment.Left,
                            textYAlignment = Enum.TextYAlignment.Center,
                            size = UDim2.new(1, 0, 2, 0),
                            text = localizedAgeRatingTextLabel,
                            textTruncate = Enum.TextTruncate.AtEnd,
                        }
                    ),
                }
            )
        end

        if a1.showFriendActivity and not useExperienceTileMetadata then
            v1 = Font.BaseSize * Font.Body.RelativeSize
            local createElement_19 = React.createElement
            v2 = {BackgroundTransparency = 1}
            local size_4 = a1.size or u80
            v2.Size = size_4
            v2.TextColor3 = Theme.TextMuted.Color
            v2.FontFace = normalizeFontFace(v6.Tokens.Typography.BodyLarge.Font)
            v2.TextXAlignment = Enum.TextXAlignment.Left
            v2.TextYAlignment = Enum.TextYAlignment.Center
            v2.Text = a1.friendActivityTitle
            v2.TextTruncate = Enum.TextTruncate.AtEnd
            v2.TextSize = v1
            v2.TextTransparency = Theme.TextMuted.Transparency

            return createElement_19("TextLabel", v2)
        end

        if isPlayable == false and not requiresPurchase then
            if useExperienceTileMetadata then
                return React.createElement(
                    TextFooter,
                    {text = v7.notPlayableText}
                )
            end

            local createElement_21 = React.createElement
            local v10 = {BackgroundTransparency = 1}
            local size_5 = a1.size or u80
            v10.Size = size_5
            v10.Position = a1.position
            v10.AnchorPoint = a1.anchorPoint
            v10.LayoutOrder = a1.layoutOrder
            v10.AutomaticSize = a1.automaticSize

            return createElement_21(
                "Frame",
                v10,
                {
                    UICorner = React.createElement(
                        "UICorner",
                        {CornerRadius = UDim.new(0, 4)}
                    ),
                    PlayabilityLabel = React.createElement(
                        StyledTextLabel,
                        {
                            lineHeight = 1,
                            richText = false,
                            colorStyle = Theme.TextMuted,
                            fontStyle = Font.CaptionHeader,
                            textXAlignment = Enum.TextXAlignment.Left,
                            textYAlignment = Enum.TextYAlignment.Center,
                            size = UDim2.new(1, 0, 1, 0),
                            text = v7.notPlayableText,
                            textTruncate = Enum.TextTruncate.AtEnd,
                        }
                    ),
                }
            )
        end
    end

    if useExperienceTileMetadata then
        return React.createElement(
            SocialProofFooter,
            {ratingText = v3, playingText = v5}
        )
    end

    v1 = React.createElement(
        StatGroup,
        {ratingText = v3, playingText = v5}
    )
    local createElement_26 = React.createElement
    v2 = {BackgroundTransparency = 1}
    local size_6 = a1.size or u80
    v2.Size = size_6
    v2.Position = a1.position
    v2.AnchorPoint = a1.anchorPoint
    v2.LayoutOrder = a1.layoutOrder
    v2.AutomaticSize = a1.automaticSize

    return createElement_26(
        "Frame",
        v2,
        {ExperienceStats = v1}
    )
end