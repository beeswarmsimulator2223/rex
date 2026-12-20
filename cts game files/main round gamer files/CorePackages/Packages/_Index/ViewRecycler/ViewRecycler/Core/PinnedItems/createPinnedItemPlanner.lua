-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecycler.ViewRecycler.Core.PinnedItems.createPinnedItemPlanner
-- Decompile time: 9.66 ms

local FFlagViewRecyclerReact084 = require(script:FindFirstAncestor("ViewRecycler").Flags).FFlagViewRecyclerReact084
local ViewRecycler = script:FindFirstAncestor("ViewRecycler")

require(ViewRecycler.Core.Virtualizer.ItemSequence)
require(ViewRecycler.Core.Layout)

local PlacementTypes = require(ViewRecycler.Core.Placement.PlacementTypes)
local ShallowTable = require(ViewRecycler.Internal.ShallowTable)

require(ViewRecycler.Core.Types)

local buildPlacementPlan = require(ViewRecycler.Core.PinnedItems.buildPlacementPlan)
local StickyIndexResolver = require(ViewRecycler.Core.PinnedItems.StickyIndexResolver)
local u49 = table.freeze({"key"})

local function sameItem(a1, a2) -- Line: 57; upvalues: ShallowTable (val), u49 (val); types: a1: table?, a2: table?
    local v1 = true

    if a1 ~= a2 then
        v1 = false

        if a1 ~= nil then
            v1 = false

            if a2 ~= nil then
                v1 = ShallowTable.containsEqual(a1, a2, u49)
            end
        end
    end

    return v1
end

local estimatedLength = nil
local lengthOf = nil

if FFlagViewRecyclerReact084 then
    function estimatedLength(a1) -- Line: 63; types: a1: table?
        local estimatedLength

        if (if a1 == nil then nil else a1.estimatedLength) == nil then
            return 0
        end

        local v1 = false

        if estimatedLength >= 0 then
            v1 = estimatedLength < (1 / 0)
        end

        assert(v1, "PinnedItems: estimated length must be finite and non-negative")

        return estimatedLength
    end

    function lengthOf(a1) -- Line: 72; upvalues: estimatedLength (ref); types: a1: table
        if a1.item == nil then
            return 0
        end

        return a1.measuredLength or estimatedLength(a1.item)
    end
end

