-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecycler.ViewRecycler.Core.DataSource
-- Decompile time: 1.60 ms

local ViewRecycler = script:FindFirstAncestor("ViewRecycler")
require(ViewRecycler.Core.Types)

local ReconcileSnapshot = require(script.ReconcileSnapshot)
local ArrayDataSource = require(script.ArrayDataSource)
local ConcatDataSource = require(script.ConcatDataSource)
local DequeDataSource = require(script.DequeDataSource)
local MapDataSource = require(script.MapDataSource)
local ReverseDataSource = require(script.ReverseDataSource)
local RingBufferDataSource = require(script.RingBufferDataSource)
local SequenceDataSource = require(script.SequenceDataSource)

return {
    snapshot = function(a1, a2) -- Line: 60; upvalues: ArrayDataSource (val); types: a1: table, a2: function?
        return ArrayDataSource(a1, a2)
    end,
    sequence = function(a1, a2) -- Line: 64; upvalues: SequenceDataSource (val); types: a1: table?, a2: function?
        return SequenceDataSource(a1, a2)
    end,
    deque = function(a1, a2) -- Line: 68; upvalues: DequeDataSource (val); types: a1: table?, a2: function?
        return DequeDataSource(a1, a2)
    end,
    ringBuffer = function(a1, a2, a3)
        -- Line: 72
        -- upvalues: RingBufferDataSource (val)
        -- types: a1: number, a2: table?, a3: function?
        return RingBufferDataSource(a1, a2, a3)
    end,
    map = function(a1, a2) -- Line: 76; upvalues: MapDataSource (val); types: a1: table, a2: function
        return MapDataSource(a1, a2)
    end,
    concat = function(...) -- Line: 80; upvalues: ConcatDataSource (val)
        return ConcatDataSource(...)
    end,
    reverse = function(a1) -- Line: 84; upvalues: ReverseDataSource (val); types: a1: table
        return ReverseDataSource(a1)
    end,
    reconcileSnapshot = function(a1, a2, a3, a4)
        -- Line: 88
        -- upvalues: ReconcileSnapshot (val)
        -- types: a2: table, a3: table, a4: function
        ReconcileSnapshot(a1, a2, a3, a4)
    end,
}