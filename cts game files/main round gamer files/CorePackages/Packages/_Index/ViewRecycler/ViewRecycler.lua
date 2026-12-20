-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecycler.ViewRecycler
-- Decompile time: 2.32 ms

local FFlagViewRecyclerReact084 = require(script.Flags).FFlagViewRecyclerReact084
local AutoScrollPolicy = require(script.Core.Enums.AutoScrollPolicy)
local Axis = require(script.Core.Enums.Axis)
local ChatPreset = require(script.Core.ViewportBehavior.ChatPreset)
local DataPrefetch = require(script.Core.DataPrefetch)
local DataSource = require(script.Core.DataSource)
local DataSourceChangeType = require(script.Core.Enums.DataSourceChangeType)
local Diagnostics = require(script.Core.Diagnostics)
local IdentityKind = require(script.Core.Enums.IdentityKind)
local Layout = require(script.Core.Layout)

require(script.Core.PinnedItems)

local PinnedPosition = require(script.Core.Enums.PinnedPosition)
local ReachedThreshold = require(script.Core.ViewportBehavior.ReachedThreshold)
local Recycling = require(script.Core.Recycling)
local ScrollAlignment = require(script.Core.Enums.ScrollAlignment)
local ScrollMotion = require(script.Core.Virtualizer.ScrollMotion)
local ScrollObservationKind = require(script.Core.Enums.ScrollObservationKind)
local ShallowTable = require(script.Internal.ShallowTable)

require(script.Core.Types)

return table.freeze({
    DataSource = DataSource,
    Diagnostics = Diagnostics,
    Layout = Layout,
    ChatPreset = ChatPreset,
    Axis = Axis,
    AutoScrollPolicy = AutoScrollPolicy,
    ScrollAlignment = ScrollAlignment,
    ScrollObservationKind = ScrollObservationKind,
    PinnedPosition = PinnedPosition,
    IdentityKind = IdentityKind,
    DataPrefetchEdge = DataPrefetch.Edge,
    DataSourceChangeType = DataSourceChangeType,
    Adapter = table.freeze({
        createRecyclingScope = Recycling.createScope,
        createVirtualizer = require(script.Core.Virtualizer.Virtualizer),
        createSlotBinder = require(script.Core.Recycling.SlotBinder),
        _Private = table.freeze({
            ReachedThreshold = if not FFlagViewRecyclerReact084 then nil else ReachedThreshold,
            ShallowTable = ShallowTable,
            ScrollMotion = if not FFlagViewRecyclerReact084 then nil else ScrollMotion,
        }),
    }),
    ["jest.config"] = script["jest.config"],
})