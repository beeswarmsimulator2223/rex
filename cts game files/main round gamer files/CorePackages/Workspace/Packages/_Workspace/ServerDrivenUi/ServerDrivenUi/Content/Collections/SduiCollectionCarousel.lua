-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Content.Collections.SduiCollectionCarousel
-- Decompile time: 69.01 ms

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local FFlagSduiErrorPaths = require(Parent.SharedFlags).FFlagSduiErrorPaths
local React = require(Parent.React)

require(Parent.AppCommonLib)

local Cryo = require(Parent.Cryo)
local SignalsReact = require(Parent.SignalsReact)
local usePreferredTextSizeLineBudget = require(Parent.SduiSharedUtilities).usePreferredTextSizeLineBudget
local CollectionViews = require(Parent.CollectionViews)
local CollectionCarousel = CollectionViews.CollectionCarousel
local CollectionItemSize = CollectionViews.CollectionViewTypes.CollectionItemSize
local useCollectionImpressionsSignal = CollectionViews.useCollectionImpressionsSignal
local useCollectionLayoutParams = CollectionViews.useCollectionLayoutParams
local WaitForPropWrapper = require(Parent.GameCollections).WaitForPropWrapper
local Impressions = require(Parent.Impressions)
local FrameBoundsImpressionsTracker = Impressions.FrameBoundsImpressionsTracker
local ScreenSizeImpressionsTracker = Impressions.ScreenSizeImpressionsTracker
local HoverTileCoordinator = require(Parent.GameTile).HoverTileCoordinator
local ScrollDetector = require(Parent.ScrollTelemetry).ScrollDetector
local useTokens = require(Parent.Foundation).Hooks.useTokens

require(Parent.VideoUtils)

local SduiCoreSystem = require(Parent.SduiCoreSystem)
local findAnalyticsField = SduiCoreSystem.findAnalyticsField
local getImpressionsTag = require(ServerDrivenUi.Analytics.getImpressionsTag)
local sendLegacyGameImpressionsForSdui = require(ServerDrivenUi.Analytics.sendLegacyGameImpressionsForSdui)
local reportUnifiedLoggingImpressions = SduiCoreSystem.reportUnifiedLoggingImpressions
local SduiBuilder = SduiCoreSystem.SduiBuilder
local SduiCollectionAnalyticsBuilder = SduiCoreSystem.SduiCollectionAnalyticsBuilder
local SduiErrors = SduiCoreSystem.SduiErrors
local addSduiErrorContextFields = SduiCoreSystem.addSduiErrorContextFields
local SduiCollectionItem = require(ServerDrivenUi.Content.Collections.SduiCollectionItem)
local SduiParseHelpers = SduiCoreSystem.SduiParseHelpers
local getSduiComponentWrapper = SduiCoreSystem.getSduiComponentWrapper
local useCollectionAnalyticsContext = require(Parent.SduiSharedContent).useCollectionAnalyticsContext
local SduiFeedContext = require(Parent.SduiSharedUtilities).SduiFeedContext
local useScrollTelemetryCallback = require(ServerDrivenUi.Analytics.useScrollTelemetryCallback)
local useUniformItemHeight = require(ServerDrivenUi.Content.Collections.useUniformItemHeight)
local ItemHeightMode = require(ServerDrivenUi.Content.Collections.ItemHeightMode)
local SharedFlags = require(Parent.SharedFlags)
local FFlagLuaAppLayoutParamsInContext = SharedFlags.FFlagLuaAppLayoutParamsInContext
local FFlagLuaAppRespectClipAncestorImpressions = SharedFlags.FFlagLuaAppRespectClipAncestorImpressions
local FFlagLuaAppCompositionAlways = SharedFlags.FFlagLuaAppCompositionAlways
local FFlagLuaAppUseFrameBoundsImpressions = SharedFlags.FFlagLuaAppUseFrameBoundsImpressions
local FFlagSduiCarouselUseNestedImpressionsFeedContext = SharedFlags.FFlagSduiCarouselUseNestedImpressionsFeedContext
local FFlagSduiPreferredTextSizeLineBudgets = SharedFlags.FFlagSduiPreferredTextSizeLineBudgets
local u114 = {}

