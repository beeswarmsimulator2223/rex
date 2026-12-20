-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecycler.ViewRecycler.Core.PinnedItems.buildPlacementPlan
-- Decompile time: 3.09 ms

local ViewRecycler = script:FindFirstAncestor("ViewRecycler")
require(ViewRecycler.Core.Virtualizer.ItemSequence)
require(ViewRecycler.Core.Layout)

local PlacementTypes = require(ViewRecycler.Core.Placement.PlacementTypes)
local u30 = table.freeze({
    hasViewportRelativePlacements = false,
    retainedItems = table.freeze({}),
    additionalItems = table.freeze({}),
    placements = table.freeze({}),
})

return function(a1) -- Line: 33; upvalues: u30 (val), PlacementTypes (val); types: a1: table
    local key, v1, v2

    if a1.activeStickyIndex == nil and a1.pinnedStartItem == nil and a1.pinnedEndItem == nil then
        return u30
    end

    local v3 = {}
    local v4 = {}
    local v5 = {}
    local length_2 = if a1.pinnedStartItem ~= nil then a1.pinnedStartItem.length else 0
    local activeStickyIndex = a1.activeStickyIndex

    if activeStickyIndex ~= nil then
        v1 = a1.layout.getItemLayout(activeStickyIndex)
        v2 = nil
        local nextStickyIndex = a1.nextStickyIndex

        if nextStickyIndex ~= nil then
            v2 = a1.layout.getItemLayout(nextStickyIndex).startOffset
                + a1.contentStartOffset
                - a1.scrollOffset
        end

        local v6 = a1.itemSequence.getItemKey(activeStickyIndex)
        table.insert(
            v3,
            {key = v6, index = activeStickyIndex}
        )

        v5[v6] = {
            viewportRelative = true,
            zIndex = 1,
            mainAxisOffset = length_2,
            mainAxisLength = v1.length,
            mainAxisEndLimit = v2,
        }
    end

    v1 = {}
    v1[1] = a1.pinnedStartItem
    v1[2] = a1.pinnedEndItem
    v2 = nil
    local v7 = nil
    local v8 = a1

    for i, j in v1, v2, v7 do
        if j ~= nil then
            table.insert(
                v4,
                {
                    key = j.key,
                    identity = {
                        kind = PlacementTypes.IdentityKind.Pinned,
                        position = j.position,
                        revision = j.revision,
                    },
                }
            )

            key = j.key
            v5[key] = {
                viewportRelative = true,
                zIndex = 2,
                mainAxisOffset = if j.position ~= PlacementTypes.PinnedPosition.Start then
                    math.max(0, v8.viewportLength - j.length)
                else
                    0,
                mainAxisLength = j.length,
            }
        end
    end

    v1 = {retainedItems = v3, additionalItems = v4, placements = v5}
    v2 = true

    if activeStickyIndex == nil then
        v2 = true

        if v8.pinnedStartItem == nil then
            v2 = v8.pinnedEndItem ~= nil
        end
    end

    v1.hasViewportRelativePlacements = v2

    return v1
end