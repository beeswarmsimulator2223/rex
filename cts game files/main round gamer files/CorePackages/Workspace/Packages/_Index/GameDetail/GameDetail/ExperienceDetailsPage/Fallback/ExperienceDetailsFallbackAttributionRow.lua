-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameDetail.GameDetail.ExperienceDetailsPage.Fallback.ExperienceDetailsFallbackAttributionRow
-- Decompile time: 9.95 ms

local u5 = game:DefineFastInt("EdpFallbackActionBarPlayButtonWidth", 236)
local u11 = game:DefineFastInt("EdpFallbackIconSize", 140)
local Parent = script:FindFirstAncestor("GameDetail").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Image = Foundation.Image
local Text = Foundation.Text
local Icon = Foundation.Icon
local Skeleton = Foundation.Skeleton
local Radius = Foundation.Enums.Radius
local ButtonSize = Foundation.Enums.ButtonSize
local useTokens = Foundation.Hooks.useTokens
local PlayButton = (require(Parent.GamePlayButton)).PlayButton
local useImageLoadFade = require(script.Parent.Parent.useImageLoadFade)
local Responsive = require(Parent.Responsive)
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local SharedFlags = require(Parent.SharedFlags)
local FFlagLuaAppEdpFallbackPrimaryActivation = SharedFlags.FFlagLuaAppEdpFallbackPrimaryActivation
local FFlagLuaAppMediaGalleryGamepadSupport = SharedFlags.FFlagLuaAppMediaGalleryGamepadSupport
local FFlagLuaAppLaunchWhenLoadingEdp = SharedFlags.FFlagLuaAppLaunchWhenLoadingEdp
local FFlagLuaAppSduiEdpFallbackAttributionFromCache = SharedFlags.FFlagLuaAppSduiEdpFallbackAttributionFromCache
local FFlagSduiScalePlayButtonAndImageSizes = SharedFlags.FFlagSduiScalePlayButtonAndImageSizes
local FFlagEnableGameJoinEarlyAccess = SharedFlags.FFlagEnableGameJoinEarlyAccess

local function VerifiedBadgeIcon()
    -- Line: 48
    -- upvalues: useTokens (val), React (val), View (val), Icon (val), Foundation (val)
    local v1 = useTokens()
    return React.createElement(
        View,
        {LayoutOrder = 2, tag = "auto-xy"},
        {
            Backplate = React.createElement(
                Icon,
                {
                    ZIndex = 1,
                    name = Foundation.Enums.IconName.VerifiedBackplate,
                    style = v1.Color.System.Emphasis,
                    size = Foundation.Enums.IconSize.Small,
                }
            ),
            Check = React.createElement(
                Icon,
                {
                    ZIndex = 2,
                    name = Foundation.Enums.IconName.VerifiedCheck,
                    size = Foundation.Enums.IconSize.Small,
                    variant = Foundation.Enums.IconVariant.Filled,
                    style = v1.Color.Extended.White.White_100,
                }
            ),
        }
    )
end

