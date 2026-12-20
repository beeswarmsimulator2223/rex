-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Ads.AdsStatsView
-- Decompile time: 9.83 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)

require(Parent.DataHydration.CreatorAgentChat)

local useLocalization = require(Parent.Localization).Hooks.useLocalization
require(BuildExperience.Components.Analytics.StatsCard.StatsCard)

local StatsCardContainer = require(BuildExperience.Components.Analytics.StatsCardContainer)
local PastCampaignsList = require(script.Parent.PastCampaignsList)

require(script.Parent.PastCampaignRow)

local CreateAdCampaignSheetContainer = require(script.Parent.CreateAdCampaignSheet.CreateAdCampaignSheetContainer)
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local FFlagBuildAdsManagerUniverseUrl = require(BuildExperience.Flags.FFlagBuildAdsManagerUniverseUrl)
local FFlagBuildAdsDataDelayDisclaimer = require(BuildExperience.Flags.FFlagBuildAdsDataDelayDisclaimer)
local Icon = Foundation.Icon
local Text = Foundation.Text
local View = Foundation.View
local Skeleton = Foundation.Skeleton
local IconName = Foundation.Enums.IconName
local Radius = Foundation.Enums.Radius
local useTokens = Foundation.Hooks.useTokens

local function renderActiveCampaign(a1, a2, a3)
    -- Line: 92
    -- upvalues: React (val), View (val), Text (val), StatsCardContainer (val)
    -- types: a1: table, a2: number, a3: string
    local v1 = ("%*-active-%*"):format(a3, a2)
    return React.createElement(
        View,
        {tag = "col gap-medium size-full-0 auto-y", LayoutOrder = a2, testId = v1},
        {
            DateRange = React.createElement(
                Text,
                {
                    LayoutOrder = 1,
                    tag = "size-full-0 auto-y text-title-medium text-align-x-left content-emphasis",
                    Text = a1.dateText,
                    testId = ("%*-date-range"):format(v1),
                }
            ),
            Cards = React.createElement(
                StatsCardContainer,
                {layoutOrder = 2, cards = a1.summaryCards, testId = ("%*-cards"):format(v1)}
            ),
        }
    )
end

local function renderSkeletonTileRow(a1, a2)
    -- Line: 114
    -- upvalues: React (val), View (val), Skeleton (val), Radius (val)
    -- types: a1: number, a2: number
    local createElement, v1, v2
    local v3 = {}

    for i = 1, 2 do
        v2 = ("Cell%*"):format(i)
        createElement = React.createElement
        v1 = {
            Card = React.createElement(
                Skeleton,
                {Size = UDim2.new(1, 0, 0, a2), radius = Radius.Large}
            ),
        }
        v3[v2] = (createElement(
            View,
            {tag = "fill auto-y", LayoutOrder = i},
            v1
        ))
    end

    return React.createElement(
        View,
        {tag = "row gap-medium size-full-0 auto-y", LayoutOrder = a1},
        v3
    )
end

