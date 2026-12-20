-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.VerticalPager.VerticalPager
-- Decompile time: 16.28 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local Constants = require(script.Parent.Constants)

require(script.Parent.Types)

local snapMath = require(script.Parent.snapMath)
local usePagerController = require(script.Parent.usePagerController)
local usePagerInputNavigation = require(script.Parent.usePagerInputNavigation)
local useTouchScrollEnabled = require(Moments.Hooks.useTouchScrollEnabled)
local FFlagMomentsFeedSwipeSensitivityConfig = require(Moments.Flags.FFlagMomentsFeedSwipeSensitivityConfig)
local FIntMomentsFeedSnapSensitivityMilli = require(Moments.Flags.FIntMomentsFeedSnapSensitivityMilli)
local FIntMomentsFeedAnimationSpeed = require(Moments.Flags.FIntMomentsFeedAnimationSpeed)
local VerticalPagerContext_2 = require(script.Parent.VerticalPagerContext)
local VerticalPagerContext = VerticalPagerContext_2.VerticalPagerContext
local PagerItemContext = VerticalPagerContext_2.PagerItemContext
local u66 = React.memo(function(a1)
    -- Line: 56
    -- upvalues: React (val), Signals (val), PagerItemContext (val), snapMath (val)
    -- types: a1: table
    local index = a1.index
    local getActiveIndex = a1.getActiveIndex
    local v1 = {getActiveIndex, index}
    local u9 = React.useMemo(
        function() -- Line: 60; upvalues: Signals (upval), getActiveIndex (val), index (val)
            return Signals.createComputed(function(a1) -- Line: 61; upvalues: getActiveIndex (upval), index (upval)
                return (getActiveIndex(a1)) == index
            end)
        end,
        v1
    )
    local v2 = {getActiveIndex, index}
    local u16 = React.useMemo(
        function() -- Line: 69; upvalues: Signals (upval), getActiveIndex (val), index (val)
            return Signals.createComputed(function(a1) -- Line: 70; upvalues: getActiveIndex (upval), index (upval)
                return (math.abs((getActiveIndex(a1)) - index)) <= 1
            end)
        end,
        v2
    )

    return React.createElement(
        PagerItemContext.Provider,
        {
            value = React.useMemo(
                function() -- Line: 75; upvalues: index (val), a1 (val), u9 (val), u16 (val)
                    return {index = index, item = a1.item, getIsActive = u9, getIsVisible = u16}
                end,
                {index, a1.item, u9, u16}
            ),
        },
        {
            Item = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    Position = UDim2.fromOffset(0, snapMath.offsetForIndex(index, a1.stride)),
                    Size = UDim2.new(1, 0, 0, a1.itemHeight),
                },
                {Content = a1.renderItem(a1.item, index)}
            ),
        }
    )
end)

