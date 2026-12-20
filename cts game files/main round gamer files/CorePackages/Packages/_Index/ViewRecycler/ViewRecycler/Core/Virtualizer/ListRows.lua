-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecycler.ViewRecycler.Core.Virtualizer.ListRows
-- Decompile time: 54.55 ms

local FFlagViewRecyclerReact084 = require(script:FindFirstAncestor("ViewRecycler").Flags).FFlagViewRecyclerReact084
local FFlagViewRecyclerReact085 = require(script:FindFirstAncestor("ViewRecycler").Flags).FFlagViewRecyclerReact085
local ViewRecycler = script:FindFirstAncestor("ViewRecycler")

require(ViewRecycler.Core.DataSource)

local DataSourceChangeType = require(ViewRecycler.Core.Enums.DataSourceChangeType)
local Diagnostics = require(ViewRecycler.Core.Diagnostics)

require(ViewRecycler.Core.Layout)

local PlacementTypes = require(ViewRecycler.Core.Placement.PlacementTypes)
local ShallowTable = require(ViewRecycler.Internal.ShallowTable)
local Types = require(ViewRecycler.Core.Types)

require(ViewRecycler.Core.Recycling.SlotBinder)

local cloneFrozen = ShallowTable.cloneFrozen
local containsEqual = ShallowTable.containsEqual
local optionalContainsEqual = ShallowTable.optionalContainsEqual
local ITEM_LAYOUT_KEYS = Types.ITEM_LAYOUT_KEYS
local ITEM_PLACEMENT_KEYS = PlacementTypes.ITEM_PLACEMENT_KEYS
local u65 = table.freeze({firstIndex = 1, lastIndex = 0})
local u68 = table.freeze({})
local u71 = table.freeze({})
local u74 = table.freeze({
    hasViewportRelativePlacements = false,
    retainedItems = u71,
    additionalItems = u71,
    placements = u68,
})

local function sameRange(a1, a2) -- Line: 137
    local v1 = false

    if a1.firstIndex == a2.firstIndex then
        v1 = a1.lastIndex == a2.lastIndex
    end

    return v1
end

local function measuresSameContent(a1, a2) -- Line: 143; types: a1: table, a2: table
    if a1 == a2 then
        return true
    end

    local itemLayout_2 = a1.itemLayout
    local itemLayout = a2.itemLayout
    local v1 = false

    if a1.assignment == a2.assignment then
        v1 = false

        if a1.pinnedPosition == a2.pinnedPosition then
            v1 = false

            if itemLayout_2.crossAxisIndex == itemLayout.crossAxisIndex then
                v1 = false

                if itemLayout_2.crossAxisCount == itemLayout.crossAxisCount then
                    v1 = itemLayout_2.crossAxisSpacing == itemLayout.crossAxisSpacing
                end
            end
        end
    end

    return v1
end

local function resolveLayout(a1, a2, a3)
    -- Line: 156
    -- upvalues: containsEqual (val), ITEM_LAYOUT_KEYS (val), cloneFrozen (val)
    -- types: a3: boolean?
    if a2 ~= nil and containsEqual(a2, a1, ITEM_LAYOUT_KEYS) then
        return a2
    end

    if table.isfrozen(a1) then
        return a1
    end

    if a3 then
        return (table.freeze(a1))
    end

    return (cloneFrozen(a1))
end

local function resolvePlacement(a1, a2, a3)
    -- Line: 170
    -- upvalues: u68 (val), containsEqual (val), ITEM_PLACEMENT_KEYS (val), optionalContainsEqual (val)
    -- types: a2: number, a3: table?
    local canvasPlacement = u68
    local v1 = nil

    if a1 == nil then
        if a1 ~= nil then
            canvasPlacement = {
                mainAxisOffset = a1.mainAxisOffset,
                mainAxisLength = a1.mainAxisLength,
                mainAxisEndLimit = a1.mainAxisEndLimit,
                zIndex = a1.zIndex,
            }
        end
    elseif a1.viewportRelative then
        local mainAxisEndLimit = a1.mainAxisEndLimit
        canvasPlacement = {
            mainAxisOffset = a2 + (a1.mainAxisOffset or 0),
            mainAxisLength = a1.mainAxisLength,
            mainAxisEndLimit = if mainAxisEndLimit ~= nil then a2 + mainAxisEndLimit else nil,
            zIndex = a1.zIndex,
        }
        v1 = {
            viewportRelative = true,
            mainAxisOffset = a1.mainAxisOffset,
            mainAxisLength = a1.mainAxisLength,
            mainAxisEndLimit = mainAxisEndLimit,
            zIndex = a1.zIndex,
        }
    elseif a1 ~= nil then
        canvasPlacement = {
            mainAxisOffset = a1.mainAxisOffset,
            mainAxisLength = a1.mainAxisLength,
            mainAxisEndLimit = a1.mainAxisEndLimit,
            zIndex = a1.zIndex,
        }
    end

    if a3 == nil then
        if canvasPlacement ~= u68 then
            table.freeze(canvasPlacement)
        end
    elseif containsEqual(a3.canvasPlacement, canvasPlacement, ITEM_PLACEMENT_KEYS) then
        canvasPlacement = a3.canvasPlacement
    elseif canvasPlacement ~= u68 then
        table.freeze(canvasPlacement)
    end

    if a3 ~= nil and optionalContainsEqual(a3.viewportPlacement, v1, ITEM_PLACEMENT_KEYS) then
        return canvasPlacement, a3.viewportPlacement
    end

    if v1 ~= nil then
        table.freeze(v1)
    end

    return canvasPlacement, v1