return React.memo(function(a1)
    -- Line: 140
    -- upvalues: FFlagLuaAppCompositionAlways (val), React (val), Cryo (val), FFlagLuaAppLayoutParamsInContext (val)
    -- upvalues: SignalsReact (val), useCollectionLayoutParams (val), CollectionItemSize (val), findAnalyticsField (val)
    -- upvalues: u114 (val), SduiBuilder (val), useCollectionAnalyticsContext (val)
    -- upvalues: useCollectionImpressionsSignal (val), FFlagSduiCarouselUseNestedImpressionsFeedContext (val)
    -- upvalues: getImpressionsTag (val), SduiParseHelpers (val), SduiErrors (val)
    -- upvalues: reportUnifiedLoggingImpressions (val), sendLegacyGameImpressionsForSdui (val), useTokens (val)
    -- upvalues: FFlagSduiPreferredTextSizeLineBudgets (val), usePreferredTextSizeLineBudget (val), ItemHeightMode (val)
    -- upvalues: useUniformItemHeight (val), FFlagSduiErrorPaths (val), addSduiErrorContextFields (val)
    -- upvalues: SduiCollectionAnalyticsBuilder (val), getSduiComponentWrapper (val), SduiCollectionItem (val)
    -- upvalues: HoverTileCoordinator (val), useScrollTelemetryCallback (val), CollectionCarousel (val)
    -- upvalues: SduiFeedContext (val), WaitForPropWrapper (val), FFlagLuaAppUseFrameBoundsImpressions (val)
    -- upvalues: FrameBoundsImpressionsTracker (val), FFlagLuaAppRespectClipAncestorImpressions (val)
    -- upvalues: ScreenSizeImpressionsTracker (val), ScrollDetector (val)
    -- types: a1: table
    local createElement_6, routeName_2, u21, v1, v2, v3, v4
    local appCompositionEnabled = FFlagLuaAppCompositionAlways

    if not appCompositionEnabled then
        appCompositionEnabled = a1.appCompositionEnabled

        if not appCompositionEnabled then
            appCompositionEnabled = a1.sduiContext.appCompositionEnabled
        end
    end

    local layoutOrder = a1.layoutOrder
    local sduiContext = a1.sduiContext
    local videoPlaybackContext = sduiContext.videoPlaybackContext
    local useMemo = React.useMemo
    local v5 = {a1.items, a1.itemTemplateKey, a1.maxItemsToShow, a1.overflowItem}
    local u17 = useMemo(
        function() -- Line: 150; upvalues: a1 (val)
            if not a1.items then
                return {}
            end

            for i, j in a1.items do
                if a1.itemTemplateKey and j.templateKey == nil then
                    j.templateKey = a1.itemTemplateKey
                end
            end

            if a1.maxItemsToShow then
                local v1 = #a1.items

                if a1.maxItemsToShow < v1 then
                    v1 = {}

                    for k, n in a1.items do
                        if k == a1.maxItemsToShow + 1 then
                            if not a1.overflowItem then
                                break
                            end

                            table.insert(v1, a1.overflowItem)

                            return v1
                        end

                        table.insert(v1, n)
                    end

                    return v1
                end
            end

            return a1.items
        end,
        v5
    )
    u21, v5 = React.useState(nil)
    local u26 = React.useRef(nil)
    local viewportVideoAutoplayController = if not videoPlaybackContext then
        nil
    else
        videoPlaybackContext.viewportVideoAutoplayController
    local v6 = {viewportVideoAutoplayController}
    local v7 = React.useCallback(
        function() -- Line: 187; upvalues: viewportVideoAutoplayController (val)
            if viewportVideoAutoplayController then
                viewportVideoAutoplayController:onScrollStart()
            end
        end,
        v6
    )
    local v8 = {viewportVideoAutoplayController, u26}
    local v9 = React.useCallback(
        function(a1) -- Line: 192; upvalues: viewportVideoAutoplayController (val), u26 (val); types: a1: number
            if viewportVideoAutoplayController then
                viewportVideoAutoplayController:onScrollSettled(
                    "X",
                    a1,
                    {current = u26.current}
                )
            end
        end,
        v8
    )
    v6 = if not a1.layoutOverrides then
        {sideMargin = a1.pageSideMargin}
    else
        Cryo.Dictionary.join(
            a1.layoutOverrides,
            {sideMargin = a1.pageSideMargin}
        )
    v8 = nil

    if not FFlagLuaAppCompositionAlways then
        if not FFlagLuaAppLayoutParamsInContext then
            v8 = useCollectionLayoutParams(a1.collectionItemSize or CollectionItemSize.Small, u21, false, v6)
        else
            local useCallback_3 = React.useCallback
            local v10 = {a1.collectionItemSize, sduiContext.getPageLayoutConfig}
            v8 = SignalsReact.useSignalState(
                (useCallback_3(
                    function(a1_2) -- Line: 208; upvalues: sduiContext (val), a1 (val)
                        return sduiContext.getPageLayoutConfig(a1.collectionItemSize)(a1_2)
                    end,
                    v10
                ))
            )
        end
    end

    local v11 = if not u17 then 0 else #u17
    local v12 = findAnalyticsField
    local analyticsData = a1.analyticsContext.analyticsData or u114
    v12 = v12("componentType", analyticsData)
        or SduiBuilder.getComponentType(a1.componentConfig, sduiContext)
    local u132, u133 = useCollectionAnalyticsContext(a1.analyticsContext, v12, v11, v11, sduiContext, a1.startRow, a1.componentConfig.__isClientBinding)
    local u137 = React.useRef({})
    local u140, v13 = useCollectionImpressionsSignal(a1.scrollViewPositionChangedSignal)

    if not FFlagSduiCarouselUseNestedImpressionsFeedContext then
        v1 = nil
    else
        local useMemo_2 = React.useMemo
        v2 = {u140, a1.verticalScrollingFrameRef, u26}
        v1 = useMemo_2(
            function() -- Line: 254; upvalues: u140 (val), a1 (val), u26 (val)
                return {
                    scrollViewPositionChangedSignal = u140,
                    verticalScrollingFrameRef = a1.verticalScrollingFrameRef,
                    impressionsParentScrollingFrameRef = u26,
                }
            end,
            v2
        )
    end

    local u166 = getImpressionsTag(a1.index, u133.current, sduiContext, a1.debugName)
    local useCallback_4 = React.useCallback
    local v14 = {
        u17,
        a1.startRow,
        sduiContext,
        u133,
        u137,
        u132,
        u166,
        a1.impressionEventName,
        a1.skipItemImpressionsLog,
    }
    v2 = useCallback_4(
        function(a1_2)
            -- Line: 272
            -- upvalues: u17 (val), u132 (val), SduiParseHelpers (upval), sduiContext (val), SduiErrors (upval)
            -- upvalues: u166 (val), a1 (val), u133 (val), reportUnifiedLoggingImpressions (upval), u137 (val)
            -- upvalues: sendLegacyGameImpressionsForSdui (upval)
            -- types: a1_2: table
            if u17 ~= nil and #u17 ~= 0 then
                assert(u17, "itemConfigs must exist")

                if not a1.impressionEventName
                    and u133.current
                    and u133.current.contentType == "Game" then
                    if u133.current and u133.current.contentType == "Game" then
                        sendLegacyGameImpressionsForSdui(a1_2, u137.current, u17, u132, u133.current, a1.startRow, sduiContext, nil, nil, u166)
                    end

                    reportUnifiedLoggingImpressions(sduiContext, a1_2, u137.current, u133.current, a1.startRow)

                    return
                end

                reportUnifiedLoggingImpressions(sduiContext, a1_2, u137.current, u133.current, a1.startRow, a1.impressionEventName, a1.skipItemImpressionsLog, u166)

                return
            end

            if a1_2 and #a1_2 > 0 then
                sduiContext.dependencies.logger.reportError(
                    SduiErrors.SduiErrorType.FailedToLogImpressions,
                    {
                        componentType = "CollectionCarousel",
                        name = u166,
                        message = ("Failed to log impressions. No configs. indexes: %* analytics: %*"):format(table.concat(a1_2, ","), if not u132 then nil else SduiParseHelpers.stringifyValue(u132.analyticsData)),
                    },
                    sduiContext.appPage
                )
            end
        end,
        v14
    )
    local Scale = useTokens().Config.UI.Scale
    local u197 = nil

    if FFlagSduiPreferredTextSizeLineBudgets then
        u197 = usePreferredTextSizeLineBudget(a1.preferredTextSizeLineCount)
    end

    local u203 = a1.itemHeightMode == ItemHeightMode.Uniform
    local u207 = useUniformItemHeight(u203)
    local onItemSizeChanged = u207.onItemSizeChanged
    local u211 = if not u207 then false else u207.measuredMaxHeight ~= nil
    local itemHeightFromWidth = nil

    if u203 then
        local measuredMaxHeight = u207.measuredMaxHeight

        if measuredMaxHeight and measuredMaxHeight > 0 then
            itemHeightFromWidth = UDim.new(0, measuredMaxHeight / Scale)
        end
    elseif a1.itemHeightMode ~= ItemHeightMode.Auto then
        itemHeightFromWidth = a1.itemHeightFromWidth
    end

    local u246 = false

    if itemHeightFromWidth == nil then
        u246 = #u17 > 0
    end

    local useCallback_5 = React.useCallback
    local v15 = {}
    local v16 = itemHeightFromWidth
    local measuredMaxHeight_2 = u207.measuredMaxHeight
    v15[1] = u203
    v15[2] = v16
    v15[3] = measuredMaxHeight_2
    v15[4] = Scale
    v15[5] = if not FFlagSduiPreferredTextSizeLineBudgets then nil else u197
    local v17 = useCallback_5(
        function(a1)
            -- Line: 370
            -- upvalues: u203 (val), u207 (val), itemHeightFromWidth (ref), Scale (val), u197 (ref)
            -- types: a1: number
            if not u203 then
                if itemHeightFromWidth then
                    return a1 * itemHeightFromWidth.Scale + itemHeightFromWidth.Offset * Scale
                        + (u197 or 0)
                end

                return 0
            end

            local measuredMaxHeight = u207.measuredMaxHeight

            if measuredMaxHeight and measuredMaxHeight > 0 then
                return measuredMaxHeight
            end

            return 0
        end,
        v15
    )
    local useCallback_6 = React.useCallback
    local v18 = {
        sduiContext,
        a1.analyticsContext,
        a1.scrollViewPositionChangedSignal,
        a1.verticalScrollingFrameRef,
        u132,
        u246,
        u166,
        a1.index,
        a1.disableSelectionOrder,
        a1.selectionOrderBase,
        u203,
        onItemSizeChanged,
        u211,
        u207.measuredMaxHeightBinding,
    }
    local v19 = useCallback_6(
        function(a1_2, a2, a3, a4)
            -- Line: 396
            -- upvalues: sduiContext (val), SduiErrors (upval), u166 (val), React (upval), findAnalyticsField (upval)
            -- upvalues: u114 (upval), SduiBuilder (upval), FFlagSduiErrorPaths (upval)
            -- upvalues: addSduiErrorContextFields (upval), u137 (val), SduiCollectionAnalyticsBuilder (upval)
            -- upvalues: getSduiComponentWrapper (upval), u132 (val), a1 (val), u203 (val), u211 (val)
            -- upvalues: SduiCollectionItem (upval), u246 (val), onItemSizeChanged (val), u207 (val)
            -- types: a2: number
            local v1

            if not a1_2 then
                sduiContext.dependencies.logger.reportError(
                    SduiErrors.SduiErrorType.NilItem,
                    {
                        componentType = "CollectionCarousel",
                        name = u166,
                        message = ("Nil item in CollectionCarousel.renderItem at index %*"):format(a2),
                    },
                    sduiContext.appPage
                )
                return (React.createElement(React.Fragment)), "nil"
            end

            local v2 = findAnalyticsField
            local analyticsData = a1_2.analyticsData or u114
            v2 = v2("componentType", analyticsData)
                or SduiBuilder.getComponentType(a1_2, sduiContext)

            if not v2 then
                v1 = {
                    componentType = "CollectionCarousel",
                    name = u166,
                    message = ("Nil componentType in CollectionCarousel.renderItem at index %*"):format(a2),
                }

                if FFlagSduiErrorPaths then
                    addSduiErrorContextFields(v1, a1_2.errorContext)
                end

                sduiContext.dependencies.logger.reportError(SduiErrors.SduiErrorType.NilComponentType, v1, sduiContext.appPage)

                return (React.createElement(React.Fragment)), "nil"
            end

            v1 = {itemPosition = a2, itemComponentType = v2, componentType = v2}
            u137.current[a2] = (SduiCollectionAnalyticsBuilder.buildAndValidateItemAnalyticsData(sduiContext, a1_2.analyticsData, nil, v1, v2, nil, if not FFlagSduiErrorPaths then nil else a1_2.errorContext))
            local v3 = getSduiComponentWrapper(a1_2)
            local createElement = React.createElement
            local v4 = {componentConfig = a1_2, sduiContext = sduiContext}
            v4.parentAnalyticsContext = if not a1_2.__isClientBinding then u132 else nil
            local v5 = {
                scrollViewPositionChangedSignal = a1.scrollViewPositionChangedSignal,
                verticalScrollingFrameRef = a1.verticalScrollingFrameRef,
                index = a2,
            }
            v5.selectionOrder = if a1.disableSelectionOrder then
                nil
            else
                if not a1.selectionOrderBase then nil else a1.selectionOrderBase + a2
            v5.size = if not u203 then nil else if not u211 then nil else UDim2.new(1, 0, 1, 0)
            v4.extraLocalProps = v5
            v4.debugName = ("%*_%*"):format(v2, a2)
            v4.localAnalyticsData = v1
            local v6 = createElement(v3, v4)
            local createElement_2 = React.createElement
            v5 = {index = a2, impressionsTag = u166}
            v5.automaticSize = if u246 then
                Enum.AutomaticSize.Y
            else
                if not u203 then nil else Enum.AutomaticSize.Y
            v5.size = a3
            v5.onItemSizeChanged = if not u203 then nil else onItemSizeChanged
            v5.minHeightBinding = if not u203 then nil else u207.measuredMaxHeightBinding

            return (createElement_2(
                SduiCollectionItem,
                v5,
                {Item = v6}
            )), v2 or "unknown"
        end,
        v18
    )
    local useMemo_3 = React.useMemo
    v16 = {u132, a1.children}
    v15 = useMemo_3(
        function() -- Line: 498; upvalues: a1 (val), React (upval), u132 (val)
            local v1 = nil

            if a1.children then
                v1 = {}

                for i, j in a1.children do
                    v1[i] = (React.cloneElement(
                        j,
                        {parentAnalyticsContext = u132}
                    ))
                end
            end

            return v1
        end,
        v16
    )
    v18 = React.useCallback(
        function() -- Line: 514; upvalues: HoverTileCoordinator (upval)
            HoverTileCoordinator.default:reset()
        end,
        {}
    )
    v16 = useScrollTelemetryCallback(u26, u133, sduiContext)
    local useMemo_4 = React.useMemo
    local v20 = {
        u132,
        a1.headerComponent,
        appCompositionEnabled,
        a1.scrollViewPositionChangedSignal,
        a1.verticalScrollingFrameRef,
        a1.startRow,
        a1.numUpdatesToDelayImpressions,
        a1.index,
    }
    local v21 = useMemo_4(
        function() -- Line: 521; upvalues: a1 (val), React (upval), u132 (val), appCompositionEnabled (val)
            if a1.headerComponent then
                return React.cloneElement(
                    a1.headerComponent,
                    {
                        parentAnalyticsContext = u132,
                        extraLocalProps = {
                            sideMargin = 0,
                            appCompositionEnabled = appCompositionEnabled,
                            scrollViewPositionChangedSignal = a1.scrollViewPositionChangedSignal,
                            verticalScrollingFrameRef = a1.verticalScrollingFrameRef,
                            startRow = a1.startRow,
                            numUpdatesToDelayImpressions = a1.numUpdatesToDelayImpressions,
                            index = a1.index,
                        },
                    }
                )
            end

            return nil
        end,
        v20
    )
    local useMemo_5 = React.useMemo
    local v22 = {u132, a1.focusNavActionsComponent, u21}
    local v23 = useMemo_5(
        function() -- Line: 552; upvalues: a1 (val), React (upval), u132 (val), u21 (val)
            if a1.focusNavActionsComponent then
                return React.cloneElement(
                    a1.focusNavActionsComponent,
                    {parentAnalyticsContext = u132, extraLocalProps = {guiObject = u21}}
                )
            end

            return nil
        end,
        v22
    )
    local createElement = React.createElement
    local v24 = {
        collectionItemSize = if not appCompositionEnabled then nil else a1.collectionItemSize,
        onReachedThresholdFromEnd = a1.onScrollToEnd,
        thresholdFromEnd = a1.scrollThresholdFromEnd,
        containerRef = v5,
        scrollingFrameRef = u26,
        getItemHeight = v17,
        items = u17,
        renderItem = v19,
    }
    local numColumnsOverride = if not appCompositionEnabled then
        v8.numColumns
    else
        a1.numColumnsOverride
    v24.numColumns = numColumnsOverride
    v24.fractionalItemAmount = if not appCompositionEnabled then v8.fractionalItemAmount else nil
    v24.columnGap = if not appCompositionEnabled then v8.columnGap else nil
    v24.sideMargin = if not appCompositionEnabled then v8.sideMargin else nil
    v24.onViewableItemsChanged = v13
    v24.onChangeCanvasPosition = v13
    v24.LayoutOrder = layoutOrder
    v24.scrollingEnabledOverride = a1.scrollingEnabledOverride
    v24.AutomaticSize = if u246 then
        Enum.AutomaticSize.Y
    else
        if not u203 then nil else Enum.AutomaticSize.Y
    v24.headerComponent = v21
    v24.backgroundMuralUrl = a1.backgroundMuralUrl
    v24.onScrollButtonEnter = v18
    v24.numItemsToRenderOffScreen = a1.numItemsToRenderOffScreen
    v24.enableHoverOverflow = a1.enableHoverOverflow
    v24.testId = if not a1.testId then "--sdui-collection-carousel" else a1.testId
    v20 = createElement(CollectionCarousel, v24)
    local createElement_2 = React.createElement
    local Fragment = React.Fragment
    local join_2 = Cryo.Dictionary.join
    local v25 = {
        CollectionCarousel = if not FFlagSduiCarouselUseNestedImpressionsFeedContext or not v1 then
            v20
        else
            React.createElement(
                SduiFeedContext.Provider,
                {value = v1},
                v20
            ),
    }
    local createElement_4 = React.createElement
    local v26 = {waitForProp = a1.startRow, maxUpdatesToDelay = a1.numUpdatesToDelayImpressions}

    if FFlagLuaAppUseFrameBoundsImpressions then
        createElement_6 = React.createElement
        v4 = {parentRef = u26}
        routeName_2 = sduiContext.routeName or sduiContext.appPage
        v4.pageContext = routeName_2
        v4.impressionsTag = u166
        v4.scrollViewPositionChangedSignal = u140
        v4.sendImpressions = v2
        v4.dataUpdatedTimestamp = a1.sduiContext.dataUpdatedTimestamp
        v4.respectClipAncestors = if not FFlagLuaAppRespectClipAncestorImpressions then
            nil
        else
            a1.respectClipAncestors
        v3 = createElement_6(FrameBoundsImpressionsTracker, v4)
    elseif not a1.shouldUseFrameBoundsForImpressions then
        local createElement_5 = React.createElement
        v4 = {parentRef = u26}
        local routeName = sduiContext.routeName or sduiContext.appPage
        v4.pageContext = routeName
        v4.impressionsTag = u166
        v4.scrollViewPositionChangedSignal = u140
        v4.sendImpressions = v2
        v4.dataUpdatedTimestamp = a1.sduiContext.dataUpdatedTimestamp
        v3 = createElement_5(ScreenSizeImpressionsTracker, v4)
    else
        createElement_6 = React.createElement
        v4 = {parentRef = u26}
        routeName_2 = sduiContext.routeName or sduiContext.appPage
        v4.pageContext = routeName_2
        v4.impressionsTag = u166
        v4.scrollViewPositionChangedSignal = u140
        v4.sendImpressions = v2
        v4.dataUpdatedTimestamp = a1.sduiContext.dataUpdatedTimestamp
        v4.respectClipAncestors = if not FFlagLuaAppRespectClipAncestorImpressions then
            nil
        else
            a1.respectClipAncestors
        v3 = createElement_6(FrameBoundsImpressionsTracker, v4)
    end

    v26.wrappedComponent = v3
    v25.ImpressionDetector = createElement_4(WaitForPropWrapper, v26)
    v25.ScrollDetector = React.createElement(
        ScrollDetector,
        {
            scrollingFrameRef = u26,
            sendScrollEvent = v16,
            onScrollStart = v7,
            onScrollSettled = v9,
        }
    )
    v25.FocusNavActions = v23

    return (createElement_2(Fragment, nil, (join_2(v15 or u114, v25))))
end)