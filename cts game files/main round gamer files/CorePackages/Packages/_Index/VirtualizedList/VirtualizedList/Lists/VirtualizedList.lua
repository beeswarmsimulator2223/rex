-- Script path: game:GetService("CorePackages").Packages._Index.VirtualizedList.VirtualizedList.Lists.VirtualizedList
-- Decompile time: 124.67 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local SafeFlags = require(Parent.SafeFlags)
local Array = LuauPolyfill.Array
local Boolean = LuauPolyfill.Boolean
local Map = LuauPolyfill.Map
local Object = LuauPolyfill.Object
local Set = LuauPolyfill.Set
local console = LuauPolyfill.console
local u19 = SafeFlags.createGetFFlag("VirtualizedListStableCells")()

local function isIndexTruthy(a1) -- Line: 36; types: a1: number?
    local v1 = false

    if a1 ~= nil then
        v1 = a1 ~= 1
    end

    return v1
end

local Batchinator = require(Parent_2.Interaction.Batchinator)
local FillRateHelper = require(script.Parent.FillRateHelper)
local u30 = {}

function u30.findNodeHandle(a1) -- Line: 47
    warn("ReactNative.findNodeHandle is not implemented")
end

local ScrollView = require(Parent_2.Components.ScrollView.ScrollView)
local StyleSheet = require(Parent_2.StyleSheet.StyleSheet)
local View = require(Parent_2.Components.View.View)
local ViewabilityHelper = require(script.Parent.ViewabilityHelper)

local function u52(...) -- Line: 65
    return {}
end

local infoLog = require(Parent_2.Utilities.infoLog)
local invariant = require(Parent_2.jsUtils.invariant)
local VirtualizeUtils = require(script.Parent.VirtualizeUtils)
local keyExtractor = VirtualizeUtils.keyExtractor
local computeWindowedRenderLimits = VirtualizeUtils.computeWindowedRenderLimits
local React = require(Parent.React)

require(Parent_2.Components.ScrollView.ScrollView)

local VirtualizedListContext_2 = require(script.Parent.VirtualizedListContext)
local VirtualizedListCellContextProvider = VirtualizedListContext_2.VirtualizedListCellContextProvider
local VirtualizedListContext = VirtualizedListContext_2.VirtualizedListContext
local VirtualizedListContextProvider = VirtualizedListContext_2.VirtualizedListContextProvider
local describeNestedLists = nil
local u85 = nil
local u86 = nil

local function RefreshControl(a1) -- Line: 105; upvalues: React (val)
    return React.createElement(
        "Frame",
        {Name = "RCTRefreshControl"},
        a1.children
    )
end

local u88 = false
local u89 = ""

local function horizontalOrDefault(a1) -- Line: 411; types: a1: boolean?
    if a1 == nil then
        return false
    end

    return a1
end

local function initialNumToRenderOrDefault(a1) -- Line: 416; types: a1: number?
    if a1 == nil then
        return 10
    end

    return a1
end

local function maxToRenderPerBatchOrDefault(a1) -- Line: 421; types: a1: number?
    if a1 == nil then
        return 10
    end

    return a1
end

local function onEndReachedThresholdOrDefault(a1) -- Line: 426; types: a1: number?
    if a1 == nil then
        return 2
    end

    return a1
end

local function scrollEventThrottleOrDefault(a1) -- Line: 431; types: a1: number?
    if a1 == nil then
        return 50
    end

    return a1
end

local function windowSizeOrDefault(a1) -- Line: 436; types: a1: number?
    if a1 == nil then
        return 21
    end

    return a1
end

local function compareItemDataOrDefault(a1) -- Line: 447; types: a1: function?
    if a1 == nil then
        return function(a1, a2) -- Line: 449
            return a1 == a2
        end
    end

    return a1
end

local v1 = React.PureComponent:extend("VirtualizedList")
v1.contextType = VirtualizedListContext