local function LoadingSkeleton(a1)
    -- Line: 136
    -- upvalues: useTokens (val), React (val), View (val), Skeleton (val), Radius (val), renderSkeletonTileRow (val)
    -- types: a1: table
    local v1 = useTokens()
    local Size_400 = v1.Size.Size_400
    local Size_1600 = v1.Size.Size_1600
    local Size_2000 = v1.Size.Size_2000

    return React.createElement(
        View,
        {
            tag = "col gap-xlarge size-full-0 auto-y padding-top-xlarge",
            LayoutOrder = a1.layoutOrder,
            testId = a1.testId,
        },
        {
            ActiveBlock = React.createElement(
                View,
                {LayoutOrder = 1, tag = "col gap-medium size-full-0 auto-y"},
                {
                    DateRange = React.createElement(
                        Skeleton,
                        {
                            LayoutOrder = 1,
                            Size = UDim2.new(0.4, 0, 0, Size_400),
                            radius = Radius.Small,
                        }
                    ),
                    Grid = React.createElement(
                        View,
                        {LayoutOrder = 2, tag = "col gap-medium size-full-0 auto-y"},
                        {
                            Row1 = renderSkeletonTileRow(1, Size_1600),
                            Row2 = renderSkeletonTileRow(2, Size_1600),
                        }
                    ),
                }
            ),
            PastSection = React.createElement(
                View,
                {LayoutOrder = 2, tag = "col gap-small size-full-0 auto-y"},
                {
                    Heading = React.createElement(
                        Skeleton,
                        {
                            LayoutOrder = 1,
                            Size = UDim2.new(0.35, 0, 0, Size_400),
                            radius = Radius.Small,
                        }
                    ),
                    Rows = React.createElement(
                        View,
                        {LayoutOrder = 2, tag = "col gap-small size-full-0 auto-y"},
                        {
                            Row1 = React.createElement(
                                Skeleton,
                                {
                                    LayoutOrder = 1,
                                    Size = UDim2.new(1, 0, 0, Size_2000),
                                    radius = Radius.Large,
                                }
                            ),
                            Row2 = React.createElement(
                                Skeleton,
                                {
                                    LayoutOrder = 2,
                                    Size = UDim2.new(1, 0, 0, Size_2000),
                                    radius = Radius.Large,
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end

local function EmptyState(a1)
    -- Line: 195
    -- upvalues: useTokens (val), React (val), View (val), Icon (val), IconName (val), Text (val)
    -- types: a1: table
    local v1 = useTokens()
    return React.createElement(
        View,
        {
            LayoutOrder = 1,
            tag = "col align-x-center gap-small size-full-0 auto-y",
            testId = ("%*-empty"):format(a1.testId),
        },
        {
            Illustration = React.createElement(
                Icon,
                {
                    LayoutOrder = 1,
                    name = IconName.ChartScatterPlot,
                    size = v1.Size.Size_1400,
                    style = v1.Color.Content.Emphasis,
                    testId = ("%*-empty-illustration"):format(a1.testId),
                }
            ),
            Headings = React.createElement(
                View,
                {LayoutOrder = 2, tag = "col align-x-center gap-xxsmall size-full-0 auto-y"},
                {
                    Title = React.createElement(
                        Text,
                        {
                            LayoutOrder = 1,
                            tag = "size-full-0 auto-y text-heading-small text-wrap text-align-x-center content-emphasis",
                            Text = a1.title,
                        }
                    ),
                    Subtitle = React.createElement(
                        Text,
                        {
                            LayoutOrder = 2,
                            tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-center content-default",
                            Text = a1.subtitle,
                        }
                    ),
                }
            ),
        }
    )
end

return function(a1)
    -- Line: 229
    -- upvalues: FFlagBuildAdsDataDelayDisclaimer (val), useLocalization (val), LocalizationStrings (val), React (val)
    -- upvalues: CreateAdCampaignSheetContainer (val), FFlagBuildAdsManagerUniverseUrl (val), Text (val)
    -- upvalues: LoadingSkeleton (val), EmptyState (val), renderActiveCampaign (val), View (val)
    -- upvalues: PastCampaignsList (val)
    -- types: a1: table
    local v1
    local v2 = a1.testId or "AdsStatsView"
    local v3 = if not FFlagBuildAdsDataDelayDisclaimer then
        nil
    else
        useLocalization({dataDelayDisclaimer = LocalizationStrings.ADS_STATS_DATA_DELAY_DISCLAIMER})
    local v4 = {
        PromotionSheet = React.createElement(
            CreateAdCampaignSheetContainer,
            {
                waitForCreateResult = true,
                useLocalRunDates = true,
                universeId = if not FFlagBuildAdsManagerUniverseUrl then nil else a1.universeId,
                isOpen = a1.isPromotionSheetOpen,
                onClose = a1.onClosePromotionSheet,
                onCreate = a1.onCreateCampaign,
                isCreatePending = a1.isPromotionCreatePending,
                hasCreateError = a1.hasPromotionCreateError,
                createErrorKind = a1.promotionCreateErrorKind,
                campaignDurationDays = a1.adCampaignDurationDays,
                estimatedPriceRobux = a1.adCampaignEstimatedPriceRobux,
                campaignOffers = a1.adCampaignOffers,
                runStartTimeMs = a1.adCampaignRunStartTimeMs,
                runEndTimeMs = a1.adCampaignRunEndTimeMs,
            }
        ),
    }

    if a1.isFailed then
        v4.Error = React.createElement(
            Text,
            {
                LayoutOrder = 1,
                tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-default",
                Text = a1.errorText,
                testId = ("%*-error"):format(v2),
            }
        )
    elseif a1.isLoading then
        v4.Loading = React.createElement(
            LoadingSkeleton,
            {layoutOrder = 1, testId = ("%*-loading"):format(v2)}
        )
    elseif a1.hasCampaigns then
        v1 = #a1.activeCampaigns

        if v1 > 0 then
            v1 = {}

            for i, j in a1.activeCampaigns do
                v1[j.id] = (renderActiveCampaign(j, i, v2))
            end

            v4.ActiveCampaigns = React.createElement(
                View,
                {
                    LayoutOrder = 1,
                    tag = "col gap-large size-full-0 auto-y",
                    testId = ("%*-active-campaigns"):format(v2),
                },
                v1
            )
        end

        if v3 ~= nil and v4.ActiveCampaigns ~= nil then
            v4.ActiveCampaigns = React.createElement(
                View,
                {LayoutOrder = 1, tag = "col gap-medium size-full-0 auto-y"},
                {
                    Campaigns = v4.ActiveCampaigns,
                    DataDelayDisclaimer = React.createElement(
                        Text,
                        {
                            LayoutOrder = 2,
                            tag = "size-full-0 auto-y text-caption-small text-wrap text-align-x-left content-default",
                            Text = v3.dataDelayDisclaimer,
                            testId = ("%*-data-delay-disclaimer"):format(v2),
                        }
                    ),
                }
            )
        end

        if #a1.pastCampaigns > 0 then
            v4.PastCampaigns = React.createElement(
                View,
                {
                    LayoutOrder = 2,
                    tag = "col gap-small size-full-0 auto-y",
                    testId = ("%*-past-campaigns"):format(v2),
                },
                {
                    Heading = React.createElement(
                        Text,
                        {
                            LayoutOrder = 1,
                            tag = "size-full-0 auto-y text-title-medium text-align-x-left content-emphasis",
                            Text = a1.pastCampaignsTitle,
                        }
                    ),
                    List = React.createElement(
                        PastCampaignsList,
                        {layoutOrder = 2, rows = a1.pastCampaigns}
                    ),
                }
            )
        end
    else
        v4.EmptyState = React.createElement(
            EmptyState,
            {title = a1.emptyTitle, subtitle = a1.emptySubtitle, testId = v2}
        )
    end

    v1 = not a1.isFailed and not a1.isLoading and not a1.hasCampaigns

    return React.createElement(
        View,
        {
            LayoutOrder = a1.layoutOrder,
            tag = {
                ["col align-y-center size-full"] = v1,
                ["col gap-xlarge size-full-0 auto-y padding-top-xlarge"] = not v1,
            },
            testId = v2,
        },
        v4
    )
end