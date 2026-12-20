-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.MomentSearch.useMomentSearchViewModel
-- Decompile time: 46.69 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local LocalizationService = game:GetService("LocalizationService")
local AppComposition = require(Parent.AppComposition)
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local MomentsCommon = require(Parent.MomentsCommon)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local InputHandlers = require(Parent.InputHandlers)
local SignalsReact = require(Parent.SignalsReact)
local useEventCallback = require(Parent.ReactUtils).useEventCallback
local MomentSearchBackHandler = require(script.Parent.MomentSearchBackHandler)

require(script.Parent.MomentSearchProvider)
require(script.Parent.MomentSearchView)
require(script.Parent.MomentSearchTileView)
require(Moments.Components.Feed.FeedTypes)

local createSnapshotFeedSource = require(Moments.Components.Feed.Sources.createSnapshotFeedSource)
local toMediaItem = require(Moments.Components.Feed.Media.toMediaItem)
local FFlagMomentsContextualMenuFocusNavigation = require(Moments.Flags.FFlagMomentsContextualMenuFocusNavigation)
local FFlagMomentsSearchInterface = require(Moments.Flags.FFlagMomentsSearchInterface)
local getCommentsSheetStore = if not FFlagMomentsSearchInterface then
    nil
else
    require(Moments.Components.Comments.Sheet.getCommentsSheetStore)
local useSignalState = SignalsReact.useSignalState
local GetMomentsCapabilities = MomentsCommon.Stores.GetMomentsCapabilities
local fireAnalyticsEvent = MomentsCommon.Analytics.fireAnalyticsEvent
local reportMomentsSearchAction = MomentsCommon.Analytics.reportMomentsSearchAction
local reportMomentsSearchResults = MomentsCommon.Analytics.reportMomentsSearchResults
local reportMomentsSearchLatency = MomentsCommon.Analytics.reportMomentsSearchLatency
local EventNames = MomentsCommon.Analytics.EventNames
local FormFactor = MomentsCommon.Enums.FormFactor
local useFormFactor = MomentsCommon.Hooks.useFormFactor
local useCompositionLayout = AppComposition.useCompositionLayout
local u112 = {
    search = "Feature.Moments.Label.Search",
    empty = "CommonUI.Controls.NoResultsFound",
    error = "Feature.Moments.Label.Error",
    retry = "Feature.Moments.Action.TryAgain",
    more = "Feature.Moments.Action.LoadMore",
    cancel = "Feature.Moments.Action.Cancel",
    recommended = "Feature.Moments.Label.FeedRecommended",
}

local function initialState() -- Line: 73
    return {query = "", status = "idle", ids = {}}
end