function v1.init(a1, a2)
    -- Line: 676
    -- upvalues: Map (val), invariant (val), FillRateHelper (val), Boolean (val), computeWindowedRenderLimits (val)
    -- upvalues: Batchinator (val), Array (val), ViewabilityHelper (val), Object (val), Set (val), console (val)
    -- upvalues: describeNestedLists (ref), React (val), View (val), ScrollView (val), RefreshControl (ref), u19 (val)
    -- upvalues: infoLog (val)
    a1.props = a2
    a1._viewabilityTuples = {}
    a1._averageCellLength = 0
    a1._cellKeysToChildListKeys = Map.new()
    a1._cellRefs = {}
    a1._cellLayoutHandlers = {}
    a1._cellRefHandlers = {}
    a1._frames = {}
    a1._footerLength = 0
    a1._hasDoneInitialScroll = false
    a1._hasInteracted = false
    a1._hasMore = false
    a1._hasWarned = {}
    a1._headerLength = 0
    a1._hiPriInProgress = false
    a1._highestMeasuredFrameIndex = 1
    a1._indicesToKeys = Map.new()
    a1._nestedChildLists = Map.new()
    a1._offsetFromParentVirtualizedList = 0
    a1._prevParentOffset = 0
    a1._scrollMetrics = {
        contentLength = 0,
        dOffset = 0,
        dt = 10,
        offset = 0,
        timestamp = 0,
        velocity = 0,
        visibleLength = 0,
    }
    a1._scrollRef = nil
    a1._sentEndForContentLength = 0
    a1._totalCellLength = 0
    a1._totalCellsMeasured = 0
    a1._canvasPosition = Vector2.new(0, 0)
    a1._canvasSize = UDim2.new(0, 0, 0, 0)
    a1._invertedCanvasLength = if not a1.props.getItemLayout then
        a1.props.invertedCanvasLength or 1000
    else
        0

    function a1._getFrameMetrics(a1_2) -- Line: 720; upvalues: a1 (val), invariant (upval); types: a1_2: number
        local data = a1.props.data
        local getItem = a1.props.getItem
        local getItemCount = a1.props.getItemCount
        local getItemLayout = a1.props.getItemLayout

        invariant(a1_2 <= getItemCount(data), "Tried to get frame for out of range index " .. tostring(a1_2))

        local v1 = getItem(data, a1_2)
        local v2 = if v1 == nil then v1 else a1._frames[a1:_keyExtractor(v1, a1_2)]

        if not v2 then
            if getItemLayout then
                v2 = getItemLayout(data, a1_2)
            end
        elseif v2.index ~= a1_2 and getItemLayout then
            v2 = getItemLayout(data, a1_2)
        end

        return v2
    end

    local v1 = invariant
    local windowSize = a2.windowSize

    v1(0 < (if windowSize ~= nil then windowSize else 21), "VirtualizedList: The windowSize prop must be present and set to a value greater than 0.")

    a1._fillRateHelper = FillRateHelper.new(a1._getFrameMetrics)

    function a1._updateCellsToRender()
        -- Line: 758
        -- upvalues: a1 (val), Boolean (upval), computeWindowedRenderLimits (upval)
        local data = a1.props.data
        local getItemCount = a1.props.getItemCount
        local onEndReachedThreshold = a1.props.onEndReachedThreshold
        local u10 = if onEndReachedThreshold ~= nil then onEndReachedThreshold else 2
        local u14 = a1:_isVirtualizationDisabled()

        a1:_updateViewableItems(data)

        if not Boolean.toJSBoolean(data) then
            return
        end

        a1:setState(function(a1_2)
            -- Line: 767
            -- upvalues: a1 (upval), u14 (val), Boolean (upval), computeWindowedRenderLimits (upval), u10 (val)
            -- upvalues: getItemCount (val), data (val)
            local v1
            local v2 = nil
            local contentLength = a1._scrollMetrics.contentLength
            local offset = a1._scrollMetrics.offset
            local visibleLength = a1._scrollMetrics.visibleLength

            if u14 then
                local v3

                if not (contentLength - visibleLength - offset < u10 * visibleLength) then
                    v3 = 0
                else
                    local maxToRenderPerBatch_2 = a1.props.maxToRenderPerBatch
                    v3 = if maxToRenderPerBatch_2 ~= nil then maxToRenderPerBatch_2 else 10
                end

                v2 = {
                    first = 1,
                    last = math.min(a1_2.last + v3, (getItemCount(data))),
                }
            elseif visibleLength > 0 and contentLength > 0 then
                local initialScrollIndex = a1.props.initialScrollIndex
                local v4 = false

                if initialScrollIndex ~= nil then
                    v4 = initialScrollIndex ~= 1
                end

                if not v4 or Boolean.toJSBoolean(a1._scrollMetrics.offset) then
                    v4 = computeWindowedRenderLimits
                    local data_2 = a1.props.data
                    local getItemCount_2 = a1.props.getItemCount
                    local maxToRenderPerBatch = a1.props.maxToRenderPerBatch
                    local windowSize = a1.props.windowSize
                    v1 = if windowSize ~= nil then windowSize else 21
                    v2 = v4(data_2, getItemCount_2, if maxToRenderPerBatch ~= nil then maxToRenderPerBatch else 10, v1, a1_2, a1._getFrameMetricsApprox, a1._scrollMetrics)
                end
            end

            if v2 ~= nil and 0 < a1._nestedChildLists.size then
                local v5, v6, v7
                local v8 = v2.first

                while v8 <= v2.last do
                    v7 = a1._indicesToKeys:get(v8)
                    v1 = if not Boolean.toJSBoolean(v7) then
                        v7
                    else
                        a1._cellKeysToChildListKeys:get(v7)

                    if Boolean.toJSBoolean(v1) then
                        v5 = false

                        for i, v in ipairs(v1) do
                            v6 = a1._nestedChildLists:get(v)

                            if v6 and v6.ref and v6.ref:hasMore() then
                                v5 = true
                                break
                            end
                        end

                        if v5 then
                            v2.last = v8
                            break
                        end

                        v8 = v8 + 1
                    end
                end
            end

            if v2 ~= nil and v2.first == a1_2.first and v2.last == a1_2.last then
                v2 = nil
            end

            return v2
        end)
    end

    a1._updateCellsToRenderBatcher = Batchinator.new(a1._updateCellsToRender, if a1.props.updateCellsBatchingPeriod ~= nil then a1.props.updateCellsBatchingPeriod else 50)

    if not a1.props.viewabilityConfigCallbackPairs then
        local onViewableItemsChanged = a1.props.onViewableItemsChanged
        local viewabilityConfig = a1.props.viewabilityConfig

        if onViewableItemsChanged then
            table.insert(
                a1._viewabilityTuples,
                {
                    viewabilityHelper = ViewabilityHelper.new(viewabilityConfig),
                    onViewableItemsChanged = onViewableItemsChanged,
                }
            )
        end
    else
        a1._viewabilityTuples = Array.map(
            a1.props.viewabilityConfigCallbackPairs,
            function(a1) -- Line: 850; upvalues: ViewabilityHelper (upval)
                return {
                    viewabilityHelper = ViewabilityHelper.new(a1.viewabilityConfig),
                    onViewableItemsChanged = a1.onViewableItemsChanged,
                }
            end
        )
    end

    v1 = {scrollPositionDelta = 0}
    local initialScrollIndex = a1.props.initialScrollIndex
    local v2 = false

    if initialScrollIndex ~= nil then
        v2 = initialScrollIndex ~= 1
    end

    v1.first = if not v2 then 1 else a1.props.initialScrollIndex
    local v3 = a1.props.getItemCount(a1.props.data) + 1
    local initialScrollIndex_3 = a1.props.initialScrollIndex
    local v4 = false

    if initialScrollIndex_3 ~= nil then
        v4 = initialScrollIndex_3 ~= 1
    end

    local initialScrollIndex_4 = if not v4 then 1 else a1.props.initialScrollIndex
    local initialNumToRender = a1.props.initialNumToRender
    v1.last = math.min(v3, initialScrollIndex_4 + (if initialNumToRender ~= nil then initialNumToRender else 10))
        - 1
    local None = if not a1.props.data then
        Object.None
    else
        if not (0 < (a1.props.getItemCount(a1.props.data))) then
            Object.None
        else
            a1.props.getItem(a1.props.data, 1)
    v1.firstItemTracked = None

    if a1:_isNestedWithSameOrientation() then
        local v5 = a1.context.getNestedChildState(a1:_getListKey())

        if Boolean.toJSBoolean(v5) then
            v1 = v5
            a1.state = v5
            a1._frames = v5.frames
        end
    end

    a1.state = v1

    function a1._getScrollMetrics() -- Line: 891; upvalues: a1 (val)
        return a1._scrollMetrics
    end

    function a1._getOutermostParentListRef() -- Line: 895; upvalues: a1 (val)
        if a1:_isNestedWithSameOrientation() then
            return a1.context.getOutermostParentListRef()
        end

        return a1
    end

    function a1._getNestedChildState(a1_2) -- Line: 903; upvalues: a1 (val); types: a1_2: string
        local v1 = a1._nestedChildLists:get(a1_2)

        if v1 then
            return v1.state
        end

        return v1
    end

    function a1._registerAsNestedChild(a1_2)
        -- Line: 908
        -- upvalues: a1 (val), Set (upval), console (upval), describeNestedLists (upval), Object (upval)
        -- upvalues: Boolean (upval)
        -- types: a1_2: table
        local v1 = a1._cellKeysToChildListKeys:get(a1_2.cellKey) or Set.new()
        v1:add(a1_2.key)
        a1._cellKeysToChildListKeys:set(a1_2.cellKey, v1)

        local v2 = a1._nestedChildLists:get(a1_2.key)

        if v2 and v2.ref ~= nil then
            console.error(
                "A VirtualizedList contains a cell which itself contains "
                    .. "more than one VirtualizedList of the same orientation as the parent "
                        .. "list. You must pass a unique listKey prop to each sibling list.\n\n"
                            .. describeNestedLists(
                                Object.assign(
                                    {},
                                    a1_2,
                                    {
                                        horizontal = Boolean.toJSBoolean(a1_2.ref.props.horizontal),
                                    }
                                )
                            )
            )
        end

        a1._nestedChildLists:set(
            a1_2.key,
            {ref = a1_2.ref}
        )

        if a1._hasInteracted then
            a1_2.ref:recordInteraction()
        end

        return nil
    end

    function a1._unregisterAsNestedChild(a1_2) -- Line: 940; upvalues: a1 (val); types: a1_2: table
        a1._nestedChildLists:set(
            a1_2.key,
            {state = a1_2.state}
        )
    end

    function a1._onUpdateSeparators(a1_2, a2) -- Line: 947; upvalues: Array (upval), a1 (val), Boolean (upval)
        Array.forEach(
            a1_2,
            function(a1_2) -- Line: 948; upvalues: a1 (upval), Boolean (upval), a2 (val)
                local v1 = false

                if a1_2 ~= nil then
                    v1 = a1._cellRefs[tostring(a1_2)]
                end

                if Boolean.toJSBoolean(v1) then
                    return v1:updateSeparatorProps(a2)
                end
            end
        )
    end

    function a1._getSpacerKey(a1) -- Line: 956; types: a1: boolean
        if a1 then
            return "height"
        end

        return "width"
    end

    function a1._captureScrollRef(a1_2) -- Line: 960; upvalues: a1 (val)
        a1._scrollRef = a1_2
    end

    function a1._defaultRenderScrollComponent(a1_2)
        -- Line: 964
        -- upvalues: a1 (val), React (upval), View (upval), invariant (upval), ScrollView (upval), Object (upval)
        -- upvalues: RefreshControl (upval)
        local onRefresh = a1_2.onRefresh

        if a1:_isNestedWithSameOrientation() then
            return React.createElement(View, a1_2)
        end

        if not onRefresh then
            return React.createElement(ScrollView, a1_2)
        end

        local v1 = invariant
        local v2 = if a1_2.refreshing ~= nil then
            (tostring(a1_2.refreshing)) .. "`"
        else
            "undefined"

        v1(typeof(a1_2.refreshing) == "boolean", "`refreshing` prop must be set as a boolean in order to use `onRefresh`, but got `" .. v2)

        local createElement = React.createElement
        local v3 = ScrollView
        local assign = Object.assign
        local v4 = table.clone(a1_2)
        v2 = {}
        local refreshControl = if a1_2.refreshControl ~= nil then
            a1_2.refreshControl
        else
            React.createElement(
                RefreshControl,
                {
                    refreshing = a1_2.refreshing,
                    onRefresh = onRefresh,
                    progressViewOffset = a1_2.progressViewOffset,
                }
            )
        v2.refreshControl = refreshControl

        return createElement(v3, assign(v4, v2))
    end

    function a1._onCellUnmount(a1_2)
        -- Line: 994
        -- upvalues: a1 (val), Object (upval), u19 (upval)
        -- types: a1_2: string
        local v1 = a1._frames[a1_2]

        if v1 ~= nil then
            a1._frames[a1_2] = (Object.assign(
                {},
                v1,
                {inLayout = false}
            ))
        end

        if u19 then
            a1._cellLayoutHandlers[a1_2] = nil
            a1._cellRefHandlers[a1_2] = nil
        end
    end

    function a1._onLayout(a1_2) -- Line: 1005; upvalues: a1 (val)
        if not a1:_isNestedWithSameOrientation() then
            a1._scrollMetrics.visibleLength = a1:_selectLength({width = a1_2.AbsoluteSize.X, height = a1_2.AbsoluteSize.Y})
        else
            a1:measureLayoutRelativeToContainingList()
        end

        if a1.props.onLayout then
            a1.props.onLayout(a1_2)
        end

        a1:_scheduleCellsToRenderUpdate()
        a1:_maybeCallOnEndReached()
    end

    function a1._onLayoutEmpty(a1_2) -- Line: 1023; upvalues: a1 (val)
        if a1.props.onLayout then
            a1.props.onLayout(a1_2)
        end
    end

    function a1._onLayoutFooter(a1_2) -- Line: 1029; upvalues: a1 (val)
        a1:_triggerRemeasureForChildListsInCell((a1:_getFooterCellKey()))

        a1._footerLength = a1:_selectLength({height = a1_2.AbsoluteSize.Y, width = a1_2.AbsoluteSize.X})
    end

    function a1._onLayoutHeader(a1_2) -- Line: 1037; upvalues: a1 (val)
        a1._headerLength = a1:_selectLength({height = a1_2.AbsoluteSize.Y, width = a1_2.AbsoluteSize.X})
    end

    function a1._onContentSizeChange(a1_2, a2) -- Line: 1044; upvalues: a1 (val); types: a1_2: number, a2: number
        if not (a1_2 > 0)
            or not (a2 > 0)
            or a1.props.initialScrollIndex == nil
            or not (1 < a1.props.initialScrollIndex) then
            if a1.props.inverted
                and a1_2 > 0
                and a2 > 0
                and not a1._hasDoneInitialScroll then
                a1._hasDoneInitialScroll = true
                task.defer(function() -- Line: 1059; upvalues: a1 (upval)
                    while a1:getScrollRef() == nil do
                        task.wait()
                    end

                    if a1.props.contentOffset == nil then
                        local current = a1:getScrollRef()._nativeRef.current

                        if a1.props.horizontal then
                            current.CanvasPosition = Vector2.new(current.AbsoluteCanvasSize.X, current.CanvasPosition.Y)
                            return
                        end

                        current.CanvasPosition = Vector2.new(current.CanvasPosition.X, current.AbsoluteCanvasSize.Y)
                    end
                end)
            end
        elseif not a1._hasDoneInitialScroll then
            if a1.props.contentOffset == nil then
                a1:scrollToIndex({animated = false, index = a1.props.initialScrollIndex})
            end

            a1._hasDoneInitialScroll = true
        elseif a1.props.inverted and a1_2 > 0 and a2 > 0 and not a1._hasDoneInitialScroll then
            a1._hasDoneInitialScroll = true
            task.defer(function() -- Line: 1059; upvalues: a1 (upval)
                while a1:getScrollRef() == nil do
                    task.wait()
                end

                if a1.props.contentOffset == nil then
                    local current = a1:getScrollRef()._nativeRef.current

                    if a1.props.horizontal then
                        current.CanvasPosition = Vector2.new(current.AbsoluteCanvasSize.X, current.CanvasPosition.Y)
                        return
                    end

                    current.CanvasPosition = Vector2.new(current.CanvasPosition.X, current.AbsoluteCanvasSize.Y)
                end
            end)
        end

        if a1.props.onContentSizeChange then
            a1.props.onContentSizeChange(a1_2, a2)
        end

        a1._scrollMetrics.contentLength = a1:_selectLength({height = a2, width = a1_2})
        a1:_scheduleCellsToRenderUpdate()
        a1:_maybeCallOnEndReached()
    end

    function a1._convertParentScrollMetrics(a1_2) -- Line: 1087; upvalues: a1 (val); types: a1_2: table
        local v1 = a1_2.offset - a1._offsetFromParentVirtualizedList
        return {
            visibleLength = a1_2.visibleLength,
            contentLength = a1._scrollMetrics.contentLength,
            offset = v1,
            dOffset = v1 - a1._scrollMetrics.offset,
        }
    end

    function a1._onScroll(a1_2) -- Line: 1106; upvalues: a1 (val), Boolean (upval), infoLog (upval)
        local v1
        a1._nestedChildLists:forEach(function(a1) -- Line: 1107; upvalues: a1_2 (val)
            if a1.ref then
                a1.ref._onScroll(a1_2)
            end
        end)

        if a1.props.onScroll then
            a1.props.onScroll(a1_2)
        end

        local v2 = os.clock()
        local v3 = a1_2:GetChildren()[1]
        local visibleLength = a1:_selectLength({height = a1_2.AbsoluteSize.Y, width = a1_2.AbsoluteSize.X})
        local contentLength = a1:_selectLength({height = v3.AbsoluteSize.Y, width = v3.AbsoluteSize.X})
        local offset = if not a1.props.inverted then
            a1:_selectOffset({x = a1_2.CanvasPosition.X, y = a1_2.CanvasPosition.Y})
        else
            a1:_selectOffset({
                x = a1_2.AbsoluteCanvasSize.X - a1_2.CanvasPosition.X - visibleLength,
                y = a1_2.AbsoluteCanvasSize.Y - a1_2.CanvasPosition.Y - visibleLength,
            })
        local dOffset = offset - a1._scrollMetrics.offset

        if a1:_isNestedWithSameOrientation() then
            if a1._scrollMetrics.contentLength == 0 then
                return
            end

            v1 = a1._convertParentScrollMetrics({visibleLength, offset})
            visibleLength = v1.visibleLength
            contentLength = v1.contentLength
            offset = v1.offset
            dOffset = v1.dOffset
        end

        local v4 = dOffset
            / (if not Boolean.toJSBoolean(a1._scrollMetrics.timestamp) then
                1
            else
                math.max(1, (v2 - a1._scrollMetrics.timestamp) * 1000))

        if v1 > 500
            and 500 < a1._scrollMetrics.dt
            and 5 * visibleLength < contentLength
            and not a1._hasWarned.perf then
            infoLog(
                "VirtualizedList: You have a large list that is slow to update - make sure your renderItem function renders components that follow React performance best practices like PureComponent, shouldComponentUpdate, etc.",
                {dt = v1, prevDt = a1._scrollMetrics.dt, contentLength = contentLength}
            )

            a1._hasWarned.perf = true
        end

        a1._scrollMetrics = {
            contentLength = contentLength,
            dt = v1,
            dOffset = dOffset,
            offset = offset,
            timestamp = v2,
            velocity = v4,
            visibleLength = visibleLength,
        }
        local scrollPositionDelta = a1.state.scrollPositionDelta

        if scrollPositionDelta > 0 then
            a1:setState(function(a1) -- Line: 1175; upvalues: scrollPositionDelta (val); types: a1: table
                return {
                    scrollPositionDelta = 0,
                    first = a1.first + scrollPositionDelta,
                    last = a1.last + scrollPositionDelta,
                }
            end)
        end

        a1:_updateViewableItems(a1.props.data)

        if not a1.props then
            return
        end

        a1:_maybeCallOnEndReached()

        if v4 ~= 0 then
            a1._fillRateHelper:activate()
        end

        a1:_computeBlankness()
        a1:_scheduleCellsToRenderUpdate()
    end

    function a1._onScrollBeginDrag(a1_2) -- Line: 1195; upvalues: a1 (val), Array (upval)
        a1._nestedChildLists:forEach(function(a1) -- Line: 1196; upvalues: a1_2 (val)
            if a1.ref then
                a1.ref._onScrollBeginDrag(a1_2)
            end
        end)

        Array.forEach(
            a1._viewabilityTuples,
            function(a1) -- Line: 1201
                a1.viewabilityHelper:recordInteraction()
            end
        )

        a1._hasInteracted = true

        if a1.props.onScrollBeginDrag then
            a1.props.onScrollBeginDrag(a1_2)
        end
    end

    function a1._onScrollEndDrag(a1_2) -- Line: 1210; upvalues: a1 (val), Boolean (upval)
        a1._nestedChildLists:forEach(function(a1) -- Line: 1211; upvalues: a1_2 (val)
            if a1.ref then
                a1.ref._onScrollEndDrag(a1_2)
            end
        end)

        if Boolean.toJSBoolean(nil) then
            a1._scrollMetrics.velocity = a1:_selectOffset(nil)
        end

        a1:_computeBlankness()

        if a1.props.onScrollEndDrag then
            a1.props.onScrollEndDrag(a1_2)
        end
    end

    function a1._onMomentumScrollBegin(a1_2) -- Line: 1229; upvalues: a1 (val)
        a1._nestedChildLists:forEach(function(a1) -- Line: 1230; upvalues: a1_2 (val)
            if a1.ref then
                a1.ref._onMomentumScrollBegin(a1_2)
            end
        end)

        if a1.props.onMomentumScrollBegin then
            a1.props.onMomentumScrollBegin(a1_2)
        end
    end

    function a1._onMomentumScrollEnd(a1_2) -- Line: 1240; upvalues: a1 (val)
        a1._nestedChildLists:forEach(function(a1) -- Line: 1241; upvalues: a1_2 (val)
            if a1.ref then
                a1.ref._onMomentumScrollEnd(a1_2)
            end
        end)

        a1._scrollMetrics.velocity = 0
        a1:_computeBlankness()

        if a1.props.onMomentumScrollEnd then
            a1.props.onMomentumScrollEnd(a1_2)
        end
    end

    function a1._createViewToken(a1_2, a2) -- Line: 1253; upvalues: a1 (val); types: a1_2: number, a2: boolean
        local v1 = a1.props.getItem(a1.props.data, a1_2)
        return {index = a1_2, item = v1, key = a1:_keyExtractor(v1, a1_2), isViewable = a2}
    end

    function a1._getFrameMetricsApprox(a1_2)
        -- Line: 1268
        -- upvalues: a1 (val), invariant (upval)
        -- types: a1_2: number
        local v1 = a1._getFrameMetrics(a1_2)

        if v1 ~= nil and v1.index == a1_2 then
            return v1
        end

        local getItemLayout = a1.props.getItemLayout
        invariant(not getItemLayout, "Should not have to estimate frames when a measurement metrics function is provided")

        return {length = a1._averageCellLength, offset = a1._averageCellLength * (a1_2 - 1)}
    end
