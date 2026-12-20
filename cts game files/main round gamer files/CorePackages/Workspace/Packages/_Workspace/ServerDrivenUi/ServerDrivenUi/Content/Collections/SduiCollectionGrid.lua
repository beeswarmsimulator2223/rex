-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Content.Collections.SduiCollectionGrid
-- Decompile time: 56.72 ms

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local FFlagSduiErrorPaths = require(Parent.SharedFlags).FFlagSduiErrorPaths
local React = require(Parent.React)

require(Parent.AppCommonLib)

local Cryo = require(Parent.Cryo)
local SignalsReact = require(Parent.SignalsReact)
local CollectionViews = require(Parent.CollectionViews)
local CollectionGrid = CollectionViews.CollectionGrid
local CollectionItemSize = CollectionViews.CollectionViewTypes.CollectionItemSize
local useCollectionImpressionsSignal = CollectionViews.useCollectionImpressionsSignal
local useCollectionLayout = CollectionViews.useCollectionLayout
local useCollectionLayoutParams = CollectionViews.useCollectionLayoutParams
local WaitForPropWrapper = (require(Parent.GameCollections)).WaitForPropWrapper
local Impressions = require(Parent.Impressions)
local FrameBoundsImpressionsTracker = Impressions.FrameBoundsImpressionsTracker
local ScreenSizeImpressionsTracker = Impressions.ScreenSizeImpressionsTracker
local useTokens = require(Parent.Foundation).Hooks.useTokens
local usePreferredTextSizeLineBudget = require(Parent.SduiSharedUtilities).usePreferredTextSizeLineBudget
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local findAnalyticsField = SduiCoreSystem.findAnalyticsField
local getImpressionsTag = require(ServerDrivenUi.Analytics.getImpressionsTag)
local sendLegacyGameImpressionsForSdui = require(ServerDrivenUi.Analytics.sendLegacyGameImpressionsForSdui)
local reportUnifiedLoggingImpressions = SduiCoreSystem.reportUnifiedLoggingImpressions
local SduiBuilder = SduiCoreSystem.SduiBuilder
local SduiCollectionAnalyticsBuilder = SduiCoreSystem.SduiCollectionAnalyticsBuilder
local SduiErrors = SduiCoreSystem.SduiErrors
local SduiParseHelpers = SduiCoreSystem.SduiParseHelpers
local getSduiComponentWrapper = SduiCoreSystem.getSduiComponentWrapper
local SduiCollectionItem = require(ServerDrivenUi.Content.Collections.SduiCollectionItem)
local SduiCollectionGridRevealRows = require(ServerDrivenUi.Content.Collections.SduiCollectionGridRevealRows)
local getViewportAutoplayAnchorTileTag = require(Parent.VideoUtils).getViewportAutoplayAnchorTileTag
local ViewportAutoplayGridCellTag = require(Parent.VideoUtils).ViewportAutoplayGridCellTag
local combineReactTags = require(Parent.RoactUtils).combineReactTags
local useCollectionAnalyticsContext = require(Parent.SduiSharedContent).useCollectionAnalyticsContext
local createGameDwellObserver = require(Parent.DiscoveryAnalytics).Dwell.createGameDwellObserver
local FFlagLuaAppLayoutParamsInContext = require(Parent.SharedFlags).FFlagLuaAppLayoutParamsInContext
local FFlagLuaAppCompositionAlways = require(Parent.SharedFlags).FFlagLuaAppCompositionAlways
local FFlagSduiFixSearchTelemetry = require(Parent.SharedFlags).FFlagSduiFixSearchTelemetry
local FFlagSduiPreferredTextSizeLineBudgets = require(Parent.SharedFlags).FFlagSduiPreferredTextSizeLineBudgets
local FFlagSduiCollectionGridRevealRows = require(Parent.SharedFlags).FFlagSduiCollectionGridRevealRows
local FFlagLuaAppSduiSearchResultsVideoPreview = require(Parent.SharedFlags).FFlagLuaAppSduiSearchResultsVideoPreview
local FFlagLuaAppSduiFullBleedHero = require(Parent.SharedFlags).FFlagLuaAppSduiFullBleedHero
local FFlagLuaAppSduiGameDwell = require(Parent.SharedFlags).FFlagLuaAppSduiGameDwell
local FFlagLuaAppSduiGameDwellDeferSend = (require(Parent.SharedFlags)).FFlagLuaAppSduiGameDwellDeferSend

