-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.ShareLinkComponents.GameCardComponents.GameCardGroupable
-- Decompile time: 10.43 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local Foundation = require(Parent.Foundation)
local Constants = require(AppChat.Constants)
local RoundedVariant = require(AppChat.Enums.RoundedVariant)
local Text = Foundation.Text
local Skeleton = Foundation.Skeleton
local Icon = Foundation.Icon
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local useScaledValue = Foundation.Hooks.useScaledValue
local useAbbreviatedNumberLocalization = require(Parent.Localization).Hooks.useAbbreviatedNumberLocalization
local GameCardThumbnail = require(script.Parent.GameCardThumbnail)
local u44 = {
    thumbnailAspectRatio = 1.7777777777777777,
    isRepliedTo = false,
    isIncoming = false,
    isPending = false,
    thumbnailRoundedVariant = RoundedVariant.Top,
}

function GameCardGroupable(a1)
    -- Line: 62
    -- upvalues: Cryo (val), u44 (val), useTokens (val), useAbbreviatedNumberLocalization (val), useScaledValue (val)
    -- upvalues: Constants (val), React (val), View (val), GameCardThumbnail (val), Skeleton (val), Foundation (val)
    -- upvalues: Text (val), Icon (val), IconName (val), IconSize (val)
    -- types: a1: table
    local v1
    local v2 = Cryo.Dictionary.union(u44, a1)
    local v3 = useTokens()
    local v4 = useAbbreviatedNumberLocalization(v2.gamePlayerCount)
    local Size_1600 = v3.Size.Size_1600
    local v5 = UDim2.fromOffset(useScaledValue(Constants.GameCard.THUMBNAIL_WIDTH), useScaledValue(Constants.GameCard.THUMBNAIL_HEIGHT))
    local v6 = UDim2.new(1, 0, 0, Size_1600)
    local Default = if not v2.isRepliedTo then
        v3.Color.Content.Emphasis
    else
        v3.Color.Content.Default
    local createElement = React.createElement
    local v7 = {tag = "col auto-xy", LayoutOrder = v2.LayoutOrder}
    local v8 = {
        ThumbnailContainer = React.createElement(
            View,
            {LayoutOrder = 1, Size = v5},
            {
                Thumbnail = React.createElement(
                    GameCardThumbnail,
                    {
                        LayoutOrder = 1,
                        gameThumbnail = v2.gameThumbnail,
                        roundedVariant = v2.thumbnailRoundedVariant,
                        aspectRatio = v2.thumbnailAspectRatio,
                        onActivated = v2.onThumbnailActivated,
                        Visible = not v2.isLoading,
                    }
                ),
            }
        ),
    }
    local createElement_4 = React.createElement
    local v9 = {
        Skeleton = React.createElement(
            View,
            {tag = "col size-full-full gap-xsmall", Visible = v2.isLoading},
            {
                TitleSkeleton = React.createElement(
                    View,
                    {tag = "grow-4", LayoutOrder = 1, Size = UDim2.new(0.9, 0, 0, 0)},
                    {
                        React.createElement(
                            Skeleton,
                            {
                                tag = "size-full-full",
                                radius = Foundation.Enums.Radius.Small,
                            }
                        ),
                    }
                ),
                MetadataSkeleton = React.createElement(
                    View,
                    {tag = "grow-3", LayoutOrder = 2, Size = UDim2.new(0.5, 0, 0, 0)},
                    {
                        React.createElement(
                            Skeleton,
                            {
                                tag = "size-full-full",
                                radius = Foundation.Enums.Radius.Small,
                            }
                        ),
                    }
                ),
            }
        ),
    }
    local createElement_10 = React.createElement
    local v10 = {
        tag = "row size-full-full gap-small items-center align-y-center flex-between",
        Visible = not v2.isLoading,
    }
    local v11 = {}
    local createElement_11 = React.createElement
    local v12 = {
        tag = "col size-0-full fill align-y-center radius-small",
        LayoutOrder = 1,
        onActivated = v2.onMetadataActivated,
    }
    v12.Selectable = v2.onMetadataActivated ~= nil
    local v13 = {
        Title = if not v2.gameName then
            nil
        else
            React.createElement(
                Text,
                {
                    tag = "auto-y size-full-500 text-title-medium text-align-x-left text-truncate-split",
                    LayoutOrder = 1,
                    Text = v2.gameName,
                    textStyle = Default,
                }
            ),
    }

    if v2.gameRating then
        v1 = React.createElement(
            View,
            {tag = "row auto-y size-full-500 gap-medium align-y-center", LayoutOrder = 2},
            {
                RatingContainer = if not v2.gameRating then
                    nil
                else
                    React.createElement(
                        View,
                        {tag = "auto-xy row gap-xsmall align-y-center", LayoutOrder = 1},
                        {
                            RatingIcon = React.createElement(
                                Icon,
                                {
                                    LayoutOrder = 1,
                                    name = IconName.ThumbUp,
                                    size = IconSize.Small,
                                }
                            ),
                            Rating = React.createElement(
                                Text,
                                {
                                    tag = "auto-xy text-body-small content-default text-truncate-split",
                                    LayoutOrder = 2,
                                    Text = v2.gameRating,
                                }
                            ),
                        }
                    ),
                PlayerCountContainer = if not v4 then
                    nil
                else
                    React.createElement(
                        View,
                        {tag = "auto-xy row gap-xsmall align-y-center", LayoutOrder = 2},
                        {
                            PlayerCountIcon = React.createElement(
                                Icon,
                                {
                                    LayoutOrder = 1,
                                    name = IconName.PersonPlay,
                                    size = IconSize.Small,
                                }
                            ),
                            PlayerCount = React.createElement(
                                Text,
                                {
                                    tag = "auto-xy text-body-small content-default text-truncate-split",
                                    LayoutOrder = 2,
                                    Text = v4,
                                }
                            ),
                        }
                    ),
            }
        )
    elseif not v4 then
        v1 = nil
    else
        v1 = React.createElement(
            View,
            {tag = "row auto-y size-full-500 gap-medium align-y-center", LayoutOrder = 2},
            {
                RatingContainer = if not v2.gameRating then
                    nil
                else
                    React.createElement(
                        View,
                        {tag = "auto-xy row gap-xsmall align-y-center", LayoutOrder = 1},
                        {
                            RatingIcon = React.createElement(
                                Icon,
                                {
                                    LayoutOrder = 1,
                                    name = IconName.ThumbUp,
                                    size = IconSize.Small,
                                }
                            ),
                            Rating = React.createElement(
                                Text,
                                {
                                    tag = "auto-xy text-body-small content-default text-truncate-split",
                                    LayoutOrder = 2,
                                    Text = v2.gameRating,
                                }
                            ),
                        }
                    ),
                PlayerCountContainer = if not v4 then
                    nil
                else
                    React.createElement(
                        View,
                        {tag = "auto-xy row gap-xsmall align-y-center", LayoutOrder = 2},
                        {
                            PlayerCountIcon = React.createElement(
                                Icon,
                                {
                                    LayoutOrder = 1,
                                    name = IconName.PersonPlay,
                                    size = IconSize.Small,
                                }
                            ),
                            PlayerCount = React.createElement(
                                Text,
                                {
                                    tag = "auto-xy text-body-small content-default text-truncate-split",
                                    LayoutOrder = 2,
                                    Text = v4,
                                }
                            ),
                        }
                    ),
            }
        )
    end

    v13.Metadata = v1
    v11.TextContainer = createElement_11(View, v12, v13)
    v11.PlayButton = if not v2.onPlayButtonActivated then
        if not v2.onPlayButtonActivated then
            nil
        else
            React.createElement(
                Foundation.IconButton,
                {
                    isCircular = true,
                    LayoutOrder = 2,
                    icon = IconName.PlayLarge,
                    variant = Foundation.Enums.ButtonVariant.Emphasis,
                    onActivated = v2.onPlayButtonActivated,
                }
            )
    else
        if v2.playButtonLabel then
            React.createElement(
                Foundation.Button,
                {
                    LayoutOrder = 2,
                    text = v2.playButtonLabel,
                    variant = Foundation.Enums.ButtonVariant.SubEmphasis,
                    size = Foundation.Enums.InputSize.Small,
                    onActivated = v2.onPlayButtonActivated,
                }
            )
        else
            if not v2.onPlayButtonActivated then
                nil
            else
                React.createElement(
                    Foundation.IconButton,
                    {
                        isCircular = true,
                        LayoutOrder = 2,
                        icon = IconName.PlayLarge,
                        variant = Foundation.Enums.ButtonVariant.Emphasis,
                        onActivated = v2.onPlayButtonActivated,
                    }
                )
    v9.Content = createElement_10(View, v10, v11)
    v8.Footer = createElement_4(
        View,
        {tag = "padding-medium", LayoutOrder = 2, Size = v6},
        v9
    )

    return createElement(View, v7, v8)
end

return React.memo(GameCardGroupable)