return function(a1, a2)
    -- Line: 80
    -- upvalues: StickyIndexResolver (val), FFlagViewRecyclerReact084 (val), estimatedLength (ref), ShallowTable (val)
    -- upvalues: u49 (val), lengthOf (ref), buildPlacementPlan (val), PlacementTypes (val)
    -- types: a2: table
    local u2 = a2
    local u6 = StickyIndexResolver(a1, u2.isItemStickyKey)

    if FFlagViewRecyclerReact084 then
        estimatedLength(u2.pinnedStartItem)
        estimatedLength(u2.pinnedEndItem)
    end

    local u14 = {revision = 1}
    u14.item = u2.pinnedStartItem
    u14.measuredLength = if not FFlagViewRecyclerReact084 then nil else nil
    u14.length = if not FFlagViewRecyclerReact084 then 0 else nil
    local u27 = {revision = 1}
    u27.item = u2.pinnedEndItem
    u27.measuredLength = if not FFlagViewRecyclerReact084 then nil else nil
    u27.length = if not FFlagViewRecyclerReact084 then 0 else nil

    local function setItem(a1, a2)
        -- Line: 101
        -- upvalues: ShallowTable (upval), u49 (upval), FFlagViewRecyclerReact084 (upval), lengthOf (upval)
        -- types: a1: table, a2: table?
        local item = a1.item
        local v1 = true

        if item ~= a2 then
            v1 = false

            if item ~= nil then
                v1 = false

                if a2 ~= nil then
                    v1 = ShallowTable.containsEqual(item, a2, u49)
                end
            end
        end

        if not v1 then
            a1.item = a2
            a1.revision = a1.revision + 1

            if not FFlagViewRecyclerReact084 then
                a1.length = 0
            else
                a1.measuredLength = nil
            end

            return true
        end

        v1 = nil

        if FFlagViewRecyclerReact084 then
            v1 = lengthOf(a1)
            a1.item = a2
        end

        if FFlagViewRecyclerReact084 then
            return lengthOf(a1) ~= v1
        end

        return false
    end

    local function getContentInsets()
        -- Line: 121
        -- upvalues: FFlagViewRecyclerReact084 (upval), lengthOf (upval), u14 (val), u27 (val)
        return {
            start = if not FFlagViewRecyclerReact084 then
                if u14.item ~= nil then u14.length else 0
            else
                lengthOf(u14),
            finish = if not FFlagViewRecyclerReact084 then
                if u27.item ~= nil then u27.length else 0
            else
                lengthOf(u27),
        }
    end

    local function resolvedItem(a1, a2)
        -- Line: 132
        -- upvalues: FFlagViewRecyclerReact084 (upval), lengthOf (upval)
        -- types: a1: table
        local item = a1.item

        if item == nil then
            return nil
        end

        local v1 = {key = item.key, revision = a1.revision}
        local length = if not FFlagViewRecyclerReact084 then a1.length else lengthOf(a1)
        v1.length = length
        v1.position = a2

        return v1
    end

    return {
        getContentInsets = getContentInsets,
        update = function(a1)
            -- Line: 147
            -- upvalues: u6 (val), FFlagViewRecyclerReact084 (upval), lengthOf (upval), u14 (val)
            -- upvalues: buildPlacementPlan (upval), PlacementTypes (upval), u27 (val)
            local v1
            u6.setItemSequence(a1.itemSequence)

            local length = if not FFlagViewRecyclerReact084 then
                if u14.item ~= nil then u14.length else 0
            else
                lengthOf(u14)
            local v2, v3 = u6.resolveActive(function(a1_2) -- Line: 156; upvalues: a1 (val), length (ref)
                return a1.layout.getItemLayout(a1_2).startOffset + a1.contentStartOffset
                    - a1.scrollOffset
                    < length
            end)
            local v4 = buildPlacementPlan
            local v5 = {
                itemSequence = a1.itemSequence,
                layout = a1.layout,
                activeStickyIndex = v2,
                nextStickyIndex = v3,
                scrollOffset = a1.scrollOffset,
                viewportLength = a1.viewportLength,
                contentStartOffset = a1.contentStartOffset,
            }
            local Start = PlacementTypes.PinnedPosition.Start
            local item = u14.item

            if item ~= nil then
                v1 = {key = item.key, revision = u14.revision}
                local length_2 = if not FFlagViewRecyclerReact084 then u14.length else lengthOf(u14)
                v1.length = length_2
                v1.position = Start
            else
                v1 = nil
            end

            v5.pinnedStartItem = v1
            local Finish = PlacementTypes.PinnedPosition.Finish
            local item_2 = u27.item

            if item_2 ~= nil then
                v1 = {key = item_2.key, revision = u27.revision}
                local length_3 = if not FFlagViewRecyclerReact084 then u27.length else lengthOf(u27)
                v1.length = length_3
                v1.position = Finish
            else
                v1 = nil
            end

            v5.pinnedEndItem = v1
            v4 = v4(v5)

            return v4
        end,
        applyDataSourceChange = function(a1) -- Line: 174; upvalues: u6 (val)
            u6.applyDataSourceChange(a1)
        end,
        updatePinnedMeasurement = function(a1, a2, a3, a4)
            -- Line: 177
            -- upvalues: PlacementTypes (upval), u14 (val), u27 (val), FFlagViewRecyclerReact084 (upval)
            -- upvalues: lengthOf (upval), getContentInsets (val)
            local v1
            local v2 = false

            if a4 >= 0 then
                v2 = a4 < (1 / 0)
            end

            assert(v2, "PinnedItems: measured length must be finite and non-negative")

            local item = (if a1 ~= PlacementTypes.PinnedPosition.Start then u27 else u14).item

            if not FFlagViewRecyclerReact084 then
                v1 = true

                if item ~= nil then
                    v1 = item.key ~= a2
                end
            else
                v1 = item == nil
            end

            if not v1 then
                local v3
                local key = if not FFlagViewRecyclerReact084 then v3.revision else item.key
                local v4 = if not FFlagViewRecyclerReact084 then a3 else a2

                if key == v4
                    and not (if not FFlagViewRecyclerReact084 then
                        v3.length == a4
                    else
                        v3.revision ~= a3) then
                    if not FFlagViewRecyclerReact084 then
                        v3.length = a4
                        return (getContentInsets())
                    end

                    v4 = lengthOf(v3)
                    v3.measuredLength = a4

                    if a4 == v4 then
                        return nil, true
                    end

                    return getContentInsets(), true
                end
            end

            if FFlagViewRecyclerReact084 then
                return nil, false
            end

            return nil
        end,
        setOptions = function(a1)
            -- Line: 208
            -- upvalues: FFlagViewRecyclerReact084 (upval), estimatedLength (upval), u2 (ref), u6 (val), u14 (val)
            -- upvalues: ShallowTable (upval), u49 (upval), lengthOf (upval), u27 (val)
            local v1

            if FFlagViewRecyclerReact084 then
                estimatedLength(a1.pinnedStartItem)
                estimatedLength(a1.pinnedEndItem)
            end

            u2 = a1
            local v2 = u6.setPredicate(a1.isItemStickyKey)
            local v3 = u14
            local pinnedStartItem = a1.pinnedStartItem
            local item = v3.item
            local v4 = true

            if item ~= pinnedStartItem then
                v4 = false

                if item ~= nil then
                    v4 = false

                    if pinnedStartItem ~= nil then
                        v4 = ShallowTable.containsEqual(item, pinnedStartItem, u49)
                    end
                end
            end

            if not v4 then
                v3.item = pinnedStartItem
                v3.revision = v3.revision + 1

                if not FFlagViewRecyclerReact084 then
                    v3.length = 0
                else
                    v3.measuredLength = nil
                end

                v1 = true
            else
                v4 = nil

                if FFlagViewRecyclerReact084 then
                    v4 = lengthOf(v3)
                    v3.item = pinnedStartItem
                end

                v1 = if not FFlagViewRecyclerReact084 then false else lengthOf(v3) ~= v4
            end

            v2 = v1 or v2
            v3 = u27
            local pinnedEndItem = a1.pinnedEndItem
            local item_2 = v3.item
            v4 = true

            if item_2 ~= pinnedEndItem then
                v4 = false

                if item_2 ~= nil then
                    v4 = false

                    if pinnedEndItem ~= nil then
                        v4 = ShallowTable.containsEqual(item_2, pinnedEndItem, u49)
                    end
                end
            end

            if not v4 then
                v3.item = pinnedEndItem
                v3.revision = v3.revision + 1

                if not FFlagViewRecyclerReact084 then
                    v3.length = 0
                else
                    v3.measuredLength = nil
                end

                v1 = true
            else
                v4 = nil

                if FFlagViewRecyclerReact084 then
                    v4 = lengthOf(v3)
                    v3.item = pinnedEndItem
                end

                v1 = if not FFlagViewRecyclerReact084 then false else lengthOf(v3) ~= v4
            end

            return v1 or v2
        end,
        setItemSequence = u6.setItemSequence,
        destroy = function() -- Line: 220
        end,
    }
end