-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecyclerReact.ViewRecyclerReact.ReactAdapter.Private.virtualizerConfiguration
-- Decompile time: 1.87 ms

local FFlagViewRecyclerReact084 = require(script:FindFirstAncestor("ViewRecyclerReact").Flags).FFlagViewRecyclerReact084
local ViewRecyclerReact = script:FindFirstAncestor("ViewRecyclerReact")

require(ViewRecyclerReact.Parent.ViewRecyclerRoblox)

local function toCorePinnedItem(a1) -- Line: 12; upvalues: FFlagViewRecyclerReact084 (val)
    if a1 == nil then
        return nil
    end

    return {
        key = a1.key,
        value = a1.value,
        itemViewType = a1.itemType,
        estimatedLength = if not FFlagViewRecyclerReact084 then nil else a1.estimatedLength,
    }
end

return function(a1, a2) -- Line: 24; upvalues: FFlagViewRecyclerReact084 (val); types: a2: table
    local v1
    local v2 = table.clone(a1)
    v2.scrollingFrame = a2.scrollingFrame
    v2.viewportOverlay = a2.viewportOverlay
    local pinnedStartItem = a1.pinnedStartItem

    if pinnedStartItem ~= nil then
        v1 = {
            key = pinnedStartItem.key,
            value = pinnedStartItem.value,
            itemViewType = pinnedStartItem.itemType,
        }
        v1.estimatedLength = if not FFlagViewRecyclerReact084 then nil else pinnedStartItem.estimatedLength
    else
        v1 = nil
    end

    v2.pinnedStartItem = v1
    local pinnedEndItem = a1.pinnedEndItem

    if pinnedEndItem ~= nil then
        v1 = {
            key = pinnedEndItem.key,
            value = pinnedEndItem.value,
            itemViewType = pinnedEndItem.itemType,
        }
        v1.estimatedLength = if not FFlagViewRecyclerReact084 then nil else pinnedEndItem.estimatedLength
    else
        v1 = nil
    end

    v2.pinnedEndItem = v1

    return v2
end