return React.memo(function(a1)
    -- Line: 70
    -- upvalues: useTokens (val), FFlagLuaAppEdpFallbackPrimaryActivation (val), React (val), SduiSharedUtilities (val)
    -- upvalues: FFlagLuaAppMediaGalleryGamepadSupport (val), Responsive (val), u11 (val)
    -- upvalues: FFlagSduiScalePlayButtonAndImageSizes (val), useImageLoadFade (val), View (val), Image (val)
    -- upvalues: Skeleton (val), Text (val), Radius (val), VerifiedBadgeIcon (val)
    -- upvalues: FFlagLuaAppSduiEdpFallbackAttributionFromCache (val), PlayButton (val), ButtonSize (val), u5 (val)
    -- upvalues: FFlagLuaAppLaunchWhenLoadingEdp (val), FFlagEnableGameJoinEarlyAccess (val)
    -- types: a1: table
    local v1
    local v2 = useTokens()
    local isSmallScreen = a1.isSmallScreen
    local v3 = a1.isLoading == true
    local v4 = if not FFlagLuaAppEdpFallbackPrimaryActivation then
        nil
    else
        React.useCallback(
            function(a1) -- Line: 76; upvalues: SduiSharedUtilities (upval); types: a1: function
                return SduiSharedUtilities.getSduiFocusActivationStore().register(SduiSharedUtilities.SduiFocusTags.PrimaryAction, a1)
            end,
            {}
        )
    local v5 = if not FFlagLuaAppMediaGalleryGamepadSupport then
        false
    else
        Responsive.useLastInput() == Responsive.Input.Directional
    local Size_1400 = if not isSmallScreen then
        if not FFlagLuaAppMediaGalleryGamepadSupport then
            v2.Size.Size_2500 * 2
        else
            if not v5 then
                v2.Size.Size_2500 * 2
            else
                if not (u11 > 0) then
                    v2.Size.Size_2500 * 2
                else
                    if not FFlagSduiScalePlayButtonAndImageSizes then
                        u11
                    else
                        u11 * v2.Config.UI.Scale
    else
        v2.Size.Size_1400
    local v6 = if not isSmallScreen then
        if not FFlagSduiScalePlayButtonAndImageSizes then 256 else if not (Size_1400 > 256) then 256 else 512
    else
        150
    local v7 = string.format("rbxthumb://type=GameIcon&id=%s&w=%d&h=%d", a1.universeId, v6, v6)
    local v8 = useImageLoadFade()
    local createElement = React.createElement
    local v9 = {
        LayoutOrder = 1,
        testId = "--edp-fallback-attribution-icon",
        Size = UDim2.fromOffset(Size_1400, Size_1400),
    }
    local v10 = {
        GameIcon = React.createElement(
            Image,
            {
                tag = "radius-medium",
                Image = v7,
                Size = UDim2.fromScale(1, 1),
                onLoaded = v8.onLoaded,
            }
        ),
        SkeletonOverlay = if not v8.skeletonVisible then
            nil
        else
            React.createElement(
                View,
                {
                    tag = "radius-medium",
                    ZIndex = 2,
                    ClipsDescendants = true,
                    Size = UDim2.fromScale(1, 1),
                    GroupTransparency = v8.overlayTransparency,
                },
                {
                    Skeleton = React.createElement(
                        Skeleton,
                        {Size = UDim2.fromScale(1, 1)}
                    ),
                }
            ),
    }
    local v11 = createElement(View, v9, v10)
    local v12 = if not isSmallScreen then
        v2.Typography.BodyMedium.LineHeight * v2.Typography.BodyMedium.FontSize
    else
        v2.Typography.CaptionLarge.LineHeight * v2.Typography.CaptionLarge.FontSize
    v9 = nil

    if a1.gameName then
        v9 = React.createElement(
            Text,
            {
                LayoutOrder = 1,
                testId = "--edp-fallback-attribution-title",
                tag = {
                    ["auto-xy text-wrap text-align-x-left text-truncate-none"] = true,
                    ["text-heading-small"] = isSmallScreen,
                    ["text-heading-large"] = not isSmallScreen,
                },
                Text = a1.gameName,
            }
        )
    elseif v3 then
        v10 = if not isSmallScreen then
            v2.Typography.HeadingMedium.LineHeight
                * v2.Typography.HeadingMedium.FontSize
        else
            v12
        v9 = React.createElement(
            Skeleton,
            {
                LayoutOrder = 1,
                Size = UDim2.fromOffset(v2.Size.Size_2800 * 2, v10),
                radius = Radius.Small,
            }
        )
    end

    v10 = nil

    if a1.creatorName then
        v10 = React.createElement(
            View,
            {tag = "row align-y-center gap-xsmall auto-xy", LayoutOrder = 2},
            {
                CreatorName = React.createElement(
                    Text,
                    {
                        tag = "auto-xy text-body-medium content-default",
                        LayoutOrder = 1,
                        testId = "--edp-fallback-attribution-creator",
                        Text = a1.creatorName,
                        TextTruncate = Enum.TextTruncate.None,
                    }
                ),
                Badge = if not a1.hasVerifiedBadge then nil else React.createElement(VerifiedBadgeIcon),
            }
        )
    elseif v3 then
        v1 = if not FFlagLuaAppSduiEdpFallbackAttributionFromCache then
            v12
        else
            v2.Typography.BodyLarge.FontSize * v2.Typography.BodyLarge.LineHeight
        v10 = React.createElement(
            Skeleton,
            {
                LayoutOrder = 2,
                testId = "--edp-fallback-attribution-creator-skeleton",
                Size = UDim2.fromOffset(v2.Size.Size_2800 * 2, v1),
                radius = Radius.Small,
            }
        )
    end

    v1 = nil

    if a1.ageRecDisplayName then
        v1 = React.createElement(
            Text,
            {
                tag = "auto-xy text-body-medium content-default",
                LayoutOrder = 3,
                testId = "--edp-fallback-attribution-age-rating",
                Text = a1.ageRecDisplayName,
            }
        )
    elseif v3 then
        local FontSize

        if not FFlagLuaAppSduiEdpFallbackAttributionFromCache then
            FontSize = v12
        else
            FontSize = v2.Typography.BodyMedium.FontSize

            if not isSmallScreen then
                FontSize = FontSize + v2.Padding.XSmall
            end
        end

        v1 = React.createElement(
            Skeleton,
            {
                LayoutOrder = 3,
                testId = "--edp-fallback-attribution-age-rating-skeleton",
                Size = UDim2.fromOffset(if not isSmallScreen then v2.Size.Size_2800 else v2.Size.Size_2400, FontSize),
                radius = Radius.Small,
            }
        )
    end

    local v13 = nil

    if not isSmallScreen then
        v13 = React.createElement(
            View,
            {tag = "row align-y-center gap-small auto-xy", LayoutOrder = 4},
            {
                PlayBtn = React.createElement(
                    PlayButton,
                    {
                        useUIBloxButton = true,
                        launchOnReleaseAfterUnmount = true,
                        expandWidthForSecondaryPlayButton = true,
                        LayoutOrder = 1,
                        testId = "--edp-fallback-feed-play-button",
                        universeId = a1.universeId,
                        referralSource = a1.referralSource,
                        launchSource = a1.launchSource,
                        experienceJoinData = a1.experienceJoinData,
                        placeId = a1.placeIdOverride,
                        buttonSize = ButtonSize.Large,
                        width = UDim.new(0, if not FFlagSduiScalePlayButtonAndImageSizes then u5 else u5 * v2.Config.UI.Scale),
                        launchWhenLoading = if not FFlagLuaAppLaunchWhenLoadingEdp then nil else true,
                        onRegisterActivation = if not FFlagLuaAppEdpFallbackPrimaryActivation then nil else v4,
                        enableEarlyAccessPlusTooltip = if not FFlagEnableGameJoinEarlyAccess then nil else true,
                    }
                ),
                OverflowSkeleton1 = if not v3 then
                    nil
                else
                    React.createElement(
                        Skeleton,
                        {
                            LayoutOrder = 2,
                            Size = UDim2.fromOffset(v2.Size.Size_1200, v2.Size.Size_1200),
                            radius = Radius.Medium,
                        }
                    ),
                OverflowSkeleton2 = if not v3 then
                    nil
                else
                    React.createElement(
                        Skeleton,
                        {
                            LayoutOrder = 3,
                            Size = UDim2.fromOffset(v2.Size.Size_1200, v2.Size.Size_1200),
                            radius = Radius.Medium,
                        }
                    ),
            }
        )
    end

    return React.createElement(
        View,
        {
            LayoutOrder = 1,
            tag = {
                ["row size-full-0 auto-y"] = true,
                ["gap-medium"] = isSmallScreen,
                ["gap-xlarge"] = not isSmallScreen,
                ["align-y-center"] = isSmallScreen,
                ["align-y-bottom"] = not isSmallScreen,
            },
        },
        {
            Icon = v11,
            ContentColumn = React.createElement(
                View,
                {
                    LayoutOrder = 2,
                    testId = "--edp-fallback-attribution-content-column",
                    tag = {
                        ["col fill gap-xsmall auto-xy"] = FFlagLuaAppSduiEdpFallbackAttributionFromCache,
                        ["col fill gap-small auto-xy"] = not FFlagLuaAppSduiEdpFallbackAttributionFromCache,
                    },
                },
                {Title = v9, Creator = v10, AgeRating = v1, ActionRow = v13}
            ),
        }
    )
end)