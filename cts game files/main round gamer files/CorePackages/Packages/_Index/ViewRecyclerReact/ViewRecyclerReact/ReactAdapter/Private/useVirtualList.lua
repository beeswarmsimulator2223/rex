-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecyclerReact.ViewRecyclerReact.ReactAdapter.Private.useVirtualList
-- Decompile time: 22.30 ms

local FFlagViewRecyclerReact084 = require(script:FindFirstAncestor("ViewRecyclerReact").Flags).FFlagViewRecyclerReact084
local FFlagViewRecyclerReact08 = require(script:FindFirstAncestor("ViewRecyclerReact").Flags).FFlagViewRecyclerReact08
local ViewRecyclerReact = script:FindFirstAncestor("ViewRecyclerReact")
local ViewRecyclerRoblox = require(ViewRecyclerReact.Parent.ViewRecyclerRoblox)
local Destination = require(script.Parent.Destination)
local PlacementKind = require(script.Parent.PlacementKind)
local React = require(ViewRecyclerReact.Parent.React)
local RecyclableViewRegistry = require(script.Parent.RecyclableViewRegistry)
local RecyclingScopeContext = require(script.Parent.RecyclingScopeContext)
local RecyclingViewportContext = require(script.Parent.RecyclingViewportContext)
local Signals = require(ViewRecyclerReact.Parent.Signals)

require(script.Parent.VirtualListShell)

local useCompositionPlacement = require(script.Parent.useCompositionPlacement)
local useRecyclingScope = require(script.Parent.useRecyclingScope)
local virtualizerConfiguration = require(script.Parent.virtualizerConfiguration)
local useLayoutEffect = if not FFlagViewRecyclerReact084 then
    React.useEffect
else
    React.useLayoutEffect

local function assignRef(a1, a2) -- Line: 23
    if a1 == nil then
        return
    end

    if type(a1) == "function" then
        a1(a2)
        return
    end

    a1.current = a2
end

local configuration = nil

if not FFlagViewRecyclerReact084 then
    configuration = nil

    if not FFlagViewRecyclerReact08 then
        local function toCorePinnedItem(a1) -- Line: 38
            if a1 == nil then
                return nil
            end

            return {key = a1.key, value = a1.value, itemViewType = a1.itemType}
        end

        function configuration(a1, a2) -- Line: 49; upvalues: toCorePinnedItem (ref)
            return {
                scrollingFrame = a2.scrollingFrame,
                viewportOverlay = a2.viewportOverlay,
                axis = a1.axis,
                dataSource = a1.dataSource,
                layout = a1.layout,
                onStartReached = a1.onStartReached,
                onEndReached = a1.onEndReached,
                onViewportChanged = a1.onViewportChanged,
                onScrollOffsetChanged = a1.onScrollOffsetChanged,
                onContentLengthChanged = a1.onContentLengthChanged,
                onVisibleRangeChanged = a1.onVisibleRangeChanged,
                onMountedRangeChanged = a1.onMountedRangeChanged,
                onVisibleItemsPresented = a1.onVisibleItemsPresented,
                onDataPrefetchRequested = a1.onDataPrefetchRequested,
                overscan = a1.overscan,
                dataPrefetch = a1.dataPrefetch,
                contentAlignment = a1.contentAlignment,
                endReachedThreshold = a1.endReachedThreshold,
                initialScrollAlignment = a1.initialScrollAlignment,
                autoScrollOnChange = a1.autoScrollOnChange,
                autoScrollThreshold = a1.autoScrollThreshold,
                startReachedThreshold = a1.startReachedThreshold,
                isItemStickyHeader = a1.isItemStickyHeader,
                pinnedStartItem = toCorePinnedItem(a1.pinnedStartItem),
                pinnedEndItem = toCorePinnedItem(a1.pinnedEndItem),
                preserveScrollPositionOnChange = a1.preserveScrollPositionOnChange,
            }
        end
    end
end

local function hostTarget(a1, a2) -- Line: 82
    return {scrollingFrame = a1.current, viewportOverlay = a2.current}
end

local function assertAttachable(a1) -- Line: 94
    assert(a1.scrollingFrameProps == nil, "VirtualList: `scrollingFrameProps` cannot style an attached `scrollingFrame`")
    assert(a1.tag == nil, "VirtualList: `tag` cannot style an attached `scrollingFrame`")
end

