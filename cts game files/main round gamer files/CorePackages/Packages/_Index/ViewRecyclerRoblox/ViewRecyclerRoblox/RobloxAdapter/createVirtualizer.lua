-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecyclerRoblox.ViewRecyclerRoblox.RobloxAdapter.createVirtualizer
-- Decompile time: 39.60 ms

local FFlagViewRecyclerReact084 = require(script:FindFirstAncestor("ViewRecyclerRoblox").Flags).FFlagViewRecyclerReact084
local FFlagViewRecyclerReact08 = require(script:FindFirstAncestor("ViewRecyclerRoblox").Flags).FFlagViewRecyclerReact08
local ViewRecyclerRoblox = script:FindFirstAncestor("ViewRecyclerRoblox")
local ViewRecycler = require(ViewRecyclerRoblox.Parent.ViewRecycler)
local AttachedViewportOverlay = require(ViewRecyclerRoblox.RobloxAdapter.AttachedViewportOverlay)
local HostPlacement = require(ViewRecyclerRoblox.RobloxAdapter.HostPlacement)
local HostPresentationPhase = require(ViewRecyclerRoblox.RobloxAdapter.HostPresentationPhase)
local ReducedMotion = require(ViewRecyclerRoblox.RobloxAdapter.ReducedMotion)
local ScrollHost = require(ViewRecyclerRoblox.RobloxAdapter.ScrollHost)
local VacantHosts = require(ViewRecyclerRoblox.RobloxAdapter.VacantHosts)
local VirtualizerConfigurationKeys = require(ViewRecyclerRoblox.RobloxAdapter.VirtualizerConfigurationKeys)
local VisibleItemsPresentation = require(ViewRecyclerRoblox.RobloxAdapter.VisibleItemsPresentation)

require(ViewRecyclerRoblox.RobloxAdapter.createRecyclingScope)

local Axis = ViewRecycler.Axis
local ReachedThreshold = ViewRecycler.Adapter._Private.ReachedThreshold
local ScrollMotion = ViewRecycler.Adapter._Private.ScrollMotion
local ShallowTable = ViewRecycler.Adapter._Private.ShallowTable
local u104 = nil

if not FFlagViewRecyclerReact084 then
    u104 = nil

    if not FFlagViewRecyclerReact08 then
        u104 = table.freeze({
            "scrollingFrame",
            "viewportOverlay",
            "axis",
            "dataSource",
            "layout",
            "overscan",
            "dataPrefetch",
            "contentAlignment",
            "isItemStickyHeader",
            "pinnedStartItem",
            "pinnedEndItem",
            "preserveScrollPositionOnChange",
            "initialScrollAlignment",
            "autoScrollOnChange",
            "autoScrollThreshold",
            "onStartReached",
            "onEndReached",
            "startReachedThreshold",
            "endReachedThreshold",
            "onViewportChanged",
            "onScrollOffsetChanged",
            "onContentLengthChanged",
            "onVisibleRangeChanged",
            "onMountedRangeChanged",
            "onVisibleItemsPresented",
            "onDataPrefetchRequested",
        })
    end
end

local u113 = table.freeze({
    "axis",
    "onStartReached",
    "onEndReached",
    "onViewportChanged",
    "onScrollOffsetChanged",
    "onContentLengthChanged",
})
local u136 = table.freeze(
    if not FFlagViewRecyclerReact084 then
        {
            "overscan",
            "dataPrefetch",
            "contentAlignment",
            "endReachedThreshold",
            "initialScrollAlignment",
            "autoScrollOnChange",
            "autoScrollThreshold",
            "startReachedThreshold",
            "preserveScrollPositionOnChange",
            "isItemStickyHeader",
        }
    else
        {
            "overscan",
            "contentAlignment",
            "initialScrollAlignment",
            "autoScrollOnChange",
            "preserveScrollPositionOnChange",
            "isItemStickyHeader",
        }
)
local u147 = nil
local u153 = nil
local coreScrollOptions = nil

if FFlagViewRecyclerReact084 then
    u147 = table.freeze({"endReachedThreshold", "autoScrollThreshold", "startReachedThreshold"})
    u153 = table.freeze({"startItems", "endItems"})

    function coreScrollOptions(a1, a2) -- Line: 219; upvalues: ReducedMotion (val)
        if a1 ~= nil and a1.animated == true and not ReducedMotion.isEnabled() then
            local v1 = a2 or {}
            local v2 = {animated = true}
            local jumpDistance = a1.jumpDistance or v1.jumpDistance
            v2.jumpDistance = jumpDistance
            local frequency = a1.frequency or v1.frequency
            v2.frequency = frequency
            local cruiseSpeed = a1.cruiseSpeed or v1.cruiseSpeed
            v2.cruiseSpeed = cruiseSpeed
            local approachDistance = a1.approachDistance or v1.approachDistance
            v2.approachDistance = approachDistance
            local landingDistance = a1.landingDistance or v1.landingDistance
            v2.landingDistance = landingDistance

            return v2
        end

        return nil
    end