end

function v1.scrollToEnd(a1, a2) -- Line: 1289; upvalues: console (val); types: a1: table, a2: table?
    local animated = if a2 == nil then true else a2.animated
    local v1 = a1._getFrameMetricsApprox((a1.props.getItemCount(a1.props.data)))
    local v2 = if not a1.props.inverted then
        math.max(0, v1.offset + v1.length + a1._footerLength - a1._scrollMetrics.visibleLength)
    else
        0

    if a1._scrollRef == nil then
        return
    end

    if a1._scrollRef.scrollTo == nil then
        console.warn("No scrollTo method provided. This may be because you have two nested VirtualizedLists with the same orientation, or because you are using a custom component that does not implement scrollTo.")
        return
    end

    local scrollTo = a1._scrollRef.scrollTo
    local horizontal = a1.props.horizontal

    scrollTo(
        if not (if horizontal ~= nil then horizontal else false) then
            {y = v2, animated = animated}
        else
            {x = v2, animated = animated}
    )
end

function v1:scrollToIndex(a2)
    -- Line: 1319
    -- upvalues: invariant (val), Boolean (val), console (val)
    -- types: self: table, a2: table
    local current, v1
    local data = self.props.data
    local horizontal = self.props.horizontal
    local getItemCount = self.props.getItemCount
    local getItemLayout = self.props.getItemLayout
    local onScrollToIndexFailed = self.props.onScrollToIndexFailed
    local animated = a2.animated
    local index = a2.index
    local viewOffset = a2.viewOffset
    local viewPosition = a2.viewPosition

    invariant(index >= 1, ("scrollToIndex out of range: requested index %d but minimum is 1"):format(index))

    local v2 = getItemCount(data)
    invariant(1 <= (getItemCount(data)), ("scrollToIndex out of range: item length %d but minimum is 1"):format(v2))

    local v3 = getItemCount(data)
    invariant(index <= getItemCount(data), ("scrollToIndex out of range: requested index %d is out of 1 to %d"):format(index, v3))

    if not getItemLayout and self._highestMeasuredFrameIndex < index then
        invariant(Boolean.toJSBoolean(onScrollToIndexFailed), "scrollToIndex should be used in conjunction with getItemLayout or onScrollToIndexFailed, otherwise there is no way to know the location of offscreen indices or handle failures.")

        onScrollToIndexFailed({
            averageItemLength = self._averageCellLength,
            highestMeasuredFrameIndex = self._highestMeasuredFrameIndex,
            index = index,
        })

        return
    end

    if (if not self:getScrollRef() then nil else self:getScrollRef()._nativeRef.current) == nil then
        return
    end

    local AbsoluteCanvasSize = current.AbsoluteCanvasSize
    local AbsoluteSize = current.AbsoluteSize
    local v4 = self._getFrameMetricsApprox(index)

    if not self.props.inverted then
        local offset = v4.offset
        v1 = offset
            - (Boolean.toJSBoolean(viewPosition) and viewPosition or 0)
                * (self._scrollMetrics.visibleLength - v4.length)
    else
        local X = if not horizontal then AbsoluteCanvasSize.Y else AbsoluteCanvasSize.X
        local X_2 = if not horizontal then AbsoluteSize.Y else AbsoluteSize.X
        local v5 = X - X_2 - v4.offset
        v1 = v5
            - (Boolean.toJSBoolean(viewPosition) and viewPosition or 0)
                * (self._scrollMetrics.visibleLength - v4.length)
    end

    v3 = math.max(0, v1)
    v2 = v3 - (Boolean.toJSBoolean(viewOffset) and viewOffset or 0)

    if self._scrollRef == nil then
        return
    end

    if self._scrollRef.scrollTo == nil then
        console.warn("No scrollTo method provided. This may be because you have two nested VirtualizedLists with the same orientation, or because you are using a custom component that does not implement scrollTo.")
        return
    end

    self._scrollRef.scrollTo(
        if not horizontal then {y = v2, animated = animated} else {x = v2, animated = animated}
    )
end

function v1.scrollToItem(a1, a2) -- Line: 1402; upvalues: Object (val); types: a1: table, a2: table
    local item = a2.item
    local data = a1.props.data
    local getItem = a1.props.getItem
    local v1 = a1.props.getItemCount(data)
    local v2 = 1

    while v2 <= v1 do
        if getItem(data, v2) == item then
            a1:scrollToIndex(
                (Object.assign(
                    {},
                    a2,
                    {index = v2}
                ))
            )
            return
        end

        v2 = v2 + 1
    end
end

function v1.scrollToOffset(a1, a2) -- Line: 1431; upvalues: console (val); types: a1: table, a2: table
    if (if not a1:getScrollRef() then nil else a1:getScrollRef()._nativeRef.current) == nil then
        return
    end

    local animated = a2.animated
    local offset = a2.offset

    if a1._scrollRef == nil then
        return
    end

    if a1.props.inverted then
        local current
        local AbsoluteCanvasSize = current.AbsoluteCanvasSize
        local AbsoluteSize = current.AbsoluteSize
        local X = if not a1.props.horizontal then
            AbsoluteCanvasSize.Y
        else
            AbsoluteCanvasSize.X
        local v1 = X - offset
        local X_2 = if not a1.props.horizontal then AbsoluteSize.Y else AbsoluteSize.X
        offset = v1 - X_2
    end

    if a1._scrollRef.scrollTo == nil then
        console.warn("No scrollTo method provided. This may be because you have two nested VirtualizedLists with the same orientation, or because you are using a custom component that does not implement scrollTo.")
        return
    end

    local scrollTo = a1._scrollRef.scrollTo
    local horizontal = a1.props.horizontal

    scrollTo(
        if not (if horizontal ~= nil then horizontal else false) then
            {y = offset, animated = animated}
        else
            {x = offset, animated = animated}
    )
end

function v1:recordInteraction() -- Line: 1477; upvalues: Array (val)
    self._nestedChildLists:forEach(function(a1) -- Line: 1478
        if a1.ref then
            a1.ref:recordInteraction()
        end
    end)

    Array.forEach(
        self._viewabilityTuples,
        function(a1) -- Line: 1483
            a1.viewabilityHelper:recordInteraction()
        end
    )

    self:_updateViewableItems(self.props.data)
end

function v1:flashScrollIndicators() -- Line: 1489
    if self._scrollRef == nil then
        return
    end

    self._scrollRef:flashScrollIndicators()
end

