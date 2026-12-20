-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.PostInsights.usePostInsightsPageViewModel
-- Decompile time: 52.43 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local LocalizationService = game:GetService("LocalizationService")

require(Parent.AnalyticsMetricChart)

local BuilderIcons = require(Parent.BuilderIcons)
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local MomentsCommon = require(Parent.MomentsCommon)
local MomentsTypes = require(Parent.MomentsTypes)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local FFlagMomentsCommentsListCountRefresh = require(Parent.SharedFlags).FFlagMomentsCommentsListCountRefresh
local abbreviateCount = Localization.abbreviateCount
local NumberLocalization = Localization.NumberLocalization
local useLocalization = Localization.Hooks.useLocalization
local useSignalState = SignalsReact.useSignalState
local useTokens = Foundation.Hooks.useTokens
local ReactionType = MomentsTypes.Enums.ReactionType
local CreatorAnalytics = require(Parent.DataHydration.CreatorAnalytics)

require(script.Parent.createPostInsightsPageStore)

local makeFeedActionFields = require(Moments.Analytics.makeFeedActionFields)
local postInsightsStrings = require(script.Parent.postInsightsStrings)
local usePostInsightsAnalytics = require(script.Parent.usePostInsightsAnalytics)
local toMediaItem = require(Moments.Components.Feed.Media.toMediaItem)
local DataStatus = CreatorAnalytics.DataStatus
local EventNames = MomentsCommon.Analytics.EventNames

local function isAwaitingQueries(a1) -- Line: 64; upvalues: DataStatus (val); types: a1: table
    local v1 = false

    for i, j in a1 do
        if j == DataStatus.Failed then
            return false
        end

        if j == DataStatus.NotReady then
            v1 = true
        end
    end

    return v1
end

local function getPlayableSeconds(a1) -- Line: 79
    local trim = if a1.edits == nil then nil else a1.edits.trim

    if trim ~= nil and trim.startTime < trim.endTime then
        return trim.endTime - trim.startTime
    end

    local assetTotalDuration = a1.assetTotalDuration

    if assetTotalDuration ~= nil and assetTotalDuration > 0 then
        return assetTotalDuration
    end

    return nil
end

local function percentKey(a1, a2)
    -- Line: 89
    -- upvalues: postInsightsStrings (val), NumberLocalization (val)
    -- types: a1: number, a2: string
    return {
        postInsightsStrings.PERCENT_KEY,
        number = NumberLocalization.localize(math.round(a1 * 1000) / 10, a2),
    }
end

local u83 = {
    ReactionType.ThumbsUp,
    ReactionType.Heart,
    ReactionType.LaughJoy,
    ReactionType.Wow,
    ReactionType.Cry,
    ReactionType.Fire,
    ReactionType.Skull,
}