local function cellSizeFromSpan(a1, a2, a3) -- Line: 67; types: a2: number, a3: number
    local v1 = a1.colSpan or 1
    local v2 = a1.rowSpan or 1

    return UDim2.new(v1, a2 * (v1 - 1), v2, a3 * (v2 - 1))
end

local u135 = {}

return React.memo(function(a1)
    -- Line: 163
    -- upvalues: FFlagLuaAppCompositionAlways (val), React (val), u135 (val), FFlagLuaAppLayoutParamsInContext (val)
    -- upvalues: SignalsReact (val), useCollectionLayoutParams (val), CollectionItemSize (val), Cryo (val)
    -- upvalues: useCollectionLayout (val), findAnalyticsField (val), SduiBuilder (val)
    -- upvalues: useCollectionAnalyticsContext (val), useCollectionImpressionsSignal (val), getImpressionsTag (val)
    -- upvalues: FFlagLuaAppSduiGameDwell (val), createGameDwellObserver (val), FFlagLuaAppSduiGameDwellDeferSend (val)
    -- upvalues: SduiParseHelpers (val), SduiErrors (val), reportUnifiedLoggingImpressions (val)
    -- upvalues: sendLegacyGameImpressionsForSdui (val), useTokens (val), FFlagSduiPreferredTextSizeLineBudgets (val)
    -- upvalues: usePreferredTextSizeLineBudget (val), FFlagLuaAppSduiFullBleedHero (val)
    -- upvalues: FFlagLuaAppSduiSearchResultsVideoPreview (val), getViewportAutoplayAnchorTileTag (val)
    -- upvalues: FFlagSduiFixSearchTelemetry (val), SduiCollectionAnalyticsBuilder (val), FFlagSduiErrorPaths (val)
    -- upvalues: ViewportAutoplayGridCellTag (val), getSduiComponentWrapper (val), SduiCollectionItem (val)
    -- upvalues: combineReactTags (val), FFlagSduiCollectionGridRevealRows (val), SduiCollectionGridRevealRows (val)
    -- upvalues: CollectionGrid (val), WaitForPropWrapper (val), FrameBoundsImpressionsTracker (val)
    -- upvalues: ScreenSizeImpressionsTracker (val)
    -- types: a1: table
    local gutter, u18, v1, verticalGap
    local appCompositionEnabled = FFlagLuaAppCompositionAlways
        or a1.appCompositionEnabled or a1.sduiContext.appCompositionEnabled
    local layoutOrder = a1.layoutOrder
    local sduiContext = a1.sduiContext
    local useMemo = React.useMemo
    local v2 = {a1.items, a1.itemTemplateKey}
    local u14 = useMemo(
        function() -- Line: 173; upvalues: a1 (val), u135 (upval)
            if a1.items == nil then
                return u135
            end

            for i, j in a1.items do
                if a1.itemTemplateKey and j.templateKey == nil then
                    j.templateKey = a1.itemTemplateKey
                end
            end

            return a1.items
        end,
        v2
    )
    u18, v2 = React.useState(nil)
    local v3 = React.useRef(nil)
    v3.current = u18
    local v4 = nil

    if not FFlagLuaAppCompositionAlways then
        if not FFlagLuaAppLayoutParamsInContext then
            v4 = useCollectionLayoutParams(
                a1.collectionItemSize or CollectionItemSize.Small,
                u18,
                false,
                if not a1.layoutOverrides then
                    {overrideLoadMoreThreshold = (1 / 0), sideMargin = a1.pageSideMargin}
                else
                    Cryo.Dictionary.join(
                        a1.layoutOverrides,
                        {overrideLoadMoreThreshold = (1 / 0), sideMargin = a1.pageSideMargin}
                    )
            )
        else
            local useCallback = React.useCallback
            local v5 = {a1.collectionItemSize, sduiContext.getPageLayoutConfig}
            v4 = SignalsReact.useSignalState(
                (useCallback(
                    function(a1_2) -- Line: 195; upvalues: sduiContext (val), a1 (val)
                        return sduiContext.getPageLayoutConfig(a1.collectionItemSize)(a1_2)
                    end,
                    v5
                ))
            )
        end
    end

    local v6 = 0

    if u14 then
        for i, j in u14 do
            if not j.isBlank then
                v6 = v6 + 1
            end
        end
    end

    local v7 = useCollectionLayout(a1.collectionItemSize)
    local itemsPerRow = v7.itemsPerRow
    local numColumns = if not appCompositionEnabled then v4.numColumns else itemsPerRow

    if appCompositionEnabled then
        gutter = v7.gutter
    elseif not v4 then
        gutter = 0
    else
        gutter = v4.columnGap

        if not gutter then
            gutter = 0
        end
    end

    if appCompositionEnabled then
        verticalGap = v7.verticalGap
    elseif not v4 then
        verticalGap = 0
    else
        verticalGap = v4.verticalPadding

        if not verticalGap then
            verticalGap = 0
        end
    end

    local v8 = findAnalyticsField
    local analyticsData = a1.analyticsContext.analyticsData or u135
    v8 = v8("componentType", analyticsData)
        or SduiBuilder.getComponentType(a1.componentConfig, sduiContext)
    local u175, u176 = useCollectionAnalyticsContext(a1.analyticsContext, v8, numColumns, v6, sduiContext, a1.startRow, a1.componentConfig.__isClientBinding)
    local u180 = React.useRef({})
    local v9, u184 = useCollectionImpressionsSignal(a1.scrollViewPositionChangedSignal)
    local useCallback_2 = React.useCallback
    local v10 = {u184, a1.onCollectionViewabilityChanged}
    local v11 = useCallback_2(
        function(a1_2, a2) -- Line: 257; upvalues: a1 (val), u184 (val); types: a1_2: number, a2: number
            if a1.onCollectionViewabilityChanged then
                a1.onCollectionViewabilityChanged()
            end

            if u184 then
                u184()
            end
        end,
        v10
    )
    local impressionsTag = a1.impressionsTag

    if not impressionsTag then
        impressionsTag = getImpressionsTag(a1.index, u176.current, sduiContext, a1.debugName)
    end

    v10 = nil

    if FFlagLuaAppSduiGameDwell then
        local current = u176.current
        local u206 = a1.dwellLoggingEnabled == true
        local useMemo_2 = React.useMemo
        v1 = {}
        local routeName = sduiContext.routeName
        local appPage = sduiContext.appPage
        local collectionItemSize_2 = a1.collectionItemSize
        local scrollViewPositionChangedSignal = if not FFlagLuaAppSduiGameDwellDeferSend then
            nil
        else
            a1.scrollViewPositionChangedSignal
        local collectionId = if not current then nil else current.collectionId
        local collectionPosition = if not current then nil else current.collectionPosition
        local collectionComponentType = if not current then nil else current.collectionComponentType
        local itemsPerRow_2 = if not current then nil else current.itemsPerRow
        local startRowNumber = if not current then nil else current.startRowNumber
        v1[1] = u206
        v1[2] = routeName
        v1[3] = appPage
        v1[4] = u176
        v1[5] = u180
        v1[6] = collectionItemSize_2
        v1[7] = scrollViewPositionChangedSignal
        v1[8] = collectionId
        v1[9] = collectionPosition
        v1[10] = collectionComponentType
        v1[11] = itemsPerRow_2
        v1[12] = startRowNumber
        v10 = useMemo_2(
            function()
                -- Line: 276
                -- upvalues: u206 (val), createGameDwellObserver (upval), sduiContext (val), u176 (val), u180 (val)
                -- upvalues: a1 (val), FFlagLuaAppSduiGameDwellDeferSend (upval)
                if not u206 then
                    return nil
                end

                local v1 = createGameDwellObserver
                local v2 = {}
                local routeName = sduiContext.routeName or sduiContext.appPage
                v2.pageContext = routeName

                function v2.getCollectionData() -- Line: 280; upvalues: u176 (upval)
                    return u176.current
                end

                function v2.getItemData(a1) -- Line: 283; upvalues: u180 (upval); types: a1: number
                    return u180.current[a1]
                end

                v2.collectionItemSize = a1.collectionItemSize
                v2.scrollViewPositionChangedSignal = if not FFlagLuaAppSduiGameDwellDeferSend then
                    nil
                else
                    a1.scrollViewPositionChangedSignal

                return (v1(v2))
            end,
            v1
        )
    end

    local useCallback_3 = React.useCallback
    local v12 = {
        u14,
        a1.startRow,
        sduiContext,
        u176,
        u180,
        u175,
        a1.sendGameImpressions,
        impressionsTag,
        a1.impressionEventName,
        a1.skipItemImpressionsLog,
    }
    local u398 = useCallback_3(
        function(a1_2)
            -- Line: 312
            -- upvalues: u14 (val), u175 (val), SduiParseHelpers (upval), sduiContext (val), SduiErrors (upval)
            -- upvalues: impressionsTag (val), a1 (val), u176 (val), reportUnifiedLoggingImpressions (upval), u180 (val)
            -- upvalues: sendLegacyGameImpressionsForSdui (upval)
            -- types: a1_2: table
            if u14 ~= nil and #u14 ~= 0 then
                assert(u14, "itemConfigs must exist")

                if not a1.impressionEventName
                    and u176.current
                    and u176.current.contentType == "Game" then
                    if u176.current and u176.current.contentType == "Game" then
                        sendLegacyGameImpressionsForSdui(a1_2, u180.current, u14, u175, u176.current, a1.startRow, sduiContext, a1.sendGameImpressions, u176.current.itemsPerRow, impressionsTag)
                    end

                    reportUnifiedLoggingImpressions(sduiContext, a1_2, u180.current, u176.current)

                    return
                end

                if not a1.sendGameImpressions then
                    reportUnifiedLoggingImpressions(sduiContext, a1_2, u180.current, u176.current, a1.startRow, a1.impressionEventName, a1.skipItemImpressionsLog, impressionsTag)
                    return
                end

                if u176.current and u176.current.contentType == "Game" then
                    sendLegacyGameImpressionsForSdui(a1_2, u180.current, u14, u175, u176.current, a1.startRow, sduiContext, a1.sendGameImpressions, u176.current.itemsPerRow, impressionsTag)
                end

                reportUnifiedLoggingImpressions(sduiContext, a1_2, u180.current, u176.current)

                return
            end

            if a1_2 and #a1_2 > 0 then
                sduiContext.dependencies.logger.reportError(
                    SduiErrors.SduiErrorType.FailedToLogImpressions,
                    {
                        componentType = "CollectionGrid",
                        name = impressionsTag,
                        message = ("Failed to log impressions. No configs. indexes: %* analytics: %*"):format(table.concat(a1_2, ","), if not u175 then nil else SduiParseHelpers.stringifyValue(u175.analyticsData)),
                    },
                    sduiContext.appPage
                )
            end
        end,
        v12
    )
    local useLayoutEffect = React.useLayoutEffect
    local v13 = {u398, a1.setLogImpressions}

    useLayoutEffect(
        function() -- Line: 391; upvalues: a1 (val), u398 (val)
            if a1.setLogImpressions then
                a1.setLogImpressions(u398)
            end
        end,
        v13
    )

    local Scale = useTokens().Config.UI.Scale
    local u416 = nil

    if FFlagSduiPreferredTextSizeLineBudgets then
        u416 = usePreferredTextSizeLineBudget(a1.preferredTextSizeLineCount)
    end

    local useCallback_4 = React.useCallback
    local v14 = {}
    local itemHeightFromWidth = a1.itemHeightFromWidth
    local maxItemHeight = if not FFlagLuaAppSduiFullBleedHero then nil else a1.maxItemHeight
    v14[1] = itemHeightFromWidth
    v14[2] = Scale
    v14[3] = if not FFlagSduiPreferredTextSizeLineBudgets then nil else u416
    v14[4] = maxItemHeight
    v1 = useCallback_4(
        function(a1_2)
            -- Line: 405
            -- upvalues: a1 (val), Scale (val), u416 (ref), FFlagLuaAppSduiFullBleedHero (upval)
            -- types: a1_2: number
            local v1 = a1_2 * a1.itemHeightFromWidth.Scale
                + a1.itemHeightFromWidth.Offset * Scale
                + (u416 or 0)

            if FFlagLuaAppSduiFullBleedHero and a1.maxItemHeight then
                return (math.min(v1, a1.maxItemHeight * Scale))
            end

            return v1
        end,
        v14
    )
    local useCallback_5 = React.useCallback
    local v15 = {}
    local analyticsContext = a1.analyticsContext
    local scrollViewPositionChangedSignal_2 = a1.scrollViewPositionChangedSignal
    local verticalScrollingFrameRef = a1.verticalScrollingFrameRef
    local index = a1.index
    local disableSelectionOrder = a1.disableSelectionOrder
    local selectionOrderBase = a1.selectionOrderBase
    local videoPlaybackContext = if not FFlagLuaAppSduiSearchResultsVideoPreview then
        nil
    else
        sduiContext.videoPlaybackContext
    v15[1] = sduiContext
    v15[2] = analyticsContext
    v15[3] = scrollViewPositionChangedSignal_2
    v15[4] = verticalScrollingFrameRef
    v15[5] = u175
    v15[6] = impressionsTag
    v15[7] = index
    v15[8] = disableSelectionOrder
    v15[9] = selectionOrderBase
    v15[10] = gutter
    v15[11] = verticalGap
    v15[12] = videoPlaybackContext
    local v16 = useCallback_5(
        function(a1_2, a2, a3, a4)
            -- Line: 424
            -- upvalues: FFlagLuaAppSduiSearchResultsVideoPreview (upval), sduiContext (val)
            -- upvalues: getViewportAutoplayAnchorTileTag (upval), React (upval), SduiErrors (upval)
            -- upvalues: impressionsTag (val), findAnalyticsField (upval), u135 (upval), SduiBuilder (upval)
            -- upvalues: FFlagSduiFixSearchTelemetry (upval), u180 (val), SduiCollectionAnalyticsBuilder (upval)
            -- upvalues: FFlagSduiErrorPaths (upval), ViewportAutoplayGridCellTag (upval)
            -- upvalues: getSduiComponentWrapper (upval), u175 (val), a1 (val), verticalGap (val)
            -- upvalues: SduiCollectionItem (upval), gutter (val), combineReactTags (upval)
            -- types: a2: number, a4: number?
            local v1, v2, v3
            local v4 = if not FFlagLuaAppSduiSearchResultsVideoPreview then
                nil
            else
                if not sduiContext.videoPlaybackContext then
                    nil
                else
                    getViewportAutoplayAnchorTileTag(a2)

            if a1_2 and a1_2.isBlank then
                local createElement = React.createElement
                v2 = {BackgroundTransparency = 1, LayoutOrder = a2}
                v3 = if not FFlagLuaAppSduiSearchResultsVideoPreview then nil else v4
                v2[React.Tag] = v3

                return (createElement("Frame", v2)), "blank"
            end

            if not a1_2 then
                sduiContext.dependencies.logger.reportError(
                    SduiErrors.SduiErrorType.NilItem,
                    {
                        componentType = "CollectionGrid",
                        name = impressionsTag,
                        message = ("Nil item in SduiCollectionGrid.renderItem at index %*"):format(a2),
                    },
                    sduiContext.appPage
                )
                return (React.createElement(React.Fragment)), "nil"
            end

            local v5 = findAnalyticsField
            local analyticsData = a1_2.analyticsData or u135
            v5 = v5("componentType", analyticsData)
                or SduiBuilder.getComponentType(a1_2, sduiContext)

            if not v5 then
                sduiContext.dependencies.logger.reportError(
                    SduiErrors.SduiErrorType.NilComponentType,
                    {
                        componentType = "CollectionGrid",
                        name = impressionsTag,
                        message = ("Nil componentType in CollectionGrid.renderItem at index %*"):format(a2),
                    },
                    sduiContext.appPage
                )
                return (React.createElement(React.Fragment)), "nil"
            end

            local v6 = {
                itemPosition = a2,
                itemComponentType = v5,
                componentType = v5,
                topicContentsIndex = a1_2.realIndex,
            }
            v6.topicDataPosition = if not FFlagSduiFixSearchTelemetry then nil else a1_2.realIndex
            u180.current[a2] = (SduiCollectionAnalyticsBuilder.buildAndValidateItemAnalyticsData(sduiContext, a1_2.analyticsData, nil, v6, v5, nil, if not FFlagSduiErrorPaths then nil else a1_2.errorContext))
            v2 = if not FFlagLuaAppSduiSearchResultsVideoPreview then
                nil
            else
                if not sduiContext.videoPlaybackContext then nil else ViewportAutoplayGridCellTag
            local colSpan = if not FFlagLuaAppSduiSearchResultsVideoPreview
                or not v2 or not a1_2.spanOverride then
                nil
            else
                if not (1 < (a1_2.spanOverride.colSpan or 1)) then
                    nil
                else
                    a1_2.spanOverride.colSpan
            v3 = getSduiComponentWrapper(a1_2)
            local createElement_2 = React.createElement
            local v7 = {componentConfig = a1_2, sduiContext = sduiContext}
            v7.parentAnalyticsContext = if not a1_2.__isClientBinding then u175 else nil
            local v8 = {
                scrollViewPositionChangedSignal = a1.scrollViewPositionChangedSignal,
                verticalScrollingFrameRef = a1.verticalScrollingFrameRef,
                index = a2,
            }
            v8.selectionOrder = if a1.disableSelectionOrder then
                nil
            else
                if not a1.selectionOrderBase then nil else a1.selectionOrderBase + a2
            v8.alignmentType = if a1_2.spanOverride == nil then
                nil
            else
                a1_2.spanOverride.alignmentType
            v8.cellVerticalPadding = if a1_2.spanOverride == nil then nil else verticalGap
            v7.extraLocalProps = v8
            v7.debugName = ("%*_%*"):format(v5, a2)
            v7.localAnalyticsData = v6
            local v9 = createElement_2(v3, v7)
            local createElement_3 = React.createElement
            v8 = {index = a2, impressionsTag = impressionsTag, size = a3, zIndex = -a2}

            if a1_2.spanOverride == nil then
                v1 = nil
            else
                local spanOverride = a1_2.spanOverride
                local v10 = spanOverride.colSpan or 1
                local v11 = spanOverride.rowSpan or 1
                v1 = UDim2.new(v10, gutter * (v10 - 1), v11, verticalGap * (v11 - 1))
            end

            v8.innerWrapperSize = v1
            v8.tag = if not FFlagLuaAppSduiSearchResultsVideoPreview then nil else combineReactTags(v4, v2)
            v8.autoplayColSpan = if not FFlagLuaAppSduiSearchResultsVideoPreview then nil else colSpan
            v8.autoplayCellHorizontalPadding = if not FFlagLuaAppSduiSearchResultsVideoPreview then
                nil
            else
                if not colSpan then nil else gutter

            return (createElement_3(
                SduiCollectionItem,
                v8,
                {Item = v9}
            )), v5 or "unknown"
        end,
        v15
    )
    local useMemo_3 = React.useMemo
    local v17 = {u175, a1.children}
    v14 = useMemo_3(
        function() -- Line: 560; upvalues: a1 (val), React (upval), u175 (val)
            local v1 = nil

            if a1.children then
                v1 = {}

                for i, j in a1.children do
                    v1[i] = (React.cloneElement(
                        j,
                        {parentAnalyticsContext = u175}
                    ))
                end
            end

            return v1
        end,
        v17
    )
    local useMemo_4 = React.useMemo
    local v18 = {u175, a1.headerComponent}
    v15 = useMemo_4(
        function() -- Line: 575; upvalues: a1 (val), React (upval), u175 (val)
            if a1.headerComponent then
                return React.cloneElement(
                    a1.headerComponent,
                    {parentAnalyticsContext = u175}
                )
            end

            return nil
        end,
        v18
    )
    local useMemo_5 = React.useMemo
    local v19 = {u175, a1.focusNavActionsComponent, u18}
    v17 = useMemo_5(
        function() -- Line: 584; upvalues: a1 (val), React (upval), u175 (val), u18 (val)
            if a1.focusNavActionsComponent then
                return React.cloneElement(
                    a1.focusNavActionsComponent,
                    {parentAnalyticsContext = u175, extraLocalProps = {guiObject = u18}}
                )
            end

            return nil
        end,
        v19
    )
    v18 = {
        disableRelativeGap = true,
        collectionItemSize = if not appCompositionEnabled then nil else a1.collectionItemSize,
        verticalScrollingFrameRef = a1.verticalScrollingFrameRef,
        containerRef = v2,
        getItemHeight = v1,
        items = u14,
        renderItem = v16,
    }
    v18.numColumns = if not appCompositionEnabled then v4.numColumns else nil
    v18.columnGap = if not appCompositionEnabled then v4.columnGap else nil
    v18.sideMargin = if not appCompositionEnabled then v4.sideMargin else nil
    v18.onViewableItemsChanged = v11
    v18.LayoutOrder = layoutOrder
    v18.verticalPadding = if not appCompositionEnabled then v4.verticalPadding else nil
    v18.headerComponent = v15
    v18.testId = if not a1.testId then "--sdui-collection-grid" else a1.testId
    v18.onReachedThresholdFromEnd = a1.onReachedThresholdFromEnd
    v18.thresholdRowsFromBottom = a1.thresholdRowsFromBottom
    v18.maxNumRows = a1.maxNumRows
    local createElement = React.createElement
    local Fragment = React.Fragment
    local join_2 = Cryo.Dictionary.join
    local v20 = {}
    local v21 = if not FFlagSduiCollectionGridRevealRows then
        React.createElement(CollectionGrid, v18)
    else
        if a1.initialFeedVisibleRows ~= nil then
            if a1.setDisplayedRowCount == nil or a1.revealRowsComponent == nil then
                React.createElement(CollectionGrid, v18)
            else
                React.createElement(
                    SduiCollectionGridRevealRows,
                    {
                        gridProps = v18,
                        sduiContext = a1.sduiContext,
                        analyticsContext = a1.analyticsContext,
                        itemCount = #u14,
                        itemsPerRow = numColumns,
                        maxNumRows = a1.maxNumRows,
                        initialFeedVisibleRows = a1.initialFeedVisibleRows,
                        visibleRowsPerReveal = a1.visibleRowsPerReveal,
                        startRow = a1.startRow,
                        setDisplayedRowCount = a1.setDisplayedRowCount,
                        revealRowsComponent = a1.revealRowsComponent,
                        containerFrame = u18,
                        setContainerFrame = v2,
                    }
                )
        else
            if a1.visibleRowsPerReveal == nil
                or a1.setDisplayedRowCount == nil or a1.revealRowsComponent == nil then
                React.createElement(CollectionGrid, v18)
            else
                React.createElement(
                    SduiCollectionGridRevealRows,
                    {
                        gridProps = v18,
                        sduiContext = a1.sduiContext,
                        analyticsContext = a1.analyticsContext,
                        itemCount = #u14,
                        itemsPerRow = numColumns,
                        maxNumRows = a1.maxNumRows,
                        initialFeedVisibleRows = a1.initialFeedVisibleRows,
                        visibleRowsPerReveal = a1.visibleRowsPerReveal,
                        startRow = a1.startRow,
                        setDisplayedRowCount = a1.setDisplayedRowCount,
                        revealRowsComponent = a1.revealRowsComponent,
                        containerFrame = u18,
                        setContainerFrame = v2,
                    }
                )
    v20.CollectionGrid = v21

    if not a1.disableImpressionsDetector then
        local v22, v23
        local createElement_3 = React.createElement
        local v24 = {waitForProp = a1.startRow, maxUpdatesToDelay = a1.numUpdatesToDelayImpressions}

        if not a1.shouldUseFrameBoundsForImpressions then
            local createElement_5 = React.createElement
            v23 = {parentRef = v3}
            local routeName_3 = sduiContext.routeName or sduiContext.appPage
            v23.pageContext = routeName_3
            v23.impressionsTag = impressionsTag
            v23.scrollViewPositionChangedSignal = v9
            v23.sendImpressions = u398
            v23.dataUpdatedTimestamp = a1.sduiContext.dataUpdatedTimestamp
            v23.visibilityObserver = if not FFlagLuaAppSduiGameDwell then nil else v10
            v22 = createElement_5(ScreenSizeImpressionsTracker, v23)
        else
            local createElement_4 = React.createElement
            v23 = {parentRef = v3}
            local routeName_2 = sduiContext.routeName or sduiContext.appPage
            v23.pageContext = routeName_2
            v23.impressionsTag = impressionsTag
            v23.scrollViewPositionChangedSignal = v9
            v23.sendImpressions = u398
            v23.dataUpdatedTimestamp = a1.sduiContext.dataUpdatedTimestamp
            v23.visibilityObserver = if not FFlagLuaAppSduiGameDwell then nil else v10
            v22 = createElement_4(FrameBoundsImpressionsTracker, v23)
        end

        v24.wrappedComponent = v22
        v21 = createElement_3(WaitForPropWrapper, v24)
    else
        v21 = nil
    end

    v20.ImpressionDetector = v21
    v20.FocusNavActions = v17

    return (createElement(Fragment, nil, (join_2(v14 or u135, v20))))
end)