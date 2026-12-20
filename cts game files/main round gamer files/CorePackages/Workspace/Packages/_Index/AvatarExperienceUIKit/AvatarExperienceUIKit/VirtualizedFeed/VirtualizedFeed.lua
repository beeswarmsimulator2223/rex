-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceUIKit.AvatarExperienceUIKit.VirtualizedFeed.VirtualizedFeed
-- Decompile time: 15.99 ms

local UserGameSettings = UserSettings():GetService("UserGameSettings")
local Parent = script:FindFirstAncestor("AvatarExperienceUIKit").Parent
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local FFlagAXVirtualizedFeedVerticalPadding = require(Parent.SharedFlags).FFlagAXVirtualizedFeedVerticalPadding
local FFlagAXSduiFeedBackToTopAndNavClearance = require(Parent.AvatarExperienceFlags).FFlagAXSduiFeedBackToTopAndNavClearance
local FFlagAXSduiFeedSkipScrollWithoutContent = require(Parent.AvatarExperienceFlags).FFlagAXSduiFeedSkipScrollWithoutContent
local FFlagAXFixVirtualizedFeedUpdateDepth = require(script.Parent.FFlagAXFixVirtualizedFeedUpdateDepth)
local Foundation = require(Parent.Foundation)
local Button = Foundation.Button
local ButtonVariant = Foundation.Enums.ButtonVariant
local View = Foundation.View
local Loading = Foundation.Loading
local IconSize = Foundation.Enums.IconSize
local VirtualizedList = require(Parent.VirtualizedList)
local FlatList = VirtualizedList.FlatList
local ScrollView = VirtualizedList.ScrollView
local isFeedContentScrollable = require(script.Parent.isFeedContentScrollable)
local FFlagAXScrollTelemetryIntegration2 = require(Parent.SharedFlags).FFlagAXScrollTelemetryIntegration2
local useFlatListScrollPerformanceTracker = require(script.Parent.useFlatListScrollPerformanceTracker)
local u66 = {BackgroundTransparency = 1, BorderSizePixel = 0}
local u67 = {
    Selectable = false,
    BackgroundTransparency = 1,
    ScrollBarThickness = 0,
    BorderSizePixel = 0,
    ClipsDescendants = false,
    ElasticBehavior = Enum.ElasticBehavior.Always,
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
}
local u70 = {backToTop = "Feature.GamePage.Action.BackToTop"}

local function getNativeScrollingFrameRef(a1) -- Line: 56; types: a1: table
    if a1.current ~= nil then
        local v1 = a1.current:getNativeScrollRef()

        if v1 ~= nil then
            return v1._nativeRef
        end
    end

    return nil
end

local function renderScrollViewSkippingScrollsWithoutContent(a1)
    -- Line: 73
    -- upvalues: React (val), ScrollView (val)
    -- types: a1: table
    local onScroll = a1.onScroll
    local v1 = table.clone(a1)

    function v1.onScroll(a1) -- Line: 76; upvalues: onScroll (val); types: a1: userdata
        if onScroll ~= nil and a1:GetChildren()[1] ~= nil then
            onScroll(a1)
        end
    end

    return React.createElement(ScrollView, v1)
end

local function VirtualizedFeedBackToTopButton(a1)
    -- Line: 89
    -- upvalues: useLocalization (val), u70 (val), React (val), Button (val), ButtonVariant (val)
    -- types: a1: table
    local v1 = useLocalization(u70)
    local createElement = React.createElement
    local v2 = {}
    local text = a1.text or v1.backToTop
    v2.text = text
    v2.variant = ButtonVariant.Link
    v2.onActivated = a1.onActivated

    return createElement(Button, v2)
end

local u75 = if not FFlagAXSduiFeedBackToTopAndNavClearance then
    "row align-y-center align-x-center padding-xlarge"
else
    "row align-x-center align-y-center size-full-0 auto-y padding-xlarge"

local function VirtualizedFeedFooterLayout(a1)
    -- Line: 107
    -- upvalues: React (val), View (val), u75 (val)
    -- types: a1: table
    return React.createElement(
        View,
        {tag = u75},
        a1.children
    )
end

