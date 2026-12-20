-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.SduiVerticalFeed
-- Decompile time: 59.37 ms

local SduiSharedContent = script:FindFirstAncestor("SduiSharedContent")
local Parent = SduiSharedContent.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local useAnimateScrollViewToSelection = (require(Parent.AppBlox)).useAnimateScrollViewToSelection
local AppNavBar = require(Parent.AppNavBar)
local useNavBarPlacement = AppNavBar.useNavBarPlacement
local useLastInputMode = require(Parent.FocusNavigationUtils).useLastInputMode
local Responsive = require(Parent.Responsive)
local usePreferredInput = Responsive.usePreferredInput
local AppCommonLib = require(Parent.AppCommonLib)
local ScrollMovementDirection = (require(Parent.RobloxAppEnums)).ScrollMovementDirection

require(Parent.SduiCompat)
require(Parent.SduiCoreSystem)

local DiscoveryTypes = require(Parent.DiscoveryTypes)
local CollectionLayoutStoreProvider = (require(Parent.CollectionViews)).CollectionLayoutStoreProvider
local SduiFeedContext = require(Parent.SduiSharedUtilities).SduiFeedContext
local SduiStickyHeader = require(SduiSharedContent.Components.SduiStickyHeader)
local PullToRefreshSpinner = (require(Parent.AppPageShell)).PullToRefreshSpinner
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local tutils = require(Parent.tutils)
local useVerticalScrolledToEndThreshold = require(SduiSharedContent.Components.useVerticalScrolledToEndThreshold)
local useProgressiveRowCap = require(SduiSharedContent.Components.useProgressiveRowCap)
local useProgressiveItemCapOnScroll = require(SduiSharedContent.Components.useProgressiveItemCapOnScroll)
local buildSduiFeedChildren = require(SduiSharedContent.Components.buildSduiFeedChildren)
local SduiFeedImpressionsDetector = require(Parent.SduiSharedUtilities).SduiFeedImpressionsDetector
local SduiPoolLayoutStoreWiring = require(Parent.SduiSharedUtilities).SduiPoolLayoutStoreWiring
local SduiVerticalFeedRules = require(Parent.SduiSharedUtilities).SduiVerticalFeedRules
local useFeedVideoScrollCallbacks = require(Parent.SduiSharedUtilities).useFeedVideoScrollCallbacks
local BackToTopButton = require(SduiSharedContent.Components.BackToTopButton)
local ScrollDetector = require(Parent.ScrollTelemetry).ScrollDetector
local createScrollIntervalPerformanceTracker = require(Parent.IntervalPerformanceTracker).createScrollIntervalPerformanceTracker
local ViewportVideoAutoplaySync = (require(Parent.VideoUtils)).ViewportVideoAutoplaySync
local SharedFlags = require(Parent.SharedFlags)
local FFlagAppIaScrollAway = SharedFlags.FFlagAppIaScrollAway
local FFlagSduiOptionSelectorFeed = SharedFlags.FFlagSduiOptionSelectorFeed
local FFlagLuaAppSduiHomeFriendCarousel = SharedFlags.FFlagLuaAppSduiHomeFriendCarousel
local u131 = game:DefineFastInt("SduiVerticalFeedScrollInitialNumRows", 4)
local u137 = game:DefineFastInt("SduiVerticalFeedScrollLoadNumRows", 3)
local u143 = game:DefineFastInt("SduiVerticalFeedScrollPreloadDistancePx", 2000)
local u149 = game:DefineFastInt("SduiVerticalFeedScrollUnderfillDebounceMs", 50)
local u155 = game:DefineFastFlag("SduiEnableBackToTop", false)
local FFlagSduiPageCanvasCollectionLayout = SharedFlags.FFlagSduiPageCanvasCollectionLayout
local FFlagLuaAppMediaGalleryGamepadSupport = SharedFlags.FFlagLuaAppMediaGalleryGamepadSupport
local FFlagAppPageShellScrollToTopFocus = SharedFlags.FFlagAppPageShellScrollToTopFocus
local FFlagSduiVerticalFeedScrollTelemetry = SharedFlags.FFlagSduiVerticalFeedScrollTelemetry
local FFlagSduiIndividualFeedItemSpacing = SharedFlags.FFlagSduiIndividualFeedItemSpacing
local FFlagSduiSamePoolFeedItemSpacing = SharedFlags.FFlagSduiSamePoolFeedItemSpacing
local FFlagSduiVerticalFeedShowNavOnScrollTop = require(SduiSharedContent.Flags.FFlagSduiVerticalFeedShowNavOnScrollTop)
local u168 = Signals.createSignal(nil)
local u171 = table.freeze({})

