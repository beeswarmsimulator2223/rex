-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecyclerReact.ViewRecyclerReact.ReactAdapter.Private.createReactAdapter
-- Decompile time: 2.29 ms

local FFlagViewRecyclerReact084 = require(script:FindFirstAncestor("ViewRecyclerReact").Flags).FFlagViewRecyclerReact084
local FFlagViewRecyclerReact08 = require(script:FindFirstAncestor("ViewRecyclerReact").Flags).FFlagViewRecyclerReact08
local ViewRecyclerReact = script:FindFirstAncestor("ViewRecyclerReact")
local ViewRecycler = require(ViewRecyclerReact.Parent.ViewRecycler)
local ItemHooks = require(ViewRecyclerReact.ReactAdapter.ItemHooks)
local LayoutHooks = require(ViewRecyclerReact.ReactAdapter.LayoutHooks)
local RecyclableViewReadiness = require(ViewRecyclerReact.ReactAdapter.RecyclableViewReadiness)
local RecyclableViewSwitch = require(ViewRecyclerReact.ReactAdapter.RecyclableViewSwitch)
local RecyclingScope = require(ViewRecyclerReact.ReactAdapter.RecyclingScope)
local RecyclingViewport = require(ViewRecyclerReact.ReactAdapter.RecyclingViewport)
local VirtualList = require(ViewRecyclerReact.ReactAdapter.VirtualList)
local createPinnedItem = require(ViewRecyclerReact.ReactAdapter.createPinnedItem)
local createRecyclableComponent = require(ViewRecyclerReact.ReactAdapter.createRecyclableComponent)
local createRecyclableView = require(ViewRecyclerReact.ReactAdapter.createRecyclableView)
local createVirtualList = require(ViewRecyclerReact.ReactAdapter.createVirtualList)
local useRectPlacement = require(ViewRecyclerReact.ReactAdapter.useRectPlacement)

return function(a1)
    -- Line: 19
    -- upvalues: VirtualList (val), RecyclingScope (val), RecyclingViewport (val), createVirtualList (val)
    -- upvalues: RecyclableViewSwitch (val), createPinnedItem (val), createRecyclableComponent (val)
    -- upvalues: createRecyclableView (val), ItemHooks (val), LayoutHooks (val), FFlagViewRecyclerReact084 (val)
    -- upvalues: useRectPlacement (val), FFlagViewRecyclerReact08 (val), RecyclableViewReadiness (val)
    -- upvalues: ViewRecycler (val), ViewRecyclerReact (val)
    local v1 = VirtualList.create(a1)
    return table.freeze({
        VirtualList = v1,
        RecyclingScope = RecyclingScope.create(a1),
        RecyclingViewport = RecyclingViewport.create(a1),
        RecyclableViewSwitch = RecyclableViewSwitch,
        createPinnedItem = createPinnedItem,
        createRecyclableComponent = createRecyclableComponent,
        createRecyclableView = createRecyclableView,
        createVirtualList = createVirtualList.create(v1),
        useRecyclingState = ItemHooks.useRecyclingState,
        useRecyclingSignal = ItemHooks.useRecyclingSignal,
        useRecyclingItem = ItemHooks.useRecyclingItem,
        useRecyclingAssignment = ItemHooks.useRecyclingAssignment,
        useRecyclingIndex = ItemHooks.useRecyclingIndex,
        useMeasuredLayout = LayoutHooks.useMeasuredLayout,
        useUniformLayout = LayoutHooks.useUniformLayout,
        useRectPlacement = if not FFlagViewRecyclerReact084 then
            if not FFlagViewRecyclerReact08 then nil else useRectPlacement
        else
            useRectPlacement,
        RecyclableViewReadiness = RecyclableViewReadiness,
        DataSource = ViewRecycler.DataSource,
        Diagnostics = ViewRecycler.Diagnostics,
        Layout = ViewRecycler.Layout,
        ChatPreset = ViewRecycler.ChatPreset,
        Axis = ViewRecycler.Axis,
        AutoScrollPolicy = ViewRecycler.AutoScrollPolicy,
        ScrollAlignment = ViewRecycler.ScrollAlignment,
        ScrollObservationKind = ViewRecycler.ScrollObservationKind,
        PinnedPosition = ViewRecycler.PinnedPosition,
        IdentityKind = ViewRecycler.IdentityKind,
        DataPrefetchEdge = ViewRecycler.DataPrefetchEdge,
        DataSourceChangeType = ViewRecycler.DataSourceChangeType,
        ["jest.config"] = ViewRecyclerReact["jest.config"],
    })
end