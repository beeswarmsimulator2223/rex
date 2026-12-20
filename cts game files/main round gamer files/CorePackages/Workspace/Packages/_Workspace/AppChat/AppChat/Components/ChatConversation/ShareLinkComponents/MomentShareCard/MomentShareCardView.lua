-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.ShareLinkComponents.MomentShareCard.MomentShareCardView
-- Decompile time: 28.09 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Image = Foundation.Image
local Text = Foundation.Text
local Icon = Foundation.Icon
local Skeleton = Foundation.Skeleton
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local Radius = Foundation.Enums.Radius
local FFlagAppChatMomentShareCardUseFoundationImage = require(AppChat.Flags.FFlagAppChatMomentShareCardUseFoundationImage)
local FFlagAppChatNativeFoundationCornerRadii = require(AppChat.Flags.FFlagAppChatNativeFoundationCornerRadii)
local FFlagAppChatMomentShareCardLoadingSkeletons = require(AppChat.Flags.FFlagAppChatMomentShareCardLoadingSkeletons)
local FFlagAppChatMomentShareCardHideMomentsGlyph = require(AppChat.Flags.FFlagAppChatMomentShareCardHideMomentsGlyph)
local u39 = FFlagAppChatNativeFoundationCornerRadii and FFlagAppChatMomentShareCardUseFoundationImage
local GameCardError = require(script.Parent.Parent.GameCardComponents.GameCardError)
local MomentDetailsStatus = require(script.Parent.MomentDetailsStatus)
local MomentShareCardUnavailable = require(script.Parent.MomentShareCardUnavailable)

local function toUDim(a1) -- Line: 54
    if type(a1) == "number" then
        return (UDim.new(0, a1))
    end

    return a1
end

local function roundedCorner(a1) -- Line: 58; upvalues: React (val); types: a1: table?
    if a1 == nil then
        return nil
    end

    local createElement = React.createElement
    local v1 = {}
    local topLeft = a1.topLeft
    v1.TopLeftRadius = if type(topLeft) ~= "number" then topLeft else UDim.new(0, topLeft)
    local topRight = a1.topRight
    v1.TopRightRadius = if type(topRight) ~= "number" then topRight else UDim.new(0, topRight)
    local bottomLeft = a1.bottomLeft
    v1.BottomLeftRadius = if type(bottomLeft) ~= "number" then
        bottomLeft
    else
        UDim.new(0, bottomLeft)
    local bottomRight = a1.bottomRight
    v1.BottomRightRadius = if type(bottomRight) ~= "number" then
        bottomRight
    else
        UDim.new(0, bottomRight)

    return createElement("UICorner", v1)
end