function v1:getScrollResponder() -- Line: 1502
    if self._scrollRef and self._scrollRef.getScrollResponder then
        return self._scrollRef:getScrollResponder()
    end

    return nil
end

function v1:getScrollableNode() -- Line: 1510; upvalues: u30 (val)
    if self._scrollRef and self._scrollRef.getScrollableNode then
        return self._scrollRef:getScrollableNode()
    end

    return u30.findNodeHandle(self._scrollRef)
end

function v1:getScrollRef() -- Line: 1518
    if self._scrollRef and self._scrollRef.getScrollRef then
        return self._scrollRef:getScrollRef()
    end

    return self._scrollRef
end

function v1:setNativeProps(a2) -- Line: 1526
    if self._scrollRef then
        self._scrollRef:setNativeProps(a2)
    end
end

function v1:_getCellKey() -- Line: 1532
    if self.context and self.context.cellKey then
        return self.context.cellKey
    end

    return "rootList"
end

function v1:_getListKey() -- Line: 1536; upvalues: Boolean (val)
    if Boolean.toJSBoolean(self.props.listKey) then
        return self.props.listKey
    end

    return (self:_getCellKey())
end

function v1:_getDebugInfo() -- Line: 1540
    local v1 = {listKey = self:_getListKey(), cellKey = self:_getCellKey()}
    local horizontal = self.props.horizontal
    v1.horizontal = if horizontal ~= nil then horizontal else false
    v1.parent = if not self.context then nil else self.context.debugInfo

    return v1
end

function v1:hasMore() -- Line: 1549
    return self._hasMore
end

function v1.componentDidMount(a1) -- Line: 1553
    if a1:_isNestedWithSameOrientation() then
        a1.context.registerAsNestedChild({
            cellKey = a1:_getCellKey(),
            key = a1:_getListKey(),
            ref = a1,
            parentDebugInfo = a1.context.debugInfo,
        })
    end
end

function v1.componentWillUnmount(a1) -- Line: 1568; upvalues: Array (val)
    if a1:_isNestedWithSameOrientation() then
        a1.context.unregisterAsNestedChild({
            key = a1:_getListKey(),
            state = {
                first = a1.state.first,
                last = a1.state.last,
                frames = a1._frames,
            },
        })
    end

    a1:_updateViewableItems(nil)
    a1._updateCellsToRenderBatcher:dispose({abort = true})

    Array.forEach(
        a1._viewabilityTuples,
        function(a1) -- Line: 1577
            a1.viewabilityHelper:dispose()
        end
    )

    a1._fillRateHelper:deactivateAndFlush()
end

function v1.getDerivedStateFromProps(a1, a2) -- Line: 1583; upvalues: console (val), Object (val); types: a2: table
    local data = a1.data
    local getItemCount = a1.getItemCount
    local maintainVisibleContentPosition = a1.maintainVisibleContentPosition
    local firstItemTracked = a2.firstItemTracked
    local scrollPositionDelta = a2.scrollPositionDelta
    local compareItemData = a1.compareItemData
    local u9 = if compareItemData ~= nil then
        compareItemData
    else
        function(a1, a2) -- Line: 449
            return a1 == a2
        end
    local v1 = if not data then
        nil
    else
        if not (0 < (getItemCount(data))) then nil else a1.getItem(data, 1)

    local function findItem(a1, a2) -- Line: 1590; upvalues: u9 (val)
        local v1 = nil
        local v2 = #a1

        for i = 1, v2 do
            if u9(a1[i], a2) then
                v1 = i
                break
            end
        end

        if v1 == nil then
            return 1
        end

        return v1
    end

    if maintainVisibleContentPosition
        and scrollPositionDelta == 0
        and firstItemTracked ~= nil
        and v1 ~= nil then
        scrollPositionDelta = if not u9(firstItemTracked, v1) then
            findItem(data, firstItemTracked) - 1
        else
            0
    end

    local v2 = getItemCount(data)
    local maxToRenderPerBatch = a1.maxToRenderPerBatch
    local v3 = math.max(1, (math.min(a2.first, v2 - (if maxToRenderPerBatch ~= nil then maxToRenderPerBatch else 10))))

    if v2 > 0 and v2 < v3 + scrollPositionDelta then
        scrollPositionDelta = 0
        console.warn("WARNING: maintainVisibleContentPosition failed because scrollPositionDelta was out of bounds. This could indicate that items in `data` are getting removed, items are getting added to the middle of `data`, or a different `data` array is getting passed in. Consider changing the `key` prop of the List if the `data` prop is significantly altered.")
    end

    if scrollPositionDelta > 0 then
        local v4

        for i = 1, (math.min(scrollPositionDelta, v2)) do
            v4 = a1.getItem(data, i)
            v4.shouldResizeOnMount = true
        end
    end

    return {
        first = v3,
        last = math.max(1, (math.min(a2.last, v2))),
        firstItemTracked = v1 or Object.None,
        scrollPositionDelta = scrollPositionDelta,
    }
end

