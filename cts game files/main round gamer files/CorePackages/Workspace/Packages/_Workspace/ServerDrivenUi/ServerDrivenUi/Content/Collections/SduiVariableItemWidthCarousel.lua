-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Content.Collections.SduiVariableItemWidthCarousel
-- Decompile time: 27.30 ms

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local FFlagSduiErrorPaths = require(Parent.SharedFlags).FFlagSduiErrorPaths
local React = require(Parent.React)

require(Parent.AppCommonLib)

local SignalsReact = require(Parent.SignalsReact)
local CollectionViews = require(Parent.CollectionViews)
local useCollectionImpressionsSignal = CollectionViews.useCollectionImpressionsSignal
local useCollectionLayoutParams = CollectionViews.useCollectionLayoutParams
local VariableItemWidthCarousel = require(Parent.VariableItemWidthCarousel).VariableItemWidthCarousel
local WaitForPropWrapper = require(Parent.GameCollections).WaitForPropWrapper
local Impressions = require(Parent.Impressions)
local FrameBoundsImpressionsTracker = Impressions.FrameBoundsImpressionsTracker
local ScreenSizeImpressionsTracker = Impressions.ScreenSizeImpressionsTracker
local ScrollDetector = require(Parent.ScrollTelemetry).ScrollDetector
local useTokens = require(Parent.Foundation).Hooks.useTokens
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local findAnalyticsField = SduiCoreSystem.findAnalyticsField
local getSduiComponentWrapper = SduiCoreSystem.getSduiComponentWrapper
local reportUnifiedLoggingImpressions = SduiCoreSystem.reportUnifiedLoggingImpressions
local SduiBuilder = SduiCoreSystem.SduiBuilder
local SduiCollectionAnalyticsBuilder = SduiCoreSystem.SduiCollectionAnalyticsBuilder
local SduiComponentType = SduiCoreSystem.SduiComponentType
local SduiErrors = SduiCoreSystem.SduiErrors
local SduiParseHelpers = SduiCoreSystem.SduiParseHelpers
local SduiCollectionItem = require(ServerDrivenUi.Content.Collections.SduiCollectionItem)
local getImpressionsTag = require(ServerDrivenUi.Analytics.getImpressionsTag)
local useCollectionAnalyticsContext = require(Parent.SduiSharedContent).useCollectionAnalyticsContext
local useScrollTelemetryCallback = require(ServerDrivenUi.Analytics.useScrollTelemetryCallback)
local SharedFlags = require(Parent.SharedFlags)
local FFlagLuaAppCompositionAlways = SharedFlags.FFlagLuaAppCompositionAlways
local FFlagLuaAppLayoutParamsInContext = SharedFlags.FFlagLuaAppLayoutParamsInContext
local FFlagLuaAppRespectClipAncestorImpressions = SharedFlags.FFlagLuaAppRespectClipAncestorImpressions
local FFlagLuaAppUseFrameBoundsImpressions = SharedFlags.FFlagLuaAppUseFrameBoundsImpressions
local FFlagSduiOptionSelectorHeaderComponent = SharedFlags.FFlagSduiOptionSelectorHeaderComponent
local FFlagSduiOptionSelectorAnchorTag = SharedFlags.FFlagSduiOptionSelectorAnchorTag
local FFlagSduiOptionSelectorRowSkipLoadingImpressions = SharedFlags.FFlagSduiOptionSelectorRowSkipLoadingImpressions
local u84 = {}

