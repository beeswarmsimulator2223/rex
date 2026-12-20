-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameDetail.GameDetail.ExperienceDetailsPage.Fallback.ExperienceDetailsFallbackFeed
-- Decompile time: 6.35 ms

local Parent = script:FindFirstAncestor("GameDetail").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Text = Foundation.Text
local Icon = Foundation.Icon
local Skeleton = Foundation.Skeleton
local Button = Foundation.Button
local Radius = Foundation.Enums.Radius
local ButtonVariant = Foundation.Enums.ButtonVariant
local useTokens = Foundation.Hooks.useTokens
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local DataHydration = require(Parent.DataHydration)
local SignalsReact = require(Parent.SignalsReact)
local CompositionTags = require(Parent.AppComposition).CompositionTags
local ExperienceDetailsFallbackAttributionRow = require(script.Parent.ExperienceDetailsFallbackAttributionRow)
local useGameInfo = require(script.Parent.Parent.useGameInfo)
local FFlagLuaAppSduiEdpFallbackAttributionFromCache = (require(Parent.SharedFlags)).FFlagLuaAppSduiEdpFallbackAttributionFromCache

local function ExperienceDetailsFeedSkeleton(a1)
    -- Line: 44
    -- upvalues: useTokens (val), FFlagLuaAppSduiEdpFallbackAttributionFromCache (val), useGameInfo (val), React (val)
    -- upvalues: View (val), CompositionTags (val), ExperienceDetailsFallbackAttributionRow (val), Skeleton (val)
    -- upvalues: Radius (val)
    -- types: a1: table
    local universeId = a1.universeId
    local v1 = useTokens()
    local isSmallScreen = a1.isSmallScreen
    local v2 = nil

    if FFlagLuaAppSduiEdpFallbackAttributionFromCache then
        v2 = useGameInfo(universeId)
    end

    return React.createElement(
        View,
        {
            testId = "--edp-fallback-feed-skeleton",
            tag = {
                ["col size-full auto-y"] = true,
                ["gap-xlarge"] = isSmallScreen,
                ["gap-xxlarge"] = not isSmallScreen,
                ["padding-x-xlarge"] = isSmallScreen,
                ["align-x-left"] = not isSmallScreen,
                [CompositionTags.ContentRegion.Body] = true,
            },
        },
        {
            AttributionRow = React.createElement(
                ExperienceDetailsFallbackAttributionRow,
                {
                    isLoading = true,
                    universeId = universeId,
                    gameName = v2 and v2.name,
                    isSmallScreen = isSmallScreen,
                    launchSource = a1.launchSource,
                    referralSource = a1.referralSource,
                    experienceJoinData = a1.experienceJoinData,
                    placeIdOverride = a1.placeIdOverride,
                }
            ),
            MediaGallerySkeleton = React.createElement(
                View,
                {
                    tag = "size-full-0",
                    LayoutOrder = if not isSmallScreen then 3 else 2,
                    aspectRatio = {
                        AspectRatio = 1.7777777777777777,
                        AspectType = Enum.AspectType.ScaleWithParentSize,
                        DominantAxis = Enum.DominantAxis.Width,
                    },
                },
                {
                    Skeleton = React.createElement(
                        Skeleton,
                        {Size = UDim2.fromScale(1, 1), radius = Radius.Medium}
                    ),
                }
            ),
            ActionModuleSkeleton = React.createElement(
                View,
                {
                    tag = "row gap-small size-full-0 auto-y",
                    LayoutOrder = if not isSmallScreen then 2 else 3,
                },
                {
                    Chip1 = React.createElement(
                        Skeleton,
                        {
                            LayoutOrder = 1,
                            Size = UDim2.fromOffset(v1.Size.Size_2800, v1.Size.Size_800),
                            radius = Radius.Large,
                        }
                    ),
                    Chip2 = React.createElement(
                        Skeleton,
                        {
                            LayoutOrder = 2,
                            Size = UDim2.fromOffset(v1.Size.Size_2800, v1.Size.Size_800),
                            radius = Radius.Large,
                        }
                    ),
                    Chip3 = React.createElement(
                        Skeleton,
                        {
                            LayoutOrder = 3,
                            Size = UDim2.fromOffset(v1.Size.Size_2800, v1.Size.Size_800),
                            radius = Radius.Large,
                        }
                    ),
                    Chip4 = React.createElement(
                        Skeleton,
                        {
                            LayoutOrder = 4,
                            Size = UDim2.fromOffset(v1.Size.Size_2800, v1.Size.Size_800),
                            radius = Radius.Large,
                        }
                    ),
                    Chip5 = React.createElement(
                        Skeleton,
                        {
                            LayoutOrder = 5,
                            Size = UDim2.fromOffset(v1.Size.Size_2800, v1.Size.Size_800),
                            radius = Radius.Large,
                        }
                    ),
                }
            ),
            DescriptionSkeleton = React.createElement(
                View,
                {tag = "col gap-medium size-full-0 auto-y", LayoutOrder = 4},
                {
                    HeaderSkeleton = React.createElement(
                        Skeleton,
                        {
                            LayoutOrder = 1,
                            Size = UDim2.fromOffset(v1.Size.Size_2800 * 2, v1.Typography.HeadingSmall.LineHeight * v1.Typography.HeadingSmall.FontSize),
                            radius = Radius.Small,
                        }
                    ),
                    TextSkeleton = React.createElement(
                        Skeleton,
                        {
                            LayoutOrder = 2,
                            Size = UDim2.new(1, 0, 0, v1.Typography.BodyLarge.LineHeight * v1.Typography.BodyLarge.FontSize * 3),
                            radius = Radius.Small,
                        }
                    ),
                }
            ),
        }
    )