function v1:_pushCells(a2, a3, a4, a5, a6, a7)
    -- Line: 1646
    -- upvalues: React (val), u86 (ref), u19 (val)
    -- types: self: table, a5: number, a6: number
    local createElement, v1, v2
    local CellRendererComponent = self.props.CellRendererComponent
    local ItemSeparatorComponent = self.props.ItemSeparatorComponent
    local data = self.props.data
    local getItem = self.props.getItem
    local getItemCount = self.props.getItemCount
    local horizontal = self.props.horizontal
    local v3 = if not self.props.ListHeaderComponent then 0 else 1
    local v4 = getItemCount(data)
    local v5 = nil
    local v6 = math.min(v4, a6)
    local v7 = a5
    local v8, v9, v10 = a4, a2, a3

    while v7 <= v6 do
        v1 = getItem(data, v7)
        local u50 = self:_keyExtractor(v1, v7)

        self._indicesToKeys:set(v7, u50)

        if v8:has(v7 + v3) then
            table.insert(v10, #v9)
        end

        local u70 = v7
        createElement = React.createElement
        v2 = {
            CellRendererComponent = CellRendererComponent,
            ItemSeparatorComponent = if not (v7 < v4) then nil else ItemSeparatorComponent,
            cellKey = u50,
            fillRateHelper = self._fillRateHelper,
            horizontal = horizontal,
            index = v7,
            inversionStyle = v11,
            item = v1,
            key = u50,
            prevCellKey = v5,
            onUpdateSeparators = self._onUpdateSeparators,
            onLayout = if not u19 then
                function(a1) -- Line: 1696; upvalues: self (val), u50 (val), u70 (val)
                    return self:_onCellLayout(a1, u50, u70)
                end
            else
                self:_getCellLayoutHandler(u50, u70),
            onUnmount = self._onCellUnmount,
            parentProps = self.props,
            ref = if not u19 then
                function(a1) -- Line: 1703; upvalues: self (val), u50 (val)
                    self._cellRefs[tostring(u50)] = a1
                end
            else
                self:_getCellRefHandler(u50),
            isSequentiallySelectable = self.props.isSequentiallySelectable,
        }

        table.insert(v9, (createElement(u86, v2)))

        v5 = u50
        v7 = v7 + 1
    end
end

function v1:_isVirtualizationDisabled() -- Line: 1714
    if self.props.disableVirtualization ~= nil then
        return self.props.disableVirtualization
    end

    return false
end

function v1:_isNestedWithSameOrientation() -- Line: 1718; upvalues: Boolean (val)
    local context = self.context
    local v1 = false

    if context ~= nil then
        local v2 = Boolean.toJSBoolean(context.horizontal)
        local horizontal = self.props.horizontal
        v1 = v2 == (if horizontal ~= nil then horizontal else false)
    end

    return v1
end

function v1:_keyExtractor(a2, a3)
    -- Line: 1724
    -- upvalues: keyExtractor (val), u88 (ref), Boolean (val), u89 (ref)
    -- types: self: table, a3: number
    if self.props.keyExtractor ~= nil then
        return self.props.keyExtractor(a2, a3)
    end

    local v1 = keyExtractor(a2, a3)

    if v1 == tostring(a3) then
        u88 = true

        if a2.type ~= nil and Boolean.toJSBoolean(a2.type.displayName) then
            u89 = a2.type.displayName
        end
    end

    return v1
end

function v1.render(a1)
    -- Line: 1739
    -- upvalues: u52 (val), console (val), u85 (ref), Set (val), React (val), VirtualizedListCellContextProvider (val)
    -- upvalues: View (val), StyleSheet (val), u88 (ref), u89 (ref), Object (val), VirtualizedListContextProvider (val)
    -- upvalues: ScrollView (val)
    local horizontallyInverted, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11

    if _G.__DEV__ then
        local v12 = u52(a1.props.contentContainerStyle)

        if v12 ~= nil and v12.flexWrap == "wrap" then
            console.warn("`flexWrap: `wrap`` is not supported with the `VirtualizedList` components.Consider using `numColumns` with `FlatList` instead.")
        end
    end

    local ListEmptyComponent = a1.props.ListEmptyComponent
    local ListFooterComponent = a1.props.ListFooterComponent
    local ListHeaderComponent = a1.props.ListHeaderComponent
    local data = a1.props.data
    local horizontal = a1.props.horizontal
    local v13 = a1:_isVirtualizationDisabled()

    if not a1.props.inverted then
        horizontallyInverted = nil
    else
        local horizontal_2 = a1.props.horizontal
        horizontallyInverted = if not (if horizontal_2 ~= nil then horizontal_2 else false) then
            u85.verticallyInverted
        else
            u85.horizontallyInverted
    end

    local v14 = {}
    local v15 = Set.new(a1.props.stickyHeaderIndices)
    local v16 = {}

    if ListHeaderComponent then
        if v15:has(0) then
            table.insert(v16, 0)
        end

        local createElement = React.createElement
        v5 = {key = "$header", Name = "$header", cellKey = (a1:_getCellKey()) .. "-header"}
        local createElement_2 = React.createElement
        v8 = {
            Name = "ListHeaderComponent",
            onLayout = a1._onLayoutHeader,
            style = StyleSheet.compose(horizontallyInverted, a1.props.ListHeaderComponentStyle),
            LayoutOrder = if not a1.props.inverted then -999999998 else 999999998,
            AutomaticSize = if not horizontal then Enum.AutomaticSize.Y else Enum.AutomaticSize.X,
        }
        v9 = if not horizontal then UDim2.new(1, 0, 0, 0) else UDim2.new(0, 0, 1, 0)
        v8.Size = v9

        table.insert(v14, (createElement(VirtualizedListCellContextProvider, v5, (createElement_2(View, v8, if not React.isValidElement(ListHeaderComponent) then React.createElement(ListHeaderComponent, nil) else ListHeaderComponent)))))
    end

    local v17 = a1.props.getItemCount(data)

    if v17 > 0 then
        local v18, v19, v20
        u88 = false
        u89 = ""
        v1 = a1._getSpacerKey(not horizontal)
        local initialScrollIndex = a1.props.initialScrollIndex
        v4 = false

        if initialScrollIndex ~= nil then
            v4 = initialScrollIndex ~= 1
        end

        if not v4 then
            local initialNumToRender = a1.props.initialNumToRender
            v3 = (if initialNumToRender ~= nil then initialNumToRender else 10) - 1
        else
            v3 = -1
        end

        v2 = v3 + 1
        local first = a1.state.first
        local last = a1.state.last
        local scrollPositionDelta = a1.state.scrollPositionDelta

        if scrollPositionDelta > 0 then
            first = first + scrollPositionDelta
            last = last + scrollPositionDelta
        end

        a1:_pushCells(v14, v16, v15, 1, v2, horizontallyInverted)

        v6 = math.max(v2 + 1, first)

        if not v13 and v2 + 1 < first then
            v7 = false

            if 0 < v15.size then
                local createElement_3, createElement_4, initialScrollIndex_2, v21, v22, v23, v24, v25
                v8 = if not ListHeaderComponent then 0 else 1
                v9 = v6 - 1

                while v2 < v9 do
                    v21 = v9 + v8

                    if v15:has(v21) then
                        v10 = a1._getFrameMetricsApprox(v2)
                        v11 = a1._getFrameMetricsApprox(v9)
                        v22 = v11.offset - v10.offset
                        initialScrollIndex_2 = a1.props.initialScrollIndex
                        v18 = false

                        if initialScrollIndex_2 ~= nil then
                            v18 = initialScrollIndex_2 ~= 1
                        end

                        v21 = v22 - (if not v18 then v10.length else 0)
                        createElement_3 = React.createElement
                        v20 = {key = "$sticky_lead", Name = "$sticky_lead"}
                        v23 = {}
                        v24 = if v1 ~= "height" then
                            UDim2.new(0, v21, 1, 0)
                        else
                            UDim2.new(1, 0, 0, v21)
                        v23.Size = v24
                        v20.style = v23

                        table.insert(v14, (createElement_3(View, v20)))
                        a1:_pushCells(v14, v16, v15, v9, v9, horizontallyInverted)

                        v22 = a1._getFrameMetricsApprox(first).offset - v11.offset
                            + v11.length
                        createElement_4 = React.createElement
                        v23 = {key = "$sticky_trail", Name = "$sticky_trail"}
                        v24 = {}
                        v25 = if v1 ~= "height" then
                            UDim2.new(0, v22, 1, 0)
                        else
                            UDim2.new(1, 0, 0, v22)
                        v24.Size = v25
                        v23.style = v24

                        table.insert(v14, (createElement_4(View, v23)))

                        v7 = true
                        break
                    end

                    v9 = v9 - 1
                end
            end

            if not v7 then
                v8 = a1._getFrameMetricsApprox(v2)
                v9 = a1._getFrameMetricsApprox(first).offset - (v8.offset + v8.length)
                local createElement_5 = React.createElement
                local v26 = {key = "$lead_spacer", Name = "$lead_spacer"}
                v18 = {}
                v19 = if v1 ~= "height" then
                    UDim2.new(0, v9, 1, 0)
                else
                    UDim2.new(1, 0, 0, v9)
                v18.Size = v19
                v26.style = v18
                v26.LayoutOrder = if not a1.props.inverted then -999999999 else 999999999

                table.insert(v14, (createElement_5(View, v26)))
            end
        end

        a1:_pushCells(v14, v16, v15, v6, last, horizontallyInverted)

        if not a1._hasWarned.keys and u88 then
            console.warn("VirtualizedList: missing keys for items, make sure to specify a key or id property on each item or provide a custom keyExtractor.", u89)

            a1._hasWarned.keys = true
        end

        if not v13 and last < v17 then
            v7 = a1._getFrameMetricsApprox(last)
            v9 = a1._getFrameMetricsApprox(if not a1.props.getItemLayout then math.min(v17, a1._highestMeasuredFrameIndex) else v17)
            v10 = v9.offset + v9.length - (v7.offset + v7.length)
            local createElement_6 = React.createElement
            v18 = {key = "$tail_spacer", Name = "$tail_spacer"}
            v19 = {}
            v20 = if v1 ~= "height" then UDim2.new(0, v10, 1, 0) else UDim2.new(1, 0, 0, v10)
            v19.Size = v20
            v18.style = v19
            v18.LayoutOrder = if not a1.props.inverted then 999999999 else -999999999

            table.insert(v14, (createElement_6(View, v18)))
        end
    elseif ListEmptyComponent then
        local u669 = if not React.isValidElement(ListEmptyComponent) then
            React.createElement(ListEmptyComponent, nil)
        else
            ListEmptyComponent
        table.insert(
            v14,
            (React.cloneElement(
                u669,
                {
                    key = "$empty",
                    Name = "$empty",
                    onLayout = function(a1_2) -- Line: 1928; upvalues: a1 (val), u669 (val)
                        a1._onLayoutEmpty(a1_2)

                        if u669.props.onLayout then
                            u669.props.onLayout(a1_2)
                        end
                    end,
                    style = StyleSheet.compose(horizontallyInverted, u669.props.style),
                }
            ))
        )
    end

    if ListFooterComponent then
        local createElement_7 = React.createElement
        v6 = {key = "$footer", Name = "$footer", cellKey = a1:_getFooterCellKey()}
        local createElement_8 = React.createElement
        v9 = {
            Name = "ListFooterComponent",
            onLayout = a1._onLayoutFooter,
            style = StyleSheet.compose(horizontallyInverted, a1.props.ListFooterComponentStyle),
            LayoutOrder = if not a1.props.inverted then 999999998 else -999999998,
            AutomaticSize = if not horizontal then Enum.AutomaticSize.Y else Enum.AutomaticSize.X,
        }
        v10 = if not horizontal then UDim2.new(1, 0, 0, 0) else UDim2.new(0, 0, 1, 0)
        v9.Size = v10

        table.insert(v14, (createElement_7(VirtualizedListCellContextProvider, v6, (createElement_8(View, v9, if not React.isValidElement(ListFooterComponent) then React.createElement(ListFooterComponent, nil) else ListFooterComponent)))))
    end

    if not a1.props.inverted or a1.props.getItemLayout then
        if a1.props.inverted and a1.props.getItemLayout then
            v1 = a1._getFrameMetricsApprox(v17)

            if a1:getScrollRef() == nil or a1:getScrollRef()._nativeRef.current == nil then
                a1._invertedCanvasLength = v1.offset + v1.length
            else
                local current_2 = a1:getScrollRef()._nativeRef.current
                local CanvasPosition_2 = current_2.CanvasPosition
                local _invertedCanvasLength_2 = a1._invertedCanvasLength
                a1._invertedCanvasLength = v1.offset + v1.length

                if _invertedCanvasLength_2 ~= a1._invertedCanvasLength then
                    v5 = a1._invertedCanvasLength - _invertedCanvasLength_2
                    v6 = if not a1.props.horizontal then
                        CanvasPosition_2 + Vector2.new(0, v5)
                    else
                        CanvasPosition_2 + Vector2.new(v5, 0)
                    current_2.CanvasPosition = v6
                end
            end
        end
    elseif a1:getScrollRef() == nil or a1:getScrollRef()._nativeRef.current == nil then
        v1 = if not a1.props.horizontal then
            Vector2.new(0, a1._invertedCanvasLength)
        else
            Vector2.new(a1._invertedCanvasLength, 0)
        a1._canvasPosition = v1
        v1 = if not a1.props.horizontal then
            UDim2.new(1, 0, 0, a1._invertedCanvasLength)
        else
            UDim2.new(0, a1._invertedCanvasLength, 1, 0)
        a1._canvasSize = v1
    else
        local _invertedCanvasLength, visibleLength, windowSize
        local current = a1:getScrollRef()._nativeRef.current
        local CanvasPosition = current.CanvasPosition
        v3 = a1._getFrameMetricsApprox((math.min(a1._highestMeasuredFrameIndex, v17)))
        v4 = v3.offset + v3.length
        v5 = if not a1.props.optimizeInvertedCanvasResize then
            v4 ~= a1._invertedCanvasLength - a1._footerLength
        else
            a1._invertedCanvasLength - a1._footerLength < v4

        if not (v17 <= a1._highestMeasuredFrameIndex) then
            if v5 and a1.state.scrollPositionDelta == 0 then
                _invertedCanvasLength = a1._invertedCanvasLength
                visibleLength = a1._scrollMetrics.visibleLength
                windowSize = a1.props.windowSize
                v7 = visibleLength * (if windowSize ~= nil then windowSize else 21) * 0.5
                v8 = v3.offset + a1._scrollMetrics.visibleLength + v7
                v9 = v8 - _invertedCanvasLength
                a1._invertedCanvasLength = v8
                v10 = if not a1.props.horizontal then
                    UDim2.new(1, 0, 0, a1._invertedCanvasLength)
                else
                    UDim2.new(0, a1._invertedCanvasLength, 1, 0)
                current.CanvasSize = v10
                v11 = if not a1.props.horizontal then
                    Vector2.new(CanvasPosition.X, CanvasPosition.Y + v9)
                else
                    Vector2.new(CanvasPosition.X + v9, CanvasPosition.Y)
                current.CanvasPosition = v11
                a1._canvasPosition = current.CanvasPosition
                a1._canvasSize = v10
            end
        elseif v4 ~= a1._invertedCanvasLength - a1._footerLength then
            v6 = v4 + a1._footerLength - a1._invertedCanvasLength
            a1._invertedCanvasLength = v4 + a1._footerLength
            v7 = if not a1.props.horizontal then
                UDim2.new(1, 0, 0, a1._invertedCanvasLength)
            else
                UDim2.new(0, a1._invertedCanvasLength, 1, 0)
            current.CanvasSize = v7
            v8 = if not a1.props.horizontal then
                Vector2.new(CanvasPosition.X, CanvasPosition.Y + v6)
            else
                Vector2.new(CanvasPosition.X + v6, CanvasPosition.Y)
            a1._canvasPosition = v8
            a1._canvasSize = v7
        elseif v5 and a1.state.scrollPositionDelta == 0 then
            _invertedCanvasLength = a1._invertedCanvasLength
            visibleLength = a1._scrollMetrics.visibleLength
            windowSize = a1.props.windowSize
            v7 = visibleLength * (if windowSize ~= nil then windowSize else 21) * 0.5
            v8 = v3.offset + a1._scrollMetrics.visibleLength + v7
            v9 = v8 - _invertedCanvasLength
            a1._invertedCanvasLength = v8
            v10 = if not a1.props.horizontal then
                UDim2.new(1, 0, 0, a1._invertedCanvasLength)
            else
                UDim2.new(0, a1._invertedCanvasLength, 1, 0)
            current.CanvasSize = v10
            v11 = if not a1.props.horizontal then
                Vector2.new(CanvasPosition.X, CanvasPosition.Y + v9)
            else
                Vector2.new(CanvasPosition.X + v9, CanvasPosition.Y)
            current.CanvasPosition = v11
            a1._canvasPosition = current.CanvasPosition
            a1._canvasSize = v10
        end
    end

    local assign = Object.assign
    v2 = table.clone(a1.props)
    v3 = {}
    v3.onContentSizeChange = a1._onContentSizeChange
    v3.onLayout = a1._onLayout
    v3.onScroll = a1._onScroll
    v3.onScrollBeginDrag = a1._onScrollBeginDrag
    v3.onScrollEndDrag = a1._onScrollEndDrag
    v3.onMomentumScrollBegin = a1._onMomentumScrollBegin
    v3.onMomentumScrollEnd = a1._onMomentumScrollEnd
    local scrollEventThrottle = a1.props.scrollEventThrottle
    v3.scrollEventThrottle = if scrollEventThrottle ~= nil then scrollEventThrottle else 50
    local invertStickyHeaders = if a1.props.invertStickyHeaders == nil then
        a1.props.inverted
    else
        a1.props.invertStickyHeaders
    v3.invertStickyHeaders = invertStickyHeaders
    v3.stickyHeaderIndices = v16
    v3.style = a1.props.style
    v3.layoutStyle = horizontallyInverted or nil
    v3.AutomaticCanvasSize = if not a1.props.inverted then
        nil
    else
        if a1.props.getItemLayout then nil else Enum.AutomaticSize.None
    v3.CanvasSize = if not a1.props.inverted then nil else a1._canvasSize
    v3.CanvasPosition = if not a1.props.inverted then nil else a1._canvasPosition
    v1 = assign(v2, v3)
    a1._hasMore = a1.state.last < a1.props.getItemCount(a1.props.data)
    local createElement_9 = React.createElement
    v4 = {}
    v5 = {getScrollMetrics = a1._getScrollMetrics}
    local horizontal_3 = a1.props.horizontal
    v5.horizontal = if horizontal_3 ~= nil then horizontal_3 else false
    v5.getOutermostParentListRef = a1._getOutermostParentListRef
    v5.getNestedChildState = a1._getNestedChildState
    v5.registerAsNestedChild = a1._registerAsNestedChild
    v5.unregisterAsNestedChild = a1._unregisterAsNestedChild
    v5.debugInfo = a1:_getDebugInfo()
    v4.value = v5
    local u1292 = createElement_9(
        VirtualizedListContextProvider,
        v4,
        React.cloneElement(
            (if not a1.props.renderScrollComponent then a1._defaultRenderScrollComponent else a1.props.renderScrollComponent)(v1),
            {ref = a1._captureScrollRef},
            v14
        )
    )
    v3 = u1292

    if _G.__DEV__ then
        v3 = React.createElement(
            ScrollView.Context.Consumer,
            nil,
            function(a1_2) -- Line: 2108; upvalues: a1 (val), console (upval), u1292 (val)
                if a1_2 ~= nil then
                    local v1 = not a1_2.horizontal
                    local horizontal = a1.props.horizontal

                    if v1 == not (if horizontal ~= nil then horizontal else false)
                        and not a1._hasWarned.nesting
                        and a1.context == nil then
                        console.error("VirtualizedLists should never be nested inside plain ScrollViews with the same orientation because it can break windowing and other functionality - use another VirtualizedList-backed container instead.")

                        a1._hasWarned.nesting = true
                    end
                end

                return u1292
            end
        )
    end

    if a1.props.debug then
        return React.createElement(
            View,
            {Name = "debug", style = u85.debug},
            v3,
            a1:_renderDebugOverlay()
        )
    end

    return v3
end

function v1.componentDidUpdate(a1, a2) -- Line: 2134; upvalues: Array (val)
    local data = a1.props.data
    local extraData = a1.props.extraData

    if data ~= a2.data or extraData ~= a2.extraData then
        Array.forEach(
            a1._viewabilityTuples,
            function(a1) -- Line: 2139
                a1.viewabilityHelper:resetViewableIndices()
            end
        )
    end

    local _hiPriInProgress = a1._hiPriInProgress
    a1:_scheduleCellsToRenderUpdate()

    if _hiPriInProgress then
        a1._hiPriInProgress = false
    end
end

function v1:_computeBlankness() -- Line: 2158
    self._fillRateHelper:computeBlankness(self.props, self.state, self._scrollMetrics)
end

function v1:_getCellLayoutHandler(a2, a3) -- Line: 2164; types: self: table, a2: string, a3: number
    local v1 = self._cellLayoutHandlers[a2]

    if v1 ~= nil and v1.index == a3 then
        return v1.handler
    end

    local function v2(a1) -- Line: 2170; upvalues: self (val), a2 (val), a3 (val)
        return self:_onCellLayout(a1, a2, a3)
    end

    self._cellLayoutHandlers[a2] = {index = a3, handler = v2}

    return v2
end

function v1:_getCellRefHandler(a2) -- Line: 2177; types: self: table, a2: string
    local v1 = self._cellRefHandlers[a2]

    if v1 == nil then
        function v1(a1) -- Line: 2180; upvalues: self (val), a2 (val)
            self._cellRefs[tostring(a2)] = a1
        end

        self._cellRefHandlers[a2] = v1
    end

    return v1
end

function v1:_onCellLayout(a2, a3, a4)
    -- Line: 2188
    -- upvalues: console (val), Array (val), Object (val), Boolean (val)
    -- types: self: table, a2: userdata, a3: string, a4: number
    local _totalCellLength, _totalCellsMeasured, length_3, u198, v1, v2
    local current = if not self:getScrollRef() then
        a2:FindFirstAncestorOfClass("ScrollingFrame")
    else
        if not self:getScrollRef()._nativeRef.current then
            a2:FindFirstAncestorOfClass("ScrollingFrame")
        else
            self:getScrollRef()._nativeRef.current

    if current == nil then
        if _G.__DEV__ then
            console.warn("CellLayout failed for index " .. (tostring(a4)) .. ". this may cause layout issues")
        end

        return
    end

    local AbsolutePosition = current.AbsolutePosition
    local CanvasPosition = current.CanvasPosition
    local AbsoluteCanvasSize = current.AbsoluteCanvasSize
    local AbsoluteSize = a2.AbsoluteSize
    local AbsolutePosition_2 = a2.AbsolutePosition
    local v3 = if not self.props.inverted or not self.props.horizontal then
        AbsolutePosition_2.X - AbsolutePosition.X + CanvasPosition.X
    else
        AbsoluteCanvasSize.X - CanvasPosition.X - AbsolutePosition_2.X
            - AbsoluteSize.X
            + AbsolutePosition.X
    local v4 = if not self.props.inverted or self.props.horizontal then
        AbsolutePosition_2.Y - AbsolutePosition.Y + CanvasPosition.Y
    else
        AbsoluteCanvasSize.Y - CanvasPosition.Y - AbsolutePosition_2.Y
            - AbsoluteSize.Y
            + AbsolutePosition.Y
    local v5 = {width = a2.AbsoluteSize.X, height = a2.AbsoluteSize.Y, x = v3, y = v4}
    local v6 = {
        inLayout = true,
        offset = self:_selectOffset(v5),
        length = self:_selectLength(v5),
        index = a4,
    }
    local v7 = self._frames[a3]

    if not v7 then
        v1 = self.props.getItem(self.props.data, a4)

        if not v7
            and not self.props.getItemLayout
            and typeof(v1) == "table"
            and v1.shouldResizeOnMount then
            self:recalculateFrames(self:_selectLength(v5), a3, a4)
        end

        if v7 and not self.props.getItemLayout then
            v2 = math.abs(v6.length - v7.length)

            if v2 >= 1 then
                if not self.props.UNSTABLE_forceSiblingLayoutUpdate then
                    Array.forEach(
                        Object.keys(self._frames),
                        function(a1) -- Line: 2275; upvalues: self (val), a4 (val)
                            if self._frames[a1].index <= a4 then
                                return
                            end

                            local v1 = if not self._cellRefs[a1] then
                                nil
                            else
                                self._cellRefs[a1]:getRef()

                            if v1 and v1.current then
                                self:_onCellLayout(v1.current, a1, self._frames[a1].index)
                            end
                        end
                    )
                else
                    v2 = a2:FindFirstAncestorOfClass("Frame")
                    u198 = self.props.getItemCount(self.props.data)

                    Array.forEach(
                        if not v2 then {} else v2:GetChildren(),
                        function(a1) -- Line: 2255; upvalues: a4 (val), u198 (val), self (val)
                            if not a1:IsA("GuiObject") then
                                return
                            end

                            local v1 = math.abs(a1.LayoutOrder)

                            if not (v1 <= a4) and not (u198 < v1) then
                                local v2 = self.props.getItem(self.props.data, v1)

                                if v2 == nil then
                                    return
                                end

                                self:_onCellLayout(a1, self:_keyExtractor(v2, v1), v1)
                            end
                        end
                    )
                end
            end
        end

        _totalCellLength = self._totalCellLength
        length_3 = v6.length
        self._totalCellLength = _totalCellLength
            + (length_3 - (if not Boolean.toJSBoolean(v7) then 0 else v7.length))
        _totalCellsMeasured = self._totalCellsMeasured
        self._totalCellsMeasured = _totalCellsMeasured + (if not Boolean.toJSBoolean(v7) then 1 else 0)
        self._averageCellLength = self._totalCellLength / self._totalCellsMeasured
        self._frames[a3] = v6
        self._highestMeasuredFrameIndex = math.max(self._highestMeasuredFrameIndex, a4)

        self:_scheduleCellsToRenderUpdate()

        if self.props.inverted
            and not self.props.getItemLayout
            and self.state.last == self.props.getItemCount(self.props.data)
            and self._highestMeasuredFrameIndex == self.state.last then
            self:forceUpdate()
        end
    else
        v1 = math.abs(v6.offset - v7.offset)

        if v1 > 1 or v6.length ~= v7.length then
            v1 = self.props.getItem(self.props.data, a4)

            if not v7
                and not self.props.getItemLayout
                and typeof(v1) == "table"
                and v1.shouldResizeOnMount then
                self:recalculateFrames(self:_selectLength(v5), a3, a4)
            end

            if v7 and not self.props.getItemLayout then
                v2 = math.abs(v6.length - v7.length)

                if v2 >= 1 then
                    if not self.props.UNSTABLE_forceSiblingLayoutUpdate then
                        Array.forEach(
                            Object.keys(self._frames),
                            function(a1) -- Line: 2275; upvalues: self (val), a4 (val)
                                if self._frames[a1].index <= a4 then
                                    return
                                end

                                local v1 = if not self._cellRefs[a1] then
                                    nil
                                else
                                    self._cellRefs[a1]:getRef()

                                if v1 and v1.current then
                                    self:_onCellLayout(v1.current, a1, self._frames[a1].index)
                                end
                            end
                        )
                    else
                        v2 = a2:FindFirstAncestorOfClass("Frame")
                        u198 = self.props.getItemCount(self.props.data)

                        Array.forEach(
                            if not v2 then {} else v2:GetChildren(),
                            function(a1) -- Line: 2255; upvalues: a4 (val), u198 (val), self (val)
                                if not a1:IsA("GuiObject") then
                                    return
                                end

                                local v1 = math.abs(a1.LayoutOrder)

                                if not (v1 <= a4) and not (u198 < v1) then
                                    local v2 = self.props.getItem(self.props.data, v1)

                                    if v2 == nil then
                                        return
                                    end

                                    self:_onCellLayout(a1, self:_keyExtractor(v2, v1), v1)
                                end
                            end
                        )
                    end
                end
            end

            _totalCellLength = self._totalCellLength
            length_3 = v6.length
            self._totalCellLength = _totalCellLength
                + (length_3 - (if not Boolean.toJSBoolean(v7) then 0 else v7.length))
            _totalCellsMeasured = self._totalCellsMeasured
            self._totalCellsMeasured = _totalCellsMeasured
                + (if not Boolean.toJSBoolean(v7) then 1 else 0)
            self._averageCellLength = self._totalCellLength / self._totalCellsMeasured
            self._frames[a3] = v6
            self._highestMeasuredFrameIndex = math.max(self._highestMeasuredFrameIndex, a4)

            self:_scheduleCellsToRenderUpdate()

            if self.props.inverted
                and not self.props.getItemLayout
                and self.state.last == self.props.getItemCount(self.props.data)
                and self._highestMeasuredFrameIndex == self.state.last then
                self:forceUpdate()
            end
        elseif a4 == v7.index then
            v1 = self._frames[a3]
            v1.inLayout = true
        else
            v1 = self.props.getItem(self.props.data, a4)

            if not v7
                and not self.props.getItemLayout
                and typeof(v1) == "table"
                and v1.shouldResizeOnMount then
                self:recalculateFrames(self:_selectLength(v5), a3, a4)
            end

            if v7 and not self.props.getItemLayout then
                v2 = math.abs(v6.length - v7.length)

                if v2 >= 1 then
                    if not self.props.UNSTABLE_forceSiblingLayoutUpdate then
                        Array.forEach(
                            Object.keys(self._frames),
                            function(a1) -- Line: 2275; upvalues: self (val), a4 (val)
                                if self._frames[a1].index <= a4 then
                                    return
                                end

                                local v1 = if not self._cellRefs[a1] then
                                    nil
                                else
                                    self._cellRefs[a1]:getRef()

                                if v1 and v1.current then
                                    self:_onCellLayout(v1.current, a1, self._frames[a1].index)
                                end
                            end
                        )
                    else
                        v2 = a2:FindFirstAncestorOfClass("Frame")
                        u198 = self.props.getItemCount(self.props.data)

                        Array.forEach(
                            if not v2 then {} else v2:GetChildren(),
                            function(a1) -- Line: 2255; upvalues: a4 (val), u198 (val), self (val)
                                if not a1:IsA("GuiObject") then
                                    return
                                end

                                local v1 = math.abs(a1.LayoutOrder)

                                if not (v1 <= a4) and not (u198 < v1) then
                                    local v2 = self.props.getItem(self.props.data, v1)

                                    if v2 == nil then
                                        return
                                    end

                                    self:_onCellLayout(a1, self:_keyExtractor(v2, v1), v1)
                                end
                            end
                        )
                    end
                end
            end

            _totalCellLength = self._totalCellLength
            length_3 = v6.length
            self._totalCellLength = _totalCellLength
                + (length_3 - (if not Boolean.toJSBoolean(v7) then 0 else v7.length))
            _totalCellsMeasured = self._totalCellsMeasured
            self._totalCellsMeasured = _totalCellsMeasured
                + (if not Boolean.toJSBoolean(v7) then 1 else 0)
            self._averageCellLength = self._totalCellLength / self._totalCellsMeasured
            self._frames[a3] = v6
            self._highestMeasuredFrameIndex = math.max(self._highestMeasuredFrameIndex, a4)

            self:_scheduleCellsToRenderUpdate()

            if self.props.inverted
                and not self.props.getItemLayout
                and self.state.last == self.props.getItemCount(self.props.data)
                and self._highestMeasuredFrameIndex == self.state.last then
                self:forceUpdate()
            end
        end
    end

    self:_triggerRemeasureForChildListsInCell(a3)
    self:_computeBlankness()
    self:_updateViewableItems(self.props.data)
end

function v1:_triggerRemeasureForChildListsInCell(a2) -- Line: 2321; types: self: table, a2: string
    local v1 = self._cellKeysToChildListKeys:get(a2)

    if v1 then
        v1:forEach(function(a1) -- Line: 2324; upvalues: self (val)
            local v1 = self._nestedChildLists:get(a1)

            if v1 and v1.ref then
                v1.ref:measureLayoutRelativeToContainingList()
            end
        end)
    end
end

function v1:recalculateFrames(a2, a3, a4)
    -- Line: 2335
    -- upvalues: Array (val), Object (val)
    -- types: self: table, a2: number, a3: string, a4: number
    Array.forEach(
        Object.keys(self._frames),
        function(a1) -- Line: 2336; upvalues: a3 (val), self (val), a4 (val), a2 (val)
            if a1 == a3 and a4 <= self._frames[a1].index then
                return
            end

            local v1 = self._frames[a1]
            v1.index = v1.index + 1
            v1 = self._frames[a1]
            v1.offset = v1.offset + a2
        end
    )

    self._highestMeasuredFrameIndex = self._highestMeasuredFrameIndex + 1
end

function v1.measureLayoutRelativeToContainingList(a1) -- Line: 2347; upvalues: Boolean (val), console (val)
    local success, err = pcall(function() -- Line: 2351; upvalues: Boolean (upval), a1 (val), console (upval)
        if not Boolean.toJSBoolean(a1._scrollRef) then
            return nil
        end

        a1._scrollRef:measureLayout(
            a1.context.getOutermostParentListRef():getScrollRef(),
            function(a1_2, a2, a3, a4) -- Line: 2359; upvalues: a1 (upval)
                a1._offsetFromParentVirtualizedList = a1:_selectOffset({x = a1_2, y = a2})
                a1._scrollMetrics.contentLength = a1:_selectLength({width = a3, height = a4})
                local v1 = a1._convertParentScrollMetrics(a1.context.getScrollMetrics())
                local v2 = true

                if a1._scrollMetrics.visibleLength == v1.visibleLength then
                    v2 = a1._scrollMetrics.offset ~= v1.offset
                end

                if v2 then
                    a1._scrollMetrics.visibleLength = v1.visibleLength
                    a1._scrollMetrics.offset = v1.offset

                    a1._cellKeysToChildListKeys:forEach(function(a1_2) -- Line: 2373; upvalues: a1 (upval)
                        if a1_2 then
                            a1_2:forEach(function(a1_2) -- Line: 2375; upvalues: a1 (upval)
                                local v1 = a1._nestedChildLists:get(a1_2)

                                if v1 and v1.ref then
                                    v1.ref:measureLayoutRelativeToContainingList()
                                end
                            end)
                        end
                    end)
                end
            end,
            function(a1) -- Line: 2385; upvalues: console (upval)
                console.warn("VirtualizedList: Encountered an error while measuring a list's offset from its containing VirtualizedList.")
            end
        )

        return nil
    end)

    if not success then
        console.warn("measureLayoutRelativeToContainingList threw an error", err.stack)
    end
end

function v1:_getFooterCellKey() -- Line: 2399
    return (self:_getCellKey()) .. "-footer"
end

function v1:_renderDebugOverlay()
    -- Line: 2403
    -- upvalues: Boolean (val), React (val), View (val), u85 (ref), Array (val)
    local v1
    local visibleLength = self._scrollMetrics.visibleLength
    local u73 = visibleLength
        / (if not Boolean.toJSBoolean(self._scrollMetrics.contentLength) then
            1
        else
            self._scrollMetrics.contentLength)
    local v2 = {}
    local v3 = self.props.getItemCount(self.props.data)
    local v4 = 1
    local v5 = self

    while v4 <= v3 do
        v1 = v5._getFrameMetricsApprox(v4)

        if Boolean.toJSBoolean(v1.inLayout) then
            table.insert(v2, v1)
        end

        v4 = v4 + 1
    end

    local offset = v5._getFrameMetricsApprox(v5.state.first).offset
    local v6 = v5._getFrameMetricsApprox(v5.state.last)

    return React.createElement(
        View,
        {style = {u85.debugOverlayBase, u85.debugOverlay}},
        Array.map(
            v2,
            function(a1, a2)
                -- Line: 2428
                -- upvalues: React (upval), View (upval), u85 (upval), u73 (val)
                -- types: a2: number
                return React.createElement(
                    View,
                    {
                        key = "f" .. tostring(a2),
                        Name = "f" .. tostring(a2),
                        style = {
                            u85.debugOverlayBase,
                            u85.debugOverlayFrame,
                            {top = a1.offset * u73, height = a1.length * u73},
                        },
                    }
                )
            end
        ),
        React.createElement(
            View,
            {
                Name = "DebugOverlayLast",
                style = {
                    u85.debugOverlayBase,
                    u85.debugOverlayFrameLast,
                    {
                        top = offset * u73,
                        height = (v6.offset + v6.length - offset) * u73,
                    },
                },
            }
        ),
        React.createElement(
            View,
            {
                Name = "DebugOverlayVis",
                style = {
                    u85.debugOverlayBase,
                    u85.debugOverlayFrameVis,
                    {
                        top = v5._scrollMetrics.offset * u73,
                        height = v5._scrollMetrics.visibleLength * u73,
                    },
                },
            }
        )
    )
end

function v1:_selectLength(a2) -- Line: 2458
    local horizontal = self.props.horizontal

    if not (if horizontal ~= nil then horizontal else false) then
        return a2.height
    end

    return a2.width
end

function v1:_selectOffset(a2) -- Line: 2465
    local horizontal = self.props.horizontal

    if not (if horizontal ~= nil then horizontal else false) then
        return a2.y
    end

    return a2.x
end

function v1:_maybeCallOnEndReached() -- Line: 2472
    local data = self.props.data
    local getItemCount = self.props.getItemCount
    local onEndReached = self.props.onEndReached
    local onEndReachedThreshold = self.props.onEndReachedThreshold
    local contentLength = self._scrollMetrics.contentLength
    local visibleLength = self._scrollMetrics.visibleLength
    local offset = self._scrollMetrics.offset
    local v1 = contentLength - visibleLength - offset
    local v2 = if onEndReachedThreshold == nil then 2 else onEndReachedThreshold * visibleLength

    if onEndReached
        and self.state.last == getItemCount(data)
        and v1 < v2
        and self._scrollMetrics.contentLength ~= self._sentEndForContentLength then
        self._sentEndForContentLength = self._scrollMetrics.contentLength
        onEndReached({distanceFromEnd = v1})

        return
    end

    if v2 < v1 then
        self._sentEndForContentLength = 0
    end
end

function v1:_scheduleCellsToRenderUpdate() -- Line: 2497; upvalues: Boolean (val)
    local v1, v2
    local first = self.state.first
    local last = self.state.last

    if 0 < self.state.scrollPositionDelta then
        return
    end

    local offset = self._scrollMetrics.offset
    local visibleLength = self._scrollMetrics.visibleLength
    local velocity = self._scrollMetrics.velocity
    local v3 = self.props.getItemCount(self.props.data)
    local v4 = false
    local onEndReachedThreshold = self.props.onEndReachedThreshold
    local v5 = (if onEndReachedThreshold ~= nil then onEndReachedThreshold else 2) * visibleLength / 2

    if first > 1 then
        v1 = offset - self._getFrameMetricsApprox(first).offset
        v2 = v4

        if not v2 then
            v2 = true

            if not (v1 < 0) then
                v2 = false

                if velocity < -2 then
                    v2 = v1 < v5
                end
            end
        end

        v4 = v2
    end

    if last < v3 then
        v1 = self._getFrameMetricsApprox(last).offset - (offset + visibleLength)
        v2 = v4

        if not v2 then
            v2 = true

            if not (v1 < 0) then
                v2 = velocity > 2
            end
        end

        v4 = v2
    end

    if v4 then
        if not Boolean.toJSBoolean(self._averageCellLength)
            and not self.props.getItemLayout then
            self._updateCellsToRenderBatcher:schedule()
            return
        end

        if not self._hiPriInProgress then
            self._hiPriInProgress = true
            self._updateCellsToRenderBatcher:dispose({abort = true})
            self._updateCellsToRender()

            return
        end
    end

    self._updateCellsToRenderBatcher:schedule()
end

function v1:_updateViewableItems(a2) -- Line: 2544; upvalues: Array (val)
    local getItemCount = self.props.getItemCount
    Array.forEach(
        self._viewabilityTuples,
        function(a1) -- Line: 2546; upvalues: getItemCount (val), a2 (val), self (val)
            a1.viewabilityHelper:onUpdate(getItemCount(a2), self._scrollMetrics.offset, self._scrollMetrics.visibleLength, self._getFrameMetrics, self._createViewToken, a1.onViewableItemsChanged, self.state)
        end
    )
end

u86 = React.Component:extend("CellRenderer")

function u86.init(a1, a2) -- Line: 2607; upvalues: React (val)
    a1.props = a2
    a1.state = {separatorProps = {highlighted = false, leadingItem = a1.props.item}}
    a1._separators = {
        highlight = function() -- Line: 2619; upvalues: a1 (val)
            a1.props.onUpdateSeparators(
                {a1.props.cellKey, a1.props.prevCellKey},
                {highlighted = true}
            )
        end,
        unhighlight = function() -- Line: 2623; upvalues: a1 (val)
            a1.props.onUpdateSeparators(
                {a1.props.cellKey, a1.props.prevCellKey},
                {highlighted = false}
            )
        end,
        updateProps = function(a1_2, a2) -- Line: 2627; upvalues: a1 (val); types: a1_2: string
            local cellKey = a1.props.cellKey
            local prevCellKey = a1.props.prevCellKey

            a1.props.onUpdateSeparators(
                {if a1_2 ~= "leading" then cellKey else prevCellKey},
                a2
            )
        end,
    }
    a1._nativeRef = React.createRef()
end

function u86.getDerivedStateFromProps(a1, a2) -- Line: 2639; upvalues: Object (val); types: a1: table, a2: table
    return {
        separatorProps = Object.assign(
            {},
            a2.separatorProps,
            {leadingItem = a1.item}
        ),
    }
end

function u86:updateSeparatorProps(a2) -- Line: 2643; upvalues: Object (val)
    self:setState(function(a1) -- Line: 2644; upvalues: Object (upval), a2 (val)
        return {
            separatorProps = Object.assign(
                {},
                a1.separatorProps,
                a2
            ),
        }
    end)
end

local function shallowEqual(a1, a2) -- Line: 2649
    for i, j in a1 do
        if a2[i] ~= j then
            return false
        end
    end

    for k in a2 do
        if a1[k] == nil then
            return false
        end
    end

    return true
end

function u86.shouldComponentUpdate(a1, a2, a3)
    -- Line: 2663
    -- upvalues: u19 (val)
    -- types: a1: table, a2: table, a3: table
    local separatorProps, separatorProps_2, v1

    if not u19 then
        return true
    end

    local props = a1.props

    for i, j in props do
        if a2[i] ~= j then
            v1 = true

            if not v1 then
                separatorProps = a1.state.separatorProps
                separatorProps_2 = a3.separatorProps

                for k, n in separatorProps do
                    if separatorProps_2[k] ~= n then
                        return true
                    end
                end

                for m in separatorProps_2 do
                    if separatorProps[m] == nil then
                        return true
                    end
                end

                v1 = false
            end

            return v1
        end
    end

    for i5 in a2 do
        if props[i5] == nil then
            v1 = true

            if not v1 then
                separatorProps = a1.state.separatorProps
                separatorProps_2 = a3.separatorProps

                for i6, i7 in separatorProps do
                    if separatorProps_2[i6] ~= i7 then
                        return true
                    end
                end

                for i8 in separatorProps_2 do
                    if separatorProps[i8] == nil then
                        return true
                    end
                end

                v1 = false
            end

            return v1
        end
    end

    v1 = false

    if not v1 then
        separatorProps = a1.state.separatorProps
        separatorProps_2 = a3.separatorProps

        for i9, i10 in separatorProps do
            if separatorProps_2[i9] ~= i10 then
                return true
            end
        end

        for i11 in separatorProps_2 do
            if separatorProps[i11] == nil then
                return true
            end
        end

        v1 = false
    end

    return v1
end

function u86.componentWillUnmount(a1) -- Line: 2673
    a1.props.onUnmount(a1.props.cellKey)
end

function u86:_renderElement(a2, a3, a4, a5)
    -- Line: 2677
    -- upvalues: Boolean (val), console (val), React (val), invariant (val)
    if Boolean.toJSBoolean(a2) and Boolean.toJSBoolean(a3) then
        console.warn("VirtualizedList: Both ListItemComponent and renderItem props are present. ListItemComponent will take precedence over renderItem.")
    end

    if Boolean.toJSBoolean(a3) then
        return React.createElement(
            a3,
            {item = a4, index = a5, separators = self._separators}
        )
    end

    if Boolean.toJSBoolean(a2) then
        return a2({item = a4, index = a5, separators = self._separators})
    end

    invariant(false, "VirtualizedList: Either ListItemComponent or renderItem props are required but none were found.")

    return nil
end

function u86:getRef() -- Line: 2708
    return self._nativeRef
end

function u86.render(a1)
    -- Line: 2713
    -- upvalues: React (val), Object (val), Boolean (val), u85 (ref), View (val)
    -- upvalues: VirtualizedListCellContextProvider (val)
    local v1
    local CellRendererComponent = a1.props.CellRendererComponent
    local ItemSeparatorComponent = a1.props.ItemSeparatorComponent
    local fillRateHelper = a1.props.fillRateHelper
    local horizontal = a1.props.horizontal
    local item = a1.props.item
    local index = a1.props.index
    local inversionStyle = a1.props.inversionStyle
    local parentProps = a1.props.parentProps
    local renderItem = parentProps.renderItem
    local getItemLayout = parentProps.getItemLayout
    local v2 = a1:_renderElement(renderItem, parentProps.ListItemComponent, item, index)
    local onLayout = if not getItemLayout then
        a1.props.onLayout
    else
        if parentProps.debug then
            a1.props.onLayout
        else
            if fillRateHelper:enabled() then a1.props.onLayout else nil
    local v3 = if not ItemSeparatorComponent then
        ItemSeparatorComponent
    else
        React.createElement(
            ItemSeparatorComponent,
            Object.assign(
                a1.state.separatorProps,
                {LayoutOrder = if not inversionStyle then 1 else -1}
            )
        )
    local v4 = if not Boolean.toJSBoolean(inversionStyle) then
        if not horizontal then inversionStyle else {u85.row, inversionStyle}
    else
        if not horizontal then
            {u85.columnReverse, inversionStyle}
        else
            {u85.rowReverse, inversionStyle}

    if Boolean.toJSBoolean(CellRendererComponent) then
        v1 = React.createElement(
            CellRendererComponent,
            Object.assign(
                table.clone(a1.props),
                {style = v4, onLayout = onLayout, nativeRef = a1._nativeRef}
            ),
            if not v3 then
                nil
            else
                React.createElement(
                    "UIListLayout",
                    {
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        FillDirection = if not horizontal then
                            Enum.FillDirection.Vertical
                        else
                            Enum.FillDirection.Horizontal,
                    }
                ),
            v2,
            v3
        )
    else
        local createElement_2 = React.createElement
        local v5 = {Name = "CellRendererView", style = v4, onLayout = onLayout}
        v5.LayoutOrder = if not inversionStyle then index else -index
        v5.AutomaticSize = if not horizontal then
            Enum.AutomaticSize.Y
        else
            Enum.AutomaticSize.X
        v5.nativeRef = a1._nativeRef
        v5.SelectionGroup = if not a1.props.isSequentiallySelectable then nil else true
        v5.SelectionBehaviorLeft = if not a1.props.isSequentiallySelectable then
            nil
        else
            if not a1.props.horizontal then
                Enum.SelectionBehavior.Stop
            else
                Enum.SelectionBehavior.Escape
        v5.SelectionBehaviorRight = if not a1.props.isSequentiallySelectable then
            nil
        else
            if not a1.props.horizontal then
                Enum.SelectionBehavior.Stop
            else
                Enum.SelectionBehavior.Escape
        v5.SelectionBehaviorUp = if not a1.props.isSequentiallySelectable then
            nil
        else
            if not a1.props.horizontal then
                Enum.SelectionBehavior.Escape
            else
                Enum.SelectionBehavior.Stop
        v5.SelectionBehaviorDown = if not a1.props.isSequentiallySelectable then
            nil
        else
            if not a1.props.horizontal then
                Enum.SelectionBehavior.Escape
            else
                Enum.SelectionBehavior.Stop
        v1 = createElement_2(
            View,
            v5,
            if not v3 then
                nil
            else
                React.createElement(
                    "UIListLayout",
                    {
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        FillDirection = if not horizontal then
                            Enum.FillDirection.Vertical
                        else
                            Enum.FillDirection.Horizontal,
                    }
                ),
            v2,
            v3
        )
    end

    return React.createElement(
        VirtualizedListCellContextProvider,
        {cellKey = a1.props.cellKey},
        v1
    )
end

function describeNestedLists(a1) -- Line: 2798; upvalues: Boolean (val); types: a1: table
    local v1 = "VirtualizedList trace:\n"
        .. (("  Child (%s):\n"):format(if not Boolean.toJSBoolean(a1.horizontal) then "vertical" else "horizontal"))
            .. (("    listKey: %s\n"):format(a1.key)) .. ("    cellKey: %s"):format(a1.cellKey)
    local parentDebugInfo = a1.parentDebugInfo

    while parentDebugInfo do
        v1 = v1
            .. (("\n  Parent (%s):\n"):format(if not parentDebugInfo.horizontal then "vertical" else "horizontal"))
                .. (("    listKey: %s\n"):format(parentDebugInfo.listKey))
                    .. ("    cellKey: %s"):format(parentDebugInfo.cellKey)
        parentDebugInfo = parentDebugInfo.parent
    end

    return v1
end

u85 = (StyleSheet.create({
    verticallyInverted = {
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        VerticalAlignment = Enum.VerticalAlignment.Bottom,
    },
    horizontallyInverted = {
        HorizontalAlignment = Enum.HorizontalAlignment.Right,
        VerticalAlignment = Enum.VerticalAlignment.Center,
    },
    row = {AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.new(0, 0, 1, 0)},
    column = {AutomaticSize = Enum.AutomaticSize.Y},
    rowReverse = {
        flexDirection = "row-reverse",
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.new(0, 0, 1, 0),
    },
    columnReverse = {flexDirection = "column-reverse", AutomaticSize = Enum.AutomaticSize.Y},
    debug = {flex = 1},
    debugOverlayBase = {position = "absolute", top = 0, right = 0},
    debugOverlay = {bottom = 0, width = 20, borderColor = "blue", borderWidth = 1},
    debugOverlayFrame = {left = 0, backgroundColor = "orange"},
    debugOverlayFrameLast = {left = 0, borderColor = "green", borderWidth = 2},
    debugOverlayFrameVis = {left = 0, borderColor = "red", borderWidth = 2},
}))

return v1