end

local distanceFrom = nil
local prioritizeSlots = nil

if FFlagViewRecyclerReact084 then
    function distanceFrom(a1, a2) -- Line: 217
        local index = a2.index

        if index ~= nil and not a2.side then
            if index < a1.firstIndex then
                return a1.firstIndex - index
            end

            return (math.max(0, index - a1.lastIndex))
        end

        return 0
    end

    local function sortByIndex(a1) -- Line: 228; types: a1: table
        local v1, v2
        local v3 = #a1
        local v4 = a1

        for i = 2, v3 do
            v1 = v4[i]
            v2 = i

            while v2 > 1 do
                if not (v1.index < v4[v2 - 1].index) then
                    break
                end

                v4[v2] = v4[v2 - 1]
                v2 = v2 - 1
            end

            v4[v2] = v1
        end
    end

    function prioritizeSlots(a1, a2, a3, a4)
        -- Line: 242
        -- upvalues: sortByIndex (ref)
        -- types: a1: table, a3: table, a4: table
        local index, v1
        local firstIndex = a2.firstIndex
        local lastIndex = a2.lastIndex
        local v2 = 0
        local v3 = nil
        local v4 = nil
        local v5, v6, v7 = a3, a4, a1

        for i, j in a1, v3, v4 do
            index = j.index

            if index == nil or j.side then
                v2 = v2 + 1
                v7[v2] = j
            elseif not (firstIndex <= index) then
                if not (index < firstIndex) then
                    table.insert(v6, j)
                else
                    table.insert(v5, j)
                end
            elseif index <= lastIndex then
                v2 = v2 + 1
                v7[v2] = j
            elseif not (index < firstIndex) then
                table.insert(v6, j)
            else
                table.insert(v5, j)
            end
        end

        sortByIndex(v5)
        sortByIndex(v6)

        local v8 = #v5
        v3 = 1
        local v9 = v2 + 1
        v4 = #v7

        for k = v9, v4 do
            if not (v8 >= 1) then
                v1 = v6[v3]
                v3 = v3 + 1
            elseif v6[v3] == nil then
                v1 = v5[v8]
                v8 = v8 - 1
            elseif not (firstIndex - v5[v8].index <= v6[v3].index - lastIndex) then
                v1 = v6[v3]
                v3 = v3 + 1
            else
                v1 = v5[v8]
                v8 = v8 - 1
            end

            v7[k] = v1
        end

        table.clear(v5)
        table.clear(v6)
    end
end