return React.memo(function(a1)
    -- Line: 70
    -- upvalues: MomentDetailsStatus (val), React (val), GameCardError (val), MomentShareCardUnavailable (val)
    -- upvalues: View (val), roundedCorner (val), Skeleton (val), Radius (val), u39 (val), Image (val), Icon (val)
    -- upvalues: IconName (val), IconSize (val), FFlagAppChatNativeFoundationCornerRadii (val)
    -- upvalues: FFlagAppChatMomentShareCardLoadingSkeletons (val), Text (val)
    -- upvalues: FFlagAppChatMomentShareCardHideMomentsGlyph (val)
    -- types: a1: table
    if a1.status == MomentDetailsStatus.Error then
        return React.createElement(GameCardError)
    end

    if a1.status ~= MomentDetailsStatus.Unavailable
        and a1.status ~= MomentDetailsStatus.Locked then
        local createElement_15, v1, v2
        local createElement = React.createElement
        local v3 = {
            tag = "col auto-y",
            testId = "MomentShareCardView",
            Size = UDim2.fromOffset(a1.mediaSize, 0),
            LayoutOrder = a1.LayoutOrder,
        }
        local v4 = {}
        local createElement_2 = React.createElement
        local v5 = {
            tag = "clip",
            testId = "MomentSharePlaceholder",
            LayoutOrder = 1,
            Size = UDim2.fromOffset(a1.mediaSize, a1.mediaSize),
        }
        local v6 = {}

        if not a1.hasMedia then
            v2 = nil
        else
            v2 = React.createElement(
                View,
                {tag = "size-full", testId = "MomentShareCardPoster"},
                {
                    ShimmerClip = if a1.isPosterLoaded then
                        nil
                    else
                        React.createElement(
                            "CanvasGroup",
                            {
                                BackgroundTransparency = 1,
                                ClipsDescendants = true,
                                Size = UDim2.fromScale(1, 1),
                                ZIndex = 1,
                                [React.Tag] = "data-testid=MomentShareCardPosterShimmer",
                            },
                            {
                                Corner = roundedCorner(a1.cornerRadii),
                                Shimmer = React.createElement(
                                    Skeleton,
                                    {radius = Radius.None, Size = UDim2.fromScale(1, 1)}
                                ),
                            }
                        ),
                    Poster = if a1.posterContent == nil then
                        nil
                    else
                        if not u39 then
                            React.createElement(
                                "ImageLabel",
                                {
                                    BackgroundTransparency = 1,
                                    Size = UDim2.fromScale(1, 1),
                                    ImageContent = a1.posterContent,
                                    ScaleType = Enum.ScaleType.Crop,
                                    ZIndex = 2,
                                    [React.Tag] = "data-testid=MomentShareCardPosterImage",
                                },
                                {Corner = roundedCorner(a1.cornerRadii)}
                            )
                        else
                            React.createElement(
                                Image,
                                {
                                    tag = "size-full",
                                    ZIndex = 2,
                                    testId = "MomentShareCardPosterImage",
                                    ImageContent = a1.posterContent,
                                    ScaleType = Enum.ScaleType.Crop,
                                    cornerRadius = a1.cornerRadii,
                                }
                            ),
                }
            )
        end

        v6.MomentShareCardPoster = v2
        v6.MomentSharePlayButton = if not a1.isVideo then
            nil
        else
            React.createElement(
                View,
                {
                    tag = "row align-x-center align-y-center position-center-center anchor-center-center size-1200-1200 radius-circle clip bg-over-media-0",
                    testId = "MomentSharePlayButton",
                    ZIndex = 2,
                },
                {
                    Glyph = React.createElement(
                        Icon,
                        {
                            name = IconName.PlayLarge,
                            size = IconSize.Medium,
                            style = a1.playIconStyle,
                        }
                    ),
                }
            )
        local createElement_10 = React.createElement
        local v7 = {
            tag = "size-full",
            testId = "MomentShareInteractionOverlay",
            ZIndex = 3,
            onActivated = a1.onActivated,
            cornerRadius = if not FFlagAppChatNativeFoundationCornerRadii then nil else a1.cornerRadii,
            selection = {Selectable = a1.selectable},
        }
        local v8 = {
            Corner = if FFlagAppChatNativeFoundationCornerRadii then nil else roundedCorner(a1.cornerRadii),
        }
        v6.InteractionOverlay = createElement_10(View, v7, v8)
        v4.MomentSharePlaceholder = createElement_2(View, v5, v6)
        local createElement_11 = React.createElement
        v6 = {
            Username = if not FFlagAppChatMomentShareCardLoadingSkeletons then
                if not a1.username then
                    nil
                else
                    React.createElement(
                        Text,
                        {
                            tag = "size-full-500 text-title-medium text-align-x-left text-truncate-end content-emphasis",
                            LayoutOrder = 1,
                            Text = a1.username,
                        }
                    )
            else
                if a1.isUsernameLoading then
                    React.createElement(
                        View,
                        {tag = "row align-y-center size-full-500", LayoutOrder = 1},
                        {
                            Skeleton = React.createElement(
                                Skeleton,
                                {
                                    testId = "MomentShareUsernameSkeleton",
                                    Size = UDim2.fromScale(0.6, 1),
                                    radius = Radius.Small,
                                }
                            ),
                        }
                    )
                else
                    if not a1.username then
                        nil
                    else
                        React.createElement(
                            Text,
                            {
                                tag = "size-full-500 text-title-medium text-align-x-left text-truncate-end content-emphasis",
                                LayoutOrder = 1,
                                Text = a1.username,
                            }
                        ),
        }

        if a1.metadataText then
            createElement_15 = React.createElement
            v8 = {
                MomentsGlyph = if not FFlagAppChatMomentShareCardHideMomentsGlyph then
                    React.createElement(
                        Icon,
                        {
                            testId = "MomentShareMomentsGlyph",
                            LayoutOrder = 1,
                            name = IconName.Moments,
                            size = IconSize.Small,
                        }
                    )
                else
                    nil,
            }
            v1 = if not FFlagAppChatMomentShareCardLoadingSkeletons or not a1.isMetadataLoading then
                React.createElement(
                    Text,
                    {
                        tag = "fill auto-y text-body-medium text-align-x-left text-truncate-end content-default",
                        LayoutOrder = 2,
                        Text = a1.metadataText,
                    }
                )
            else
                React.createElement(
                    Skeleton,
                    {
                        testId = "MomentShareMetadataSkeleton",
                        LayoutOrder = 2,
                        Size = UDim2.fromScale(0.7, 1),
                        radius = Radius.Small,
                    }
                )
            v8.MetadataText = v1
            v2 = createElement_15(
                View,
                {
                    tag = "row align-y-center gap-xsmall size-full-500",
                    testId = "MomentShareMetadata",
                    LayoutOrder = 2,
                },
                v8
            )
        elseif not FFlagAppChatMomentShareCardLoadingSkeletons or not a1.isMetadataLoading then
            v2 = nil
        else
            createElement_15 = React.createElement
            v8 = {
                MomentsGlyph = if not FFlagAppChatMomentShareCardHideMomentsGlyph then
                    React.createElement(
                        Icon,
                        {
                            testId = "MomentShareMomentsGlyph",
                            LayoutOrder = 1,
                            name = IconName.Moments,
                            size = IconSize.Small,
                        }
                    )
                else
                    nil,
            }
            v1 = if not FFlagAppChatMomentShareCardLoadingSkeletons or not a1.isMetadataLoading then
                React.createElement(
                    Text,
                    {
                        tag = "fill auto-y text-body-medium text-align-x-left text-truncate-end content-default",
                        LayoutOrder = 2,
                        Text = a1.metadataText,
                    }
                )
            else
                React.createElement(
                    Skeleton,
                    {
                        testId = "MomentShareMetadataSkeleton",
                        LayoutOrder = 2,
                        Size = UDim2.fromScale(0.7, 1),
                        radius = Radius.Small,
                    }
                )
            v8.MetadataText = v1
            v2 = createElement_15(
                View,
                {
                    tag = "row align-y-center gap-xsmall size-full-500",
                    testId = "MomentShareMetadata",
                    LayoutOrder = 2,
                },
                v8
            )
        end

        v6.Metadata = v2
        v4.Footer = createElement_11(
            View,
            {
                tag = "col size-full-0 auto-y padding-medium",
                testId = "MomentShareFooter",
                LayoutOrder = 2,
            },
            v6
        )

        return createElement(View, v3, v4)
    end

    return React.createElement(MomentShareCardUnavailable)
end)