return function(a1, a2)
    -- Line: 155
    -- upvalues: useTokens (val), useLocalization (val), postInsightsStrings (val), useSignalState (val)
    -- upvalues: FFlagMomentsCommentsListCountRefresh (val), React (val), toMediaItem (val), u83 (val)
    -- upvalues: abbreviateCount (val), LocalizationService (val), usePostInsightsAnalytics (val)
    -- upvalues: makeFeedActionFields (val), MomentsCommon (val), DataStatus (val), EventNames (val)
    -- upvalues: NumberLocalization (val), CreatorAnalytics (val), BuilderIcons (val)
    -- types: a2: function
    local RobloxLocaleId, assetTotalDuration, averageCompletion, averageWatchTime, description, gameJoinConversion,
        getCommentCountIsCapped, hasData, lifetimeViews, logPageEvent, metadata, moment, momentStore, postedOn, trim,
        u133, u138, u15, u198, u3, u340, u58, u62, u75, u96, useMemo, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11,
        v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33,
        v34, v35, v36, v37, viewsSeries
    local dispatch = 0

    while true do
        if dispatch < 59 then
            if dispatch < 22 then
                if dispatch < 11 then
                    if dispatch < 5 then
                        if dispatch < 2 then
                            if dispatch < 1 then
                                u3 = useTokens()
                                v12 = useLocalization(postInsightsStrings.PAGE_KEYS)
                                moment = a1.moment
                                momentStore = a1.momentStore
                                v35 = useSignalState(momentStore.getReactionCount)
                                u15 = useSignalState(momentStore.getIndividualReactionCounts)
                                v36 = useSignalState(momentStore.getCommentCount)
                                v37 = useSignalState(momentStore.getShareCount)
                                v1 = nil
                                getCommentCountIsCapped = momentStore.getCommentCountIsCapped
                                dispatch = if not FFlagMomentsCommentsListCountRefresh then 3 else 1
                            else
                                dispatch = if getCommentCountIsCapped == nil then 3 else 2
                            end
                        elseif dispatch < 3 then
                            v1 = useSignalState(getCommentCountIsCapped)
                            dispatch = 3
                        elseif dispatch < 4 then
                            useMemo = React.useMemo
                            v4 = {moment.momentId}
                            v2 = useMemo(
                                function() -- Line: 174; upvalues: toMediaItem (upval), moment (val), u3 (val)
                                    local v1 = toMediaItem({kind = "moment", moment = moment})

                                    if v1 ~= nil then
                                        v1.cornerRadius = u3.Radius.Small
                                    end

                                    return v1
                                end,
                                v4
                            )
                            v5 = {u15}
                            v3 = React.useMemo(
                                function()
                                    -- Line: 182
                                    -- upvalues: u15 (val), u83 (upval), abbreviateCount (upval)
                                    -- upvalues: LocalizationService (upval)
                                    local v1 = {}

                                    for i, j in u15 do
                                        v1[j.reaction] = j.count
                                    end

                                    local v2 = {}

                                    for k, n in u83 do
                                        table.insert(
                                            v2,
                                            {
                                                reactionType = n,
                                                countText = abbreviateCount(v1[n] or 0, LocalizationService.RobloxLocaleId),
                                            }
                                        )
                                    end

                                    return v2
                                end,
                                v5
                            )
                            v4 = usePostInsightsAnalytics(moment)
                            RobloxLocaleId = LocalizationService.RobloxLocaleId

                            function logPageEvent(a1, a2, a3)
                                -- Line: 203
                                -- upvalues: moment (val), makeFeedActionFields (upval), MomentsCommon (upval)
                                -- types: a2: string, a3: number?
                                local recommendationMetadata = moment.recommendationMetadata
                                local v1 = makeFeedActionFields(moment.momentId, if recommendationMetadata == nil then nil else recommendationMetadata.feedItemId, if recommendationMetadata == nil then nil else recommendationMetadata.tracingId, a2)

                                if v1 ~= nil then
                                    if a3 ~= nil then
                                        v1.durationMs = tostring(a3)
                                    end

                                    MomentsCommon.Analytics.fireAnalyticsEvent(a1, v1)
                                end
                            end

                            u58 = false
                            dispatch = if v4.viewsStatus == DataStatus.NotReady then 7 else 4
                        else
                            dispatch = if v4.lifetimeStatus ~= DataStatus.NotReady then 6 else 5
                        end
                    elseif dispatch < 8 then
                        if dispatch < 6 then
                            u58 = false
                            dispatch = 7
                        elseif dispatch < 7 then
                            u58 = true
                            dispatch = 7
                        else
                            u62 = React.useRef(false)
                            v7 = {u58}

                            React.useEffect(
                                function()
                                    -- Line: 224
                                    -- upvalues: u58 (val), u62 (val), EventNames (upval), moment (val)
                                    -- upvalues: makeFeedActionFields (upval), MomentsCommon (upval)
                                    if u58 and not u62.current then
                                        u62.current = true
                                        local PostInsightsPageImpression = EventNames.PostInsightsPageImpression
                                        local recommendationMetadata = moment.recommendationMetadata
                                        local v1 = makeFeedActionFields(moment.momentId, if recommendationMetadata == nil then nil else recommendationMetadata.feedItemId, if recommendationMetadata == nil then nil else recommendationMetadata.tracingId, "post_insights_impression")

                                        if v1 ~= nil then
                                            MomentsCommon.Analytics.fireAnalyticsEvent(PostInsightsPageImpression, v1)
                                        end
                                    end
                                end,
                                v7
                            )

                            u75 = React.useRef(os.clock())
                            v8 = {a2, moment}
                            v6 = React.useCallback(
                                function()
                                    -- Line: 236
                                    -- upvalues: u75 (val), EventNames (upval), moment (val)
                                    -- upvalues: makeFeedActionFields (upval), MomentsCommon (upval), a2 (val)
                                    local v1 = math.round(((os.clock()) - u75.current) * 1000)
                                    local PostInsightsBackButtonPressed = EventNames.PostInsightsBackButtonPressed
                                    local recommendationMetadata = moment.recommendationMetadata
                                    local v2 = makeFeedActionFields(moment.momentId, if recommendationMetadata == nil then nil else recommendationMetadata.feedItemId, if recommendationMetadata == nil then nil else recommendationMetadata.tracingId, "post_insights_back")

                                    if v2 ~= nil then
                                        if v1 ~= nil then
                                            v2.durationMs = tostring(v1)
                                        end

                                        MomentsCommon.Analytics.fireAnalyticsEvent(PostInsightsBackButtonPressed, v2)
                                    end

                                    a2()
                                end,
                                v8
                            )
                            lifetimeViews = v4.lifetimeViews
                            u96 = nil
                            u133 = nil
                            u138 = nil
                            dispatch = if lifetimeViews == nil then 26 else 8
                        end
                    elseif dispatch < 9 then
                        dispatch = if not (lifetimeViews > 0) then 26 else 9
                    elseif dispatch < 10 then
                        dispatch = if v4.lifetimeWatchTimeSeconds == nil then 11 else 10
                    else
                        u96 = math.round(v4.lifetimeWatchTimeSeconds / lifetimeViews)
                        dispatch = 11
                    end
                elseif dispatch < 16 then
                    if dispatch < 13 then
                        if dispatch < 12 then
                            metadata = moment.metadata
                            dispatch = if metadata.edits == nil then 13 else 12
                        else
                            trim = metadata.edits.trim
                            dispatch = 14
                        end
                    elseif dispatch < 14 then
                        trim = nil
                        dispatch = 14
                    else
                        dispatch = if dispatch < 15 then
                            if trim == nil then 17 else 15
                        else
                            if not (trim.startTime < trim.endTime) then 17 else 16
                    end
                elseif dispatch < 19 then
                    if dispatch < 17 then
                        v9 = trim.endTime - trim.startTime
                        dispatch = 21
                    elseif dispatch < 18 then
                        assetTotalDuration = metadata.assetTotalDuration
                        dispatch = if assetTotalDuration == nil then 20 else 18
                    else
                        dispatch = if not (assetTotalDuration > 0) then 20 else 19
                    end
                elseif dispatch < 20 then
                    v9 = assetTotalDuration
                    dispatch = 21
                elseif dispatch < 21 then
                    v9 = nil
                    dispatch = 21
                else
                    dispatch = if v4.lifetimeWatchTimeNoReplaySeconds == nil then 24 else 22
                end
            elseif dispatch < 38 then
                if dispatch < 27 then
                    if dispatch < 24 then
                        if dispatch < 23 then
                            dispatch = if v9 == nil then 24 else 23
                        else
                            u133 = math.min(v4.lifetimeWatchTimeNoReplaySeconds / lifetimeViews / v9, 1)
                            dispatch = 24
                        end
                    elseif dispatch < 25 then
                        dispatch = if v4.lifetimeJoins == nil then 26 else 25
                    elseif dispatch < 26 then
                        u138 = v4.lifetimeJoins / lifetimeViews
                        dispatch = 26
                    else
                        v11 = {u96 or false, u133 or false, u138 or false, RobloxLocaleId}
                        v10 = useLocalization(
                            (React.useMemo(
                                function()
                                    -- Line: 261
                                    -- upvalues: postInsightsStrings (upval), u96 (ref), u133 (ref)
                                    -- upvalues: RobloxLocaleId (val), NumberLocalization (upval), u138 (ref)
                                    return {
                                        averageWatchTime = {
                                            postInsightsStrings.DURATION_SECONDS_KEY,
                                            seconds = u96 or 0,
                                        },
                                        averageCompletion = {
                                            postInsightsStrings.PERCENT_KEY,
                                            number = NumberLocalization.localize(math.round((u133 or 0) * 1000) / 10, RobloxLocaleId),
                                        },
                                        gameJoinConversion = {
                                            postInsightsStrings.PERCENT_KEY,
                                            number = NumberLocalization.localize(math.round((u138 or 0) * 1000) / 10, RobloxLocaleId),
                                        },
                                    }
                                end,
                                v11
                            ))
                        )
                        dispatch = if moment.createdAt == nil then 28 else 27
                    end
                elseif dispatch < 30 then
                    if dispatch < 28 then
                        v11 = DateTime.fromIsoDate(moment.createdAt)
                        dispatch = 29
                    elseif dispatch < 29 then
                        v11 = nil
                        dispatch = 29
                    else
                        dispatch = if v11 == nil then 31 else 30
                    end
                elseif dispatch < 31 then
                    u198 = v11:FormatLocalTime("L", RobloxLocaleId)
                    dispatch = 32
                elseif dispatch < 32 then
                    u198 = nil
                    dispatch = 32
                else
                    v14 = {u198 or false}
                    v13 = useLocalization(
                        (React.useMemo(
                            function() -- Line: 273; upvalues: postInsightsStrings (upval), u198 (val)
                                return {
                                    postedOn = {
                                        postInsightsStrings.POSTED_ON_DATE_KEY,
                                        date = u198 or "",
                                    },
                                }
                            end,
                            v14
                        ))
                    )
                    v15 = {v4.lifetimeViewsStatus, v4.lifetimeWatchTimeStatus}
                    v16 = false
                    v17 = v15
                    v18 = nil
                    v19 = nil
                    local dispatchExit = nil

                    for i8, i9 in v17, v18, v19 do
                        local dispatch2 = 33

                        while true do
                            if dispatch2 < 35 then
                                if not (dispatch2 < 34) then
                                    v14 = false
                                    dispatchExit = 39
                                    break
                                end

                                dispatch2 = if i9 ~= DataStatus.Failed then 35 else 34
                            else
                                if not (dispatch2 < 36) then
                                    v16 = true
                                    break
                                end

                                if i9 ~= DataStatus.NotReady then
                                    break
                                else
                                    dispatch2 = 36
                                end
                            end
                        end

                        if dispatchExit then
                            break
                        end
                    end

                    dispatch = if dispatchExit == 39 then 39 else 38
                end
            elseif dispatch < 53 then
                if dispatch < 45 then
                    if dispatch < 39 then
                        v14 = v16
                        dispatch = 39
                    else
                        v16 = {v4.lifetimeViewsStatus, v4.lifetimeWatchTimeNoReplayStatus}
                        v17 = false
                        v18 = v16
                        v19 = nil
                        v20 = nil
                        local dispatchExit2 = nil

                        for i10, i11 in v18, v19, v20 do
                            local dispatch3 = 40

                            while true do
                                if dispatch3 < 42 then
                                    if not (dispatch3 < 41) then
                                        v15 = false
                                        dispatchExit2 = 46
                                        break
                                    end

                                    dispatch3 = if i11 ~= DataStatus.Failed then 42 else 41
                                else
                                    if not (dispatch3 < 43) then
                                        v17 = true
                                        break
                                    end

                                    if i11 ~= DataStatus.NotReady then
                                        break
                                    else
                                        dispatch3 = 43
                                    end
                                end
                            end

                            if dispatchExit2 then
                                break
                            end
                        end

                        dispatch = if dispatchExit2 == 46 then 46 else 45
                    end
                elseif dispatch < 46 then
                    v15 = v17
                    dispatch = 46
                elseif dispatch < 52 then
                    v17 = {v4.lifetimeViewsStatus, v4.lifetimeJoinsStatus}
                    v18 = false
                    v19 = v17
                    v20 = nil
                    v21 = nil
                    local dispatchExit3 = nil

                    for i12, i13 in v19, v20, v21 do
                        local dispatch4 = 47

                        while true do
                            if dispatch4 < 49 then
                                if not (dispatch4 < 48) then
                                    v16 = false
                                    dispatchExit3 = 53
                                    break
                                end

                                dispatch4 = if i13 ~= DataStatus.Failed then 49 else 48
                            else
                                if not (dispatch4 < 50) then
                                    v18 = true
                                    break
                                end

                                if i13 ~= DataStatus.NotReady then
                                    break
                                else
                                    dispatch4 = 50
                                end
                            end
                        end

                        if dispatchExit3 then
                            break
                        end
                    end

                    dispatch = if dispatchExit3 == 53 then 53 else 52
                else
                    v16 = v18
                    dispatch = 53
                end
            elseif dispatch < 56 then
                if dispatch < 54 then
                    v17 = {}
                    v18 = {key = "averageWatchTime", label = v12.averageWatchTime}
                    dispatch = if u96 == nil then 55 else 54
                else
                    averageWatchTime = if dispatch < 55 then v10.averageWatchTime else "—"
                    dispatch = 56
                end
            elseif dispatch < 57 then
                v18.valueText = averageWatchTime
                v18.isLoading = v14
                v19 = {key = "averageCompletion", label = v12.averageCompletion}
                dispatch = if u133 == nil then 58 else 57
            else
                averageCompletion = if dispatch < 58 then v10.averageCompletion else "—"
                dispatch = 59
            end
        elseif dispatch < 81 then
            if dispatch < 70 then
                if dispatch < 64 then
                    if dispatch < 61 then
                        if dispatch < 60 then
                            v19.valueText = averageCompletion
                            v19.isLoading = v15
                            v20 = {key = "gameJoinConversion", label = v12.gameJoinConversion}
                            dispatch = if u138 == nil then 61 else 60
                        else
                            gameJoinConversion = v10.gameJoinConversion
                            dispatch = 62
                        end
                    elseif dispatch < 62 then
                        gameJoinConversion = "—"
                        dispatch = 62
                    elseif dispatch < 63 then
                        v20.valueText = gameJoinConversion
                        v20.isLoading = v16
                        v17[1] = v18
                        v17[2] = v19
                        v17[3] = v20
                        viewsSeries = v4.viewsSeries
                        u340 = false
                        dispatch = if v4.window == nil then 66 else 63
                    else
                        dispatch = if v4.window.granularity
                            == CreatorAnalytics.MetricGranularity.OneHour then
                            65
                        else
                            64
                    end
                elseif dispatch < 67 then
                    if dispatch < 65 then
                        u340 = false
                        dispatch = 66
                    elseif dispatch < 66 then
                        u340 = true
                        dispatch = 66
                    else
                        dispatch = if v4.viewsStatus == DataStatus.NotReady then 68 else 67
                    end
                elseif dispatch < 68 then
                    v21 = false
                    dispatch = 69
                elseif dispatch < 69 then
                    v21 = true
                    dispatch = 69
                else
                    hasData = false
                    dispatch = if viewsSeries == nil then 71 else 70
                end
            elseif dispatch < 75 then
                if dispatch < 72 then
                    if dispatch < 71 then
                        hasData = viewsSeries.hasData
                        dispatch = 71
                    else
                        dispatch = if v4.lifetimeViewsStatus == DataStatus.NotReady then 73 else 72
                    end
                elseif dispatch < 73 then
                    v22 = false
                    dispatch = 74
                elseif dispatch < 74 then
                    v22 = true
                    dispatch = 74
                else
                    v23 = lifetimeViews
                    dispatch = if hasData then 77 else 75
                end
            elseif dispatch < 78 then
                if dispatch < 76 then
                    dispatch = if v23 ~= 0 then 77 else 76
                elseif dispatch < 77 then
                    v23 = nil
                    dispatch = 77
                else
                    dispatch = if v23 == nil then 79 else 78
                end
            elseif dispatch < 79 then
                v24 = abbreviateCount(v23, RobloxLocaleId)
                dispatch = 80
            elseif dispatch < 80 then
                v24 = "—"
                dispatch = 80
            else
                dispatch = if hasData then 83 else 81
            end
        elseif dispatch < 92 then
            if dispatch < 86 then
                if dispatch < 83 then
                    if dispatch < 82 then
                        dispatch = if v21 then 83 else 82
                    else
                        table.insert(
                            v17,
                            1,
                            {
                                key = "totalViews",
                                label = v12.totalViews,
                                valueText = v24,
                                isLoading = v22,
                            }
                        )

                        dispatch = 83
                    end
                elseif dispatch < 84 then
                    v25 = {
                        hideHeader = true,
                        isDeltaPositive = false,
                        testId = "post-insights-views-chart",
                        plotId = ("views:%*"):format(moment.momentId),
                    }
                    dispatch = if viewsSeries == nil then 85 else 84
                else
                    v26 = if dispatch < 85 then
                        {
                            {
                                id = "views",
                                name = v12.totalViews,
                                points = viewsSeries.points,
                            },
                        }
                    else
                        nil
                    dispatch = 86
                end
            elseif dispatch < 89 then
                if dispatch < 87 then
                    v25.series = v26
                    v25.hasData = hasData
                    v25.title = v12.totalViews
                    v25.valueText = v24

                    function v25.yAxisFormatter(a1)
                        -- Line: 352
                        -- upvalues: abbreviateCount (upval), RobloxLocaleId (val)
                        -- types: a1: table
                        return abbreviateCount(a1.value, RobloxLocaleId)
                    end

                    function v25.xAxisFormatter(a1)
                        -- Line: 355
                        -- upvalues: u340 (val), RobloxLocaleId (val)
                        -- types: a1: table
                        local value = a1.value
                        local v1 = DateTime.fromIsoDate(value)

                        if v1 == nil then
                            return value
                        end

                        if u340 then
                            return (v1:FormatLocalTime("LT", RobloxLocaleId))
                        end

                        return (v1:FormatUniversalTime("MMM D", RobloxLocaleId))
                    end

                    v25.tooltipFormatters = {
                        formatXForPoint = function(a1) -- Line: 311; upvalues: u340 (val), RobloxLocaleId (val); types: a1: string
                            local v1 = DateTime.fromIsoDate(a1)

                            if v1 == nil then
                                return a1
                            end

                            if u340 then
                                return (v1:FormatLocalTime("LT", RobloxLocaleId))
                            end

                            return (v1:FormatUniversalTime("MMM D", RobloxLocaleId))
                        end,
                        formatSeriesValueForPoint = function(a1)
                            -- Line: 360
                            -- upvalues: NumberLocalization (upval), RobloxLocaleId (val)
                            -- types: a1: table
                            return NumberLocalization.localize(a1.y, RobloxLocaleId)
                        end,
                    }
                    description = moment.metadata.description
                    dispatch = if not FFlagMomentsCommentsListCountRefresh then 89 else 87
                elseif dispatch < 88 then
                    dispatch = if v1 == nil then 89 else 88
                else
                    v27 = v1
                    dispatch = 93
                end
            elseif dispatch < 90 then
                v27 = false
                dispatch = if moment.comments == nil then 93 else 90
            elseif dispatch < 91 then
                dispatch = if moment.comments.countIsCapped == true then 92 else 91
            else
                v27 = false
                dispatch = 93
            end
        elseif dispatch < 98 then
            if dispatch < 95 then
                if dispatch < 93 then
                    v27 = true
                    dispatch = 93
                elseif dispatch < 94 then
                    v28 = {
                        title = v12.title,
                        overviewHeading = v12.overview,
                        engagementHeading = v12.engagement,
                        totalReactionsLabel = v12.totalReactions,
                        onBack = v6,
                        mediaItem = v2,
                    }
                    dispatch = if description == nil then 96 else 94
                else
                    dispatch = if description == "" then 96 else 95
                end
            elseif dispatch < 96 then
                v29 = description
                dispatch = 97
            elseif dispatch < 97 then
                v29 = nil
                dispatch = 97
            else
                v28.caption = v29
                dispatch = if u198 == nil then 99 else 98
            end
        elseif dispatch < 101 then
            if dispatch < 99 then
                postedOn = v13.postedOn
                dispatch = 100
            elseif dispatch < 100 then
                postedOn = nil
                dispatch = 100
            else
                v28.postedOnText = postedOn
                v29 = {}
                v30 = {
                    key = "likes",
                    icon = BuilderIcons.Icon.ThumbUp,
                    countText = abbreviateCount(v35 or 0, LocalizationService.RobloxLocaleId),
                }
                v31 = {key = "comments", icon = BuilderIcons.Icon.SpeechBubbleAlignLeft}
                v33 = abbreviateCount(v36 or 0, LocalizationService.RobloxLocaleId)
                dispatch = if not v27 then 102 else 101
            end
        else
            if dispatch < 102 then
                v34 = "+"
            else
                if not (dispatch < 103) then
                    v31.countText = v33 .. v34
                    v32 = {
                        key = "shares",
                        icon = BuilderIcons.Icon.ArrowThickToRight,
                        countText = abbreviateCount(v37 or 0, LocalizationService.RobloxLocaleId),
                    }
                    v29[1] = v30
                    v29[2] = v31
                    v29[3] = v32
                    v28.interactionCounts = v29
                    v28.totalViewsLabel = v12.totalViews
                    v28.totalViewsText = v24
                    v28.isTotalViewsLoading = v22
                    v28.viewsChart = v25
                    v28.isViewsChartLoading = v21
                    v28.isViewsChartVisible = hasData
                    v28.overviewMetrics = v17
                    v28.totalReactionsText = abbreviateCount(v35 or 0, LocalizationService.RobloxLocaleId)
                    v28.reactionCounts = v3

                    return v28
                end

                v34 = ""
            end

            dispatch = 103
        end
    end
end