end

local function pick(a1)
    -- Line: 238
    -- upvalues: FFlagViewRecyclerReact084 (val), VirtualizerConfigurationKeys (val), FFlagViewRecyclerReact08 (val)
    -- upvalues: u104 (ref)
    local v1 = {}

    for i, j in if not FFlagViewRecyclerReact084 then
        if not FFlagViewRecyclerReact08 then u104 else VirtualizerConfigurationKeys
    else
        VirtualizerConfigurationKeys do
        v1[j] = a1[j]
    end

    return v1
end

local function samePinnedItem(a1, a2) -- Line: 250; upvalues: ShallowTable (val)
    return ShallowTable.equal(
        a1 or {},
        a2 or {}
    )
end

local sameThresholds = nil

if FFlagViewRecyclerReact084 then
    function sameThresholds(a1, a2)
        -- Line: 256
        -- upvalues: u147 (ref), ReachedThreshold (val)
        -- types: a1: table, a2: table
        for i, j in u147 do
            if not ReachedThreshold.equal(a1[j], a2[j]) then
                return false
            end
        end

        return true
    end
end

local function samePolicy(a1, a2)
    -- Line: 266
    -- upvalues: FFlagViewRecyclerReact084 (val), ShallowTable (val), u136 (val), sameThresholds (ref), u153 (ref)
    -- types: a1: table, a2: table
    local v1 = if not FFlagViewRecyclerReact084 then
        ShallowTable.containsEqual(a1, a2, u136)
    else
        ShallowTable.containsEqual(a1, a2, u136)
            and sameThresholds(a1, a2)
                and ShallowTable.optionalContainsEqual(a1.dataPrefetch, a2.dataPrefetch, u153)

    if v1 then
        v1 = false

        if a1.onStartReached == nil == (a2.onStartReached == nil) then
            v1 = false

            if a1.onEndReached == nil == (a2.onEndReached == nil) then
                v1 = ShallowTable.equal(
                    a1.pinnedStartItem or {},
                    a2.pinnedStartItem or {}
                )
                    and ShallowTable.equal(
                        a1.pinnedEndItem or {},
                        a2.pinnedEndItem or {}
                    )
            end
        end
    end

    return v1
end

local function stackedSpacing(a1) -- Line: 280; types: a1: table
    local stackedSpacing = a1.layout.stackedSpacing

    if stackedSpacing == nil then
        return nil
    end

    return (stackedSpacing())
end

local function assertPlaceable(a1) -- Line: 287
    assert(not a1.requiresItemMeasurement() or a1.stackedSpacing ~= nil, "createVirtualizer: a Layout that requires Item measurement must be a Stacked layout")
end

local needsOwnedOverlay = nil

if FFlagViewRecyclerReact084 then
    function needsOwnedOverlay(a1) -- Line: 298; types: a1: table
        local v1 = false

        if a1.viewportOverlay == nil then
            v1 = false

            if a1.scrollingFrame ~= nil then
                v1 = true

                if a1.isItemStickyHeader == nil then
                    v1 = true

                    if a1.pinnedStartItem == nil then
                        v1 = a1.pinnedEndItem ~= nil
                    end
                end
            end
        end

        return v1
    end
end

if not FFlagViewRecyclerReact084 then
    needsOwnedOverlay = nil

    if FFlagViewRecyclerReact08 then
        function needsOwnedOverlay(a1) -- Line: 320; types: a1: table
            local v1 = false

            if a1.viewportOverlay == nil then
                v1 = false

                if a1.scrollingFrame ~= nil then
                    v1 = true

                    if a1.isItemStickyHeader == nil then
                        v1 = true

                        if a1.pinnedStartItem == nil then
                            v1 = a1.pinnedEndItem ~= nil
                        end
                    end
                end
            end

            return v1
        end
    end
end

