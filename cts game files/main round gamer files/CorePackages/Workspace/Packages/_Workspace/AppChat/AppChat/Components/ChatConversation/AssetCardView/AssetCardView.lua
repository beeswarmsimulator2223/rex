-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.AssetCardView.AssetCardView
-- Decompile time: 19.91 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local View = Foundation.View
local Text = Foundation.Text
local Image = Foundation.Image
local Icon = Foundation.Icon
local Button = Foundation.Button
local IconButton = Foundation.IconButton
local Skeleton = Foundation.Skeleton
local ButtonVariant = Foundation.Enums.ButtonVariant
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local InputSize = Foundation.Enums.InputSize
local Radius = Foundation.Enums.Radius
local useTokens = Foundation.Hooks.useTokens
local useScaledValue = Foundation.Hooks.useScaledValue
local useTextSizeOffset = Foundation.Hooks.useTextSizeOffset
local Constants = require(AppChat.Constants)
local FFlagAppChatGenericShareLinkPreview = require(AppChat.Flags.FFlagAppChatGenericShareLinkPreview)
local getGroupCornerRadii = require(AppChat.Components.ChatConversation.Grouping.getGroupCornerRadii)
local loadFoundationCloudAsset = require(AppChat.Utils.loadFoundationCloudAsset)
local Status = (require(script.Parent.AssetCardTypes)).Status
local u65 = table.freeze({Transparency = 1, Color3 = Color3.new(1, 1, 1)})

local function ErrorContent(a1)
    -- Line: 42
    -- upvalues: React (val), loadFoundationCloudAsset (val), View (val), Image (val), Text (val)
    -- types: a1: table
    return React.createElement(
        View,
        {
            tag = "col align-x-center gap-small size-full-0 auto-y padding-xxlarge",
            testId = "AssetCardError",
        },
        {
            Pictogram = React.createElement(
                Image,
                {
                    tag = "size-1600 content-system-contrast",
                    LayoutOrder = 1,
                    Image = React.useMemo(
                        function() -- Line: 43; upvalues: loadFoundationCloudAsset (upval)
                            return (loadFoundationCloudAsset("pictograms/alert"))
                        end,
                        {}
                    ),
                    ScaleType = Enum.ScaleType.Fit,
                }
            ),
            Text = if not a1.text then
                nil
            else
                React.createElement(
                    Text,
                    {
                        tag = "size-full-0 auto-y text-body-large text-wrap text-align-x-center content-system-contrast",
                        LayoutOrder = 2,
                        Text = a1.text,
                    }
                ),
        }
    )
end