return React.memo(function(a1)
    -- Line: 106
    -- upvalues: FFlagLuaAppCompositionAlways (val), u84 (val), useTokens (val), React (val)
    -- upvalues: FFlagLuaAppLayoutParamsInContext (val), SignalsReact (val), useCollectionLayoutParams (val)
    -- upvalues: findAnalyticsField (val), SduiBuilder (val), SduiComponentType (val)
    -- upvalues: useCollectionAnalyticsContext (val), useCollectionImpressionsSignal (val), getImpressionsTag (val)
    -- upvalues: SduiParseHelpers (val), SduiErrors (val), reportUnifiedLoggingImpressions (val)
    -- upvalues: useScrollTelemetryCallback (val), SduiCollectionAnalyticsBuilder (val), FFlagSduiErrorPaths (val)
    -- upvalues: getSduiComponentWrapper (val), SduiCollectionItem (val), FFlagSduiOptionSelectorAnchorTag (val)
    -- upvalues: VariableItemWidthCarousel (val), FFlagSduiOptionSelectorHeaderComponent (val)
    -- upvalues: FFlagSduiOptionSelectorRowSkipLoadingImpressions (val), WaitForPropWrapper (val)
    -- upvalues: FFlagLuaAppUseFrameBoundsImpressions (val), FrameBoundsImpressionsTracker (val)
    -- upvalues: ScreenSizeImpressionsTracker (val), FFlagLuaAppRespectClipAncestorImpressions (val)
    -- upvalues: ScrollDetector (val)
    -- types: a1: table
    local v1
    local sduiContext = a1.sduiContext
    local appCompositionEnabled = FFlagLuaAppCompositionAlways
        or a1.appCompositionEnabled or sduiContext.appCompositionEnabled
    local items = a1.items or u84
    local u9 = #items
    local v2 = useTokens()
    local itemHeight = a1.itemHeight

    if not itemHeight then
        itemHeight = v2.Size.Size_800
    end

    local itemPadding = a1.itemPadding or v2.Padding.XSmall
    local v3, v4 = React.useState(nil)
    local v5 = {sideMargin = a1.pageSideMargin}
    local v6 = nil

    if not FFlagLuaAppCompositionAlways then
        if not FFlagLuaAppLayoutParamsInContext then
            v6 = useCollectionLayoutParams("Small", v3, false, v5)
        else
            local useCallback = React.useCallback
            local v7 = {sduiContext.getPageLayoutConfig}
            v6 = SignalsReact.useSignalState(
                (useCallback(
                    function(a1) -- Line: 132; upvalues: sduiContext (val)
                        return sduiContext.getPageLayoutConfig("Small")(a1)
                    end,
                    v7
                ))
            )
        end
    end

    local sideMargin = if a1.sideMargin == nil then
        if not appCompositionEnabled then v6.sideMargin else 0
    else
        a1.sideMargin
    local u104, u105 = useCollectionAnalyticsContext(a1.analyticsContext, findAnalyticsField("componentType", a1.analyticsContext.analyticsData or u84) or SduiBuilder.getComponentType(a1.componentConfig, sduiContext) or SduiComponentType.VariableItemWidthCarousel, u9, u9, sduiContext, a1.startRow, a1.componentConfig.__isClientBinding)
    local u109 = React.useRef({})
    local u113, u114 = React.useState({})
    local v8 = React.useRef(nil)
    local v9, v10 = useCollectionImpressionsSignal(a1.scrollViewPositionChangedSignal)
    local u128 = getImpressionsTag(a1.index, u105.current, sduiContext, a1.debugName)
    local u133 = React.useCallback(
        function(a1, a2) -- Line: 172; upvalues: u114 (val); types: a1: number, a2: userdata
            local X = a2.AbsoluteSize.X

            if X <= 0 then
                return
            end

            u114(function(a1_2) -- Line: 179; upvalues: a1 (val), X (val)
                if a1_2[a1] == X then
                    return a1_2
                end

                local v1 = table.clone(a1_2)
                v1[a1] = X

                return v1
            end)
        end,
        {}
    )
    local v11 = {u113}
    local v12 = React.useCallback(
        function(a1) -- Line: 190; upvalues: u113 (val); types: a1: number
            return u113[a1] or 0
        end,
        v11
    )
    local useCallback_4 = React.useCallback
    local v13 = {
        u9,
        sduiContext,
        u109,
        u105,
        a1.startRow,
        a1.impressionEventName,
        a1.skipItemImpressionsLog,
        u104,
        u128,
    }
    local v14 = useCallback_4(
        function(a1_2)
            -- Line: 195
            -- upvalues: u9 (val), u104 (val), SduiParseHelpers (upval), sduiContext (val), SduiErrors (upval)
            -- upvalues: u128 (val), reportUnifiedLoggingImpressions (upval), u109 (val), u105 (val), a1 (val)
            -- types: a1_2: table
            if u9 ~= 0 then
                reportUnifiedLoggingImpressions(sduiContext, a1_2, u109.current, u105.current, a1.startRow, a1.impressionEventName, a1.skipItemImpressionsLog)
                return
            end

            if a1_2 and #a1_2 > 0 then
                sduiContext.dependencies.logger.reportError(
                    SduiErrors.SduiErrorType.FailedToLogImpressions,
                    {
                        componentType = "VariableItemWidthCarousel",
                        name = u128,
                        message = ("Failed to log impressions. No configs. indexes: %* analytics: %*"):format(table.concat(a1_2, ","), if not u104 then nil else SduiParseHelpers.stringifyValue(u104.analyticsData)),
                    },
                    sduiContext.appPage
                )
            end
        end,
        v13
    )
    v11 = useScrollTelemetryCallback(v8, u105, sduiContext)
    local useCallback_5 = React.useCallback
    local v15 = {}
    local scrollViewPositionChangedSignal = a1.scrollViewPositionChangedSignal
    local verticalScrollingFrameRef = a1.verticalScrollingFrameRef
    local selectionOrderBase = a1.selectionOrderBase
    local itemTags = if not FFlagSduiOptionSelectorAnchorTag then nil else a1.itemTags
    v15[1] = sduiContext
    v15[2] = u104
    v15[3] = u128
    v15[4] = itemHeight
    v15[5] = u133
    v15[6] = scrollViewPositionChangedSignal
    v15[7] = verticalScrollingFrameRef
    v15[8] = selectionOrderBase
    v15[9] = itemTags
    v13 = useCallback_5(
        function(a1_2, a2)
            -- Line: 236
            -- upvalues: sduiContext (val), SduiErrors (upval), u128 (val), React (upval), findAnalyticsField (upval)
            -- upvalues: u84 (upval), SduiBuilder (upval), u109 (val), SduiCollectionAnalyticsBuilder (upval)
            -- upvalues: FFlagSduiErrorPaths (upval), getSduiComponentWrapper (upval), u104 (val), a1 (val)
            -- upvalues: SduiCollectionItem (upval), itemHeight (val), u133 (val)
            -- upvalues: FFlagSduiOptionSelectorAnchorTag (upval)
            -- types: a2: number
            if not a1_2 then
                sduiContext.dependencies.logger.reportError(
                    SduiErrors.SduiErrorType.NilItem,
                    {
                        componentType = "VariableItemWidthCarousel",
                        name = u128,
                        message = ("Nil item in VariableItemWidthCarousel.renderItem at index %*"):format(a2),
                    },
                    sduiContext.appPage
                )
                return React.createElement(React.Fragment)
            end

            local v1 = findAnalyticsField
            local analyticsData = a1_2.analyticsData or u84
            v1 = v1("componentType", analyticsData)
                or SduiBuilder.getComponentType(a1_2, sduiContext)

            if not v1 then
                sduiContext.dependencies.logger.reportError(
                    SduiErrors.SduiErrorType.NilComponentType,
                    {
                        componentType = "VariableItemWidthCarousel",
                        name = u128,
                        message = ("Nil componentType in VariableItemWidthCarousel.renderItem at index %*"):format(a2),
                    },
                    sduiContext.appPage
                )
                return React.createElement(React.Fragment)
            end

            local v2 = {itemPosition = a2, itemComponentType = v1, componentType = v1}
            u109.current[a2] = (SduiCollectionAnalyticsBuilder.buildAndValidateItemAnalyticsData(sduiContext, a1_2.analyticsData, nil, v2, v1, nil, if not FFlagSduiErrorPaths then nil else a1_2.errorContext))
            local v3 = getSduiComponentWrapper(a1_2)
            local v4 = React.createElement(
                v3,
                {
                    componentConfig = a1_2,
                    sduiContext = sduiContext,
                    parentAnalyticsContext = if not a1_2.__isClientBinding then u104 else nil,
                    extraLocalProps = {
                        index = a2,
                        scrollViewPositionChangedSignal = a1.scrollViewPositionChangedSignal,
                        verticalScrollingFrameRef = a1.verticalScrollingFrameRef,
                        selectionOrder = if not a1.selectionOrderBase then nil else a1.selectionOrderBase + a2,
                    },
                    debugName = ("%*_%*"):format(v1, a2),
                    localAnalyticsData = v2,
                }
            )
            local createElement_2 = React.createElement
            local v5 = SduiCollectionItem
            local v6 = {
                index = a2,
                impressionsTag = u128,
                automaticSize = Enum.AutomaticSize.X,
                size = UDim2.new(0, 0, 0, itemHeight),
                onItemSizeChanged = u133,
            }
            v6.tag = if not FFlagSduiOptionSelectorAnchorTag then
                nil
            else
                if not a1.itemTags then nil else a1.itemTags[a2]

            return createElement_2(
                v5,
                v6,
                {Item = v4}
            )
        end,
        v15
    )
    local createElement = React.createElement
    local Fragment = React.Fragment
    local v16 = {}
    local createElement_2 = React.createElement
    local v17 = {
        ref = v4,
        LayoutOrder = a1.layoutOrder,
        Position = a1.position,
        title = a1.title or "",
        subtitle = a1.subtitle,
        headerComponent = if not FFlagSduiOptionSelectorHeaderComponent then nil else a1.headerComponent,
        calculateItemWidth = v12,
        scrollButtonsEnabled = a1.scrollButtonsEnabled,
        scrollSpeed = a1.scrollSpeed,
        items = items,
        itemHeight = itemHeight,
        itemPadding = itemPadding,
        onCanvasPositionChanged = v10,
        renderItem = v13,
        scrollingFrameRef = v8,
        sideMargin = sideMargin,
    }
    v16.Carousel = createElement_2(VariableItemWidthCarousel, v17)

    if not FFlagSduiOptionSelectorRowSkipLoadingImpressions or not a1.disableImpressionsDetector then
        local createElement_3 = React.createElement
        v17 = {waitForProp = a1.startRow, maxUpdatesToDelay = a1.numUpdatesToDelayImpressions}
        local createElement_4 = React.createElement
        local v18 = if FFlagLuaAppUseFrameBoundsImpressions then
            FrameBoundsImpressionsTracker
        else
            if not a1.shouldUseFrameBoundsForImpressions then
                ScreenSizeImpressionsTracker
            else
                FrameBoundsImpressionsTracker
        local v19 = {parentRef = v8}
        local routeName = sduiContext.routeName or sduiContext.appPage
        v19.pageContext = routeName
        v19.impressionsTag = u128
        v19.scrollViewPositionChangedSignal = v9
        v19.sendImpressions = v14
        v19.dataUpdatedTimestamp = a1.sduiContext.dataUpdatedTimestamp
        v19.respectClipAncestors = if not FFlagLuaAppRespectClipAncestorImpressions then
            nil
        else
            a1.respectClipAncestors
        v17.wrappedComponent = createElement_4(v18, v19)
        v1 = createElement_3(WaitForPropWrapper, v17)
    else
        v1 = nil
    end

    v16.ImpressionDetector = v1
    v16.ScrollDetector = React.createElement(
        ScrollDetector,
        {scrollingFrameRef = v8, sendScrollEvent = v11}
    )

    return createElement(Fragment, nil, v16)
end)