local function corePolicy(a1) -- Line: 332; types: a1: table
    return {
        overscan = a1.overscan,
        dataPrefetch = a1.dataPrefetch,
        contentAlignment = a1.contentAlignment,
        endThreshold = a1.endReachedThreshold,
        initialScrollAlignment = a1.initialScrollAlignment,
        autoScrollOnChange = a1.autoScrollOnChange,
        autoScrollThreshold = a1.autoScrollThreshold,
        startReachedThreshold = a1.startReachedThreshold,
        startReachedEnabled = a1.onStartReached ~= nil,
        endReachedEnabled = a1.onEndReached ~= nil,
        pinnedItems = {
            isItemStickyHeader = a1.isItemStickyHeader,
            pinnedStartItem = a1.pinnedStartItem,
            pinnedEndItem = a1.pinnedEndItem,
        },
        preserveScrollPositionOnChange = a1.preserveScrollPositionOnChange ~= false,
    }
end

return function(a1)
    -- Line: 353
    -- upvalues: Axis (val), FFlagViewRecyclerReact084 (val), ScrollMotion (val), VacantHosts (val)
    -- upvalues: VirtualizerConfigurationKeys (val), FFlagViewRecyclerReact08 (val), u104 (ref)
    -- upvalues: VisibleItemsPresentation (val), needsOwnedOverlay (ref), AttachedViewportOverlay (val)
    -- upvalues: HostPlacement (val), HostPresentationPhase (val), corePolicy (val), ViewRecycler (val)
    -- upvalues: ScrollHost (val), samePolicy (val), ShallowTable (val), u113 (val), coreScrollOptions (ref)
    local syncOwnedOverlay, u61, u96, viewportContainer
    local v1 = true

    if a1.axis ~= Axis.X then
        v1 = a1.axis == Axis.Y
    end

    assert(v1, "createVirtualizer: invalid axis")

    local layout = a1.layout
    assert(not layout.requiresItemMeasurement() or layout.stackedSpacing ~= nil, "createVirtualizer: a Layout that requires Item measurement must be a Stacked layout")

    local v2 = nil

    if FFlagViewRecyclerReact084 then
        ScrollMotion.validate(a1.animatedScroll, "createVirtualizer: animatedScroll")

        v2 = VacantHosts.forScope(a1.recyclingScope)
    end

    local u39 = {}

    for i, j in if not FFlagViewRecyclerReact084 then
        if not FFlagViewRecyclerReact08 then u104 else VirtualizerConfigurationKeys
    else
        VirtualizerConfigurationKeys do
        u39[j] = a1[j]
    end

    local u55 = false

    if not FFlagViewRecyclerReact084 then
        u61 = nil

        if FFlagViewRecyclerReact08 then
            u61 = a1.active ~= false
        end
    else
        u61 = a1.active ~= false
    end

    local u67 = false
    local u68 = false
    local u69 = false
    local u70 = false
    local u71 = nil
    local u72 = nil
    local u81 = VisibleItemsPresentation.new(function() -- Line: 382; upvalues: u55 (ref), u39 (ref)
        if u55 then
            return nil
        end

        return u39.onVisibleItemsPresented
    end)

    if not FFlagViewRecyclerReact084 then
        u96 = nil
        syncOwnedOverlay = nil
        viewportContainer = nil

        if FFlagViewRecyclerReact08 then
            u96 = nil

            function syncOwnedOverlay(a1)
                -- Line: 429
                -- upvalues: u96 (ref), needsOwnedOverlay (upval), AttachedViewportOverlay (upval)
                -- types: a1: table
                local v1 = u96

                if not needsOwnedOverlay(a1) then
                    u96 = nil
                    return v1
                end

                local scrollingFrame = a1.scrollingFrame

                if v1 ~= nil
                    and v1.scrollingFrame == scrollingFrame
                    and v1.axis == a1.axis then
                    return nil
                end

                u96 = {
                    scrollingFrame = scrollingFrame,
                    axis = a1.axis,
                    handle = AttachedViewportOverlay.new(scrollingFrame, a1.axis),
                }

                return v1
            end

            function viewportContainer(a1) -- Line: 450; upvalues: u96 (ref); types: a1: table
                local viewportOverlay = a1.viewportOverlay

                if viewportOverlay ~= nil then
                    return viewportOverlay
                end

                local v1 = u96

                if v1 == nil then
                    return nil
                end

                return v1.handle.overlay
            end

            syncOwnedOverlay(u39)
        end
    else
        u96 = nil

        function syncOwnedOverlay(a1)
            -- Line: 392
            -- upvalues: u96 (ref), needsOwnedOverlay (upval), AttachedViewportOverlay (upval)
            -- types: a1: table
            local v1 = u96

            if not needsOwnedOverlay(a1) then
                u96 = nil
                return v1
            end

            local scrollingFrame = a1.scrollingFrame

            if v1 ~= nil and v1.scrollingFrame == scrollingFrame and v1.axis == a1.axis then
                return nil
            end

            u96 = {
                scrollingFrame = scrollingFrame,
                axis = a1.axis,
                handle = AttachedViewportOverlay.new(scrollingFrame, a1.axis),
            }

            return v1
        end

        function viewportContainer(a1) -- Line: 413; upvalues: u96 (ref); types: a1: table
            local viewportOverlay = a1.viewportOverlay

            if viewportOverlay ~= nil then
                return viewportOverlay
            end

            local v1 = u96

            if v1 == nil then
                return nil
            end

            return v1.handle.overlay
        end

        syncOwnedOverlay(u39)
    end

    local new_2 = HostPlacement.new
    local v3 = {
        vacantHosts = if not FFlagViewRecyclerReact084 then nil else v2,
        container = u39.scrollingFrame,
    }
    local viewportOverlay = if not FFlagViewRecyclerReact084 then
        if not FFlagViewRecyclerReact08 then u39.viewportOverlay else viewportContainer(u39)
    else
        viewportContainer(u39)
    v3.viewportContainer = viewportOverlay
    v3.axis = u39.axis
    v3.selfSizing = u39.layout.requiresItemMeasurement()
    local stackedSpacing = u39.layout.stackedSpacing
    v3.stackedSpacing = if stackedSpacing ~= nil then stackedSpacing() else nil

    function v3.onItemMeasurements(a1) -- Line: 473; upvalues: u71 (ref)
        u71.submitMeasurements(a1)
    end

    function v3.onItemViewPresentationChanged(a1_2, a2) -- Line: 476; upvalues: a1 (val), u81 (val)
        local onItemViewPresentationChanged = a1.onItemViewPresentationChanged

        if onItemViewPresentationChanged ~= nil then
            onItemViewPresentationChanged(a1_2, a2)
        end

        u81.presentationChanged(a1_2, a2)
    end

    function v3.getCanvasOriginOffset() -- Line: 483; upvalues: u72 (ref)
        if u72 == nil then
            return 0
        end

        return (u72.getCanvasOriginOffset())
    end

    local u168 = new_2(v3)
    local u172 = table.freeze({apply = u168.apply})
    local presentItemView = a1.presentItemView

    if not presentItemView then
        function presentItemView(a1_2, a2, a3, a4) -- Line: 492; upvalues: a1 (val), HostPresentationPhase (upval)
            local transition = a1.transition

            if a2 == nil then
                a4.apply(a1_2, nil)

                if a3 and transition ~= nil then
                    transition(a1_2, nil)
                end

                return
            end

            local v1 = if a1.getInstance == nil then a1_2 else a1.getInstance(a1_2)
            local v2 = false

            if typeof(v1) == "Instance" then
                v2 = v1:IsA("GuiObject")
            end

            assert(v2, "createVirtualizer: ItemView host must be a GuiObject")

            if a3 then
                a4.apply(
                    a1_2,
                    {host = v1, phase = HostPresentationPhase.Hidden, state = a2}
                )

                if transition ~= nil then
                    transition(a1_2, a2.assignment)
                end
            end

            a4.apply(
                a1_2,
                {host = v1, phase = HostPresentationPhase.Presented, state = a2}
            )
        end
    end

    local u178 = setmetatable(
        {},
        {__mode = "k"}
    )

    local function present(a1, a2)
        -- Line: 525
        -- upvalues: u178 (val), presentItemView (val), u172 (val)
        -- types: a1: userdata
        local v1
        local assignment = if a2 ~= nil then a2.assignment else nil

        if u178[a1] ~= assignment then
            u178[a1] = assignment
        end

        presentItemView(a1, a2, v1, u172)
    end

    local u182 = nil

    local function presentChanges()
        -- Line: 536
        -- upvalues: u182 (ref), u81 (val), u39 (ref), u168 (val), u178 (val), presentItemView (val), u172 (val)
        local u0 = u182
        u182 = nil

        u81.present(
            u0,
            u39.dataSource.getItemCount(),
            function()
                -- Line: 539
                -- upvalues: u168 (upval), u0 (val), u178 (upval), presentItemView (upval), u172 (upval)
                local v1 = u0
                u168.setMountedWindow(
                    v1,
                    function() -- Line: 540; upvalues: u0 (upval), u178 (upval), presentItemView (upval), u172 (upval)
                        local assignment, assignment_2, itemView, itemView_2, state, state_2, v1, v2
                        local v3 = nil
                        local v4 = nil

                        for i, j in u0.departed, v3, v4 do
                            if u178[j] ~= nil then
                                u178[j] = nil
                            end

                            presentItemView(j, nil, v1, u172)
                        end

                        v3 = nil
                        v4 = nil

                        for k, n in u0.entered, v3, v4 do
                            itemView_2 = n.itemView
                            state_2 = n.state
                            assignment_2 = if state_2 ~= nil then state_2.assignment else nil

                            if u178[itemView_2] ~= assignment_2 then
                                u178[itemView_2] = assignment_2
                            end

                            presentItemView(itemView_2, state_2, v2, u172)
                        end

                        v3 = nil
                        v4 = nil

                        for m, i5 in u0.updated, v3, v4 do
                            itemView = i5.itemView
                            state = i5.state
                            assignment = if state ~= nil then state.assignment else nil

                            if u178[itemView] ~= assignment then
                                u178[itemView] = assignment
                            end

                            presentItemView(itemView, state, v2, u172)
                        end
                    end
                )
            end
        )
    end

    local v4 = corePolicy(u39)
    u71 = ViewRecycler.Adapter.createVirtualizer({
        dataSource = u39.dataSource,
        layout = u39.layout,
        recyclingScope = a1.recyclingScope,
        getItemViewType = a1.getItemViewType,
        isReadyOnAssignment = if not FFlagViewRecyclerReact084 then nil else a1.isReadyOnAssignment,
        overscan = v4.overscan,
        dataPrefetch = v4.dataPrefetch,
        contentAlignment = v4.contentAlignment,
        endThreshold = v4.endThreshold,
        initialScrollAlignment = v4.initialScrollAlignment,
        autoScrollOnChange = v4.autoScrollOnChange,
        autoScrollThreshold = v4.autoScrollThreshold,
        startReachedThreshold = v4.startReachedThreshold,
        startReachedEnabled = v4.startReachedEnabled,
        endReachedEnabled = v4.endReachedEnabled,
        isItemStickyHeader = v4.pinnedItems.isItemStickyHeader,
        pinnedStartItem = v4.pinnedItems.pinnedStartItem,
        pinnedEndItem = v4.pinnedItems.pinnedEndItem,
        preserveScrollPositionOnChange = v4.preserveScrollPositionOnChange,
        diagnostics = a1.diagnostics,
        onTransaction = function(a1, a2)
            -- Line: 554
            -- upvalues: u182 (ref), u72 (ref), presentChanges (val), u67 (ref), u68 (ref), u69 (ref), u39 (ref)
            -- upvalues: u70 (ref)
            u182 = a2
            u72.applyRecord(a2, presentChanges)

            if not u67 then
                return
            end

            if a1.visibleRange ~= a2.visibleRange then
                if u68 then
                    u69 = true
                end

                if u39.onVisibleRangeChanged ~= nil then
                    u39.onVisibleRangeChanged(a2.visibleRange)
                end
            end

            if a1.mountedRange ~= a2.mountedRange then
                if u68 then
                    u70 = true
                end

                if u39.onMountedRangeChanged ~= nil then
                    u39.onMountedRangeChanged(a2.mountedRange)
                end
            end

            if u39.onDataPrefetchRequested ~= nil then
                for i, j in a2.dataPrefetchRequests do
                    u39.onDataPrefetchRequested(j)
                end
            end
        end,
    })
    u72 = ScrollHost.new({
        observeScrollOffset = u71.observeScrollOffset,
        setViewportSize = u71.setViewportSize,
        getCurrent = u71.getCurrent,
        stepAnimatedScroll = if not FFlagViewRecyclerReact084 then nil else u71.stepAnimatedScroll,
        stopAnimatedScroll = if not FFlagViewRecyclerReact084 then nil else u71.stopAnimatedScroll,
        getInstance = function() -- Line: 617; upvalues: u55 (ref), u39 (ref)
            if u55 then
                return nil
            end

            return u39.scrollingFrame
        end,
        getConfiguration = function() -- Line: 620; upvalues: u39 (ref)
            return u39
        end,
        onCanvasOriginMoved = u168.reposition,
    })

    local function update(a1)
        -- Line: 626
        -- upvalues: u55 (ref), u39 (ref), FFlagViewRecyclerReact084 (upval), VirtualizerConfigurationKeys (upval)
        -- upvalues: FFlagViewRecyclerReact08 (upval), u104 (upval), Axis (upval), ScrollMotion (upval)
        -- upvalues: viewportContainer (ref), syncOwnedOverlay (ref), u61 (ref), u168 (val), u71 (ref), u81 (val)
        -- upvalues: samePolicy (upval), corePolicy (upval), ShallowTable (upval), u113 (upval), u72 (ref)
        -- types: a1: table
        local v1, v2, v3

        if u55 then
            return
        end

        local v4 = u39
        local v5 = {}

        for i, j in if not FFlagViewRecyclerReact084 then
            if not FFlagViewRecyclerReact08 then u104 else VirtualizerConfigurationKeys
        else
            VirtualizerConfigurationKeys do
            v5[j] = a1[j]
        end

        local v6 = true

        if v5.axis ~= Axis.X then
            v6 = v5.axis == Axis.Y
        end

        assert(v6, "createVirtualizer: invalid axis")

        local layout = v5.layout
        assert(not layout.requiresItemMeasurement() or layout.stackedSpacing ~= nil, "createVirtualizer: a Layout that requires Item measurement must be a Stacked layout")

        if FFlagViewRecyclerReact084 then
            ScrollMotion.validate(v5.animatedScroll, "createVirtualizer: animatedScroll")
        end

        local v7 = v5.dataSource ~= v4.dataSource
        v6 = v5.layout ~= v4.layout
        local v8 = v5.scrollingFrame ~= v4.scrollingFrame

        if not FFlagViewRecyclerReact084 then
            v2 = nil
            v3 = nil

            if FFlagViewRecyclerReact08 then
                v1 = viewportContainer(v4)
                v2 = syncOwnedOverlay(v5)
                v3 = viewportContainer(v5) ~= v1
            end
        else
            v1 = viewportContainer(v4)
            v2 = syncOwnedOverlay(v5)
            v3 = viewportContainer(v5) ~= v1
        end

        local v9 = v8

        if not v9 then
            v9 = if not FFlagViewRecyclerReact084 then
                if not FFlagViewRecyclerReact08 then
                    v5.viewportOverlay ~= v4.viewportOverlay
                else
                    v3
            else
                v3

            if not v9 then
                v9 = true

                if v5.axis == v4.axis then
                    v9 = v6 or v5.isItemStickyHeader == nil ~= (v4.isItemStickyHeader == nil)
                end
            end
        end

        local v10 = if not FFlagViewRecyclerReact084 then
            nil
        else
            u61 and (if v8 then u168.hasDestroyedHost() else v3 and u168.hasDestroyedHost())

        if if not FFlagViewRecyclerReact084 then FFlagViewRecyclerReact08 else v10 then
            if FFlagViewRecyclerReact084
                or u61
                    and (if v8 then u168.hasDestroyedHost() else v3 and u168.hasDestroyedHost()) then
                u71.setActive(false)
            end
        end

        u39 = v5

        if v7 then
            u81.rearm()
        end

        if v7 or v6 then
            u168.cancelPendingMeasurements()

            if not v7 then
                if not v7 then
                    u71.setLayout(v5.layout)
                else
                    u71.setDataSource(v5.dataSource)
                end
            elseif v6 then
                u71.setDataSourceAndLayout(v5.dataSource, v5.layout)
            elseif not v7 then
                u71.setLayout(v5.layout)
            else
                u71.setDataSource(v5.dataSource)
            end
        end

        if v9 then
            local setConfiguration = u168.setConfiguration
            local v11 = {container = v5.scrollingFrame}
            local viewportOverlay = if not FFlagViewRecyclerReact084 then
                if not FFlagViewRecyclerReact08 then v5.viewportOverlay else viewportContainer(v5)
            else
                viewportContainer(v5)
            v11.viewportContainer = viewportOverlay
            v11.axis = v5.axis
            v11.selfSizing = v5.layout.requiresItemMeasurement()
            local stackedSpacing = v5.layout.stackedSpacing
            v11.stackedSpacing = if stackedSpacing ~= nil then stackedSpacing() else nil

            setConfiguration(v11)
        end

        if if not FFlagViewRecyclerReact084 then FFlagViewRecyclerReact08 else v2 ~= nil then
            if FFlagViewRecyclerReact084 or v2 ~= nil then
                v2.handle.destroy()
            end
        end

        if not samePolicy(v4, v5) then
            u71.setPolicy((corePolicy(v5)))
        end

        if not ShallowTable.containsEqual(v4, v5, u113) then
            u72.configurationChanged()
        end

        if v8 then
            u72.scrollingFrameChanged()
        end

        if if not FFlagViewRecyclerReact084 then FFlagViewRecyclerReact08 else v10 then
            if FFlagViewRecyclerReact084 then
                u71.setActive(true)
                return
            end

            if v10 then
                u71.setActive(true)
            end
        end
    end

    local function updateWith(a1) -- Line: 743; upvalues: u39 (ref), update (val); types: a1: function
        local v1 = table.clone(u39)
        a1(v1)
        update(v1)
    end

    local u319 = nil

    local function destroy()
        -- Line: 751
        -- upvalues: u55 (ref), u319 (ref), u71 (ref), u168 (val), FFlagViewRecyclerReact084 (upval), u96 (ref)
        -- upvalues: FFlagViewRecyclerReact08 (upval)
        local v1

        if u55 then
            return
        end

        u55 = true

        if u319 ~= nil then
            u319()

            u319 = nil
        end

        u71.destroy()
        u168.destroy()

        if not FFlagViewRecyclerReact084 then
            v1 = nil
        else
            v1 = u96
            u96 = nil
        end

        if if not FFlagViewRecyclerReact084 then FFlagViewRecyclerReact08 else v1 ~= nil then
            if FFlagViewRecyclerReact084 then
                v1.handle.destroy()
                return
            end

            v1 = u96
            u96 = nil

            if v1 ~= nil then
                v1.handle.destroy()
            end
        end
    end

    if a1.active == false then
        u71.setActive(false)
    end

    u319 = (u72.connect())
    u67 = true
    u68 = true
    local success, err = pcall(u71.activate)
    u68 = false

    if not success then
        destroy()
        error(err, 0)
    end

    local v5 = u71.getCurrent()

    if not u69 and u39.onVisibleRangeChanged ~= nil then
        u39.onVisibleRangeChanged(v5.visibleRange)
    end

    if not u70 and u39.onMountedRangeChanged ~= nil then
        u39.onMountedRangeChanged(v5.mountedRange)
    end

    return {
        update = update,
        setActive = if not FFlagViewRecyclerReact084 then
            if not FFlagViewRecyclerReact08 then
                function(a1) -- Line: 819; upvalues: u55 (ref), u71 (ref)
                    if not u55 then
                        u71.setActive(a1)
                    end
                end
            else
                function(a1) -- Line: 813; upvalues: u55 (ref), u61 (ref), u71 (ref)
                    if not u55 then
                        u61 = a1
                        u71.setActive(a1)
                    end
                end
        else
            function(a1) -- Line: 806; upvalues: u55 (ref), u61 (ref), u71 (ref)
                if not u55 then
                    u61 = a1
                    u71.setActive(a1)
                end
            end,
        scrollToOffset = if not FFlagViewRecyclerReact084 then
            function(a1) -- Line: 832; upvalues: u71 (ref)
                return u71.scrollToOffset(a1).scrollState.scrollOffset
            end
        else
            function(a1, a2) -- Line: 825; upvalues: u71 (ref), coreScrollOptions (upval), u39 (ref)
                local v1 = u71.scrollToOffset(a1, coreScrollOptions(a2, u39.animatedScroll))
                return v1.animatedScrollTarget or v1.scrollState.scrollOffset
            end,
        scrollToStart = if not FFlagViewRecyclerReact084 then
            function() -- Line: 839; upvalues: u71 (ref)
                u71.scrollToStart()
            end
        else
            function(a1) -- Line: 836; upvalues: u71 (ref), coreScrollOptions (upval), u39 (ref)
                u71.scrollToStart(coreScrollOptions(a1, u39.animatedScroll))
            end,
        scrollToEnd = if not FFlagViewRecyclerReact084 then
            function() -- Line: 846; upvalues: u71 (ref)
                u71.scrollToEnd()
            end
        else
            function(a1) -- Line: 843; upvalues: u71 (ref), coreScrollOptions (upval), u39 (ref)
                u71.scrollToEnd(coreScrollOptions(a1, u39.animatedScroll))
            end,
        scrollBy = function(a1) -- Line: 849; upvalues: u71 (ref)
            return u71.scrollBy(a1).scrollState.scrollOffset
        end,
        scrollToIndex = function(a1, a2)
            -- Line: 852
            -- upvalues: u72 (ref), FFlagViewRecyclerReact084 (upval), u71 (ref), coreScrollOptions (upval), u39 (ref)
            if u72.isReady() then
                if FFlagViewRecyclerReact084 then
                    u71.scrollToIndex(a1, a2 and a2.alignment, coreScrollOptions(a2, u39.animatedScroll))
                    return
                end

                u71.scrollToIndex(a1, a2 and a2.alignment)
            end
        end,
        setDataSource = function(a1) -- Line: 865; upvalues: u39 (ref), update (val)
            local function v1(a1_2) -- Line: 866; upvalues: a1 (val)
                a1_2.dataSource = a1
            end

            local v2 = table.clone(u39)
            v2.dataSource = a1

            update(v2)
        end,
        setLayout = function(a1) -- Line: 870; upvalues: u39 (ref), update (val)
            local function v1(a1_2) -- Line: 871; upvalues: a1 (val)
                a1_2.layout = a1
            end

            local v2 = table.clone(u39)
            v2.layout = a1

            update(v2)
        end,
        setDataSourceAndLayout = function(a1, a2) -- Line: 875; upvalues: u39 (ref), update (val)
            local function v1(a1_2) -- Line: 876; upvalues: a1 (val), a2 (val)
                a1_2.dataSource = a1
                a1_2.layout = a2
            end

            local v2 = table.clone(u39)
            v2.dataSource = a1
            v2.layout = a2

            update(v2)
        end,
        setOverscan = function(a1) -- Line: 881; upvalues: u39 (ref), update (val)
            local function v1(a1_2) -- Line: 882; upvalues: a1 (val)
                a1_2.overscan = a1
            end

            local v2 = table.clone(u39)
            v2.overscan = a1

            update(v2)
        end,
        setDataPrefetch = function(a1) -- Line: 886; upvalues: u39 (ref), update (val)
            local function v1(a1_2) -- Line: 887; upvalues: a1 (val)
                a1_2.dataPrefetch = a1
            end

            local v2 = table.clone(u39)
            v2.dataPrefetch = a1

            update(v2)
        end,
        setContentAlignment = function(a1) -- Line: 891; upvalues: u39 (ref), update (val)
            local function v1(a1_2) -- Line: 892; upvalues: a1 (val)
                a1_2.contentAlignment = a1
            end

            local v2 = table.clone(u39)
            v2.contentAlignment = a1

            update(v2)
        end,
        setPinnedItems = function(a1) -- Line: 896; upvalues: u39 (ref), update (val)
            local function v1(a1_2) -- Line: 897; upvalues: a1 (val)
                a1_2.isItemStickyHeader = a1.isItemStickyHeader
                a1_2.pinnedStartItem = a1.pinnedStartItem
                a1_2.pinnedEndItem = a1.pinnedEndItem
            end

            local v2 = table.clone(u39)
            v2.isItemStickyHeader = a1.isItemStickyHeader
            v2.pinnedStartItem = a1.pinnedStartItem
            v2.pinnedEndItem = a1.pinnedEndItem

            update(v2)
        end,
        setPreserveScrollPositionOnChange = function(a1) -- Line: 903; upvalues: u39 (ref), update (val)
            local function v1(a1_2) -- Line: 904; upvalues: a1 (val)
                a1_2.preserveScrollPositionOnChange = a1
            end

            local v2 = table.clone(u39)
            v2.preserveScrollPositionOnChange = a1

            update(v2)
        end,
        refreshItemViews = function() -- Line: 908; upvalues: u71 (ref)
            u71.refresh()
        end,
        isReady = u72.isReady,
        getVisibleRange = function() -- Line: 912; upvalues: u71 (ref)
            return u71.getCurrent().visibleRange
        end,
        getMountedRange = function() -- Line: 915; upvalues: u71 (ref)
            return u71.getCurrent().mountedRange
        end,
        getScrollState = function() -- Line: 918; upvalues: u71 (ref)
            return u71.getCurrent().scrollState
        end,
        captureScrollAnchorSnapshot = function() -- Line: 921; upvalues: u71 (ref)
            return u71.captureScrollAnchorSnapshot()
        end,
        restoreScrollAnchorSnapshot = function(a1) -- Line: 924; upvalues: u71 (ref)
            return u71.restoreScrollAnchorSnapshot(a1).scrollState.scrollOffset
        end,
        destroy = destroy,
        setScrollOffset = if not FFlagViewRecyclerReact084 then
            if not FFlagViewRecyclerReact08 then
                function(a1) -- Line: 933; upvalues: u71 (ref)
                    u71.setScrollOffset(a1)
                end
            else
                nil
        else
            nil,
    }
end