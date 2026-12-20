-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppPageShell.AppPageShell.Page
-- Decompile time: 17.92 ms

local AppPageShell = script:FindFirstAncestor("AppPageShell")
local Parent = AppPageShell.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Responsive = require(Parent.Responsive)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local View = Foundation.View
local useDeviceInsets = Responsive.useDeviceInsets
local PageConstants = require(AppPageShell.PageConstants)
local PageContext = require(AppPageShell.PageContext)
local PageStickyHeader = require(AppPageShell.PageStickyHeader)

require(AppPageShell.PageTypes)

local PageWholeContent = require(AppPageShell.PageWholeContent)
local PullToRefreshSpinner = require(AppPageShell.PullToRefreshSpinner)
local createFeedContextAdapter = require(AppPageShell.createFeedContextAdapter)
local createPageScrollStore = require(AppPageShell.createPageScrollStore)
local resolveCompositionTags = require(AppPageShell.resolveCompositionTags)
local computeStickyOffset = require(AppPageShell.computeStickyOffset)
local SharedFlags = require(Parent.SharedFlags)
local FFlagAppPageShellScrollTelemetry = SharedFlags.FFlagAppPageShellScrollTelemetry
local FFlagSduiPageListContent = SharedFlags.FFlagSduiPageListContent
local PageContentMode = PageConstants.PageContentMode
local u65 = table.freeze({contentMode = PageContentMode.Scroll, content = table.freeze({})})

local function buildTag(a1, a2) -- Line: 85; types: a1: string, a2: string?
    if a2 then
        return (("%* %*"):format(a1, a2))
    end

    return a1
