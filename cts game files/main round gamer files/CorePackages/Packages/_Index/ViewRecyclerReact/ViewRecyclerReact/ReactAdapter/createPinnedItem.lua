-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecyclerReact.ViewRecyclerReact.ReactAdapter.createPinnedItem
-- Decompile time: 1.23 ms

local FFlagViewRecyclerReact084 = require(script:FindFirstAncestor("ViewRecyclerReact").Flags).FFlagViewRecyclerReact084
local ViewRecyclerReact = script:FindFirstAncestor("ViewRecyclerReact")
local RecyclableViewRegistry = require(ViewRecyclerReact.ReactAdapter.Private.RecyclableViewRegistry)

return function(a1)
    -- Line: 13
    -- upvalues: RecyclableViewRegistry (val), FFlagViewRecyclerReact084 (val)
    -- types: a1: table
    assert(a1.key ~= "", "createPinnedItem: `key` must not be empty")
    assert(RecyclableViewRegistry.isRegistered(a1.itemType), "createPinnedItem: `itemType` must be a Recyclable view type")

    return table.freeze({
        key = a1.key,
        value = a1.value,
        itemType = a1.itemType,
        estimatedLength = if not FFlagViewRecyclerReact084 then nil else a1.estimatedLength,
    })
end