end

return {
    Skeleton = React.memo(ExperienceDetailsFeedSkeleton),
    Error = React.memo(function(a1)
        -- Line: 159
        -- upvalues: useTokens (val), useGameInfo (val), SignalsReact (val), DataHydration (val), useLocalization (val)
        -- upvalues: React (val), ExperienceDetailsFeedSkeleton (val), View (val), Icon (val), Foundation (val)
        -- upvalues: Text (val), CompositionTags (val), ExperienceDetailsFallbackAttributionRow (val), Button (val)
        -- upvalues: ButtonVariant (val)
        -- types: a1: table
        local universeId = a1.universeId
        local isSmallScreen = a1.isSmallScreen
        local v1 = useTokens()
        local v2 = useGameInfo(universeId)
        local v3 = SignalsReact.useSignalState(DataHydration.Game.getAgeRecommendationStore(false).getAgeRecommendation(universeId).data)
        local v4 = useLocalization({
            somethingWentWrongMessage = "Feature.Toast.NetworkingError.SomethingIsWrong",
            experienceUnavailableMessage = "Feature.GamePage.QuickLaunch.LaunchError.TemporarilyUnavailable",
            retryButtonText = "InGame.CommonUI.Button.Retry",
        })

        if v2 == nil then
            return React.createElement(
                ExperienceDetailsFeedSkeleton,
                {
                    universeId = universeId,
                    isSmallScreen = isSmallScreen,
                    launchSource = a1.launchSource,
                    referralSource = a1.referralSource,
                    experienceJoinData = a1.experienceJoinData,
                    placeIdOverride = a1.placeIdOverride,
                }
            )
        end

        local creator = v2.creator
        local name = v2.name
        local name_2 = creator and creator.name
        local v5 = if not creator then false else creator.hasVerifiedBadge == true
        local displayNameWithHeaderShort = v3 and v3.displayNameWithHeaderShort

        if v2.isUnavailable == true then
            return React.createElement(
                View,
                {
                    tag = "col align-x-center align-y-center size-full-0 auto-y",
                    testId = "--edp-fallback-feed-unavailable",
                },
                {
                    ErrorIcon = React.createElement(
                        Icon,
                        {
                            LayoutOrder = 1,
                            size = v1.Size.Size_2500,
                            name = Foundation.Enums.IconName.TriangleExclamation,
                        }
                    ),
                    ErrorText = React.createElement(
                        Text,
                        {
                            tag = "auto-xy padding-top-medium text-body-large text-align-x-center content-default",
                            LayoutOrder = 2,
                            Text = v4.experienceUnavailableMessage,
                        }
                    ),
                }
            )
        end

        return React.createElement(
            View,
            {
                testId = "--edp-fallback-feed-error",
                tag = {
                    ["col size-full auto-y"] = true,
                    ["gap-xlarge"] = isSmallScreen,
                    ["gap-xxlarge"] = not isSmallScreen,
                    ["padding-x-xlarge"] = isSmallScreen,
                    ["align-x-left"] = not isSmallScreen,
                    [CompositionTags.ContentRegion.Body] = true,
                },
            },
            {
                AttributionRow = React.createElement(
                    ExperienceDetailsFallbackAttributionRow,
                    {
                        universeId = universeId,
                        gameName = name,
                        creatorName = name_2,
                        hasVerifiedBadge = v5,
                        ageRecDisplayName = displayNameWithHeaderShort,
                        isSmallScreen = isSmallScreen,
                        launchSource = a1.launchSource,
                        referralSource = a1.referralSource,
                        experienceJoinData = a1.experienceJoinData,
                        placeIdOverride = a1.placeIdOverride,
                    }
                ),
                ErrorBlock = React.createElement(
                    View,
                    {
                        tag = "col align-x-center size-full-0 auto-y padding-top-xxlarge",
                        LayoutOrder = 2,
                        testId = "--edp-fallback-error-state",
                    },
                    {
                        ErrorIcon = React.createElement(
                            Icon,
                            {
                                LayoutOrder = 1,
                                size = v1.Size.Size_2500,
                                name = Foundation.Enums.IconName.TriangleExclamation,
                            }
                        ),
                        ErrorText = React.createElement(
                            Text,
                            {
                                tag = "auto-xy padding-bottom-medium text-body-large text-align-x-center content-default",
                                LayoutOrder = 2,
                                Text = v4.somethingWentWrongMessage,
                            }
                        ),
                        RetryButton = React.createElement(
                            Button,
                            {
                                LayoutOrder = 3,
                                testId = "--edp-fallback-error-state-retry",
                                text = v4.retryButtonText,
                                onActivated = a1.refresh,
                                variant = ButtonVariant.Standard,
                            }
                        ),
                    }
                ),
            }
        )
    end),
}