local function getFeedItemRowCount(a1, a2) -- Line: 166
    local numberOfRowsGetter = a1.numberOfRowsGetter

    if numberOfRowsGetter ~= nil then
        local v1 = numberOfRowsGetter(a2)

        if v1 > 0 then
            return v1
        end
    end

    return 1
end

local function useProgressiveRowCapWithScroll(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 177
    -- upvalues: useProgressiveRowCap (val), React (val), Signals (val), u168 (val), u171 (val), tutils (val)
    -- upvalues: SignalsReact (val), useProgressiveItemCapOnScroll (val), u131 (val), u137 (val), u143 (val)
    -- types: a1: table?, a2: number?, a3: number?, a4: number?, a5: boolean?, a6: table?, a7: table?, a8: number
    local v1
    local v2, v3 = useProgressiveRowCap(if not a1 then 0 else #a1, a2, a3, a4)
    local v4 = {a1, a5}
    local v5 = if not a5 then nil else a6
    local v6 = if not a5 then nil else a7
    v4, v1 = useProgressiveItemCapOnScroll(
        SignalsReact.useSignalState(
            (React.useMemo(
                function()
                    -- Line: 196
                    -- upvalues: Signals (upval), u168 (upval), a5 (val), u171 (upval), a1 (val), tutils (upval)
                    return Signals.createComputed(
                        function(a1_2) -- Line: 197; upvalues: u168 (upval), a5 (upval), u171 (upval), a1 (upval)
                            u168(a1_2)

                            if not a5 then
                                return u171
                            end

                            local v1 = table.create(if not a1 then 0 else #a1)

                            if a1 then
                                local numberOfRowsGetter, v2, v3
                                local v4 = nil
                                local v5 = nil

                                for i, j in a1, v4, v5 do
                                    numberOfRowsGetter = j.numberOfRowsGetter

                                    if numberOfRowsGetter == nil then
                                        v2 = 1
                                    else
                                        v3 = numberOfRowsGetter(a1_2)
                                        v2 = if not (v3 > 0) then 1 else v3
                                    end

                                    v1[i] = v2
                                end
                            end

                            return v1
                        end,
                        tutils.shallowEqual
                    )
                end,
                v4
            ))
        ),
        u131,
        u137,
        v5,
        v6,
        u143,
        a8
    )

    if a5 then
        return (math.min(v2, v4)), v3 or v1
    end

    return v2, v3
end

return React.memo(function(a1)
    -- Line: 230
    -- upvalues: FFlagSduiOptionSelectorFeed (val), useTokens (val), useNavBarPlacement (val)
    -- upvalues: SduiVerticalFeedRules (val), usePreferredInput (val), Responsive (val), React (val), AppCommonLib (val)
    -- upvalues: FFlagLuaAppSduiHomeFriendCarousel (val), ScrollMovementDirection (val)
    -- upvalues: FFlagSduiVerticalFeedShowNavOnScrollTop (val), FFlagAppIaScrollAway (val), AppNavBar (val)
    -- upvalues: FFlagSduiSamePoolFeedItemSpacing (val), u155 (val), FFlagSduiVerticalFeedScrollTelemetry (val)
    -- upvalues: createScrollIntervalPerformanceTracker (val), useAnimateScrollViewToSelection (val)
    -- upvalues: FFlagLuaAppMediaGalleryGamepadSupport (val), useLastInputMode (val), useFeedVideoScrollCallbacks (val)
    -- upvalues: useProgressiveRowCapWithScroll (val), u149 (val), useVerticalScrolledToEndThreshold (val)
    -- upvalues: BackToTopButton (val), FFlagSduiIndividualFeedItemSpacing (val), SduiPoolLayoutStoreWiring (val)
    -- upvalues: SduiFeedImpressionsDetector (val), buildSduiFeedChildren (val), FFlagAppPageShellScrollToTopFocus (val)
    -- upvalues: DiscoveryTypes (val), SduiFeedContext (val), FFlagSduiPageCanvasCollectionLayout (val)
    -- upvalues: CollectionLayoutStoreProvider (val), View (val), ViewportVideoAutoplaySync (val), ScrollDetector (val)
    -- upvalues: SduiStickyHeader (val), PullToRefreshSpinner (val)
    -- types: a1: table
    local loadingFeedItems, samePoolFeedItemGap, v1, v2, v3, v4, viewportVideoAutoplayController
    local analyticsContext = a1.analyticsContext
    local sduiContext = a1.sduiContext
    local videoPlaybackContext = sduiContext.videoPlaybackContext
    local feedItems = if not FFlagSduiOptionSelectorFeed then nil else a1.feedItems
    local feedItems_2 = if not FFlagSduiOptionSelectorFeed then nil else a1.loadingFeedItems

    if not feedItems_2 then
        feedItems_2 = a1.feedItems
    end

    local debugName = a1.debugName
    local contentTag = a1.contentTag or a1.defaultContentTag
    local v5 = false

    if contentTag ~= nil then
        v5 = contentTag ~= ""
    end

    local v6 = useTokens()
    local u33 = false

    if a1.stickyItems ~= nil then
        u33 = #a1.stickyItems > 0
    end

    local v7 = a1.onRefresh ~= nil
    local stickyContentTag = a1.stickyContentTag or a1.defaultStickyContentTag
    local stickyBackgroundStyle = a1.stickyBackgroundStyle or v6.Color.Surface.Surface_0
    local stickyPaddingTop = a1.stickyPaddingTop or v6.Gap.Medium
    local stickyPaddingBottom = a1.stickyPaddingBottom or v6.Gap.Medium
    local gapBetweenStickyItems = a1.gapBetweenStickyItems or v6.Gap.Medium
    local gapAfterStickyItems = a1.gapAfterStickyItems

    if not gapAfterStickyItems then
        gapAfterStickyItems = v6.Gap.Medium
    end

    local v8 = useNavBarPlacement()
    local impressionsTag = a1.impressionsTag

    if not impressionsTag then
        impressionsTag = sduiContext.routeName

        if not impressionsTag then
            impressionsTag = sduiContext.appPage
        end
    end

    local u103 = if not FFlagSduiOptionSelectorFeed then
        nil
    else
        if loadingFeedItems then nil else impressionsTag
    local u115, u116 = SduiVerticalFeedRules.getSelectionBehaviors(v8, a1.selectionBehaviorLeft, a1.selectionBehaviorRight)
    local v9 = usePreferredInput()
    local scrollBarThickness = a1.scrollBarThickness
        or (if v9 ~= Responsive.Input.Pointer then 0 else 4)
    local v10, v11 = React.useState(nil)
    local v12 = React.useRef(nil)
    local ownedScrollingFrameRef = if not FFlagSduiOptionSelectorFeed then
        v12
    else
        if not a1.ownedScrollingFrameRef then v12 else a1.ownedScrollingFrameRef
    local u144 = a1.scrollingFrameRef or ownedScrollingFrameRef
    local u148 = React.useRef(nil)
    local u152 = React.useRef(nil)

    if u152.current == nil then
        u152.current = AppCommonLib.Signal.new()
    end

    local u163 = React.useCallback(
        function() -- Line: 282; upvalues: u152 (val)
            u152.current:fire()
        end,
        {}
    )

    if FFlagSduiOptionSelectorFeed then
        local u172 = loadingFeedItems ~= nil
        local u176 = React.useRef(false)
        v1 = {u172, u163}

        React.useEffect(
            function() -- Line: 289; upvalues: u176 (val), u172 (val), u163 (val)
                if u176.current and not u172 then
                    u163()
                end

                u176.current = u172
            end,
            v1
        )
    end

    local u193 = nil
    local v13 = nil

    if FFlagLuaAppSduiHomeFriendCarousel then
        u193 = React.useRef(nil)

        if u193.current == nil then
            local refreshSignal = if not a1.refreshSignal then
                AppCommonLib.Signal.new()
            else
                a1.refreshSignal
            u193.current = refreshSignal
        end

        local useCallback_2 = React.useCallback
        v1 = {a1.onRefresh, u193}
        v13 = useCallback_2(
            function() -- Line: 306; upvalues: u193 (ref), a1 (val)
                if u193.current then
                    u193.current:fire()
                end

                if a1.onRefresh then
                    return a1.onRefresh()
                end

                return nil
            end,
            v1
        )
    end

    local u220 = React.useRef(0)
    local u225 = React.useRef(ScrollMovementDirection.Backward)
    local useCallback_3 = React.useCallback
    local v14 = {u163, a1.onScrollDirectionChanged}
    local u237 = useCallback_3(
        function(a1_2)
            -- Line: 322
            -- upvalues: u163 (val), a1 (val), FFlagSduiVerticalFeedShowNavOnScrollTop (upval)
            -- upvalues: FFlagAppIaScrollAway (upval), u220 (val), AppNavBar (upval), ScrollMovementDirection (upval)
            -- upvalues: u225 (val)
            -- types: a1_2: userdata
            u163()

            local onScrollDirectionChanged = a1.onScrollDirectionChanged

            if FFlagSduiVerticalFeedShowNavOnScrollTop and FFlagAppIaScrollAway then
                local Y = a1_2.CanvasPosition.Y

                if Y <= 0
                    and 0 < u220.current
                    and AppNavBar.getScrollAwayEnabled()
                    and AppNavBar.VisibilityControl.isEnabled() then
                    AppNavBar.VisibilityControl.show()
                end

                if not onScrollDirectionChanged then
                    u220.current = math.max(Y, 0)
                    return
                end
            end

            if not onScrollDirectionChanged then
                return
            end

            local Y_2 = a1_2.CanvasPosition.Y

            if Y_2 < 0 or Y_2 == u220.current then
                return
            end

            local Forward = if not (u220.current < Y_2) then
                ScrollMovementDirection.Backward
            else
                ScrollMovementDirection.Forward

            if Forward ~= u225.current then
                onScrollDirectionChanged(Forward)

                u225.current = Forward
            end

            u220.current = Y_2
        end,
        v14
    )
    local v15 = {u152, ownedScrollingFrameRef, u144}
    local v16 = React.useMemo(
        function() -- Line: 365; upvalues: u152 (val), u144 (val)
            return {scrollViewPositionChangedSignal = u152.current, verticalScrollingFrameRef = u144}
        end,
        v15
    )
    local gapBetweenFeedItems = a1.gapBetweenFeedItems

    if not gapBetweenFeedItems then
        gapBetweenFeedItems = v6.Gap.Large
    end

    if not FFlagSduiSamePoolFeedItemSpacing then
        samePoolFeedItemGap = nil
    else
        samePoolFeedItemGap = a1.samePoolFeedItemGap

        if not samePoolFeedItemGap then
            samePoolFeedItemGap = v6.Gap.Large
        end
    end

    local v17 = {u152, u144}
    local u299 = React.useMemo(
        function()
            -- Line: 384
            -- upvalues: u152 (val), u144 (val), FFlagLuaAppSduiHomeFriendCarousel (upval), u193 (ref)
            return {
                scrollViewPositionChangedSignal = u152.current,
                verticalScrollingFrameRef = u144,
                refreshSignal = if not FFlagLuaAppSduiHomeFriendCarousel then nil else u193.current,
            }
        end,
        v17
    )
    local u308 = nil

    if u155 then
        v2, v3 = React.useState(false)
        u308 = v2
        local u309 = v3
        local useEffect_2 = React.useEffect
        v4 = {u144, a1.enableBackToTop}

        useEffect_2(
            function() -- Line: 399; upvalues: a1 (val), u144 (val), u309 (ref)
                if not a1.enableBackToTop then
                    return
                end

                local current = u144.current

                if not current then
                    return
                end

                local function updateIsScrollable() -- Line: 408; upvalues: current (val), u309 (upval)
                    local Y = current.AbsoluteWindowSize.Y
                    local Y_2 = current.AbsoluteCanvasSize.Y

                    if Y < 0 or Y_2 < 0 then
                        return
                    end

                    u309(Y < Y_2)
                end

                local u5 = {}
                local v1 = (current:GetPropertyChangedSignal("AbsoluteWindowSize")):Connect(updateIsScrollable)
                local PropertyChangedSignal_2 = current:GetPropertyChangedSignal("AbsoluteCanvasSize")
                u5[1] = v1
                u5[2] = PropertyChangedSignal_2:Connect(updateIsScrollable)
                local Y = current.AbsoluteWindowSize.Y
                local Y_2 = current.AbsoluteCanvasSize.Y

                if not (Y < 0) and not (Y_2 < 0) then
                    u309(Y < Y_2)
                end

                return function() -- Line: 426; upvalues: u5 (val)
                    for i, j in u5 do
                        j:Disconnect()
                    end
                end
            end,
            v4
        )
    end

    if FFlagSduiVerticalFeedScrollTelemetry then
        local useEffect_3 = React.useEffect
        v4 = {u144, a1.scrollPerformanceIntervalName}

        useEffect_3(
            function() -- Line: 434; upvalues: a1 (val), u144 (val), createScrollIntervalPerformanceTracker (upval)
                local scrollPerformanceIntervalName = a1.scrollPerformanceIntervalName
                local current = u144.current

                if scrollPerformanceIntervalName ~= nil and current ~= nil then
                    local u7 = createScrollIntervalPerformanceTracker(scrollPerformanceIntervalName, current)
                    local u15 = (current:GetPropertyChangedSignal("CanvasPosition")):Connect(u7.onScrollTick)

                    return function() -- Line: 442; upvalues: u15 (val), u7 (val)
                        u15:Disconnect()
                        u7.cleanup()
                    end
                end
            end,
            v4
        )
    end

    local useEffect_4 = React.useEffect
    v4 = {a1.scrollingFrameRef, u163, u237}

    useEffect_4(
        function() -- Line: 449; upvalues: a1 (val), u220 (val), u237 (val), u163 (val)
            if a1.scrollingFrameRef and a1.scrollingFrameRef.current then
                local current = a1.scrollingFrameRef.current
                u220.current = current.CanvasPosition.Y
                local u11 = {}
                local v1 = (current:GetPropertyChangedSignal("CanvasPosition")):Connect(function()
                    -- Line: 458
                    -- upvalues: u237 (upval), current (val)
                    u237(current)
                end)
                local PropertyChangedSignal_2 = current:GetPropertyChangedSignal("AbsoluteCanvasSize")
                u11[1] = v1
                u11[2] = PropertyChangedSignal_2:Connect(u163)

                return function() -- Line: 464; upvalues: u11 (val)
                    for i, j in u11 do
                        j:Disconnect()
                    end
                end
            end

            return nil
        end,
        v4
    )

    useAnimateScrollViewToSelection(if not a1.scrollToSelectionAnimationManagedByParent then u144 else nil, 0.4, if not FFlagLuaAppMediaGalleryGamepadSupport then nil else a1.scrollToSelectionRevealOnly)

    v2 = useLastInputMode() ~= "Cursor"
    v3 = a1.thresholdFromEnd or 600
    local v18, v19 = useFeedVideoScrollCallbacks(if not videoPlaybackContext then nil else videoPlaybackContext.viewportVideoAutoplayController)
    local u472, v20 = useProgressiveRowCapWithScroll(feedItems_2, a1.initialNumToRender, a1.progressiveFillRate, a1.progressiveFillIntervalMs, a1.progressiveFillOnScroll, u144, u148, u149)

    useVerticalScrolledToEndThreshold(u144, v3, if not v20 then a1.onScrollToEnd else nil)

    local useMemo_3 = React.useMemo
    local v21 = {}
    local gapAfterFirstFeedItem = if not FFlagSduiIndividualFeedItemSpacing then
        nil
    else
        a1.gapAfterFirstFeedItem
    v21[1] = feedItems_2
    v21[2] = if not FFlagSduiOptionSelectorFeed then nil else feedItems
    v21[3] = debugName
    v21[4] = ownedScrollingFrameRef
    v21[5] = u152
    v21[6] = sduiContext
    v21[7] = analyticsContext
    v21[8] = gapBetweenFeedItems
    v21[9] = gapAfterFirstFeedItem
    v21[10] = if not FFlagSduiSamePoolFeedItemSpacing then nil else samePoolFeedItemGap
    v21[11] = impressionsTag
    v21[12] = if not FFlagSduiOptionSelectorFeed then nil else u103
    v21[13] = u115
    v21[14] = u116
    v21[15] = u33
    v21[16] = gapAfterStickyItems
    local feedTopMargin = a1.feedTopMargin
    local pageBottomPadding = a1.pageBottomPadding
    local enableBackToTop = if not u155 then nil else a1.enableBackToTop
    local defaultFocusRef = if not FFlagAppPageShellScrollToTopFocus then nil else a1.defaultFocusRef
    v21[17] = feedTopMargin
    v21[18] = u299
    v21[19] = v5
    v21[20] = pageBottomPadding
    v21[21] = enableBackToTop
    v21[22] = if not u155 then nil else u308
    v21[23] = u144
    v21[24] = u472
    v21[25] = defaultFocusRef
    local v22 = useMemo_3(
        function()
            -- Line: 514
            -- upvalues: feedItems_2 (val), FFlagSduiOptionSelectorFeed (upval), feedItems (val), a1 (val)
            -- upvalues: SduiVerticalFeedRules (upval), u155 (upval), u308 (ref), React (upval), BackToTopButton (upval)
            -- upvalues: u144 (val), sduiContext (val), FFlagSduiIndividualFeedItemSpacing (upval)
            -- upvalues: gapBetweenFeedItems (val), u148 (val), u33 (val), gapAfterStickyItems (val)
            -- upvalues: SduiPoolLayoutStoreWiring (upval), impressionsTag (val), SduiFeedImpressionsDetector (upval)
            -- upvalues: u152 (val), buildSduiFeedChildren (upval), debugName (val), u103 (val), u115 (val), u116 (val)
            -- upvalues: u299 (val), FFlagAppPageShellScrollToTopFocus (upval), DiscoveryTypes (upval), u472 (val)
            -- upvalues: FFlagSduiSamePoolFeedItemSpacing (upval), samePoolFeedItemGap (val)
            if feedItems_2 == nil then
                return nil
            end

            local v1 = if not FFlagSduiOptionSelectorFeed then feedItems_2 else feedItems
            local pageBottomPadding = a1.pageBottomPadding
                or SduiVerticalFeedRules.DEFAULT_BOTTOM_PADDING
            local v2 = {}
            local v3 = if not u155 or not a1.enableBackToTop or not u308 then
                React.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 1,
                        LayoutOrder = 1000000,
                        Size = UDim2.new(1, 0, 0, pageBottomPadding),
                    }
                )
            else
                React.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 1,
                        LayoutOrder = 1000000,
                        Size = UDim2.new(1, 0, 0, 0),
                        AutomaticSize = Enum.AutomaticSize.Y,
                    },
                    {
                        Layout = React.createElement(
                            "UIListLayout",
                            {
                                FillDirection = Enum.FillDirection.Vertical,
                                SortOrder = Enum.SortOrder.LayoutOrder,
                                Padding = UDim.new(0, 0),
                            }
                        ),
                        Spacer = React.createElement(
                            "Frame",
                            {
                                BackgroundTransparency = 1,
                                LayoutOrder = 1,
                                Size = UDim2.new(1, 0, 0, pageBottomPadding),
                            }
                        ),
                        BackToTop = React.createElement(
                            BackToTopButton,
                            {
                                layoutOrder = 2,
                                scrollingFrameRef = u144,
                                pageContext = sduiContext.appPage,
                            }
                        ),
                    }
                )
            v2.BottomSpacer = v3
            v2.UIListLayout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Vertical,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, if not FFlagSduiIndividualFeedItemSpacing then gapBetweenFeedItems else 0),
                    ref = u148,
                }
            )

            if not u33 or not gapAfterStickyItems or not (gapAfterStickyItems > 0) then
                v3 = nil
            else
                v3 = React.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 1,
                        LayoutOrder = 0,
                        Size = UDim2.new(1, 0, 0, if not FFlagSduiIndividualFeedItemSpacing then math.max(0, gapAfterStickyItems - gapBetweenFeedItems) else math.max(gapAfterStickyItems, gapBetweenFeedItems)),
                    }
                )
            end

            v2.StickyGap = v3

            if u33 or not a1.feedTopMargin or not (0 < a1.feedTopMargin) then
                v3 = nil
            else
                v3 = React.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 1,
                        LayoutOrder = 0,
                        Size = UDim2.new(1, 0, 0, if not FFlagSduiIndividualFeedItemSpacing then math.max(0, a1.feedTopMargin - gapBetweenFeedItems) else math.max(a1.feedTopMargin, gapBetweenFeedItems)),
                    }
                )
            end

            v2.NoStickyTopMargin = v3
            v2.PoolStoreLayoutStoreWiring = if sduiContext.configKey == nil then
                nil
            else
                React.createElement(
                    SduiPoolLayoutStoreWiring,
                    {configKey = sduiContext.configKey}
                )
            v2.FeedImpressionsDetector = if not impressionsTag or not v1 then
                nil
            else
                React.createElement(
                    SduiFeedImpressionsDetector,
                    {
                        sduiContext = sduiContext,
                        feedItems = v1,
                        parentRef = u144,
                        impressionsTag = impressionsTag,
                        scrollViewPositionChangedSignal = u152.current,
                    }
                )

            for i, j in (buildSduiFeedChildren({
                componentType = "VerticalFeed",
                configs = feedItems_2,
                sduiContext = sduiContext,
                debugName = debugName,
                impressionsTag = if not FFlagSduiOptionSelectorFeed then impressionsTag else u103,
                selectionBehaviorLeft = u115,
                selectionBehaviorRight = u116,
                extraLocalProps = u299,
                selectionOrderBase = if not FFlagAppPageShellScrollToTopFocus then
                    nil
                else
                    DiscoveryTypes.Constants.SORT_SELECTION_ORDER_BASE,
                defaultFocusRef = if not FFlagAppPageShellScrollToTopFocus then nil else a1.defaultFocusRef,
                maxConfigs = u472,
                gapBetweenFeedItems = if not FFlagSduiIndividualFeedItemSpacing then nil else gapBetweenFeedItems,
                gapAfterFirstFeedItem = if not FFlagSduiIndividualFeedItemSpacing then nil else a1.gapAfterFirstFeedItem,
                samePoolFeedItemGap = if not FFlagSduiSamePoolFeedItemSpacing then nil else samePoolFeedItemGap,
            })) do
                v2[i] = j
            end

            return v2
        end,
        v21
    )

    if v16 then
        v22 = React.createElement(
            SduiFeedContext.Provider,
            {value = v16},
            v22
        )
    end

    if not FFlagSduiPageCanvasCollectionLayout or not a1.disableCollectionLayoutStoreProvider then
        v22 = React.createElement(
            CollectionLayoutStoreProvider,
            {container = v10},
            v22
        )
    end

    v21 = {["size-full-0 auto-y"] = true}

    if v5 then
        v21[contentTag] = true
    end

    v22 = React.createElement(
        View,
        {tag = v21, LayoutOrder = a1.layoutOrder, ref = v11},
        v22
    )
    v22 = React.createElement(
        React.Fragment,
        nil,
        {
            Content = v22,
            ViewportVideoAutoplaySync = if not viewportVideoAutoplayController then
                nil
            else
                React.createElement(
                    ViewportVideoAutoplaySync,
                    {
                        viewportAutoplayController = viewportVideoAutoplayController,
                        scrollingFrameRef = u144,
                    }
                ),
            ScrollDetector = if not viewportVideoAutoplayController then
                nil
            else
                React.createElement(
                    ScrollDetector,
                    {scrollingFrameRef = u144, onScrollStart = v18, onScrollSettled = v19}
                ),
        }
    )

    if a1.scrollingFrameRef ~= nil then
        return v22
    end

    local createElement_7 = React.createElement
    local v23 = {
        LayoutOrder = 3,
        ref = ownedScrollingFrameRef,
        [React.Change.CanvasPosition] = u237,
        [React.Change.CanvasSize] = u163,
    }
    local Color3 = if not a1.backgroundStyle then
        v6.Color.Surface.Surface_0.Color3
    else
        a1.backgroundStyle.Color3
    v23.BackgroundColor3 = Color3
    v23.BackgroundTransparency = if not a1.backgroundStyle then
        nil
    else
        a1.backgroundStyle.Transparency
    v23.Size = UDim2.fromScale(1, 0)
    v23.CanvasSize = UDim2.new(1, 0, 0, 0)
    v23.AutomaticCanvasSize = Enum.AutomaticSize.Y
    v23.BorderSizePixel = 0
    v23.ScrollBarThickness = scrollBarThickness
    v23.ElasticBehavior = Enum.ElasticBehavior.Always
    v23.ScrollingDirection = Enum.ScrollingDirection.Y
    v23.Selectable = false
    v23.ScrollingEnabled = not v2
    v23.ClipsDescendants = false
    local v24 = createElement_7(
        "ScrollingFrame",
        v23,
        {
            FlexFill = React.createElement(
                "UIFlexItem",
                {FlexMode = Enum.UIFlexMode.Fill}
            ),
            Content = v22,
        }
    )
    local createElement_9 = React.createElement
    local v25 = {tag = "size-full", LayoutOrder = a1.layoutOrder}
    v25.layout = {
        FillDirection = Enum.FillDirection.Vertical,
        SortOrder = Enum.SortOrder.LayoutOrder,
    }
    local v26 = {
        Sticky = if not u33 then
            nil
        else
            React.createElement(
                SduiStickyHeader,
                {
                    zIndex = 2,
                    stickyItems = a1.stickyItems,
                    sduiContext = sduiContext,
                    debugName = ("%*.StickyHeader"):format(debugName),
                    contentTag = stickyContentTag,
                    backgroundStyle = stickyBackgroundStyle,
                    paddingTop = stickyPaddingTop,
                    paddingBottom = stickyPaddingBottom,
                    gapBetweenItems = gapBetweenStickyItems,
                    extraLocalProps = u299,
                    impressionsTag = impressionsTag,
                    selectionBehaviorLeft = u115,
                    selectionBehaviorRight = u116,
                }
            ),
    }
    v26.RefreshSpinner = if not v7 then
        nil
    else
        React.createElement(
            PullToRefreshSpinner,
            {
                LayoutOrder = 2,
                onRefresh = if not FFlagLuaAppSduiHomeFriendCarousel then a1.onRefresh else v13,
                scrollingFrameRef = ownedScrollingFrameRef,
                appEventName = sduiContext.appPage,
            }
        )
    v26.Scroll = v24

    return (createElement_9(View, v25, v26))
end)