local function Media(a1)
    -- Line: 68
    -- upvalues: useTokens (val), FFlagAppChatGenericShareLinkPreview (val), React (val), View (val), Image (val)
    -- upvalues: u65 (val), Icon (val), IconSize (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = if not a1.isPictogram then
        FFlagAppChatGenericShareLinkPreview and a1.imageScale or 1
    else
        a1.pictogramScale or 0.66
    local createElement = React.createElement
    local v3 = {
        tag = "bg-shift-200",
        testId = "AssetCardMedia",
        Size = UDim2.fromOffset(a1.width, (math.round(a1.width / a1.aspectRatio))),
        cornerRadius = a1.cornerRadii,
        onActivated = a1.onActivated,
        isDisabled = a1.isDisabled,
    }
    v3.selection = {Selectable = a1.isSelectable}
    v3.cursor = {radius = a1.cursorRadius}
    v3.ref = a1.mediaRef
    v3.LayoutOrder = a1.LayoutOrder
    local v4 = {
        Image = if not a1.image then
            nil
        else
            React.createElement(
                Image,
                {
                    tag = "position-center-center anchor-center-center",
                    testId = "AssetCardMediaImage",
                    ZIndex = 1,
                    Size = UDim2.fromScale(v2, v2),
                    ImageContent = a1.image,
                    ScaleType = if not a1.isPictogram then
                        Enum.ScaleType.Crop
                    else
                        Enum.ScaleType.Fit,
                    imageStyle = if not a1.isImageLoading then
                        if not a1.isPictogram then nil else v1.Color.Content.Emphasis
                    else
                        u65,
                    cornerRadius = a1.cornerRadii,
                }
            ),
    }
    v4.Overlay = if not a1.overlayIcon then
        nil
    else
        React.createElement(
            View,
            {
                tag = "row align-x-center align-y-center position-center-center anchor-center-center size-1200-1200 radius-circle bg-over-media-0",
                testId = "AssetCardMediaOverlay",
                ZIndex = 3,
            },
            {
                Icon = React.createElement(
                    Icon,
                    {
                        name = a1.overlayIcon,
                        size = IconSize.Medium,
                        style = v1.Color.Content.Emphasis,
                    }
                ),
            }
        )

    return createElement(View, v3, v4)
end

local function SkeletonRow(a1)
    -- Line: 137
    -- upvalues: React (val), View (val), Skeleton (val), Radius (val)
    -- types: a1: table
    return React.createElement(
        View,
        {
            tag = ("row align-y-center %*"):format(a1.heightTag),
            LayoutOrder = a1.LayoutOrder,
        },
        {
            Skeleton = React.createElement(
                Skeleton,
                {
                    Size = UDim2.fromScale(a1.width, 1),
                    radius = Radius.Small,
                    testId = a1.testId,
                }
            ),
        }
    )
end

local function Title(a1)
    -- Line: 150
    -- upvalues: useTokens (val), useTextSizeOffset (val), React (val), SkeletonRow (val), Text (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = useTextSizeOffset()

    if a1.isLoading then
        return React.createElement(
            SkeletonRow,
            {
                heightTag = "size-full-500",
                width = 0.6,
                testId = "AssetCardTitleSkeleton",
                LayoutOrder = a1.LayoutOrder,
            }
        )
    end

    if a1.text == nil then
        return nil
    end

    local TitleMedium = v1.Typography.TitleMedium

    return React.createElement(
        Text,
        {
            testId = "AssetCardTitle",
            tag = {
                ["size-full-0 auto-y text-title-medium text-align-x-left text-truncate-end content-emphasis"] = true,
                ["text-wrap"] = 1 < a1.maxLines,
            },
            Text = a1.text,
            sizeConstraint = if not (1 < a1.maxLines) then
                nil
            else
                {
                    MaxSize = Vector2.new((1 / 0), (math.ceil((TitleMedium.FontSize + v2) * TitleMedium.LineHeight * a1.maxLines))),
                },
            LayoutOrder = a1.LayoutOrder,
        }
    )
end

local function Subtitle(a1)
    -- Line: 183
    -- upvalues: React (val), View (val), Icon (val), IconSize (val), Skeleton (val), Radius (val), Text (val)
    -- types: a1: table
    if not a1.isLoading and a1.text == nil then
        return nil
    end

    local v1 = {
        ["row align-y-center gap-xsmall"] = true,
        ["size-full-500"] = a1.isLoading,
        ["size-full-0 auto-y"] = not a1.isLoading,
    }
    local createElement = React.createElement
    local v2 = {testId = "AssetCardSubtitle", tag = v1, LayoutOrder = a1.LayoutOrder}
    local v3 = {
        Icon = if not a1.icon then
            nil
        else
            React.createElement(
                Icon,
                {
                    testId = "AssetCardSubtitleIcon",
                    LayoutOrder = 1,
                    name = a1.icon,
                    size = IconSize.Small,
                }
            ),
    }
    local v4 = if not a1.isLoading then
        React.createElement(
            Text,
            {
                tag = "fill auto-y text-body-medium text-align-x-left text-truncate-end content-default",
                LayoutOrder = 2,
                Text = a1.text,
            }
        )
    else
        React.createElement(
            Skeleton,
            {
                testId = "AssetCardSubtitleSkeleton",
                LayoutOrder = 2,
                Size = UDim2.fromScale(0.7, 1),
                radius = Radius.Small,
            }
        )
    v3.Text = v4

    return createElement(View, v2, v3)
end

local function GameStat(a1)
    -- Line: 224
    -- upvalues: React (val), View (val), Icon (val), IconSize (val), Text (val)
    -- types: a1: table
    return React.createElement(
        View,
        {tag = "row align-y-center gap-xsmall auto-xy", LayoutOrder = a1.LayoutOrder},
        {
            Icon = React.createElement(
                Icon,
                {LayoutOrder = 1, name = a1.icon, size = IconSize.Small}
            ),
            Text = React.createElement(
                Text,
                {
                    tag = "auto-xy text-body-small content-default",
                    LayoutOrder = 2,
                    Text = a1.text,
                }
            ),
        }
    )
end

local function GameStats(a1)
    -- Line: 242
    -- upvalues: React (val), SkeletonRow (val), View (val), GameStat (val), IconName (val)
    -- types: a1: table
    if a1.isLoading then
        return React.createElement(
            SkeletonRow,
            {
                heightTag = "size-full-400",
                width = 0.4,
                testId = "AssetCardGameStatsSkeleton",
                LayoutOrder = a1.LayoutOrder,
            }
        )
    end

    if a1.rating == nil and a1.playerCount == nil then
        return nil
    end

    return React.createElement(
        View,
        {
            tag = "row align-y-center gap-medium size-full-0 auto-y",
            testId = "AssetCardGameStats",
            LayoutOrder = a1.LayoutOrder,
        },
        {
            Rating = if not a1.rating then
                nil
            else
                React.createElement(
                    GameStat,
                    {LayoutOrder = 1, icon = IconName.ThumbUp, text = a1.rating}
                ),
            PlayerCount = if not a1.playerCount then
                nil
            else
                React.createElement(
                    GameStat,
                    {LayoutOrder = 2, icon = IconName.PersonPlay, text = a1.playerCount}
                ),
        }
    )
end

local function ActionButton(a1)
    -- Line: 277
    -- upvalues: React (val), Button (val), ButtonVariant (val), InputSize (val), IconButton (val)
    -- types: a1: table
    if not a1.label then
        if a1.icon == nil then
            return nil
        end

        return React.createElement(
            IconButton,
            {
                isCircular = true,
                testId = "AssetCardAction",
                icon = a1.icon,
                variant = ButtonVariant.Emphasis,
                size = InputSize.Medium,
                onActivated = a1.onActivated,
                Selectable = a1.isSelectable,
                LayoutOrder = a1.LayoutOrder,
            }
        )
    end

    local createElement = React.createElement
    local v1 = {testId = "AssetCardAction", text = a1.label, icon = a1.icon}
    local variant = a1.variant or ButtonVariant.Standard
    v1.variant = variant
    v1.size = InputSize.Small
    v1.onActivated = a1.onActivated
    v1.Selectable = a1.isSelectable
    v1.LayoutOrder = a1.LayoutOrder

    return createElement(Button, v1)
end

return React.memo(function(a1)
    -- Line: 313
    -- upvalues: useTokens (val), useScaledValue (val), Constants (val), Status (val), getGroupCornerRadii (val)
    -- upvalues: React (val), View (val), ErrorContent (val), Media (val), FFlagAppChatGenericShareLinkPreview (val)
    -- upvalues: Title (val), Subtitle (val), GameStats (val), ActionButton (val)
    local v1
    local v2 = useTokens()
    local v3 = useScaledValue(Constants.AssetCard.WIDTH)
    local Size_500 = v2.Size.Size_500
    local v4 = UDim.new(0, Size_500)
    local media = a1.media
    local footer = a1.footer
    local v5 = a1.status == Status.Ready
    local v6 = a1.status == Status.Error
    local isSelectable = v5 and media.isSelectable
    local v7 = getGroupCornerRadii(a1.groupShape, Size_500)
    local v8 = if not footer then
        v7
    else
        {bottomLeft = 0, bottomRight = 0, topLeft = v7.topLeft, topRight = v7.topRight}
    local createElement = React.createElement
    local v9 = {
        tag = "col auto-y",
        testId = "AssetCardView",
        Size = UDim2.fromOffset(v3, 0),
        backgroundStyle = v2.Color.Shift.Shift_400,
        cornerRadius = v7,
        LayoutOrder = a1.LayoutOrder,
    }
    local v10 = {
        Error = if not v6 then nil else React.createElement(
            ErrorContent,
            {text = a1.errorText}
        ),
    }
    v10.Media = if v6 then
        nil
    else
        React.createElement(
            Media,
            {
                LayoutOrder = 1,
                image = if not v5 then nil else media.image,
                isImageLoading = media.isLoading == true,
                aspectRatio = media.aspectRatio,
                isPictogram = media.isPictogram == true,
                pictogramScale = media.pictogramScale,
                imageScale = if not FFlagAppChatGenericShareLinkPreview then nil else media.imageScale,
                overlayIcon = media.overlayIcon,
                onActivated = media.onActivated,
                isDisabled = not v5,
                isSelectable = isSelectable,
                width = v3,
                cornerRadii = v8,
                cursorRadius = v4,
                mediaRef = if not isSelectable then nil else a1.mediaRef,
            }
        )

    if v6 or not footer then
        v1 = nil
    else
        local createElement_4 = React.createElement
        local v11 = {
            TextColumn = React.createElement(
                View,
                {
                    tag = "col fill gap-xsmall auto-y",
                    testId = "AssetCardFooterText",
                    LayoutOrder = 1,
                    onActivated = footer.onActivated,
                    isDisabled = not v5,
                    selection = {Selectable = false},
                    cursor = {radius = v4},
                },
                {
                    Title = React.createElement(
                        Title,
                        {
                            LayoutOrder = 1,
                            text = footer.titleText,
                            maxLines = footer.titleMaxLines or 1,
                            isLoading = footer.isTitleLoading == true,
                        }
                    ),
                    Subtitle = React.createElement(
                        Subtitle,
                        {
                            LayoutOrder = 2,
                            text = footer.subtitleText,
                            icon = footer.subtitleIcon,
                            isLoading = footer.isSubtitleLoading == true,
                        }
                    ),
                    GameStats = React.createElement(
                        GameStats,
                        {
                            LayoutOrder = 3,
                            rating = if not footer.gameStats then nil else footer.gameStats.rating,
                            playerCount = if not footer.gameStats then nil else footer.gameStats.playerCount,
                            isLoading = footer.isGameStatsLoading == true,
                        }
                    ),
                }
            ),
        }
        v11.Action = if not v5 or not footer.action then
            nil
        else
            React.createElement(
                ActionButton,
                {
                    LayoutOrder = 2,
                    label = footer.action.label,
                    variant = footer.action.variant,
                    icon = footer.action.icon,
                    onActivated = footer.action.onActivated,
                    isSelectable = footer.action.isSelectable,
                }
            )
        v1 = createElement_4(
            View,
            {
                tag = "row align-y-center gap-medium size-full-0 auto-y padding-medium",
                testId = "AssetCardFooter",
                LayoutOrder = 2,
            },
            v11
        )
    end

    v10.Footer = v1

    return createElement(View, v9, v10)
end)