-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Ads.useAdsStatsPageViewModel
-- Decompile time: 28.74 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local Localization = require(Parent.Localization)
local useLocalization = Localization.Hooks.useLocalization
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local useGetAdCampaigns = require(script.Parent.useGetAdCampaigns)
local useGetCampaignStats = require(script.Parent.useGetCampaignStats)
local useGetAdCampaignEligibility = require(script.Parent.useGetAdCampaignEligibility)
local useCreateAdCampaign = require(script.Parent.useCreateAdCampaign)
local adCampaignEligibilityUtils = require(script.Parent.adCampaignEligibilityUtils)
local adCampaignScheduleUtils = require(script.Parent.adCampaignScheduleUtils)
local getAdsManagerUrl = require(script.Parent.getAdsManagerUrl)
local useOpenWebViewWithResumeRefresh = require(BuildExperience.utils.useOpenWebViewWithResumeRefresh)
local CampaignStats = require(Parent.DataHydration.CampaignStats)

require(script.Parent.AdsStatsView)
require(script.Parent.PastCampaignRow)
require(BuildExperience.Components.Analytics.StatsCard.StatsCard)

local AnalyticsUnit = require(BuildExperience.Analytics.AnalyticsUnit)
local StatsCardValueFormat = require(BuildExperience.Components.Analytics.StatsCard.StatsCardValueFormat)
local Foundation = require(Parent.Foundation)

require(Parent.DataHydration.CreatorAgentChat)

local FFlagEnablePaidAds = require(BuildExperience.Flags.FFlagEnablePaidAds)
local FFlagBuildAdsFundedNotCreatedError = require(Parent.SharedFlags).FFlagBuildAdsFundedNotCreatedError
local FFlagBuildAdsManagerUniverseUrl = require(BuildExperience.Flags.FFlagBuildAdsManagerUniverseUrl)
local FFlagBuildExperienceAdsAndRobuxTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceAdsAndRobuxTelemetry)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local IconName = Foundation.Enums.IconName
local IconPosition = Foundation.Enums.IconPosition
local MS_PER_DAY = adCampaignScheduleUtils.MS_PER_DAY
local toStartMs = adCampaignScheduleUtils.toStartMs
local campaignEndMs = adCampaignScheduleUtils.campaignEndMs
local campaignEndExclusiveMs = adCampaignScheduleUtils.campaignEndExclusiveMs
local WINDOW_DAYS = CampaignStats.WINDOW_DAYS
local u122 = {plays = 0, adClicks = 0, adViews = 0, playtimeSeconds = 0}

local function toPlaytimeMinutes(a1) -- Line: 69; types: a1: number
    return a1 / 60
end

local function formatDateRange(a1, a2, a3)
    -- Line: 78
    -- upvalues: LocalizationStrings (val)
    -- types: a1: string, a2: number?, a3: number?
    if a2 ~= nil and a3 ~= nil and not (a2 <= 0) then
        local u4 = {}
        u4.startDate = LocalizationStrings.formatCampaignDate(a2)
        u4.endDate = LocalizationStrings.formatCampaignDate(a3)

        return (string.gsub(
            a1,
            "{(%w+)}",
            function(a1) -- Line: 86; upvalues: u4 (val); types: a1: string
                return u4[a1] or "{" .. a1 .. "}"
            end
        ))
    end

    return nil
end

local function scalarCard(a1, a2, a3, a4)
    -- Line: 92
    -- upvalues: AnalyticsUnit (val), StatsCardValueFormat (val), IconPosition (val)
    -- types: a1: string, a2: number, a4: boolean
    return {
        deltaValue = 0,
        title = a1,
        statValue = a2,
        statUnit = AnalyticsUnit.Scalar,
        statValueFormat = StatsCardValueFormat.Regular,
        statIcon = a3,
        statIconPosition = IconPosition.Left,
        deltaUnit = AnalyticsUnit.Percent,
        hasData = a4,
    }