end

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 96
        -- upvalues: u65 (val), useDeviceInsets (val), React (val), computeStickyOffset (val)
        -- upvalues: createPageScrollStore (val), FFlagAppPageShellScrollTelemetry (val), FFlagSduiPageListContent (val)
        -- upvalues: PageContentMode (val), Signals (val), SignalsReact (val), createFeedContextAdapter (val)
        -- upvalues: resolveCompositionTags (val), AppPageShell (val), PageWholeContent (val)
        -- upvalues: PullToRefreshSpinner (val), PageContext (val), View (val), PageStickyHeader (val)
        -- types: a1: table
        local scrollAwayHeight, v1, v2
        local contentConfig = a1.contentConfig or u65
        local contentMode = contentConfig.contentMode
        local onScrollToEnd = a1.onScrollToEnd
        local onScrollToEndThreshold = a1.onScrollToEndThreshold
        local composition = a1.composition
        local chrome = a1.chrome
        local stickyHeaderSlot = a1.stickyHeaderSlot
        local height = if not chrome then 0 else chrome.height

        if not chrome then
            scrollAwayHeight = 0
        else
            scrollAwayHeight = chrome.scrollAwayHeight

            if not scrollAwayHeight then
                scrollAwayHeight = chrome.height
            end
        end

        local liveHeightBinding = if not chrome then nil else chrome.liveHeightBinding
        local top = useDeviceInsets().top
        local v3 = {liveHeightBinding, height, scrollAwayHeight, top}
        local u40 = React.useMemo(
            function()
                -- Line: 110
                -- upvalues: liveHeightBinding (val), height (val), computeStickyOffset (upval), scrollAwayHeight (val)
                -- upvalues: top (val)
                if liveHeightBinding ~= nil and not (height <= 0) then
                    return liveHeightBinding:map(function(a1)
                        -- Line: 114
                        -- upvalues: computeStickyOffset (upval), scrollAwayHeight (upval), top (upval), height (upval)
                        -- types: a1: number
                        return (math.clamp(-(computeStickyOffset(a1, scrollAwayHeight, top)), 0, height))
                    end)
                end

                return nil
            end,
            v3
        )
        local u47 = React.useRef(onScrollToEnd)
        u47.current = onScrollToEnd
        local scrollPerformanceIntervalName = a1.scrollPerformanceIntervalName
        local u56 = React.useMemo(
            function()
                -- Line: 128
                -- upvalues: createPageScrollStore (upval), FFlagAppPageShellScrollTelemetry (upval)
                -- upvalues: scrollPerformanceIntervalName (val)
                return createPageScrollStore(if not FFlagAppPageShellScrollTelemetry then nil else scrollPerformanceIntervalName)
            end,
            {}
        )
        local u60 = React.useRef(nil)
        local onRefresh = a1.onRefresh
        local v4 = onRefresh ~= nil

        if FFlagSduiPageListContent then
            local u67 = onRefresh ~= nil
            local u76 = contentMode == PageContentMode.List
            v1 = {u56, u67, u76}
            v4 = SignalsReact.useSignalState(
                (React.useMemo(
                    function() -- Line: 143; upvalues: Signals (upval), u67 (val), u76 (val), u56 (val)
                        return Signals.createComputed(function(a1)
                            -- Line: 144
                            -- upvalues: u67 (upval), u76 (upval), u56 (upval)
                            return u67 and (not u76 or u56.getScrollingFrame(a1) ~= nil)
                        end)
                    end,
                    v1
                ))
            )
        end

        local v5 = {u56, u60}
        local u107 = React.useMemo(
            function() -- Line: 151; upvalues: createFeedContextAdapter (upval), u56 (val), u60 (val)
                return createFeedContextAdapter(u56, u60)
            end,
            v5
        )
        local v6 = {u107}

        React.useEffect(
            function() -- Line: 155; upvalues: u107 (val)
                return function() -- Line: 156; upvalues: u107 (upval)
                    u107.destroy()
                end
            end,
            v6
        )

        v6 = {u56, onScrollToEndThreshold}
        React.useEffect(
            function() -- Line: 162; upvalues: u56 (val), onScrollToEndThreshold (val)
                u56.setEndReachedThreshold(onScrollToEndThreshold)
            end,
            v6
        )

        v6 = {u56}
        React.useEffect(
            function() -- Line: 166; upvalues: Signals (upval), u56 (val), u47 (val)
                return Signals.createEffect(function(a1) -- Line: 167; upvalues: u56 (upval), u47 (upval)
                    if u56.getIsEndReached(a1) and u47.current ~= nil then
                        u47.current()
                    end
                end)
            end,
            v6
        )

        v6 = {height, u40}
        local v7 = React.useMemo(
            function() -- Line: 174; upvalues: height (val), u40 (ref)
                if height <= 0 then
                    return nil
                end

                if u40 ~= nil then
                    return table.freeze({
                        top = u40:map(function(a1) -- Line: 181; upvalues: height (upval); types: a1: number
                            return UDim.new(0, height - a1)
                        end),
                    })
                end

                return table.freeze({top = UDim.new(0, height)})
            end,
            v6
        )
        v1 = {u56, u107, contentMode}
        v5 = React.useMemo(
            function() -- Line: 189; upvalues: u107 (val), u56 (val), contentMode (val)
                return {
                    scrollViewPositionChangedSignal = u107.scrollViewPositionChangedSignal,
                    verticalScrollingFrameRef = u107.verticalScrollingFrameRef,
                    scrollStore = u56,
                    contentMode = contentMode,
                }
            end,
            v1
        )
        local v8 = {composition}
        v6 = React.useMemo(
            function() -- Line: 198; upvalues: resolveCompositionTags (upval), composition (val)
                return resolveCompositionTags(composition)
            end,
            v8
        )

        if not FFlagSduiPageListContent or contentMode ~= PageContentMode.List then
            v1 = React.createElement(
                PageWholeContent,
                {
                    layoutOrder = 3,
                    zIndex = 1,
                    scrollStore = u56,
                    scrollingFrameRef = u60,
                    slots = contentConfig.content.contentSlot,
                    contentTopPadding = a1.contentTopPadding,
                    contentBottomPadding = a1.contentBottomPadding,
                    chromeDisplacement = u40,
                    tag = v6.body,
                    size = UDim2.new(1, 0, 0, 0),
                    flexMode = Enum.UIFlexMode.Fill,
                }
            )
        else
            local PageListContent = require(AppPageShell.PageListContent)
            local content = contentConfig.content
            v1 = React.createElement(
                PageListContent,
                {
                    layoutOrder = 3,
                    zIndex = 1,
                    scrollStore = u56,
                    scrollingFrameRef = u60,
                    items = content.items,
                    itemSpacing = content.itemSpacing,
                    sidecarSlot = content.sidecarSlot,
                    contentTopPadding = a1.contentTopPadding,
                    contentBottomPadding = a1.contentBottomPadding,
                    chromeDisplacement = u40,
                    tag = v6.body,
                    size = UDim2.new(1, 0, 0, 0),
                    flexMode = Enum.UIFlexMode.Fill,
                }
            )

            if content.wrapper ~= nil then
                v1 = React.createElement(content.wrapper, nil, v1)
            end
        end

        v8 = if not v4 then
            nil
        else
            React.createElement(
                PullToRefreshSpinner,
                {
                    LayoutOrder = 2,
                    onRefresh = onRefresh,
                    scrollingFrameRef = u60,
                    appEventName = a1.appEventName,
                }
            )
        local v9 = false

        if stickyHeaderSlot ~= nil then
            v9 = next(stickyHeaderSlot) ~= nil
        end

        local createElement_4 = React.createElement
        local Provider = PageContext.Provider
        local v10 = {}
        local createElement_5 = React.createElement
        local v11 = {}
        local createElement_6 = React.createElement
        local v12 = {}
        local root = v6.root
        v12.tag = if not root then "col size-full" else ("col size-full %*"):format(root)
        v12.ref = a2
        local v13 = {}

        if not v9 then
            v2 = nil
        else
            local createElement_7 = React.createElement
            local v14 = {
                slots = stickyHeaderSlot,
                chromeHeight = scrollAwayHeight,
                backgroundStyle = a1.stickyBackgroundStyle,
            }
            local header = v6.header
            v14.tag = if not header then
                "col size-full-0 auto-y"
            else
                ("col size-full-0 auto-y %*"):format(header)
            v14.topPadding = a1.stickyTopPadding
            v2 = createElement_7(PageStickyHeader, v14)
        end

        v13.Sticky = v2
        v13.Refresh = v8
        v13.Content = v1
        v11.Root = createElement_6(View, v12, v13)
        v10.ChromeInset = createElement_5(
            View,
            {tag = "col size-full", padding = v7},
            v11
        )

        return (createElement_4(
            Provider,
            {value = v5},
            v10
        ))
    end)
)