local function createFooterComponent(a1)
    -- Line: 168
    -- upvalues: React (val), VirtualizedFeedFooterLayout (val)
    -- types: a1: table
    if a1.shouldWrap then
        return (React.createElement(
            VirtualizedFeedFooterLayout,
            {},
            a1.footerContent
        ))
    end

    return a1.footerContent
end

return React.forwardRef(function(a1, a2)
    -- Line: 177
    -- upvalues: FFlagAXVirtualizedFeedVerticalPadding (val), React (val), FFlagAXScrollTelemetryIntegration2 (val)
    -- upvalues: useFlatListScrollPerformanceTracker (val), FFlagAXSduiFeedBackToTopAndNavClearance (val)
    -- upvalues: FFlagAXFixVirtualizedFeedUpdateDepth (val), isFeedContentScrollable (val), UserGameSettings (val)
    -- upvalues: VirtualizedFeedBackToTopButton (val), Loading (val), IconSize (val), View (val)
    -- upvalues: VirtualizedFeedFooterLayout (val), FlatList (val), u66 (val), u67 (val)
    -- upvalues: FFlagAXSduiFeedSkipScrollWithoutContent (val), renderScrollViewSkippingScrollsWithoutContent (val)
    -- types: a1: table
    local v1, v2, v3, v4, v5, v6, v7, v8
    local v9 = a1.horizontalPadding or 0
    local u7 = FFlagAXVirtualizedFeedVerticalPadding and a1.verticalPadding or 0
    local v10 = a1.shouldWrapFooter ~= false
    local u15 = React.useRef(nil)
    local useCallback = React.useCallback
    local v11 = {a1.flatListRef}
    local v12 = useCallback(
        function(a1_2) -- Line: 183; upvalues: u15 (val), a1 (val)
            u15.current = a1_2
            local flatListRef = a1.flatListRef

            if flatListRef then
                if typeof(flatListRef) == "function" then
                    flatListRef(a1_2)
                    return
                end

                if typeof(flatListRef) == "table" then
                    flatListRef.current = a1_2
                end
            end
        end,
        v11
    )

    if FFlagAXScrollTelemetryIntegration2 then
        useFlatListScrollPerformanceTracker(a1.scrollPerformanceIntervalName, u15)
    end

    local v13, u32 = React.useState(false)
    local v14 = nil
    local v15 = nil
    local u54 = nil
    local v16 = nil
    local u95 = nil

    if FFlagAXSduiFeedBackToTopAndNavClearance and not FFlagAXFixVirtualizedFeedUpdateDepth then
        local v17
        v1, v17 = React.useState(0)
        v14 = v1
        local u47 = v17
        v1, v17 = React.useState(0)
        v15 = v1
        u54 = v17
        v16 = React.useCallback(
            function(a1, a2) -- Line: 218; upvalues: u47 (ref); types: a1: number, a2: number
                u47(a2)
            end,
            {}
        )
    end

    if FFlagAXSduiFeedBackToTopAndNavClearance and FFlagAXFixVirtualizedFeedUpdateDepth then
        local u66_2 = React.useRef(0)
        local u70 = React.useRef(0)
        v4 = {u7}
        local u81 = React.useCallback(
            function()
                -- Line: 229
                -- upvalues: u32 (val), isFeedContentScrollable (upval), u66_2 (val), u70 (val), u7 (val)
                u32(isFeedContentScrollable(u66_2.current, u70.current, u7))
            end,
            v4
        )
        v5 = {u81}
        v16 = React.useCallback(
            function(a1, a2) -- Line: 234; upvalues: u66_2 (val), u81 (val); types: a1: number, a2: number
                u66_2.current = a2
                u81()
            end,
            v5
        )
        v5 = {u81}
        u95 = React.useCallback(
            function(a1) -- Line: 238; upvalues: u70 (val), u81 (val); types: a1: number
                u70.current = a1
                u81()
            end,
            v5
        )
    end

    v1 = React.useCallback(
        function() -- Line: 244; upvalues: u15 (val), UserGameSettings (upval)
            if u15.current then
                u15.current:scrollToOffset({offset = 0, animated = not UserGameSettings.ReducedMotion})
            end
        end,
        {}
    )

    if not FFlagAXSduiFeedBackToTopAndNavClearance then
        local _nativeRef

        if u15.current == nil then
            _nativeRef = nil
        else
            v2 = u15.current:getNativeScrollRef()
            _nativeRef = if v2 == nil then nil else v2._nativeRef
        end

        v4 = {_nativeRef}
        React.useEffect(
            function() -- Line: 256; upvalues: _nativeRef (val), u32 (val)
                local u0 = {}

                local function sizeChangeHandler() -- Line: 259; upvalues: _nativeRef (upval), u32 (upval)
                    if _nativeRef ~= nil and _nativeRef.current ~= nil then
                        local current = _nativeRef.current
                        u32(current.AbsoluteWindowSize.Y < current.AbsoluteCanvasSize.Y)
                    end
                end

                if _nativeRef and _nativeRef.current then
                    table.insert(u0, ((_nativeRef.current:GetPropertyChangedSignal("AbsoluteCanvasSize")):Connect(sizeChangeHandler)))
                    table.insert(u0, ((_nativeRef.current:GetPropertyChangedSignal("AbsoluteWindowSize")):Connect(sizeChangeHandler)))

                    if _nativeRef ~= nil and _nativeRef.current ~= nil then
                        local current = _nativeRef.current
                        u32(current.AbsoluteWindowSize.Y < current.AbsoluteCanvasSize.Y)
                    end
                end

                return function() -- Line: 277; upvalues: u0 (val)
                    for i, j in u0 do
                        j:Disconnect()
                    end
                end
            end,
            v4
        )
    end

    local footerContent_2 = nil

    if not FFlagAXSduiFeedBackToTopAndNavClearance then
        local ListFooterComponent_2 = if a1.ListFooterComponent then
            a1.ListFooterComponent
        else
            if not a1.isEndOfList then
                if not a1.isLoading then
                    nil
                else
                    React.createElement(
                        Loading,
                        {size = IconSize.Medium}
                    )
            else
                if v13 then
                    React.createElement(
                        VirtualizedFeedBackToTopButton,
                        {text = a1.scrollToTopLabel, onActivated = v1}
                    )
                else
                    if not a1.isLoading then
                        nil
                    else
                        React.createElement(
                            Loading,
                            {size = IconSize.Medium}
                        )

        if not ListFooterComponent_2 then
            footerContent_2 = nil
        else
            v3 = {footerContent = ListFooterComponent_2, shouldWrap = v10}
            footerContent_2 = if not v3.shouldWrap then
                v3.footerContent
            else
                React.createElement(
                    VirtualizedFeedFooterLayout,
                    {},
                    v3.footerContent
                )
        end
    else
        v3 = (if not FFlagAXFixVirtualizedFeedUpdateDepth then
            isFeedContentScrollable(v14 or 0, v15 or 0, u7)
        else
            v13)
            and a1.isEndOfList == true
        local ListFooterComponent = if a1.ListFooterComponent then
            a1.ListFooterComponent
        else
            if v3 then
                React.createElement(
                    VirtualizedFeedBackToTopButton,
                    {text = a1.scrollToTopLabel, onActivated = v1}
                )
            else
                if not a1.isLoading then
                    nil
                else
                    React.createElement(
                        Loading,
                        {size = IconSize.Medium}
                    )
        local u188 = a1.endOfListBottomPadding or 0
        local v18 = {u188}
        v6 = React.useMemo(
            function() -- Line: 307; upvalues: u188 (val)
                if u188 <= 0 then
                    return nil
                end

                return {bottom = UDim.new(0, u188)}
            end,
            v18
        )

        if v6 then
            local footerContent
            local createElement_3 = React.createElement
            v8 = {}

            if not ListFooterComponent then
                footerContent = nil
            else
                local v19 = {footerContent = ListFooterComponent, shouldWrap = v10}
                footerContent = if not v19.shouldWrap then
                    v19.footerContent
                else
                    React.createElement(
                        VirtualizedFeedFooterLayout,
                        {},
                        v19.footerContent
                    )
            end

            v8.FooterContent = footerContent
            footerContent_2 = createElement_3(
                View,
                {tag = "size-full-0 auto-y", padding = v6},
                v8
            )
        elseif ListFooterComponent then
            v7 = {footerContent = ListFooterComponent, shouldWrap = v10}
            footerContent_2 = if not v7.shouldWrap then
                v7.footerContent
            else
                React.createElement(
                    VirtualizedFeedFooterLayout,
                    {},
                    v7.footerContent
                )
        end
    end

    local useCallback_7 = React.useCallback
    v4 = {a1.onScroll}
    v2 = useCallback_7(
        function(a1_2) -- Line: 359; upvalues: a1 (val)
            if a1.onScroll then
                a1.onScroll(a1_2.CanvasPosition.Y)
            end
        end,
        v4
    )
    local useCallback_8 = React.useCallback
    v5 = {a1.onContainerWidthChanged, u95}
    v3 = useCallback_8(
        function(a1_2)
            -- Line: 365
            -- upvalues: a1 (val), FFlagAXSduiFeedBackToTopAndNavClearance (upval), u54 (ref)
            -- upvalues: FFlagAXFixVirtualizedFeedUpdateDepth (upval), u95 (ref)
            if a1.onContainerWidthChanged then
                a1.onContainerWidthChanged(a1_2.AbsoluteSize.X)
            end

            if FFlagAXSduiFeedBackToTopAndNavClearance and u54 then
                u54(a1_2.AbsoluteSize.Y)
            end

            if FFlagAXFixVirtualizedFeedUpdateDepth and u95 then
                u95(a1_2.AbsoluteSize.Y)
            end
        end,
        v5
    )
    local createElement_6 = React.createElement
    v6 = {}
    v6.BackgroundColor3 = a1.backgroundColor
    v6.BackgroundTransparency = if a1.backgroundTransparency == nil then
        if not a1.backgroundColor then 1 else 0
    else
        a1.backgroundTransparency
    v6.BorderSizePixel = 0
    local Size = a1.Size or UDim2.new(1, 0, 1, 0)
    v6.Size = Size
    v6.ClipsDescendants = if a1.clipsDescendants == nil then true else a1.clipsDescendants
    v6.LayoutOrder = a1.LayoutOrder
    v6[React.Change.AbsoluteSize] = v3
    v6.ref = a2
    v7 = {}
    v7.UIPadding = if v9 > 0 then
        React.createElement(
            "UIPadding",
            {
                PaddingLeft = UDim.new(0, v9),
                PaddingRight = UDim.new(0, v9),
                PaddingTop = UDim.new(0, u7),
                PaddingBottom = UDim.new(0, u7),
            }
        )
    else
        if not (u7 > 0) then
            nil
        else
            React.createElement(
                "UIPadding",
                {
                    PaddingLeft = UDim.new(0, v9),
                    PaddingRight = UDim.new(0, v9),
                    PaddingTop = UDim.new(0, u7),
                    PaddingBottom = UDim.new(0, u7),
                }
            )
    local createElement_8 = React.createElement
    v8 = {UNSTABLE_forceSiblingLayoutUpdate = true, showDefaultLoadingIndicators = true}
    v8.data = a1.data
    v8.renderItem = a1.renderItem
    v8.windowSize = a1.windowSize or 21
    v8.initialNumToRender = a1.initialNumToRender or 8
    v8.maxToRenderPerBatch = a1.maxToRenderPerBatch or 1
    v8.updateCellsBatchingPeriod = a1.updateCellsBatchingPeriod or 30
    v8.scrollEventThrottle = a1.scrollEventThrottle or 0
    v8.ref = v12
    v8.contentContainerStyle = u66
    v8.style = u67
    v8.onScroll = v2
    v8.onContentSizeChange = if not FFlagAXSduiFeedBackToTopAndNavClearance then nil else v16
    v8.onEndReachedThreshold = a1.onEndReachedThreshold
    v8.onEndReached = a1.onEndReached
    v8.ListHeaderComponent = a1.ListHeaderComponent
    v8.ListFooterComponent = footerContent_2
    v8.scrollEnabled = a1.scrollEnabled
    v8.renderScrollComponent = if not FFlagAXSduiFeedSkipScrollWithoutContent then
        nil
    else
        if not a1.skipScrollWithoutContent then nil else renderScrollViewSkippingScrollsWithoutContent
    v7.FeedFlatList = createElement_8(FlatList, v8)

    return (createElement_6("Frame", v6, v7))
end)