return function(a1)
    -- Line: 103
    -- upvalues: Constants (val), FFlagMomentsFeedSwipeSensitivityConfig (val)
    -- upvalues: FIntMomentsFeedSnapSensitivityMilli (val), FIntMomentsFeedAnimationSpeed (val), React (val)
    -- upvalues: useTouchScrollEnabled (val), usePagerController (val), usePagerInputNavigation (val)
    -- upvalues: SignalsReact (val), snapMath (val), u66 (val), VerticalPagerContext (val)
    local v1, v2
    local store = a1.store
    local renderItem = a1.renderItem
    local keyExtractor = a1.keyExtractor
    local analytics = a1.analytics
    local tuning = a1.tuning or {}
    local DEFAULT_SNAP_SENSITIVITY = Constants.DEFAULT_SNAP_SENSITIVITY
    local DEFAULT_ANIMATION_SPEED = Constants.DEFAULT_ANIMATION_SPEED

    if FFlagMomentsFeedSwipeSensitivityConfig then
        DEFAULT_SNAP_SENSITIVITY = FIntMomentsFeedSnapSensitivityMilli / 1000
        DEFAULT_ANIMATION_SPEED = FIntMomentsFeedAnimationSpeed
    end

    local v3 = tuning.snapSensitivity or DEFAULT_SNAP_SENSITIVITY
    local v4 = tuning.animationSpeed or DEFAULT_ANIMATION_SPEED
    local overscan = tuning.overscan or Constants.DEFAULT_OVERSCAN
    local onEndReached = a1.onEndReached
    local endReachedThreshold = tuning.endReachedThreshold

    if not endReachedThreshold then
        endReachedThreshold = Constants.DEFAULT_END_REACHED_THRESHOLD
    end

    local active = if a1.active == nil then true else a1.active
    local v5 = tuning.gap or 0
    local initialIndex = a1.initialIndex
    local v6 = tuning.keyboardNavigation or "global"

    local function keyOf(a1, a2) -- Line: 134; upvalues: keyExtractor (val); types: a1: userdata, a2: number
        if keyExtractor ~= nil then
            return (keyExtractor(a1, a2))
        end

        return (tostring(a2))
    end

    local v7, u56 = React.useState(nil)
    local v8, u61 = React.useState(0)
    local u65 = React.useRef(nil)
    local u69 = React.useRef({})
    local v9 = React.useCallback(
        function(a1) -- Line: 148; upvalues: u56 (val), u61 (val); types: a1: userdata?
            u56(a1)

            if a1 then
                u61(a1.AbsoluteSize.Y)
            end
        end,
        {}
    )
    local v10 = React.useCallback(
        function(a1) -- Line: 155; upvalues: u61 (val); types: a1: userdata
            u61(a1.AbsoluteSize.Y)
        end,
        {}
    )
    local v11 = useTouchScrollEnabled()
    local u263 = usePagerController({
        scrollingFrame = v7,
        store = store,
        itemHeight = v8,
        gap = v5,
        snapSensitivity = v3,
        animationSpeed = v4,
        active = active,
        nativeScrollEnabled = v11,
        analytics = analytics,
    })
    local v12 = usePagerInputNavigation({
        active = active,
        keyboardNavigation = v6,
        goNext = u263.next,
        goPrevious = u263.previous,
    })
    local u353 = SignalsReact.useSignalState(store.getCount)
    local u267 = SignalsReact.useSignalState(store.getItems)
    local u118 = SignalsReact.useSignalState(u263.getActiveIndex)
    local v13 = {u118, u353, u267, endReachedThreshold, onEndReached}

    React.useEffect(
        function()
            -- Line: 192
            -- upvalues: onEndReached (val), u353 (val), u118 (val), endReachedThreshold (val), u65 (val), u267 (val)
            if onEndReached ~= nil and not (u353 <= 0) then
                if u353 - endReachedThreshold <= u118 and u65.current ~= u267 then
                    u65.current = u267
                    onEndReached()
                end
            end
        end,
        v13
    )

    v13 = {u118, u353, u267, analytics, keyExtractor}
    React.useEffect(
        function()
            -- Line: 204
            -- upvalues: analytics (val), u353 (val), u267 (val), u118 (val), keyExtractor (val), u69 (val)
            local onItemImpression = if analytics == nil then nil else analytics.onItemImpression

            if onItemImpression ~= nil and not (u353 <= 0) then
                local v1
                local v2 = u267[u118]

                if v2 == nil then
                    return
                end

                if u69.current[if keyExtractor == nil then tostring(u118) else keyExtractor(v2, u118)] then
                    return
                end

                u69.current[v1] = true
                onItemImpression(u118, v2)
            end
        end,
        v13
    )

    v13 = {store, u263, analytics}
    local v14 = React.useMemo(
        function() -- Line: 221; upvalues: store (val), u263 (val), analytics (val)
            return {
                store = store,
                getActiveIndex = u263.getActiveIndex,
                getScrollState = u263.getScrollState,
                scrollToIndex = u263.scrollToIndex,
                next = u263.next,
                previous = u263.previous,
                removeItem = u263.removeItem,
                analytics = analytics,
            }
        end,
        v13
    )
    local u154 = React.useRef(false)
    local useEffect_3 = React.useEffect
    local v15 = {initialIndex, u353, store.getCurrentIndex, store.goToItem}

    useEffect_3(
        function() -- Line: 240; upvalues: u154 (val), initialIndex (val), u353 (val), store (val)
            if u154.current then
                return
            end

            if initialIndex == nil then
                u154.current = true
                return
            end

            if u353 < initialIndex then
                return
            end

            u154.current = true

            if initialIndex ~= store.getCurrentIndex(false) then
                store.goToItem(initialIndex)
            end
        end,
        v15
    )

    local v16 = {u263}
    React.useImperativeHandle(
        a1.controllerRef,
        function() -- Line: 259; upvalues: u263 (val)
            return u263
        end,
        v16
    )

    v13 = v8 + v5
    v15 = {}

    if not (v8 > 0) or not (u353 > 0) then
        v1 = a1
    else
        local createElement, v17, v18
        v16 = snapMath.getVisibleWindow(u118, overscan, u353)
        v1 = a1

        for i = v16.startIndex, v16.endIndex do
            v17 = u267[i]

            if v17 ~= nil then
                createElement = React.createElement
                v18 = {}
                v2 = if keyExtractor == nil then tostring(i) else keyExtractor(v17, i)
                v18.key = v2
                v18.index = i
                v18.item = v17
                v18.itemHeight = v8
                v18.stride = v13
                v18.getActiveIndex = u263.getActiveIndex
                v18.renderItem = renderItem

                table.insert(v15, (createElement(u66, v18)))
            end
        end
    end

    local createElement_2 = React.createElement
    local Provider = VerticalPagerContext.Provider
    local v19 = {}
    local createElement_3 = React.createElement
    local v20 = {
        BackgroundTransparency = 1,
        SelectionGroup = true,
        Active = active,
        AnchorPoint = v1.AnchorPoint,
        LayoutOrder = v1.LayoutOrder,
        Position = v1.Position,
        Selectable = active,
        SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
        SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
    }
    local Size = v1.Size or UDim2.fromScale(1, 1)
    v20.Size = Size
    v20.ZIndex = v1.ZIndex
    v20.ref = v12
    local v21 = {}
    local createElement_4 = React.createElement
    v2 = {
        AutomaticCanvasSize = Enum.AutomaticSize.None,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        CanvasSize = UDim2.new(1, 0, 0, if not (v8 > 0) then 0 else if not (u353 > 0) then 0 else (u353 - 1) * v13 + v8),
        ClipsDescendants = true,
        ScrollBarThickness = 0,
        ScrollingDirection = Enum.ScrollingDirection.Y,
    }
    local v22 = active

    if v22 then
        v22 = false

        if u353 > 1 then
            v22 = v11
        end
    end

    v2.ScrollingEnabled = v22
    v2.Selectable = false
    v2.Size = UDim2.fromScale(1, 1)
    v2.ref = v9
    v2[React.Change.AbsoluteSize] = v10
    v21.Scroller = createElement_4("ScrollingFrame", v2, v15)
    v19.Container = createElement_3("Frame", v20, v21)

    return createElement_2(
        Provider,
        {value = v14},
        v19
    )
end