return function(a1)
    -- Line: 77
    -- upvalues: Foundation (val), Localization (val), u112 (val), React (val), MomentsCommon (val), useFormFactor (val)
    -- upvalues: FFlagMomentsSearchInterface (val), useCompositionLayout (val), GetMomentsCapabilities (val)
    -- upvalues: useSignalState (val), initialState (val), FormFactor (val), fireAnalyticsEvent (val), EventNames (val)
    -- upvalues: reportMomentsSearchAction (val), reportMomentsSearchResults (val), reportMomentsSearchLatency (val)
    -- upvalues: toMediaItem (val), LocalizationService (val), createSnapshotFeedSource (val)
    -- upvalues: FFlagMomentsContextualMenuFocusNavigation (val), FocusNavigationUtils (val)
    -- upvalues: getCommentsSheetStore (val), useEventCallback (val), MomentSearchBackHandler (val), InputHandlers (val)
    -- types: a1: table
    local v1, v2
    local v3 = Foundation.Hooks.useTokens()
    local v4 = Localization.Hooks.useLocalization(u112)
    local u14 = React.useContext(Localization.LocalizationRoactContext)
    local recommended = v4.recommended

    if u14 ~= nil then
        local success, err = pcall(function() -- Line: 83; upvalues: u14 (val)
            return u14:Format("Feature.Moments.Label.RecommendedMoments")
        end)

        if success
            and typeof(err) == "string"
            and err ~= ""
            and err ~= "Feature.Moments.Label.RecommendedMoments" then
            recommended = err
        end
    end

    local v5 = MomentsCommon.Hooks.useDeviceInsets()
    local v6 = MomentsCommon.Hooks.useStatusBarHeight()
    local v7 = useFormFactor()
    local margin = 0

    if FFlagMomentsSearchInterface then
        margin = useCompositionLayout().margin
    end

    local v8 = GetMomentsCapabilities(false)
    local u44 = useSignalState(v8.getIsInfiniteScrollEnabled)
    local u47 = useSignalState(v8.getMaxMomentsBeforeEndState)
    local v9 = useSignalState(v8.getIsEngagementMetricsEnabled)
    local u54, u55 = React.useState(initialState)
    local v10, u60 = React.useState(false)
    local v11 = if v7 ~= FormFactor.Wide then
        "compact"
    else
        if u54.status ~= "idle" then "compact" else if v10 then "compact" else "popover"
    local u72 = React.useRef(u54)
    local u76 = React.useRef(0)
    local u80 = React.useRef(true)
    local v12, u85 = React.useState("")
    local u89 = React.useRef("")
    local v13, u94 = React.useState(0)
    local u98, u99 = React.useState(nil)
    local u103, u104 = React.useState({})
    local u108 = React.useRef(nil)
    local u112_2 = React.useRef(nil)
    local u116 = React.useRef(nil)
    local u120 = React.useRef(false)

    local function update(a1) -- Line: 126; upvalues: u72 (val), u55 (val); types: a1: table
        u72.current = a1
        u55(a1)
    end

    local function logSearchEvent(a1, a2)
        -- Line: 131
        -- upvalues: FFlagMomentsSearchInterface (upval), u116 (val), fireAnalyticsEvent (upval)
        if not FFlagMomentsSearchInterface then
            return
        end

        local current = u116.current

        if current == nil then
            return
        end

        a2.searchSessionId = current
        fireAnalyticsEvent(a1, a2)
    end

    local useEffect = React.useEffect
    local v14 = {a1.autoFocus}

    useEffect(
        function()
            -- Line: 144
            -- upvalues: u80 (val), FFlagMomentsSearchInterface (upval), u116 (val), u120 (val), EventNames (upval)
            -- upvalues: fireAnalyticsEvent (upval), reportMomentsSearchAction (upval), a1 (val), u108 (val), u76 (val)
            u80.current = true

            if FFlagMomentsSearchInterface then
                u116.current = (game:GetService("HttpService")):GenerateGUID(false)
                u120.current = false
                local v1 = {}

                if FFlagMomentsSearchInterface then
                    local current = u116.current

                    if current ~= nil then
                        v1.searchSessionId = current
                        fireAnalyticsEvent(EventNames.SearchOpened, v1)
                    end
                end

                reportMomentsSearchAction("opened")
            end

            if a1.autoFocus ~= false and u108.current then
                u108.current.focus()
            end

            return function() -- Line: 155; upvalues: u80 (upval), u76 (upval), u108 (upval)
                u80.current = false
                local v1 = u76
                v1.current = v1.current + 1

                if u108.current then
                    u108.current.releaseFocus()
                end
            end
        end,
        v14
    )

    local useEffect_2 = React.useEffect
    v14 = {a1.provider}

    useEffect_2(
        function() -- Line: 165; upvalues: a1 (val), u80 (val), u104 (val)
            local u0 = false
            task.spawn(function() -- Line: 167; upvalues: a1 (upval), u0 (ref), u80 (upval), u104 (upval)
                local success, err = pcall(a1.provider.fetchRecommendationsAsync)

                if not u0 and u80.current then
                    if success and typeof(err) == "table" and typeof(err.momentIds) == "table" then
                        u104(err.momentIds)
                    end
                end
            end)

            return function() -- Line: 177; upvalues: u0 (ref)
                u0 = true
            end
        end,
        v14
    )

    local function request(a1_2, a2)
        -- Line: 182
        -- upvalues: u72 (val), u76 (val), u55 (val), FFlagMomentsSearchInterface (upval), a1 (val), u80 (val)
        -- upvalues: EventNames (upval), u116 (val), fireAnalyticsEvent (upval), reportMomentsSearchResults (upval)
        -- upvalues: reportMomentsSearchLatency (upval)
        -- types: a1_2: string, a2: string?
        if u72.current.status == "loading" then
            return
        end

        local current = u72.current
        local current_2 = u76.current
        local v1 = {status = "loading", query = a1_2, ids = current.ids, cursor = a2}
        u72.current = v1

        u55(v1)

        task.spawn(function()
            -- Line: 189
            -- upvalues: FFlagMomentsSearchInterface (upval), a2 (val), a1 (upval), a1_2 (val), u80 (upval), u76 (upval)
            -- upvalues: current_2 (val), EventNames (upval), current (val), u116 (upval), fireAnalyticsEvent (upval)
            -- upvalues: reportMomentsSearchResults (upval), reportMomentsSearchLatency (upval), u72 (upval)
            -- upvalues: u55 (upval)
            local v1 = if not FFlagMomentsSearchInterface then
                os.clock()
            else
                if a2 == nil then os.clock() else 0
            local success, err = pcall(a1.provider.searchAsync, a1_2, a2)

            if u80.current and u76.current == current_2 then
                local v2, v3

                if success and typeof(err) == "table" and typeof(err.momentIds) == "table" then
                    v3 = #(if not err.reset then table.clone(current.ids) else {})
                    local v4 = {}

                    for i, j in v2 do
                        v4[j] = true
                    end

                    local v5 = nil

                    for k, n in err.momentIds, v5 do
                        if not v4[n] then
                            v4[n] = true
                            table.insert(v2, n)
                        end
                    end

                    local nextCursor = err.nextCursor

                    if a2 ~= nil and #v2 == v3 and nextCursor == a2 then
                        nextCursor = nil
                    end

                    if FFlagMomentsSearchInterface and a2 == nil then
                        v5 = if #v2 ~= 0 then "ready" else "empty"
                        local SearchResultsReady = EventNames.SearchResultsReady
                        local v6 = {
                            resultCount = tostring(#v2),
                            hasMore = tostring(nextCursor ~= nil),
                            status = v5,
                        }

                        if FFlagMomentsSearchInterface then
                            local current_3 = u116.current

                            if current_3 ~= nil then
                                v6.searchSessionId = current_3
                                fireAnalyticsEvent(SearchResultsReady, v6)
                            end
                        end

                        reportMomentsSearchResults(v5)
                        reportMomentsSearchLatency(v5, (math.round(((os.clock()) - v1) * 1000)))
                    end

                    v5 = {status = "ready", query = a1_2, ids = v2, cursor = nextCursor}
                    u72.current = v5

                    u55(v5)

                    return
                end

                if FFlagMomentsSearchInterface and a2 == nil then
                    local SearchResultsFailed = EventNames.SearchResultsFailed
                    v3 = {hadPreviousResults = tostring(#current.ids > 0)}

                    if FFlagMomentsSearchInterface then
                        local current_4 = u116.current

                        if current_4 ~= nil then
                            v3.searchSessionId = current_4
                            fireAnalyticsEvent(SearchResultsFailed, v3)
                        end
                    end

                    reportMomentsSearchResults("failed")
                    reportMomentsSearchLatency("failed", (math.round(((os.clock()) - v1) * 1000)))
                end

                v2 = {status = "error", query = a1_2, ids = current.ids, cursor = a2}
                u72.current = v2

                u55(v2)
            end
        end)
    end

    local function submit(a1)
        -- Line: 239
        -- upvalues: u76 (val), u89 (val), u85 (val), u72 (val), u55 (val), u108 (val), u112_2 (val), u60 (val)
        -- upvalues: FFlagMomentsSearchInterface (upval), u120 (val), EventNames (upval), u116 (val)
        -- upvalues: fireAnalyticsEvent (upval), reportMomentsSearchAction (upval), request (val)
        -- types: a1: string
        u76.current = u76.current + 1
        u89.current = a1

        u85(a1)

        local v1 = {query = "", status = "idle", ids = {}}
        u72.current = v1

        u55(v1)

        if u108.current then
            u108.current.releaseFocus()
        end

        if u112_2.current then
            u112_2.current.CanvasPosition = Vector2.zero
        end

        v1 = a1:match("^%s*(.-)%s*$") or ""

        if v1 ~= "" then
            u60(true)

            if FFlagMomentsSearchInterface then
                u120.current = true
                local SearchSubmitted = EventNames.SearchSubmitted
                local v2 = {queryLength = tostring(#v1)}

                if FFlagMomentsSearchInterface then
                    local current = u116.current

                    if current ~= nil then
                        v2.searchSessionId = current
                        fireAnalyticsEvent(SearchSubmitted, v2)
                    end
                end

                reportMomentsSearchAction("submitted")
            end

            request(v1, nil)
        end
    end

    local function clearToLanding()
        -- Line: 264
        -- upvalues: u76 (val), u89 (val), u85 (val), u99 (val), u60 (val), u72 (val), u55 (val), u108 (val)
        -- upvalues: u112_2 (val)
        u76.current = u76.current + 1
        u89.current = ""

        u85("")
        u99(nil)
        u60(false)

        local v1 = {query = "", status = "idle", ids = {}}
        u72.current = v1

        u55(v1)

        if u108.current then
            u108.current.releaseFocus()
        end

        if u112_2.current then
            u112_2.current.CanvasPosition = Vector2.zero
        end
    end

    local function onChanged(a1)
        -- Line: 279
        -- upvalues: u89 (val), FFlagMomentsSearchInterface (upval), clearToLanding (val), u76 (val), u85 (val)
        -- upvalues: u72 (val), u55 (val)
        -- types: a1: string
        if a1 == u89.current then
            return
        end

        if FFlagMomentsSearchInterface
            and a1:match("^%s*$") ~= nil
            and u89.current:match("^%s*$") == nil then
            clearToLanding()
            return
        end

        u76.current = u76.current + 1
        u89.current = a1

        u85(a1)

        local v1 = {query = "", status = "idle", ids = {}}
        u72.current = v1

        u55(v1)
    end

    local function onMore() -- Line: 295; upvalues: u72 (val), request (val)
        local current = u72.current

        if current.status == "ready" and current.cursor ~= nil then
            request(current.query, current.cursor)
        end
    end

    local function isNearBottom(a1) -- Line: 302; types: a1: userdata
        local v1 = a1.CanvasPosition.Y + a1.AbsoluteWindowSize.Y
        return a1.AbsoluteCanvasSize.Y - 200 <= v1
    end

    local function onLayoutOrScrollChanged(a1)
        -- Line: 306
        -- upvalues: u44 (val), u72 (val), request (val)
        -- types: a1: userdata
        if u44 then
            local v1 = a1.CanvasPosition.Y + a1.AbsoluteWindowSize.Y

            if a1.AbsoluteCanvasSize.Y - 200 <= v1 then
                local current = u72.current

                if current.status == "ready" and current.cursor ~= nil then
                    request(current.query, current.cursor)
                end
            end
        end
    end

    if FFlagMomentsSearchInterface then
        local useEffect_3 = React.useEffect
        local v15 = {u54.status, #u54.ids, u54.cursor, u44}

        useEffect_3(
            function() -- Line: 317; upvalues: u44 (val), u54 (val), u80 (val), u112_2 (val), u72 (val), request (val)
                if u44 and u54.status == "ready" and u54.cursor ~= nil then
                    local u5 = false
                    task.defer(function()
                        -- Line: 322
                        -- upvalues: u5 (ref), u80 (upval), u112_2 (upval), u72 (upval), request (upval)
                        if not u5 and u80.current then
                            local current = u112_2.current

                            if current ~= nil and u72.current.status == "ready" then
                                local v1 = current.CanvasPosition.Y
                                    + current.AbsoluteWindowSize.Y

                                if current.AbsoluteCanvasSize.Y - 200 <= v1 then
                                    local current_2 = u72.current

                                    if current_2.status == "ready" and current_2.cursor ~= nil then
                                        request(current_2.query, current_2.cursor)
                                    end
                                end
                            end
                        end
                    end)

                    return function() -- Line: 331; upvalues: u5 (ref)
                        u5 = true
                    end
                end
            end,
            v15
        )
    end

    local function makeTiles(a1_2, a2, a3)
        -- Line: 337
        -- upvalues: a1 (val), toMediaItem (upval), Localization (upval), LocalizationService (upval), u108 (val)
        -- upvalues: FFlagMomentsSearchInterface (upval), u72 (val), EventNames (upval), u116 (val)
        -- upvalues: fireAnalyticsEvent (upval), reportMomentsSearchAction (upval), u99 (val)
        -- types: a1_2: table, a2: boolean, a3: string?
        local v1, v2, v3
        local v4 = {}
        local v5 = nil
        local v6 = nil

        for i, j in a1_2, v5, v6 do
            v3 = a1.provider.getMoment(j)

            if v3 ~= nil then
                v2 = {kind = "moment", moment = v3}
                v1 = toMediaItem(v2)

                if v1 ~= nil then
                    v2 = if not a2 then nil else a1.provider.getReactionCount(j)
                    table.insert(
                        v4,
                        {
                            id = j,
                            mediaItem = v1,
                            title = v3.metadata.experienceName or "",
                            universeId = v3.metadata.universeId,
                            reactionText = if v2 == nil then
                                nil
                            else
                                Localization.abbreviateCount(v2, LocalizationService.RobloxLocaleId),
                            onActivated = function()
                                -- Line: 358
                                -- upvalues: u108 (upval), a1 (upval), j (val), FFlagMomentsSearchInterface (upval)
                                -- upvalues: a3 (val), i (val), u72 (upval), EventNames (upval), u116 (upval)
                                -- upvalues: fireAnalyticsEvent (upval), reportMomentsSearchAction (upval), u99 (upval)
                                -- upvalues: a1_2 (val)
                                if u108.current then
                                    u108.current.releaseFocus()
                                end

                                local v1 = a1.provider.getMoment(j)

                                if v1 == nil then
                                    return
                                end

                                if FFlagMomentsSearchInterface and a3 ~= nil then
                                    local feedItemId = v1.recommendationMetadata.feedItemId
                                    local v2 = {momentId = j, itemPosition = tostring(i)}

                                    if feedItemId ~= nil and feedItemId ~= "" then
                                        v2.feedItemId = feedItemId
                                    end

                                    if a3 ~= "result" then
                                        local SearchRecommendationPressed = EventNames.SearchRecommendationPressed

                                        if FFlagMomentsSearchInterface then
                                            local current_3 = u116.current

                                            if current_3 ~= nil then
                                                v2.searchSessionId = current_3
                                                fireAnalyticsEvent(SearchRecommendationPressed, v2)
                                            end
                                        end

                                        reportMomentsSearchAction("recommendation_pressed")
                                    else
                                        v2.queryLength = tostring(#u72.current.query)
                                        local SearchResultPressed = EventNames.SearchResultPressed

                                        if FFlagMomentsSearchInterface then
                                            local current_2 = u116.current

                                            if current_2 ~= nil then
                                                v2.searchSessionId = current_2
                                                fireAnalyticsEvent(SearchResultPressed, v2)
                                            end
                                        end

                                        reportMomentsSearchAction("result_pressed")
                                    end
                                end

                                u99({ids = table.clone(a1_2), id = j})
                            end,
                        }
                    )
                end
            end
        end

        return v4
    end

    local useMemo = React.useMemo
    local v16 = {u98, a1.provider, u44, u47}
    local u182 = useMemo(
        function()
            -- Line: 395
            -- upvalues: u98 (val), a1 (val), u44 (val), u47 (val), createSnapshotFeedSource (upval)
            -- upvalues: MomentsCommon (upval)
            local v1

            if u98 == nil then
                return nil
            end

            local v2 = {}
            local v3 = nil
            local v4 = nil
            local v5 = nil

            for i, j in u98.ids, v4, v5 do
                v1 = a1.provider.getMoment(j)

                if v1 then
                    table.insert(
                        v2,
                        {kind = "moment", moment = v1}
                    )

                    if j == u98.id then
                        v3 = #v2
                    end
                end
            end

            if v3 == nil then
                return nil
            end

            if not u44 then
                local v6 = math.max(1, u47)
                v4 = math.clamp(v3 - math.floor((v6 - 1) / 2), 1, (math.max(1, #v2 - v6 + 1)))
                v5 = {}

                for k = v4, (math.min(#v2, v4 + v6 - 1)) do
                    table.insert(v5, v2[k])
                end

                v2 = v5
                v3 = v3 - (v4 - 1)
            end

            return {
                source = createSnapshotFeedSource(
                    v2,
                    {
                        id = "search",
                        recommendationSource = MomentsCommon.Analytics.RecommendationSource.Search,
                    }
                ),
                index = v3,
            }
        end,
        v16
    )
    local v17 = {u98, u182, u99}

    React.useEffect(
        function() -- Line: 435; upvalues: u98 (val), u182 (val), u99 (val)
            if u98 ~= nil and u182 == nil then
                u99(nil)
            end
        end,
        v17
    )

    local function onNavigateBack()
        -- Line: 442
        -- upvalues: u98 (val), u99 (val), u72 (val), u89 (val), clearToLanding (val)
        -- upvalues: FFlagMomentsSearchInterface (upval), EventNames (upval), u120 (val), u116 (val)
        -- upvalues: fireAnalyticsEvent (upval), reportMomentsSearchAction (upval), a1 (val)
        if u98 ~= nil then
            u99(nil)
            return
        end

        local v1 = false

        if u72.current.status == "idle" then
            v1 = u89.current:match("^%s*$") ~= nil
        end

        if not v1 then
            clearToLanding()
            return
        end

        if FFlagMomentsSearchInterface then
            local SearchClosed = EventNames.SearchClosed
            local v2 = {closeReason = "back", hadQuery = tostring(u120.current)}

            if FFlagMomentsSearchInterface then
                local current_2 = u116.current

                if current_2 ~= nil then
                    v2.searchSessionId = current_2
                    fireAnalyticsEvent(SearchClosed, v2)
                end
            end

            reportMomentsSearchAction("closed")
        end

        a1.onBack()
    end

    v16 = math.clamp(math.floor(v13 / 140), 3, 6)
    v17 = math.max(0, (v13 - (v16 - 1) * 2) / v16)
    local u236 = nil

    if FFlagMomentsContextualMenuFocusNavigation or FFlagMomentsSearchInterface then
        local useRegistryEntry = FocusNavigationUtils.FocusNavigableSurfaceRegistry.useRegistryEntry
        v1 = useRegistryEntry(FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum.ContextualMenu)
        v2 = useRegistryEntry(FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum.PopUp)
        local v18 = useRegistryEntry(FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum.PeekView)
        local v19 = false

        if v1 == nil then
            v19 = false

            if v2 == nil then
                v19 = v18 == nil
            end
        end

        u236 = v19
    end

    local u242 = a1.playbackActive ~= false

    if getCommentsSheetStore ~= nil then
        local u246 = getCommentsSheetStore(false)
        local u255 = useEventCallback(function() -- Line: 483; upvalues: u236 (ref), u246 (val), onNavigateBack (val)
            if u236 and not u246.getIsOpen(false) then
                onNavigateBack()
            end
        end)
        local v20 = {u242, u255}

        React.useEffect(
            function() -- Line: 490; upvalues: u242 (val), MomentSearchBackHandler (upval), u255 (val)
                if not u242 then
                    return
                end

                local u4 = MomentSearchBackHandler.register(u255)
                local u14 = (game:GetService("UserInputService")).InputBegan:Connect(function(a1, a2)
                    -- Line: 498
                    -- upvalues: u255 (upval)
                    if not a2 and a1.KeyCode == Enum.KeyCode.Escape then
                        u255()
                    end
                end)

                return function() -- Line: 503; upvalues: u14 (val), u4 (val)
                    u14:Disconnect()
                    u4()
                end
            end,
            v20
        )
    end

    v1 = {}
    v1.text = v12
    v1.onChanged = onChanged

    function v1.onSubmit() -- Line: 513; upvalues: submit (val), u89 (val)
        submit(u89.current)
    end

    v1.onBack = onNavigateBack
    v1.inputRef = u108
    v1.scrollRef = u112_2
    v1.status = u54.status
    v2 = false

    if u54.status == "idle" then
        v2 = v12:match("^%s*$") ~= nil
    end

    v1.showLanding = v2
    v1.recommendations = makeTiles(u103, false, if not FFlagMomentsSearchInterface then nil else "recommendation")
    v1.results = makeTiles(u54.ids, v9, if not FFlagMomentsSearchInterface then nil else "result")
    v1.hasMore = u54.cursor ~= nil

    if not FFlagMomentsSearchInterface then
        v2 = u54.cursor ~= nil
    else
        v2 = false

        if u54.cursor ~= nil then
            v2 = not u44
        end
    end

    v1.showLoadMore = v2
    v1.onMore = onMore

    function v1.onRetry() -- Line: 533; upvalues: u72 (val), request (val)
        local current = u72.current

        if current.status == "error" then
            request(current.query, current.cursor)
        end
    end

    v1.cellSize = UDim2.fromOffset(v17, v17 * 1.5)
    v1.columns = v16

    function v1.onSizeChanged(a1) -- Line: 541; upvalues: u94 (val)
        u94(a1.AbsoluteSize.X)
    end

    v1.onScrolled = onLayoutOrScrollChanged
    v1.onLayoutChanged = onLayoutOrScrollChanged
    local padding = a1.padding

    if not padding then
        if v11 ~= "popover" then
            padding = {top = UDim.new(0, v6)}
            padding.left = UDim.new(0, if not FFlagMomentsSearchInterface then v5.left else math.max(v5.left, margin))
            padding.right = UDim.new(0, if not FFlagMomentsSearchInterface then v5.right else math.max(v5.right, margin))
        else
            padding = {}
        end
    end

    v1.padding = padding
    v1.gap = UDim.new(0, v3.Gap.Small)
    v1.labels = {
        search = v4.search,
        recommended = recommended,
        empty = v4.empty,
        error = v4.error,
        retry = v4.retry,
        more = v4.more,
        cancel = v4.cancel,
    }
    v1.presentation = v11
    v1.onCancel = a1.onBack
    v1.selectedSource = if not u182 then nil else u182.source
    v1.selectedIndex = if not u182 then 1 else u182.index
    v2 = {}
    v2[FocusNavigationUtils.FocusNavigationEventNameEnum.NavigateBack] = {
        handler = InputHandlers.onRelease(function(a1) -- Line: 575; upvalues: onNavigateBack (val)
            onNavigateBack()
            a1:cancel()
        end),
    }
    v1.backEventHandlers = v2

    function v1.onOpenRecommendations()
        -- Line: 581
        -- upvalues: u103 (val), a1 (val), FFlagMomentsSearchInterface (upval), EventNames (upval), u116 (val)
        -- upvalues: fireAnalyticsEvent (upval), reportMomentsSearchAction (upval), u99 (val)
        local SearchRecommendationPressed, current, feedItemId, v1, v2

        for i, j in u103 do
            v1 = a1.provider.getMoment(j)

            if v1 ~= nil then
                if FFlagMomentsSearchInterface then
                    v2 = {momentId = j, itemPosition = tostring(i)}
                    feedItemId = v1.recommendationMetadata.feedItemId

                    if feedItemId ~= nil and feedItemId ~= "" then
                        v2.feedItemId = feedItemId
                    end

                    SearchRecommendationPressed = EventNames.SearchRecommendationPressed

                    if FFlagMomentsSearchInterface then
                        current = u116.current

                        if current ~= nil then
                            v2.searchSessionId = current
                            fireAnalyticsEvent(SearchRecommendationPressed, v2)
                        end
                    end

                    reportMomentsSearchAction("recommendation_pressed")
                end

                u99({ids = table.clone(u103), id = j})

                return
            end
        end
    end

    function v1.onCloseViewer() -- Line: 603; upvalues: u99 (val)
        u99(nil)
    end

    v1.playbackActive = u242
    v1.bottomInset = a1.bottomInset or 0
    v1.isFocusable = u236

    return v1
end