return function(a1)
    -- Line: 102
    -- upvalues: React (val), FFlagViewRecyclerReact084 (val), useRecyclingScope (val), FFlagViewRecyclerReact08 (val)
    -- upvalues: RecyclingScopeContext (val), RecyclingViewportContext (val), Signals (val)
    -- upvalues: useCompositionPlacement (val), virtualizerConfiguration (val), configuration (ref)
    -- upvalues: ViewRecyclerRoblox (val), RecyclableViewRegistry (val), Destination (val), PlacementKind (val)
    -- upvalues: useLayoutEffect (val)
    local u50
    local u4 = React.useRef(nil)
    local u12 = React.useState(a1.scrollingFrame ~= nil)

    assert(a1.scrollingFrame ~= nil == u12, "VirtualList: `scrollingFrame` cannot be added or removed during the list's lifetime")

    if u12 then
        assert(a1.scrollingFrameProps == nil, "VirtualList: `scrollingFrameProps` cannot style an attached `scrollingFrame`")
        assert(a1.tag == nil, "VirtualList: `tag` cannot style an attached `scrollingFrame`")
    end

    local u61 = nil

    if not FFlagViewRecyclerReact084 then
        u50 = nil
        u61 = nil

        if not FFlagViewRecyclerReact08 then
            u61 = React.useContext(RecyclingScopeContext)
            assert(u61 ~= nil, "VirtualListRenderer requires a RecyclingScope")
        else
            u50 = useRecyclingScope("VirtualList")
        end
    else
        u50 = useRecyclingScope("VirtualList")
    end

    local u71 = React.useContext(RecyclingViewportContext)
    local u75 = React.useState(function() -- Line: 126; upvalues: Signals (upval)
        local v1, v2 = Signals.createSignal(false)
        return {active = v1, setActive = v2}
    end)
    local u79 = React.useRef(nil)
    local u83 = React.useRef(nil)
    local u87 = React.useRef(nil)
    local u114 = nil

    if not FFlagViewRecyclerReact084 then
        u114 = nil

        if not FFlagViewRecyclerReact08 then
            u50 = React.useState(function() -- Line: 141; upvalues: u61 (ref)
                return u61.root.getScope(u61.listOptions)
            end)
            local useEffect = React.useEffect
            local v1 = {u50, u61.listOptions.maxPoolSize}

            useEffect(
                function() -- Line: 144; upvalues: u50 (ref), u61 (ref)
                    u50.bind({
                        updateCapacity = true,
                        releases = {},
                        requests = {},
                        capacity = u61.listOptions.maxPoolSize,
                    })
                end,
                v1
            )

            u114 = useCompositionPlacement(u61.root, u61.listOptions.maxPoolSize, u61.listOptions.diagnostics)
        end
    end

    local u118 = React.useRef(nil)
    local u138 = React.useState(function()
        -- Line: 162
        -- upvalues: a1 (val), u4 (val), u118 (val), FFlagViewRecyclerReact084 (upval), virtualizerConfiguration (upval)
        -- upvalues: FFlagViewRecyclerReact08 (upval), configuration (upval), u83 (val), u87 (val)
        local u0 = a1
        return {
            synchronize = function(a1)
                -- Line: 165
                -- upvalues: u0 (ref), u4 (upval), u118 (upval), FFlagViewRecyclerReact084 (upval)
                -- upvalues: virtualizerConfiguration (upval), FFlagViewRecyclerReact08 (upval), configuration (upval)
                -- upvalues: u83 (upval), u87 (upval)
                u0 = a1
                u4.current = a1
                local current = u118.current

                if current ~= nil then
                    local update = current.update
                    local v1 = u87
                    local v2 = {scrollingFrame = u83.current, viewportOverlay = v1.current}

                    update((if not FFlagViewRecyclerReact084 then if not FFlagViewRecyclerReact08 then configuration else virtualizerConfiguration else virtualizerConfiguration)(a1, v2))
                end
            end,
            refreshHost = function()
                -- Line: 180
                -- upvalues: u118 (upval), FFlagViewRecyclerReact084 (upval), virtualizerConfiguration (upval)
                -- upvalues: FFlagViewRecyclerReact08 (upval), configuration (upval), u0 (ref), u83 (upval), u87 (upval)
                local current = u118.current

                if current ~= nil then
                    local update = current.update
                    local v1 = u0
                    local v2 = u87
                    local v3 = {scrollingFrame = u83.current, viewportOverlay = v2.current}

                    update((if not FFlagViewRecyclerReact084 then if not FFlagViewRecyclerReact08 then configuration else virtualizerConfiguration else virtualizerConfiguration)(v1, v3))
                end
            end,
        }
    end)
    local useCallback = React.useCallback
    local v2 = {u75, u138.refreshHost, u71}
    local u149 = useCallback(
        function(a1) -- Line: 197; upvalues: u79 (val), u71 (val), u75 (val), u138 (val); types: a1: userdata?
            local current = u79.current

            if current ~= nil then
                u79.current = nil
                current()
            end

            if a1 ~= nil and u71 ~= nil then
                u79.current = u71.register(a1, u75.setActive)
            end

            u138.refreshHost()
        end,
        v2
    )
    local u164 = nil
    local u169 = nil

    if not FFlagViewRecyclerReact084 then
        u164 = nil
        u169 = nil

        if not FFlagViewRecyclerReact08 then
            local v3 = true

            if a1.isItemStickyHeader == nil then
                v3 = true

                if a1.pinnedStartItem == nil then
                    v3 = a1.pinnedEndItem ~= nil
                end
            end

            u164 = v3
            u169 = React.useRef(nil)
        end
    end

    local useLayoutEffect_2 = React.useLayoutEffect
    local v4 = if FFlagViewRecyclerReact084 then
        {u12, a1.scrollingFrame, u149}
    else
        if not FFlagViewRecyclerReact08 then
            {u12, a1.scrollingFrame, a1.axis, u164, u149}
        else
            {u12, a1.scrollingFrame, u149}

    useLayoutEffect_2(
        function()
            -- Line: 233
            -- upvalues: u12 (val), FFlagViewRecyclerReact084 (upval), FFlagViewRecyclerReact08 (upval), u169 (ref)
            -- upvalues: u164 (ref), ViewRecyclerRoblox (upval), a1 (val), u83 (val), u87 (val), u149 (val)
            if not u12 then
                return
            end

            local current = nil
            local v1 = nil

            if not FFlagViewRecyclerReact084 then
                current = nil
                v1 = nil

                if not FFlagViewRecyclerReact08 then
                    current = u169.current
                    v1 = if not u164 then
                        nil
                    else
                        ViewRecyclerRoblox.Internal.AttachedViewportOverlay.new(a1.scrollingFrame, a1.axis)
                    u169.current = v1
                end
            end

            u83.current = a1.scrollingFrame

            if not FFlagViewRecyclerReact084 and not FFlagViewRecyclerReact08 then
                u87.current = if v1 == nil then nil else v1.overlay
            end

            u149(a1.scrollingFrame)

            if not FFlagViewRecyclerReact084 and not FFlagViewRecyclerReact08 and current ~= nil then
                current.destroy()
            end
        end,
        v4
    )

    v4 = {u138}
    React.useLayoutEffect(
        function()
            -- Line: 277
            -- upvalues: u4 (val), a1 (val), FFlagViewRecyclerReact084 (upval), FFlagViewRecyclerReact08 (upval)
            -- upvalues: virtualizerConfiguration (upval), configuration (upval), u83 (val), u87 (val), u50 (ref)
            -- upvalues: RecyclableViewRegistry (upval), u71 (val), u75 (val), Destination (upval)
            -- upvalues: PlacementKind (upval), u114 (ref), ViewRecyclerRoblox (upval), u118 (val), Signals (upval)
            u4.current = a1

            local function instrumentation() -- Line: 279; upvalues: u4 (upval)
                local current = u4.current

                if current == nil then
                    return nil
                end

                return current._instrumentation
            end

            local listSink = nil

            if not FFlagViewRecyclerReact084 then
                listSink = nil

                if not FFlagViewRecyclerReact08 then
                    local u13 = setmetatable(
                        {},
                        {__mode = "k"}
                    )

                    function listSink(a1, a2) -- Line: 289; upvalues: u13 (ref)
                        local v1 = u13[a1]

                        if v1 == nil then
                            v1 = table.freeze({
                                apply = function(a1_2) -- Line: 293; upvalues: a2 (val), a1 (val)
                                    a2.apply(a1, a1_2)
                                end,
                            })
                            u13[a1] = v1
                        end

                        return v1
                    end
                end
            end

            local v1 = {scrollingFrame = u83.current, viewportOverlay = u87.current}
            local v2 = (if not FFlagViewRecyclerReact084 then if not FFlagViewRecyclerReact08 then configuration else virtualizerConfiguration else virtualizerConfiguration)(a1, v1)
            v2.recyclingScope = u50

            function v2.getItemViewType(a1, a2) -- Line: 310; upvalues: u4 (upval), RecyclableViewRegistry (upval)
                local itemType = u4.current.itemType
                assert(RecyclableViewRegistry.isRegistered(itemType) or type(itemType) == "function", "VirtualList: `itemType` must be a Recyclable view type or selector")

                local v1 = if not RecyclableViewRegistry.isRegistered(itemType) then
                    itemType(a1, a2)
                else
                    itemType
                assert(RecyclableViewRegistry.isRegistered(v1), "VirtualList: `itemType` selector must return a Recyclable view type")

                return v1
            end

            v2.diagnostics = a1.diagnostics
            v2.active = if u71 ~= nil then u75.active(false) else nil

            if FFlagViewRecyclerReact084 then
                function v2.isReadyOnAssignment(a1) -- Line: 330
                    return a1.isReadyOnAssignment()
                end
            end

            function v2.presentItemView(a1, a2, a3, a4)
                -- Line: 334
                -- upvalues: FFlagViewRecyclerReact084 (upval), Destination (upval), FFlagViewRecyclerReact08 (upval)
                -- upvalues: PlacementKind (upval), listSink (ref), u114 (upval), u4 (upval)
                a1.transition(
                    if a2 ~= nil then
                        table.freeze({
                            assignment = a2.assignment,
                            index = a2.index,
                            destination = table.freeze({
                                kind = (if not FFlagViewRecyclerReact084 then if not FFlagViewRecyclerReact08 then PlacementKind else Destination.Kind else Destination.Kind).List,
                                state = a2,
                                sink = if not FFlagViewRecyclerReact084 then
                                    if not FFlagViewRecyclerReact08 then listSink(a1, a4) else a4
                                else
                                    a4,
                                compositionPlacement = if not FFlagViewRecyclerReact084 then
                                    if not FFlagViewRecyclerReact08 then u114 else nil
                                else
                                    nil,
                            }),
                        })
                    else
                        nil
                )

                local current = u4.current
                local _instrumentation = if current ~= nil then current._instrumentation else nil

                if a3 and _instrumentation ~= nil and _instrumentation.assignmentChanged ~= nil then
                    _instrumentation.assignmentChanged(a1, if a2 ~= nil then a2.assignment else nil)
                end
            end

            function v2.onItemViewPresentationChanged(a1, a2) -- Line: 359; upvalues: u4 (upval)
                local current = u4.current
                local _instrumentation = if current ~= nil then current._instrumentation else nil

                if _instrumentation ~= nil and _instrumentation.presentationChanged ~= nil then
                    _instrumentation.presentationChanged(a1, a2)
                end
            end

            local u52 = ViewRecyclerRoblox.createVirtualizer(v2)
            u118.current = u52
            local u61 = nil

            if u71 ~= nil then
                local active = v2.active
                u61 = Signals.createEffect(function(a1) -- Line: 370; upvalues: u75 (upval), active (ref), u52 (val)
                    local v1 = u75.active(a1)

                    if v1 ~= active then
                        active = v1
                        u52.setActive(v1)
                    end
                end)
            end

            return function() -- Line: 378; upvalues: u61 (ref), u118 (upval), u52 (val)
                if u61 ~= nil then
                    u61()
                end

                u118.current = nil
                u52.destroy()
            end
        end,
        v4
    )

    if not FFlagViewRecyclerReact084 and not FFlagViewRecyclerReact08 then
        React.useLayoutEffect(
            function() -- Line: 391; upvalues: u169 (ref)
                return function() -- Line: 392; upvalues: u169 (upval)
                    local current = u169.current

                    if current ~= nil then
                        u169.current = nil
                        current.destroy()
                    end
                end
            end,
            {}
        )

        v4 = {u61}
        React.useEffect(
            function() -- Line: 401; upvalues: u61 (ref)
                return u61.registerConsumer()
            end,
            v4
        )
    end

    React.useEffect(
        function() -- Line: 407; upvalues: u79 (val)
            return function() -- Line: 408; upvalues: u79 (upval)
                local current = u79.current

                if current ~= nil then
                    u79.current = nil
                    current()
                end
            end
        end,
        {}
    )

    React.useLayoutEffect(function() -- Line: 417; upvalues: u138 (val), a1 (val)
        u138.synchronize(a1)
    end)

    local useEffect_4 = React.useEffect
    v4 = {a1.itemType}

    useEffect_4(
        function() -- Line: 421; upvalues: u118 (val)
            local current = u118.current

            if current ~= nil then
                current.refreshItemViews()
            end
        end,
        v4
    )

    v4 = {a1.listRef}
    useLayoutEffect(
        function() -- Line: 430; upvalues: u118 (val), FFlagViewRecyclerReact084 (upval), a1 (val)
            local function runtime() -- Line: 431; upvalues: u118 (upval)
                return assert(u118.current, "VirtualList: list handle used after unmount")
            end

            local v1 = {
                scrollToIndex = function(a1, a2) -- Line: 435; upvalues: u118 (upval)
                    assert(u118.current, "VirtualList: list handle used after unmount").scrollToIndex(a1, a2)
                end,
                scrollToOffset = if not FFlagViewRecyclerReact084 then
                    function(a1) -- Line: 442; upvalues: u118 (upval)
                        return assert(u118.current, "VirtualList: list handle used after unmount").scrollToOffset(a1)
                    end
                else
                    function(a1, a2) -- Line: 439; upvalues: u118 (upval)
                        return assert(u118.current, "VirtualList: list handle used after unmount").scrollToOffset(a1, a2)
                    end,
                scrollToStart = if not FFlagViewRecyclerReact084 then
                    function() -- Line: 449; upvalues: u118 (upval)
                        assert(u118.current, "VirtualList: list handle used after unmount").scrollToStart()
                    end
                else
                    function(a1) -- Line: 446; upvalues: u118 (upval)
                        assert(u118.current, "VirtualList: list handle used after unmount").scrollToStart(a1)
                    end,
                scrollToEnd = if not FFlagViewRecyclerReact084 then
                    function() -- Line: 456; upvalues: u118 (upval)
                        assert(u118.current, "VirtualList: list handle used after unmount").scrollToEnd()
                    end
                else
                    function(a1) -- Line: 453; upvalues: u118 (upval)
                        assert(u118.current, "VirtualList: list handle used after unmount").scrollToEnd(a1)
                    end,
                scrollBy = function(a1) -- Line: 459; upvalues: u118 (upval)
                    return assert(u118.current, "VirtualList: list handle used after unmount").scrollBy(a1)
                end,
                getScrollState = function() -- Line: 462; upvalues: u118 (upval)
                    return assert(u118.current, "VirtualList: list handle used after unmount").getScrollState()
                end,
                captureScrollAnchorSnapshot = function() -- Line: 465; upvalues: u118 (upval)
                    return assert(u118.current, "VirtualList: list handle used after unmount").captureScrollAnchorSnapshot()
                end,
                restoreScrollAnchorSnapshot = function(a1) -- Line: 468; upvalues: u118 (upval)
                    return assert(u118.current, "VirtualList: list handle used after unmount").restoreScrollAnchorSnapshot(a1)
                end,
            }
            local listRef = a1.listRef

            if listRef ~= nil then
                if type(listRef) ~= "function" then
                    listRef.current = v1
                else
                    listRef(v1)
                end
            end

            return function() -- Line: 473; upvalues: a1 (upval)
                local listRef = a1.listRef

                if listRef == nil then
                    return
                end

                if type(listRef) == "function" then
                    listRef(nil)
                    return
                end

                listRef.current = nil
            end
        end,
        v4
    )

    v4 = {a1.scrollingFrameRef, u83, a1.scrollingFrame}
    useLayoutEffect(
        function() -- Line: 478; upvalues: a1 (val), u83 (val)
            local scrollingFrameRef = a1.scrollingFrameRef
            local current = u83.current

            if scrollingFrameRef ~= nil then
                if type(scrollingFrameRef) ~= "function" then
                    scrollingFrameRef.current = current
                else
                    scrollingFrameRef(current)
                end
            end

            return function() -- Line: 480; upvalues: a1 (upval)
                local scrollingFrameRef = a1.scrollingFrameRef

                if scrollingFrameRef == nil then
                    return
                end

                if type(scrollingFrameRef) == "function" then
                    scrollingFrameRef(nil)
                    return
                end

                scrollingFrameRef.current = nil
            end
        end,
        v4
    )

    local useCallback_2 = React.useCallback
    v4 = {u138.refreshHost}

    return {
        axis = a1.axis,
        onScrollingFrameChanged = u149,
        onViewportOverlayChanged = useCallback_2(
            function(a1) -- Line: 485; upvalues: u138 (val); types: a1: userdata?
                u138.refreshHost()
            end,
            v4
        ),
        internalRef = u83,
        viewportOverlayRef = u87,
        scrollingFrameProps = a1.scrollingFrameProps,
        tag = a1.tag,
    }
end