end

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 106
    -- upvalues: useGetAdCampaigns (val), useGetCampaignStats (val), useGetAdCampaignEligibility (val)
    -- upvalues: useCreateAdCampaign (val), React (val), FFlagEnablePaidAds (val)
    -- upvalues: FFlagBuildAdsFundedNotCreatedError (val), FFlagBuildExperienceAdsAndRobuxTelemetry (val)
    -- upvalues: useLocalization (val), LocalizationStrings (val), Localization (val), WINDOW_DAYS (val)
    -- upvalues: MS_PER_DAY (val), u122 (val), toStartMs (val), campaignEndMs (val), campaignEndExclusiveMs (val)
    -- upvalues: IconName (val), AnalyticsUnit (val), StatsCardValueFormat (val), IconPosition (val)
    -- upvalues: formatDateRange (val), adCampaignEligibilityUtils (val), FFlagBuildAdsManagerUniverseUrl (val)
    -- upvalues: getAdsManagerUrl (val), useOpenWebViewWithResumeRefresh (val), sendBuildExperienceEvent (val)
    -- types: a1: number?, a4: number?
    local u8, v1 = useGetAdCampaigns(a2)
    local v2 = false

    if u8 ~= nil and a1 ~= nil then
        local v3 = tostring(a1)

        for i, j in u8 do
            if j.targetUniverseId == v3 then
                v2 = true
                break
            end
        end
    end

    local u40, v4, u42 = useGetCampaignStats(if not v2 then nil else a1, a3)
    local u50, u51 = useGetAdCampaignEligibility(a1, a5)
    local u59 = useCreateAdCampaign(a1, nil, a6)
    local v5, u64 = React.useState(false)
    local v6, u69 = React.useState(nil)
    local v7 = nil
    local u79 = nil

    if FFlagEnablePaidAds then
        local v8, v9 = React.useState(nil)
        v7 = v8
        u79 = v9
    end

    local u83, u84 = React.useState(false)
    local u88 = React.useRef(nil)
    local useCallback = React.useCallback
    local v10 = {u59.clearCreateError, u59.dismissCreateError}
    local v11 = useCallback(
        function()
            -- Line: 154
            -- upvalues: u64 (val), FFlagEnablePaidAds (upval), FFlagBuildAdsFundedNotCreatedError (upval), u59 (val)
            u64(false)

            if FFlagEnablePaidAds then
                if FFlagBuildAdsFundedNotCreatedError then
                    u59.dismissCreateError()
                    return
                end

                u59.clearCreateError()
            end
        end,
        v10
    )
    local v12, u102 = React.useState(false)
    local v13 = React.useCallback(
        function() -- Line: 169; upvalues: u102 (val)
            u102(false)
        end,
        {}
    )
    local u111 = React.useRef(false)
    local u117 = if not FFlagBuildExperienceAdsAndRobuxTelemetry then nil else React.useRef(false)
    local useEffect = React.useEffect
    local v14 = {u59.isCreatePending, u59.hasCreateError}

    useEffect(
        function()
            -- Line: 178
            -- upvalues: u111 (val), u59 (val), FFlagBuildExperienceAdsAndRobuxTelemetry (upval), u117 (val), u64 (val)
            -- upvalues: u102 (val), u84 (val), u88 (val)
            local current = u111.current
            u111.current = u59.isCreatePending

            if FFlagBuildExperienceAdsAndRobuxTelemetry
                and u117 ~= nil
                and current
                and not u59.isCreatePending then
                u117.current = u59.hasCreateError
            end

            if current and not u59.isCreatePending and not u59.hasCreateError then
                u64(false)
                u102(true)
                u84(u88.current ~= nil)
            end
        end,
        v14
    )

    v14 = {u83, u51, u50}
    React.useEffect(
        function() -- Line: 201; upvalues: u51 (val), u50 (val), u88 (val), u83 (val), u84 (val)
            local v1 = false

            if u51 == "Ready" then
                v1 = false

                if u50 ~= nil then
                    v1 = u50 ~= u88.current
                end
            end

            if u83 then
                if v1 or u51 == "Failed" then
                    u88.current = nil
                    u84(false)
                end
            end
        end,
        v14
    )

    v14 = {a1}
    React.useEffect(
        function()
            -- Line: 219
            -- upvalues: u88 (val), u84 (val), FFlagBuildExperienceAdsAndRobuxTelemetry (upval), u117 (val)
            -- upvalues: FFlagEnablePaidAds (upval), u79 (ref)
            u88.current = nil
            u84(false)

            if FFlagBuildExperienceAdsAndRobuxTelemetry and u117 ~= nil then
                u117.current = false
            end

            if FFlagEnablePaidAds then
                u79(nil)
            end
        end,
        v14
    )

    v14 = {a4}
    local u165 = React.useMemo(
        function() -- Line: 231; upvalues: a4 (val)
            if a4 ~= nil then
                return a4
            end

            return DateTime.now().UnixTimestampMillis
        end,
        v14
    )
    local v15 = useLocalization({
        gamePlays = LocalizationStrings.ADS_STATS_GAME_PLAYS,
        adClicks = LocalizationStrings.ADS_STATS_AD_CLICKS,
        adViews = LocalizationStrings.ADS_STATS_AD_VIEWS,
        playTime = LocalizationStrings.ADS_STATS_PLAY_TIME,
        pastCampaigns = LocalizationStrings.ADS_STATS_PAST_CAMPAIGNS,
        error = LocalizationStrings.ADS_STATS_ERROR,
        dateRange = LocalizationStrings.ADS_STATS_DATE_RANGE,
        create = LocalizationStrings.PROMOTION_CREATE_BUTTON,
        emptyTitle = LocalizationStrings.ADS_STATS_EMPTY_TITLE,
        emptySubtitle = LocalizationStrings.ADS_STATS_EMPTY_SUBTITLE,
        emptyTitleFree = LocalizationStrings.ADS_STATS_EMPTY_TITLE_FREE,
        emptySubtitleFree = LocalizationStrings.ADS_STATS_EMPTY_SUBTITLE_FREE,
        adsManager = LocalizationStrings.ADS_STATS_ADS_MANAGER,
        createSuccess = LocalizationStrings.ADS_STATS_CREATE_SUCCESS,
    })
    local gamePlays = v15.gamePlays
    local adClicks = v15.adClicks
    local adViews = v15.adViews
    local playTime = v15.playTime
    local pastCampaigns = v15.pastCampaigns
    local error = v15.error
    local dateRange = v15.dateRange
    local v16 = {
        a1,
        u8,
        u40,
        u42,
        u165,
        gamePlays,
        adClicks,
        adViews,
        playTime,
        dateRange,
        v15[Localization.RobloxLocaleIdKey],
    }
    local v17 = React.useMemo(
        function()
            -- Line: 265
            -- upvalues: u8 (val), u40 (val), u165 (val), WINDOW_DAYS (upval), MS_PER_DAY (upval), a1 (val)
            -- upvalues: u122 (upval), toStartMs (upval), campaignEndMs (upval), campaignEndExclusiveMs (upval)
            -- upvalues: gamePlays (val), IconName (upval), u42 (val), AnalyticsUnit (upval)
            -- upvalues: StatsCardValueFormat (upval), IconPosition (upval), adClicks (val), adViews (val)
            -- upvalues: playTime (val), formatDateRange (upval), dateRange (val)
            local v1, v2, v3, v4, v5
            local v6 = u40 or {}
            local v7 = u165 - WINDOW_DAYS * MS_PER_DAY
            local v8 = if a1 == nil then nil else tostring(a1)
            local v9 = {}
            local v10 = {}
            local v11 = u8 or {}
            local v12 = nil
            local v13 = nil

            for i, j in v11, v12, v13 do
                if v8 ~= nil and j.targetUniverseId == v8 then
                    v1 = v6[j.id] or u122
                    v2 = toStartMs(j.schedule.startTime)
                    v3 = campaignEndMs(v2, j.schedule.durationInDays)
                    v4 = j.status == "CANCELLED"
                    v5 = campaignEndExclusiveMs(v2, j.schedule.durationInDays)

                    if not v4 and u165 < v5 then
                        table.insert(
                            v9,
                            {id = j.id, stats = v1, startMs = v2, endMs = v3}
                        )
                    elseif v7 <= v2 then
                        table.insert(
                            v10,
                            {stats = v1, startMs = v2, endMs = v3}
                        )
                    end
                end
            end

            table.sort(
                v9,
                function(a1, a2) -- Line: 306
                    if a1.startMs == a2.startMs then
                        return a1.id < a2.id
                    end

                    return a2.startMs < a1.startMs
                end
            )

            table.sort(
                v10,
                function(a1, a2) -- Line: 313
                    return a2.endMs < a1.endMs
                end
            )

            local function buildSummaryCards(a1)
                -- Line: 318
                -- upvalues: gamePlays (upval), IconName (upval), u42 (upval), AnalyticsUnit (upval)
                -- upvalues: StatsCardValueFormat (upval), IconPosition (upval), adClicks (upval), adViews (upval)
                -- upvalues: playTime (upval)
                local v1 = {}
                local v2 = gamePlays
                local plays = a1.plays
                local CirclePlay = IconName.CirclePlay
                local v3 = not u42.plays
                local v4 = {
                    deltaValue = 0,
                    title = v2,
                    statValue = plays,
                    statUnit = AnalyticsUnit.Scalar,
                    statValueFormat = StatsCardValueFormat.Regular,
                    statIcon = CirclePlay,
                    statIconPosition = IconPosition.Left,
                    deltaUnit = AnalyticsUnit.Percent,
                    hasData = v3,
                }
                local v5 = adClicks
                local adClicks_2 = a1.adClicks
                local Crosshairs = IconName.Crosshairs
                local v6 = not u42.adClicks
                v2 = {
                    deltaValue = 0,
                    title = v5,
                    statValue = adClicks_2,
                    statUnit = AnalyticsUnit.Scalar,
                    statValueFormat = StatsCardValueFormat.Regular,
                    statIcon = Crosshairs,
                    statIconPosition = IconPosition.Left,
                    deltaUnit = AnalyticsUnit.Percent,
                    hasData = v6,
                }
                local v7 = adViews
                local adViews_2 = a1.adViews
                local Eye = IconName.Eye
                local v8 = not u42.adViews
                v5 = {
                    deltaValue = 0,
                    title = v7,
                    statValue = adViews_2,
                    statUnit = AnalyticsUnit.Scalar,
                    statValueFormat = StatsCardValueFormat.Regular,
                    statIcon = Eye,
                    statIconPosition = IconPosition.Left,
                    deltaUnit = AnalyticsUnit.Percent,
                    hasData = v8,
                }
                v7 = {
                    deltaValue = 0,
                    title = playTime,
                    statValue = a1.playtimeSeconds / 60,
                    statUnit = AnalyticsUnit.Temporal,
                    statIcon = IconName.Clock,
                    statIconPosition = IconPosition.Left,
                    deltaUnit = AnalyticsUnit.Percent,
                    hasData = not u42.playtimeSeconds,
                }
                v1[1] = v4
                v1[2] = v2
                v1[3] = v5
                v1[4] = v7

                return v1
            end

            v12 = {}

            for k, n in v9 do
                table.insert(
                    v12,
                    {
                        id = n.id,
                        dateText = formatDateRange(dateRange, n.startMs, n.endMs) or "",
                        summaryCards = buildSummaryCards(n.stats),
                    }
                )
            end

            v13 = {}
            local v14 = nil
            v1 = nil

            for m, i5 in v10, v14, v1 do
                table.insert(
                    v13,
                    {
                        dateText = formatDateRange(dateRange, i5.startMs, i5.endMs) or "",
                        adViews = if not u42.adViews then i5.stats.adViews else nil,
                        adClicks = if not u42.adClicks then i5.stats.adClicks else nil,
                        gamePlays = if not u42.plays then i5.stats.plays else nil,
                        labels = {adViews = adViews, adClicks = adClicks, gamePlays = gamePlays},
                    }
                )
            end

            return {activeCampaigns = v12, pastCampaigns = v13}
        end,
        v16
    )
    local v18 = true

    if not (#v17.activeCampaigns > 0) then
        v18 = #v17.pastCampaigns > 0
    end

    v16 = true

    if v1 ~= "Failed" then
        v16 = v2 and v4 == "Failed"
    end

    local v19 = not v18

    if v19 then
        v19 = false

        if a1 ~= nil then
            v19 = u51 == "NotReady"
        end
    end

    local v20 = not v16

    if v20 then
        v20 = true

        if v1 ~= "NotReady" then
            if not v2 then
                v20 = v19
            else
                v20 = true

                if v4 ~= "NotReady" then
                    v20 = v19
                end
            end
        end
    end

    local offer = if u50 == nil then nil else u50.offer
    local u308 = if not FFlagEnablePaidAds then
        nil
    else
        adCampaignEligibilityUtils.getSelectableOffers(u50)
    local durationDays = if offer == nil then nil else offer.durationDays
    local v21 = if v6 == nil or durationDays == nil then
        nil
    else
        v6 + (math.max(0, durationDays - 1)) * MS_PER_DAY
    local v22 = adCampaignEligibilityUtils.hasFreeCredit(u50)
    local v23 = adCampaignEligibilityUtils.isEligibleForFreePromotion(u50) and v22
    local u349 = adCampaignEligibilityUtils.canCreateCampaign(u50)
    local emptyTitleFree = if not v23 then v15.emptyTitle else v15.emptyTitleFree
    local emptySubtitleFree = if not v23 then v15.emptySubtitle else v15.emptySubtitleFree
    local adsManager = v15.adsManager
    local u412 = if not FFlagBuildAdsManagerUniverseUrl then
        useOpenWebViewWithResumeRefresh(getAdsManagerUrl.getDefaultAdsManagerUrl(), adsManager, u59.refresh)
    else
        useOpenWebViewWithResumeRefresh(getAdsManagerUrl.getAdsManagerUrl(a1), adsManager, u59.refresh)
    local useCallback_3 = React.useCallback
    local v24 = {}
    local v25 = u412
    local clearCreateError = u59.clearCreateError
    local hasCreateError = u59.hasCreateError
    v24[1] = u83
    v24[2] = u349
    v24[3] = v25
    v24[4] = clearCreateError
    v24[5] = hasCreateError
    v24[6] = u308
    v24[7] = if not FFlagBuildExperienceAdsAndRobuxTelemetry then nil else a1
    local v26 = useCallback_3(
        function()
            -- Line: 440
            -- upvalues: u83 (val), FFlagBuildExperienceAdsAndRobuxTelemetry (upval), sendBuildExperienceEvent (upval)
            -- upvalues: a1 (val), u349 (val), u102 (val), FFlagEnablePaidAds (upval), u59 (val), u69 (val), u79 (ref)
            -- upvalues: u308 (val), u64 (val), u412 (ref)
            if u83 then
                return
            end

            if FFlagBuildExperienceAdsAndRobuxTelemetry then
                sendBuildExperienceEvent(
                    "AD_CAMPAIGN_CREATE_ENTRY_CLICK",
                    {universeId = a1},
                    {
                        context = "get_users",
                        isInExperience = if game.GameId ~= 0 then "true" else "false",
                        destination = if not u349 then "ads_manager" else "sheet",
                    }
                )
            end

            if not u349 then
                u412()
                return
            end

            u102(false)

            if not FFlagEnablePaidAds then
                u59.clearCreateError()
            end

            u69(DateTime.now().UnixTimestampMillis)

            if FFlagEnablePaidAds then
                u79(function(a1) -- Line: 460; upvalues: u59 (upval), u308 (upval)
                    if u59.hasCreateError and a1 ~= nil then
                        return a1
                    end

                    return u308
                end)
            end

            u64(true)
        end,
        v24
    )
    local useCallback_4 = React.useCallback
    local v27 = {}
    local createCampaign = u59.createCampaign
    v27[1] = u50
    v27[2] = createCampaign
    v27[3] = if not FFlagBuildExperienceAdsAndRobuxTelemetry then nil else a1
    local v28 = useCallback_4(
        function(a1_2)
            -- Line: 482
            -- upvalues: FFlagBuildExperienceAdsAndRobuxTelemetry (upval), u117 (val), FFlagEnablePaidAds (upval)
            -- upvalues: sendBuildExperienceEvent (upval), a1 (val), u88 (val), u50 (val), u59 (val)
            if FFlagBuildExperienceAdsAndRobuxTelemetry then
                local v1 = {
                    context = "get_users",
                    isInExperience = if game.GameId ~= 0 then "true" else "false",
                }
                v1.isRetry = if u117 == nil then
                    "false"
                else
                    if not u117.current then "false" else "true"

                if FFlagEnablePaidAds and a1_2 ~= nil then
                    v1.campaignOption = a1_2.campaignOption
                    v1.fundingType = a1_2.paymentType
                end

                sendBuildExperienceEvent(
                    "AD_CAMPAIGN_CREATE_CLICK",
                    {universeId = a1},
                    v1
                )
            end

            u88.current = u50
            u59.createCampaign(if not FFlagEnablePaidAds then nil else a1_2)
        end,
        v27
    )

    return {
        activeCampaigns = v17.activeCampaigns,
        universeId = if not FFlagBuildAdsManagerUniverseUrl then nil else a1,
        pastCampaignsTitle = pastCampaigns,
        pastCampaigns = v17.pastCampaigns,
        errorText = error,
        isLoading = v20,
        isFailed = v16,
        hasCampaigns = v18,
        emptyTitle = emptyTitleFree,
        emptySubtitle = emptySubtitleFree,
        createButtonText = v15.create,
        createButtonIsExternal = not u349,
        isPromotionCreatePending = u59.isCreatePending or u83,
        hasPromotionCreateError = u59.hasCreateError,
        promotionCreateErrorKind = u59.createErrorKind,
        showCreateSuccessToast = v12 and not v20 and not v16,
        createSuccessToastText = v15.createSuccess,
        onDismissCreateSuccessToast = v13,
        isPromotionSheetOpen = v5,
        adCampaignDurationDays = durationDays,
        adCampaignEstimatedPriceRobux = if offer == nil then nil else offer.displayAmountRobux,
        adCampaignOffers = v7,
        adCampaignRunStartTimeMs = v6,
        adCampaignRunEndTimeMs = v21,
        onCreatePrimary = v26,
        onClosePromotionSheet = v11,
        onCreateCampaign = v28,
    }
end