return function(a1)
    -- Line: 283
    -- upvalues: FFlagViewRecyclerReact084 (val), u65 (val), u74 (val), u71 (val), FFlagViewRecyclerReact085 (val)
    -- upvalues: DataSourceChangeType (val), Types (val), resolveLayout (val), u68 (val), resolvePlacement (val)
    -- upvalues: distanceFrom (ref), prioritizeSlots (ref), Diagnostics (val)
    -- types: a1: table
    local slotBinder = a1.slotBinder
    local isReadyOnAssignment = nil

    if FFlagViewRecyclerReact084 then
        isReadyOnAssignment = a1.isReadyOnAssignment
    end

    local u5 = false
    local u6 = {}
    local u7 = {}
    local u8 = true
    local u9 = {}
    local u10 = {}
    local u11 = false
    local u12 = u65
    local u15 = nil

    if FFlagViewRecyclerReact084 then
        u15 = nil
    end

    local u16 = 0
    local u17 = nil
    local u18 = u74
    local u19 = 0
    local u20 = u71
    local u21 = false
    local u22 = false
    local u23 = false
    local u24 = {}
    local u25 = false
    local u26 = nil
    local u27 = u65

    local function knownRange() -- Line: 325; upvalues: u11 (ref), u12 (ref), u26 (ref), u65 (upval), u27 (ref)
        if u11 then
            return u12
        end

        if u26 == nil then
            return u65
        end

        return u27
    end

    local function publish(a1, a2, a3, a4, a5, a6) -- Line: 380; types: a1: table, a5: number, a6: boolean
        local state = a1.state
        local assignment = a1.assignment

        if state ~= nil
            and state.assignment == assignment
            and state.index == a1.index
            and state.pinnedPosition == a1.pinnedPosition
            and state.itemLayout == a2
            and state.canvasPlacement == a3
            and state.viewportPlacement == a4
            and state.contentStartOffset == a5
            and state.arriving == a6
            and a1.record.itemView == a1.view then
            return false
        end

        local v1 = table.freeze({
            assignment = assignment,
            index = a1.index,
            pinnedPosition = a1.pinnedPosition,
            itemLayout = a2,
            canvasPlacement = a3,
            viewportPlacement = a4,
            contentStartOffset = a5,
            arriving = a6,
        })
        a1.state = v1
        a1.record = table.freeze({itemView = a1.view, state = v1})

        return true
    end

    local u34 = 0
    local u35 = nil
    local u36 = nil
    local u37 = 0
    local u38 = 0
    local u39 = false
    local u40 = 0
    local u41 = 0
    local u42 = {}
    local u43 = {}
    local u44 = 0
    local u48 = nil
    local u49 = nil

    if FFlagViewRecyclerReact084 then
        u48 = {}
        u49 = {}
    end

    local u50 = u71
    local u51 = u71
    local u52 = nil
    local u53 = {}

    local function enter(a1, a2, a3, a4)
        -- Line: 442
        -- upvalues: u34 (ref), u25 (ref), u44 (ref), u42 (val)
        -- types: a1: string, a2: number?, a3: userdata, a4: userdata
        local v1 = {
            side = false,
            entered = true,
            changed = true,
            key = a1,
            value = a3,
            viewType = a4,
            index = a2,
            epoch = u34,
            arriving = u25,
        }
        u44 = u44 + 1

        table.insert(u42, v1)

        return v1
    end

    local function replace(a1, a2, a3)
        -- Line: 461
        -- upvalues: u43 (val), u34 (ref), u25 (ref), u44 (ref), u42 (val)
        -- types: a1: table, a2: userdata, a3: userdata
        table.insert(u43, a1.key)

        local v1 = {
            side = false,
            entered = true,
            changed = true,
            key = a1.key,
            value = a2,
            viewType = a3,
            index = a1.index,
            epoch = u34,
            arriving = u25,
        }
        u44 = u44 + 1

        table.insert(u42, v1)

        v1.side = a1.side

        return v1
    end

    local function claim(a1, a2) -- Line: 468; upvalues: u34 (ref); types: a1: table, a2: string
        assert(a1.epoch ~= u34, (("Virtualizer: duplicate key \"%*\""):format(a2)))

        a1.epoch = u34
        a1.entered = false
        a1.changed = false
    end

    local function enterIndex(a1_2)
        -- Line: 475
        -- upvalues: u35 (ref), u9 (ref), u34 (ref), a1 (val), u25 (ref), u44 (ref), u42 (val)
        -- types: a1_2: number
        local v1 = u35.getItemKey(a1_2)
        local v2 = u9[v1]

        if v2 == nil then
            local v3 = u35.getItem(a1_2)
            local v4 = {
                side = false,
                entered = true,
                changed = true,
                key = v1,
                value = v3,
                viewType = a1.getItemViewType(v3, a1_2),
                index = a1_2,
                epoch = u34,
                arriving = u25,
            }
            u44 = u44 + 1

            table.insert(u42, v4)

            return v4
        end

        assert(v2.epoch ~= u34, (("Virtualizer: duplicate key \"%*\""):format(v1)))

        v2.epoch = u34
        v2.entered = false
        v2.changed = false
        v2.index = a1_2
        v2.side = false

        return v2
    end

    local function reread(a1_2, a2)
        -- Line: 489
        -- upvalues: u35 (ref), a1 (val), u43 (val), u34 (ref), u25 (ref), u44 (ref), u42 (val)
        -- types: a1_2: table, a2: boolean
        local index = a1_2.index

        if index ~= nil and not a1_2.entered then
            local v1 = u35.getItem(index)
            local v2 = a1.getItemViewType(v1, index)

            if v2 == a1_2.viewType then
                table.insert(
                    u42,
                    {key = a1_2.key, value = v1, viewType = v2, changed = a2}
                )
                return nil
            end

            table.insert(u43, a1_2.key)

            local v3 = {
                side = false,
                entered = true,
                changed = true,
                key = a1_2.key,
                value = v1,
                viewType = v2,
                index = a1_2.index,
                epoch = u34,
                arriving = u25,
            }
            u44 = u44 + 1

            table.insert(u42, v3)

            v3.side = a1_2.side

            return v3
        end

        return nil
    end

    local function restate(a1)
        -- Line: 508
        -- upvalues: u53 (ref), resolveLayout (upval), u39 (ref), u52 (ref), u40 (ref), u41 (ref), u36 (ref)
        -- upvalues: u68 (upval), resolvePlacement (upval), u37 (ref), publish (val), u38 (ref), u50 (ref), u51 (ref)
        -- types: a1: table
        local v1
        local state = a1.state
        local itemLayout = if state ~= nil then state.itemLayout else nil
        local v2 = u53[a1.key]
        local index = a1.index
        local v3 = if index == nil then
            resolveLayout(
                {startOffset = 0, length = v2 ~= nil and v2.mainAxisLength or 0},
                itemLayout,
                true
            )
        else
            if itemLayout == nil or u39 then
                if u52 == nil or not (u40 <= index) or not (index <= u41) then
                    resolveLayout(u36.getItemLayout(index), itemLayout)
                else
                    resolveLayout(u52[index - u40 + 1], itemLayout, true)
            else
                if state.index == index then
                    itemLayout
                else
                    if u52 == nil or not (u40 <= index) or not (index <= u41) then
                        resolveLayout(u36.getItemLayout(index), itemLayout)
                    else
                        resolveLayout(u52[index - u40 + 1], itemLayout, true)
        local v4 = u68
        local v5 = nil

        if v2 ~= nil or state ~= nil and state.canvasPlacement ~= u68 then
            local v6
            v6, v1 = resolvePlacement(v2, u37, state)
            v4 = v6
            v5 = v1
        end

        if a1.arriving then
            local isItemMeasured = u36.isItemMeasured
            v1 = false

            if index ~= nil then
                v1 = not a1.side

                if v1 then
                    v1 = false

                    if isItemMeasured ~= nil then
                        v1 = not isItemMeasured(index)
                    end
                end
            end

            a1.arriving = v1
        end

        if publish(a1, v3, v4, v5, u38, a1.arriving) then
            if a1.entered then
                u50 = if not table.isfrozen(u50) then u50 else {}
                table.insert(u50, a1.record)

                return
            end

            u51 = if not table.isfrozen(u51) then u51 else {}
            table.insert(u51, a1.record)
        end
    end

    local keepReadyViewsAhead = nil

    if FFlagViewRecyclerReact084 then
        function keepReadyViewsAhead(a1, a2, a3)
            -- Line: 553
            -- upvalues: isReadyOnAssignment (ref), distanceFrom (upval), u10 (ref)
            -- types: a1: table, a3: number
            local index, v1, v2
            local v3 = isReadyOnAssignment
            local v4 = {}
            local v5 = {}
            local v6 = a1
            local v7 = nil
            local v8 = nil
            local v9, v10 = a3, a2

            for i, j in v6, v7, v8 do
                index = j.index

                if not (v9 > 0) then
                    v1 = false

                    if v9 < 0 then
                        v1 = v10.lastIndex < index
                    end
                else
                    v1 = true

                    if not (index < v10.firstIndex) then
                        v1 = false

                        if v9 < 0 then
                            v1 = v10.lastIndex < index
                        end
                    end
                end

                v2 = true

                if not (index < v10.firstIndex) then
                    v2 = v10.lastIndex < index
                end

                if not v3(j.view) then
                    if not v1 then
                        table.insert(
                            v4,
                            {row = j, distance = distanceFrom(v10, j)}
                        )
                    end
                elseif v1 or v9 == 0 and v2 then
                    table.insert(
                        v5,
                        {row = j, distance = distanceFrom(v10, j)}
                    )
                end
            end

            if #v4 ~= 0 and #v5 ~= 0 then
                local row, row_2, view
                table.sort(
                    v4,
                    function(a1, a2) -- Line: 577
                        return a1.distance < a2.distance
                    end
                )

                table.sort(
                    v5,
                    function(a1, a2) -- Line: 580
                        return a2.distance < a1.distance
                    end
                )

                v6 = {}
                v8 = nil
                local v11 = nil

                for k, n in v4, v8, v11 do
                    row = n.row

                    for m, i5 in v5 do
                        if not v6[m] and i5.row.viewType == row.viewType then
                            if v9 == 0 and i5.distance <= n.distance then
                                break
                            end

                            v6[m] = true
                            row_2 = i5.row
                            view = row.view
                            row.view = row_2.view
                            row_2.view = view
                            u10[row.view] = row
                            u10[row_2.view] = row_2
                            row.entered = true
                            row_2.entered = true
                            break
                        end
                    end
                end
            end
        end
    end

    local function release()
        -- Line: 930
        -- upvalues: u11 (ref), u71 (upval), u8 (ref), u6 (ref), u21 (ref), u26 (ref), u27 (ref), u12 (ref), u25 (ref)
        -- upvalues: slotBinder (val), u7 (ref), u9 (ref), u10 (ref), u65 (upval), FFlagViewRecyclerReact084 (upval)
        -- upvalues: u15 (ref), u18 (ref), u74 (upval), u17 (ref), u20 (ref)
        local v1

        if not u11 then
            return u71
        end

        if not u8 then
            u26 = nil
        else
            v1 = #u6

            if not (v1 > 0) or u21 then
                u26 = nil
            else
                v1 = table.create(#u6)

                for i, j in u6 do
                    v1[i] = j.key
                end

                u26 = v1
                u27 = u12
            end
        end

        u21 = false
        u25 = false
        v1 = slotBinder.releaseAll()
        u6 = {}
        u7 = {}
        u8 = true
        u9 = {}
        u10 = {}
        u11 = false
        u12 = u65

        if FFlagViewRecyclerReact084 then
            u15 = nil
        end

        u18 = u74
        u17 = nil
        u20 = u71

        return v1
    end

    return {
        noteDataChange = function(a1)
            -- Line: 332
            -- upvalues: FFlagViewRecyclerReact085 (upval), u25 (ref), u11 (ref), u6 (ref), DataSourceChangeType (upval)
            -- upvalues: u21 (ref), u22 (ref), u24 (val), u12 (ref), u26 (ref), u65 (upval), u27 (ref), Types (upval)
            local type, v1

            if FFlagViewRecyclerReact085 then
                u25 = u11 and #u6 > 0
            end

            local v2 = nil
            local v3 = nil

            for i, j in a1.changes, v2, v3 do
                type = j.type

                if type == DataSourceChangeType.Reset then
                    u21 = true
                    u22 = true
                elseif type == DataSourceChangeType.Reorder then
                    u21 = true
                elseif type == DataSourceChangeType.Update then
                    for m, i5 in j.keys do
                        u24[i5] = true
                    end
                elseif type == DataSourceChangeType.Insert then
                    for k, n in j.keys do
                        u24[n] = true
                    end

                    v1 = if not u11 then if u26 ~= nil then u27 else u65 else u12

                    if not u21
                        and not Types.isIndexRangeEmpty(v1)
                        and j.index <= v1.lastIndex then
                        u21 = true
                    end
                elseif type == DataSourceChangeType.Remove then
                    v1 = if not u11 then if u26 ~= nil then u27 else u65 else u12

                    if not u21
                        and not Types.isIndexRangeEmpty(v1)
                        and j.index <= v1.lastIndex then
                        u21 = true
                    end
                elseif type == DataSourceChangeType.Move then
                    v1 = if not u11 then if u26 ~= nil then u27 else u65 else u12

                    if not u21
                        and not Types.isIndexRangeEmpty(v1)
                        and (math.min(j.fromIndex, j.toIndex)) <= v1.lastIndex
                        and v1.firstIndex <= (math.max(j.fromIndex, j.toIndex)) then
                        u21 = true
                    end
                end
            end
        end,
        invalidateKeys = function() -- Line: 966; upvalues: u21 (ref)
            u21 = true
        end,
        invalidatePayloads = function() -- Line: 969; upvalues: u22 (ref)
            u22 = true
        end,
        invalidateLayout = function() -- Line: 972; upvalues: u23 (ref)
            u23 = true
        end,
        apply = function(a1_2)
            -- Line: 607
            -- upvalues: u5 (ref), u35 (ref), u36 (ref), u74 (upval), u37 (ref), u38 (ref), u39 (ref), u23 (ref)
            -- upvalues: u17 (ref), u16 (ref), u12 (ref), u24 (val), u11 (ref), u21 (ref), u22 (ref), u18 (ref)
            -- upvalues: u25 (ref), u19 (ref), u34 (ref), u40 (ref), u41 (ref), u42 (val), u43 (val), u44 (ref)
            -- upvalues: u8 (ref), u6 (ref), u7 (ref), enterIndex (val), u26 (ref), u27 (ref), u9 (ref), a1 (val)
            -- upvalues: reread (val), FFlagViewRecyclerReact084 (upval), isReadyOnAssignment (ref)
            -- upvalues: prioritizeSlots (upval), u48 (ref), u49 (ref), slotBinder (val), u10 (ref), u15 (ref)
            -- upvalues: keepReadyViewsAhead (ref), u50 (ref), u71 (upval), u51 (ref), u52 (ref), u53 (ref)
            -- upvalues: restate (val), u20 (ref), Diagnostics (upval)
            -- types: a1_2: table
            local index_2, index_3, itemViewType, itemViewType_2, key_2, key_5, key_6, key_7, position, v1, v2, v3,
                v4, v5, v6, v7, v8, v9, value, value_2

            if u5 then
                return nil, nil
            end

            u35 = a1_2.dataSource
            u36 = a1_2.layout
            local plan = a1_2.plan or u74
            local mountedRange = a1_2.mountedRange
            u37 = a1_2.scrollOffset
            u38 = a1_2.contentStartOffset
            u39 = u23 or u36 ~= u17
            local v10 = u38 ~= u16
            local v11 = u12
            local v12 = false

            if mountedRange.firstIndex == v11.firstIndex then
                v12 = mountedRange.lastIndex == v11.lastIndex
            end

            local v13 = not v12
            v12 = next(u24) ~= nil

            if u11
                and not u21
                and not u22
                and not u39
                and not v10
                and not v13
                and not v12
                and plan == u18 then
                u25 = false
                return nil, nil
            end

            u19 = u19 + 1
            u34 = u19
            v11 = u35.getItemCount()
            u40 = mountedRange.firstIndex
            u41 = math.min(mountedRange.lastIndex, v11)
            local v14 = math.max(0, u41 - u40 + 1)
            local v15 = table.create(v14)
            local v16 = {}

            table.clear(u42)

            local v17 = {}
            table.clear(u43)

            u44 = 0
            local v18 = not u11 or not u8 or u21
            local v19 = v18 or u39 or v10

            if v18 then
                local v20 = if u21 then nil else if not u11 then u26 else nil
                v1 = a1_2

                for i = u40, u41 do
                    v4 = if v20 == nil then
                        u35.getItemKey(i)
                    else
                        if not (u27.firstIndex <= i) then
                            u35.getItemKey(i)
                        else
                            if not (i <= u27.lastIndex) then
                                u35.getItemKey(i)
                            else
                                v20[i - u27.firstIndex + 1]
                    v5 = u9[v4]

                    if v5 == nil then
                        v6 = u35.getItem(i)
                        v7 = i - u40 + 1
                        v8 = {
                            side = false,
                            entered = true,
                            changed = true,
                            key = v4,
                            value = v6,
                            viewType = a1.getItemViewType(v6, i),
                            index = i,
                            epoch = u34,
                            arriving = u25,
                        }
                        u44 = u44 + 1

                        table.insert(u42, v8)

                        v15[v7] = v8
                    else
                        assert(v5.epoch ~= u34, (("Virtualizer: duplicate key \"%*\""):format(v4)))

                        v5.epoch = u34
                        v5.entered = false
                        v5.changed = false
                        v5.index = i
                        v5.side = false
                        v15[i - u40 + 1] = v5
                    end
                end

                for j, k in u9 do
                    if k.epoch ~= u34 then
                        table.insert(v17, k)
                    end
                end
            else
                local firstIndex = u12.firstIndex
                local lastIndex_2 = u12.lastIndex
                v2 = math.max(firstIndex, u40)
                v3 = math.min(lastIndex_2, u41)

                for n = firstIndex, (math.min(lastIndex_2, u40 - 1)) do
                    table.insert(v17, u6[n - firstIndex + 1])
                end

                for m = math.max(firstIndex, u41 + 1), lastIndex_2 do
                    table.insert(v17, u6[m - firstIndex + 1])
                end

                v4 = u7
                v6 = nil

                for i5, i6 in v4, nil, v6 do
                    table.insert(v17, i6)
                end

                if v2 <= v3 then
                    table.move(u6, v2 - firstIndex + 1, v3 - firstIndex + 1, v2 - u40 + 1, v15)

                    v6 = v2 - u40 + 1
                    v4 = v3 - u40 + 1

                    for i7 = v6, v4 do
                        v7 = v15[i7]
                        v7.epoch = u34
                        v7.entered = false
                        v7.changed = false
                    end
                end

                for i8 = u40, (math.min(u41, v2 - 1)) do
                    v7 = i8 - u40 + 1
                    v15[v7] = (enterIndex(i8))
                end

                v7 = u40
                v8 = v3 + 1
                v4 = u41

                for i9 = (math.max(v7, v8)), v4 do
                    v7 = i9 - u40 + 1
                    v15[v7] = (enterIndex(i9))
                end

                v1 = a1_2
            end

            local v21 = nil
            v2 = nil

            for i10, i11 in plan.retainedItems, v21, v2 do
                if i11.index < u40 then
                    v5 = u9[i11.key]

                    if v5 == nil then
                        v6 = u35.getItem(i11.index)
                        key_7 = i11.key
                        index_3 = i11.index
                        v7 = {
                            side = false,
                            entered = true,
                            changed = true,
                            key = key_7,
                            value = v6,
                            viewType = a1.getItemViewType(v6, i11.index),
                            index = index_3,
                            epoch = u34,
                            arriving = u25,
                        }
                        u44 = u44 + 1

                        table.insert(u42, v7)

                        v7.side = true
                        table.insert(v16, v7)
                    else
                        key_6 = i11.key
                        assert(v5.epoch ~= u34, (("Virtualizer: duplicate key \"%*\""):format(key_6)))

                        v5.epoch = u34
                        v5.entered = false
                        v5.changed = false
                        v5.index = i11.index
                        v5.side = true

                        table.insert(v16, v5)
                    end
                else
                    index_2 = i11.index

                    if u41 < index_2 then
                        v5 = u9[i11.key]

                        if v5 == nil then
                            v6 = u35.getItem(i11.index)
                            key_7 = i11.key
                            index_3 = i11.index
                            v7 = {
                                side = false,
                                entered = true,
                                changed = true,
                                key = key_7,
                                value = v6,
                                viewType = a1.getItemViewType(v6, i11.index),
                                index = index_3,
                                epoch = u34,
                                arriving = u25,
                            }
                            u44 = u44 + 1

                            table.insert(u42, v7)

                            v7.side = true
                            table.insert(v16, v7)
                        else
                            key_6 = i11.key
                            assert(v5.epoch ~= u34, (("Virtualizer: duplicate key \"%*\""):format(key_6)))

                            v5.epoch = u34
                            v5.entered = false
                            v5.changed = false
                            v5.index = i11.index
                            v5.side = true

                            table.insert(v16, v5)
                        end
                    end
                end
            end

            v21 = nil
            v2 = nil

            for i12, i13 in plan.additionalItems, v21, v2 do
                position = i13.identity.position
                v6 = a1.getPinnedItem(position)

                if v6 ~= nil and v6.key == i13.key then
                    v7 = u9[i13.key]

                    if v7 == nil then
                        key_5 = i13.key
                        value_2 = v6.value
                        itemViewType_2 = v6.itemViewType
                        u44 = u44 + 1

                        table.insert(
                            u42,
                            {
                                side = false,
                                entered = true,
                                changed = true,
                                key = key_5,
                                value = value_2,
                                viewType = itemViewType_2,
                                epoch = u34,
                                arriving = u25,
                            }
                        )
                    else
                        key_2 = i13.key
                        assert(v7.epoch ~= u34, (("Virtualizer: duplicate key \"%*\""):format(key_2)))

                        v7.epoch = u34
                        v7.entered = false
                        v7.changed = false
                        v8 = v7

                        if v8.viewType ~= v6.itemViewType then
                            value = v6.value
                            itemViewType = v6.itemViewType

                            table.insert(u43, v7.key)

                            v8 = {
                                side = false,
                                entered = true,
                                changed = true,
                                key = v7.key,
                                value = value,
                                viewType = itemViewType,
                                index = v7.index,
                                epoch = u34,
                                arriving = u25,
                            }
                            u44 = u44 + 1

                            table.insert(u42, v8)

                            v8.side = v7.side
                        elseif v8.value ~= v6.value then
                            table.insert(
                                u42,
                                {
                                    key = i13.key,
                                    value = v6.value,
                                    viewType = v6.itemViewType,
                                }
                            )
                        end
                    end

                    v8.index = nil
                    v8.side = true
                    v8.pinnedPosition = position
                    v8.pinnedRevision = i13.identity.revision

                    table.insert(v16, v8)
                end
            end

            if u22 then
                for i15, i16 in v15 do
                    v15[i15] = reread(i16, false) or i16
                end

                for i17, i18 in v16 do
                    v16[i17] = reread(i18, false) or i18
                end
            elseif v12 then
                for i14 in u24 do
                    v5 = u9[i14]

                    if v5 ~= nil and v5.epoch == u34 then
                        v6 = reread(v5, true)

                        if v6 ~= nil then
                            if not v5.side then
                                v15[v5.index - u40 + 1] = v6
                            else
                                v16[table.find(v16, v5)] = v6
                            end
                        end
                    end
                end
            end

            for i19, i20 in v17 do
                if i20.epoch ~= u34 then
                    table.insert(u43, i20.key)
                end
            end

            local visibleRange = nil

            if FFlagViewRecyclerReact084 then
                visibleRange = v1.visibleRange

                if visibleRange ~= nil and isReadyOnAssignment ~= nil and u44 > 1 then
                    prioritizeSlots(u42, visibleRange, u48, u49)
                end
            end

            v21 = slotBinder.apply(u43, u42)
            v2 = u43

            for i21, i22 in v2 do
                v7 = u9[i22]
                u9[i22] = nil
                u10[v7.view] = nil
            end

            for i23, i24 in v21.entered do
                u9[i24.key] = i24
                u10[i24.view] = i24
            end

            for i25, i26 in v21.updated do
                i26.changed = true
            end

            if FFlagViewRecyclerReact084 and visibleRange ~= nil and isReadyOnAssignment ~= nil then
                v2 = if u15 ~= nil then math.sign(u37 - u15) else 0
                keepReadyViewsAhead(v15, visibleRange, v2)
            end

            v2 = #u43 - #v21.departed
            u50 = u71
            u51 = u71
            u52 = nil

            if v14 > 1 and u36.getItemLayouts ~= nil then
                if not v19 then
                    if v14 < u44 * 2 then
                        v3 = table.create(v14)
                        u36.getItemLayouts(u40, u41, v3)

                        u52 = v3
                    end
                elseif u39 or not u11 or v14 < u44 * 2 then
                    v3 = table.create(v14)
                    u36.getItemLayouts(u40, u41, v3)

                    u52 = v3
                end
            end

            u53 = plan.placements
            local placements = u18.placements

            if not v19 then
                v5 = nil
                v6 = nil

                for i27, i28 in v15, v5, v6 do
                    if i28.entered or i28.changed then
                        restate(i28)
                    end
                end

                for i29 in u53 do
                    v9 = u9[i29]

                    if v9 ~= nil and not v9.side and not v9.entered and not v9.changed then
                        restate(v9)
                    end
                end

                for i30 in placements do
                    v9 = u9[i30]

                    if v9 ~= nil
                        and u53[i30] == nil
                        and not v9.side
                        and not v9.entered
                        and not v9.changed then
                        restate(v9)
                    end
                end
            else
                for i31, i32 in v15 do
                    restate(i32)
                end
            end

            for i33, i34 in v16 do
                restate(i34)
            end

            v4 = true

            if #v15 == #u6 then
                v4 = true

                if #v16 == #u7 then
                    v4 = v13
                end
            end

            if not v4 and v18 then
                for i35, i36 in v15 do
                    if u6[i35] ~= i36 then
                        v4 = true
                        break
                    end
                end
            end

            if not v4 then
                for i37, i38 in v16 do
                    if u7[i37] ~= i38 then
                        v4 = true
                        break
                    end
                end
            end

            u6 = v15
            u7 = v16
            u8 = v14 == math.max(0, mountedRange.lastIndex - mountedRange.firstIndex + 1)
            u11 = true
            u12 = mountedRange

            if FFlagViewRecyclerReact084 then
                u15 = u37
            end

            u16 = u38
            u17 = u36
            u18 = plan
            u21 = false
            u22 = false
            u23 = false

            if v12 then
                table.clear(u24)
            end

            u26 = nil
            u25 = false
            local departed = v21.departed

            if not v4 and #u50 == 0 and #u51 == 0 and #departed == 0 then
                return nil, nil
            end

            v6 = table.create(#u6 + #u7)

            for i39, i40 in u6 do
                v6[i39] = i40.record
            end

            v7 = #u6

            for i41, i42 in u7 do
                v6[v7 + i41] = i42.record
            end

            u20 = table.freeze(v6)
            v8 = #u50 + #u51 + #departed
            v9 = {entered = u50, updated = u51, departed = departed}

            if v8 == 0 then
                return v9, nil
            end

            return v9,
                {
                    kind = Diagnostics.EventKind.ItemViewsSynchronized,
                    retained = #v6 - #u50 - #u51,
                    reassigned = v2,
                    acquired = #u50 - v2,
                    released = #departed,
                    touched = v8,
                }
        end,
        release = release,
        destroy = function() -- Line: 977; upvalues: u5 (ref), release (val), u26 (ref), slotBinder (val)
            if u5 then
                return
            end

            release()

            u26 = nil
            slotBinder.destroy()

            u5 = true
        end,
        isApplied = function() -- Line: 986; upvalues: u11 (ref)
            return u11
        end,
        getMountedViews = function() -- Line: 989; upvalues: u20 (ref)
            return u20
        end,
        validate = function(a1) -- Line: 992; upvalues: u10 (ref), u23 (ref), u9 (ref)
            local itemLayout, itemLayout_2, state, state_2, v1, v2
            local v3 = {}
            local v4 = 0
            local v5 = nil
            local v6 = nil

            for i, j in a1, v5, v6 do
                v2 = u10[j.itemView]
                state = j.state

                if v2 ~= nil then
                    state_2 = v2.state

                    if state_2 ~= state then
                        itemLayout = state_2.itemLayout
                        itemLayout_2 = state.itemLayout
                        v1 = false

                        if state_2.assignment == state.assignment then
                            v1 = false

                            if state_2.pinnedPosition == state.pinnedPosition then
                                v1 = false

                                if itemLayout.crossAxisIndex == itemLayout_2.crossAxisIndex then
                                    v1 = false

                                    if itemLayout.crossAxisCount == itemLayout_2.crossAxisCount then
                                        v1 = itemLayout.crossAxisSpacing
                                            == itemLayout_2.crossAxisSpacing
                                    end
                                end
                            end
                        end
                    else
                        v1 = true
                    end

                    if v1 then
                        u23 = u23 or v2.arriving
                        table.insert(
                            v3,
                            {
                                index = v2.index,
                                key = v2.key,
                                pinnedPosition = v2.pinnedPosition,
                                pinnedRevision = v2.pinnedRevision,
                                length = j.length,
                            }
                        )
                    elseif state.index == nil
                        or state.pinnedPosition ~= nil
                        or u9[state.assignment.key] ~= nil then
                        v4 = v4 + 1
                    else
                        table.insert(
                            v3,
                            {
                                index = state.index,
                                key = state.assignment.key,
                                length = j.length,
                            }
                        )
                    end
                elseif state.index == nil
                    or state.pinnedPosition ~= nil
                    or u9[state.assignment.key] ~= nil then
                    v4 = v4 + 1
                else
                    table.insert(
                        v3,
                        {
                            index = state.index,
                            key = state.assignment.key,
                            length = j.length,
                        }
                    )
                end
            end

            return v3, v4
        end,
    }
end