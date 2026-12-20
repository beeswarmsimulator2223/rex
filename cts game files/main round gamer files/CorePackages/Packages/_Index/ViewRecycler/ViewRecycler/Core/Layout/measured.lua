-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecycler.ViewRecycler.Core.Layout.measured
-- Decompile time: 25.64 ms

local FFlagViewRecyclerReact084 = require(script:FindFirstAncestor("ViewRecycler").Flags).FFlagViewRecyclerReact084
local ViewRecycler = script:FindFirstAncestor("ViewRecycler")
local AveragePropagation = require(ViewRecycler.Core.Layout.Policies.AveragePropagation)
local CollapsedEstimatedTree = require(ViewRecycler.Core.Layout.SizeTree.CollapsedEstimatedTree)
local DataSourceChangeType = require(ViewRecycler.Core.Enums.DataSourceChangeType)
local DetachedMeasurementCache = require(ViewRecycler.Core.Layout.Policies.DetachedMeasurementCache)

require(ViewRecycler.Core.Layout.LayoutRuntime)

local Types = require(ViewRecycler.Core.Types)
local createDebugLogger = require(ViewRecycler.Internal.createDebugLogger)
local staticParts = require(ViewRecycler.Core.Layout.staticParts)
local u57 = createDebugLogger("Layout.measured")

return function(a1)
    -- Line: 47
    -- upvalues: AveragePropagation (val), DetachedMeasurementCache (val), FFlagViewRecyclerReact084 (val)
    -- upvalues: CollapsedEstimatedTree (val), Types (val), u57 (val), DataSourceChangeType (val), staticParts (val)
    -- types: a1: table?
    local v1 = a1 or {}
    local u5 = v1.estimatedItemLength or 50
    local estimationPolicy = v1.estimationPolicy

    if not estimationPolicy then
        estimationPolicy = AveragePropagation.new({initialAverage = u5})
    end

    local u15 = DetachedMeasurementCache.new(v1.detachedMeasurementCapacity)
    local getEstimatedItemLength = nil

    if FFlagViewRecyclerReact084 then
        getEstimatedItemLength = v1.getEstimatedItemLength
    end

    local u24 = CollapsedEstimatedTree.new(u5)
    local u25 = {}
    local u26 = {}
    local u27 = {}
    local u28 = 0
    local u29 = 0
    local u30 = nil
    local u31 = 0
    local u32 = 0
    local u38 = nil
    local u39 = nil
    local u40 = nil
    local queueEstimate = nil

    if FFlagViewRecyclerReact084 then
        u38 = {}
        u39 = {}
        u40 = {}

        function queueEstimate(a1, a2)
            -- Line: 77
            -- upvalues: getEstimatedItemLength (ref), u39 (ref), u40 (ref)
            -- types: a1: string, a2: number
            if getEstimatedItemLength ~= nil then
                table.insert(u39, a1)
                table.insert(u40, a2)
            end
        end
    end

    local function average() -- Line: 85; upvalues: u29 (ref), u28 (ref), u5 (val)
        if u29 > 0 then
            return u28 / u29
        end

        return u5
    end

    local function addActiveMeasurement(a1, a2)
        -- Line: 89
        -- upvalues: u25 (val), u28 (ref), u29 (ref)
        -- types: a1: string, a2: number
        u25[a1] = a2
        u28 = u28 + a2
        u29 = u29 + 1
    end

    local function restoreActiveMeasurement(a1)
        -- Line: 95
        -- upvalues: u15 (val), u25 (val), u28 (ref), u29 (ref)
        -- types: a1: string
        local v1 = u15.take(a1)

        if v1 ~= nil then
            u25[a1] = v1
            u28 = u28 + v1
            u29 = u29 + 1
        end
    end

    local function detachActiveMeasurement(a1)
        -- Line: 102
        -- upvalues: u25 (val), u28 (ref), u29 (ref), u15 (val)
        -- types: a1: string
        local v1 = u25[a1]

        if v1 == nil then
            return
        end

        u25[a1] = nil
        u28 = u28 - v1
        u29 = u29 - 1

        u15.put(a1, v1)
    end

    local function rebuildFromKeys(a1)
        -- Line: 224
        -- upvalues: u27 (ref), FFlagViewRecyclerReact084 (upval), u24 (val), u25 (val), getEstimatedItemLength (ref)
        -- upvalues: u38 (ref)
        -- types: a1: table
        u27 = a1

        if not FFlagViewRecyclerReact084 then
            u24.buildFromMeasurements(
                #a1,
                function(a1_2) -- Line: 240; upvalues: u25 (upval), a1 (val)
                    return u25[a1[a1_2]]
                end
            )
            return
        end

        local buildFromMeasurements = u24.buildFromMeasurements
        local v1 = #a1
        local v2 = if getEstimatedItemLength ~= nil then
            function(a1_2) -- Line: 235; upvalues: u38 (upval), a1 (val)
                return u38[a1[a1_2]]
            end
        else
            nil

        buildFromMeasurements(
            v1,
            function(a1_2) -- Line: 230; upvalues: u25 (upval), a1 (val)
                return u25[a1[a1_2]]
            end,
            v2
        )
    end

    local function applyReset(a1)
        -- Line: 246
        -- upvalues: u26 (ref), u15 (val), u25 (val), u28 (ref), u29 (ref), u27 (ref), FFlagViewRecyclerReact084 (upval)
        -- upvalues: u38 (ref), queueEstimate (ref), rebuildFromKeys (val)
        -- types: a1: table
        local v1, v2
        local v3 = #a1
        local v4 = table.create(v3)
        local v5 = {}

        for i = 1, v3 do
            v1 = a1[i]

            if v5[v1] ~= nil then
                error(("Layout.measured: duplicate key \"%*\""):format(v1), 2)
            end

            v4[i] = v1
            v5[v1] = true
        end

        for j in v5 do
            if u26[j] == nil then
                v2 = u15.take(j)

                if v2 ~= nil then
                    u25[j] = v2
                    u28 = u28 + v2
                    u29 = u29 + 1
                end
            end
        end

        local v6 = nil
        local v7 = nil

        for k, n in u27, v6, v7 do
            if v5[n] == nil then
                v2 = u25[n]

                if v2 ~= nil then
                    u25[n] = nil
                    u28 = u28 - v2
                    u29 = u29 - 1

                    u15.put(n, v2)
                end

                if FFlagViewRecyclerReact084 then
                    u38[n] = nil
                end
            end
        end

        u26 = v5

        if FFlagViewRecyclerReact084 then
            for m, i5 in v4 do
                queueEstimate(i5, m)
            end
        end

        rebuildFromKeys(v4)
    end

    local function applyInsert(a1, a2)
        -- Line: 285
        -- upvalues: u26 (ref), FFlagViewRecyclerReact084 (upval), u15 (val), u25 (val), u28 (ref), u29 (ref)
        -- upvalues: queueEstimate (ref), u24 (val), u27 (ref), rebuildFromKeys (val)
        -- types: a1: number, a2: table
        local v1, v2, v3, v4
        local v5 = #a2
        local v6 = {}
        local v7 = v5 - 1

        for i = 0, v7 do
            v3 = a2[i + 1]

            if u26[v3] ~= nil or v6[v3] ~= nil then
                error(("Layout.measured: duplicate key \"%*\""):format(v3), 2)
            end

            v6[v3] = true
        end

        if not FFlagViewRecyclerReact084 then
            v1 = nil
            v2 = nil

            for j, k in a2, v1, v2 do
                v4 = u15.take(k)

                if v4 ~= nil then
                    u25[k] = v4
                    u28 = u28 + v4
                    u29 = u29 + 1
                end

                u26[k] = true
            end
        else
            v1 = nil
            v2 = nil

            for n, m in a2, v1, v2 do
                v4 = u15.take(m)

                if v4 ~= nil then
                    u25[m] = v4
                    u28 = u28 + v4
                    u29 = u29 + 1
                end

                u26[m] = true
                queueEstimate(m, a1 + n - 1)
            end
        end

        if u24.prefersIncremental(v5) then
            for i7, i8 in a2 do
                v4 = a1 + i7 - 1
                table.insert(u27, v4, i8)
                u24.insert(v4, u25[i8])
            end

            return
        end

        v7 = #u27
        v1 = table.create(v7 + v5)

        table.move(u27, 1, a1 - 1, 1, v1)

        for i5, i6 in a2 do
            v1[a1 + i5 - 1] = i6
        end

        table.move(u27, a1, v7, a1 + v5, v1)
        rebuildFromKeys(v1)
    end

    local function applyRemove(a1, a2)
        -- Line: 330
        -- upvalues: u27 (ref), u26 (ref), u25 (val), u28 (ref), u29 (ref), u15 (val), FFlagViewRecyclerReact084 (upval)
        -- upvalues: u38 (ref), u24 (val), rebuildFromKeys (val)
        -- types: a1: number, a2: table
        local v1, v2
        local v3 = #a2
        local v4 = a1 + v3 - 1

        for i = a1, v4 do
            v1 = u27[i]
            assert(v1 == a2[i - a1 + 1], "Layout.measured: remove keys do not match current order")

            u26[v1] = nil
            v2 = u25[v1]

            if v2 ~= nil then
                u25[v1] = nil
                u28 = u28 - v2
                u29 = u29 - 1

                u15.put(v1, v2)
            end

            if FFlagViewRecyclerReact084 then
                u38[v1] = nil
            end
        end

        if u24.prefersIncremental(v3) then
            for j = 1, v3 do
                table.remove(u27, a1)
                u24.remove(a1)
            end

            return
        end

        v4 = #u27
        local v5 = table.create(v4 - v3)

        table.move(u27, 1, a1 - 1, 1, v5)
        table.move(u27, a1 + v3, v4, a1, v5)
        rebuildFromKeys(v5)
    end

    local function applyMove(a1, a2, a3)
        -- Line: 358
        -- upvalues: u27 (ref), u24 (val), FFlagViewRecyclerReact084 (upval), u25 (val), u38 (ref)
        -- types: a1: number, a2: number, a3: string
        assert(u27[a1] == a3, "Layout.measured: move key does not match current order")
        table.remove(u27, a1)
        u24.remove(a1)
        table.insert(u27, a2, a3)

        if FFlagViewRecyclerReact084 then
            u24.insert(a2, u25[a3], u38[a3])
            return
        end

        u24.insert(a2, u25[a3])
    end

    local function applyReorder(a1)
        -- Line: 371
        -- upvalues: u27 (ref), u26 (ref), rebuildFromKeys (val)
        -- types: a1: table
        local v1
        assert(#a1 == #u27, "Layout.measured: reorder must contain every active key")

        local v2 = {}
        local v3 = nil
        local v4 = nil

        for i, j in a1, v3, v4 do
            v1 = false

            if u26[j] == true then
                v1 = v2[j] == nil
            end

            assert(v1, "Layout.measured: reorder must contain every active key once")

            v2[j] = true
        end

        rebuildFromKeys(table.clone(a1))
    end

    local resolveItemEstimates = nil

    if FFlagViewRecyclerReact084 then
        local function readEstimate(a1, a2) -- Line: 414; upvalues: getEstimatedItemLength (ref); types: a2: number
            local v1 = getEstimatedItemLength(a1, a2)

            if v1 ~= nil then
                local v2 = false

                if type(v1) == "number" then
                    v2 = false

                    if v1 >= 0 then
                        v2 = v1 < (1 / 0)
                    end
                end

                assert(v2, "Layout.measured: getEstimatedItemLength must return nil or a finite, non-negative number")
            end

            return v1
        end

        function resolveItemEstimates(a1)
            -- Line: 426
            -- upvalues: u39 (ref), u30 (ref), u26 (ref), u27 (ref), u40 (ref), u24 (val), readEstimate (ref), u38 (ref)
            -- upvalues: u25 (val), rebuildFromKeys (val)
            -- types: a1: function
            local v1, v2, v3, v4, v5
            local v6 = #u39

            if v6 == 0 then
                return false
            end

            u30 = nil
            local v7 = nil

            for i = 1, v6 do
                v3 = u39[i]

                if u26[v3] ~= nil and u27[u40[i]] ~= v3 then
                    v7 = v7 or {}
                    v7[v3] = 0
                end
            end

            if v7 ~= nil then
                for j, k in u27 do
                    if v7[k] ~= nil then
                        v7[k] = j
                    end
                end
            end

            local v8 = not u24.prefersIncremental(v6)
            local v9 = false

            for n = 1, v6 do
                v4 = u39[n]

                if u26[v4] ~= nil then
                    v1 = readEstimate(a1(if v7 == nil then u40[n] else if v7[v4] == nil then u40[n] else v7[v4]), v5)

                    if not v8 then
                        v9 = u24.setItemEstimate(v5, v1) or v9
                    else
                        v2 = v9

                        if not v2 then
                            v2 = false

                            if u38[v4] ~= v1 then
                                v2 = u25[v4] == nil
                            end
                        end

                        v9 = v2
                    end

                    u38[v4] = v1
                end
            end

            table.clear(u39)
            table.clear(u40)

            if v8 then
                rebuildFromKeys(u27)
            end

            return v9
        end
    end

    return {
        getItemCount = function() -- Line: 113; upvalues: u24 (val)
            return u24.length()
        end,
        getContentLength = function() -- Line: 117; upvalues: u24 (val)
            return u24.totalSum()
        end,
        getIntersectingIndexRange = function(a1, a2)
            -- Line: 138
            -- upvalues: u24 (val), u30 (ref), Types (upval), u31 (ref), u32 (ref)
            -- types: a1: number, a2: number
            local v1 = u24.length()

            if v1 ~= 0 and not (a2 <= a1) then
                local v2, v3, v4 = u24.entryAtPrefixSum(a1)
                local v5 = math.clamp(v2, 1, v1)

                if v2 ~= v5 then
                    u30 = nil
                else
                    u30 = v5
                    u31 = v3
                    u32 = v4
                end

                local v6 = math.clamp(u24.indexAtPrefixSum(a2), v5, v1)

                if a2 <= u24.prefixSum(v6) then
                    v6 = v6 - 1
                end

                if v6 < v5 then
                    return Types.EMPTY_INDEX_RANGE
                end

                return {firstIndex = v5, lastIndex = v6}
            end

            u30 = nil

            return Types.EMPTY_INDEX_RANGE
        end,
        expandIndexRange = function(a1, a2, a3) -- Line: 480; upvalues: staticParts (upval), u24 (val)
            return staticParts.expandItemRange(a1, a2, a3 or a2, u24.length())
        end,
        getItemLayout = function(a1) -- Line: 121; upvalues: u30 (ref), u31 (ref), u32 (ref), u24 (val); types: a1: number
            if u30 == a1 then
                return {startOffset = u31, length = u32}
            end

            return {startOffset = u24.prefixSum(a1), length = u24.getSize(a1)}
        end,
        getItemLayouts = function(a1, a2, a3) -- Line: 134; upvalues: u24 (val); types: a1: number, a2: number, a3: table
            u24.fillRange(a1, a2, a3)
        end,
        updateItemMeasurement = function(a1)
            -- Line: 165
            -- upvalues: u27 (ref), u57 (upval), u25 (val), u30 (ref), u28 (ref), u29 (ref), u24 (val)
            -- upvalues: estimationPolicy (val), u5 (val)
            local itemIndex = a1.itemIndex
            local itemKey = a1.itemKey
            local length = a1.length

            if u27[itemIndex] ~= itemKey then
                u57("measurement DROPPED key=%s index=%d (index now holds %s)", itemKey, itemIndex, (tostring(u27[itemIndex])))
                return {accepted = false, geometryChanged = false}
            end

            local v1 = u25[itemKey]

            if v1 == length then
                return {accepted = true, geometryChanged = false}
            end

            u30 = nil

            if v1 ~= nil then
                u28 = u28 + (length - v1)
                u25[itemKey] = length
            else
                u25[itemKey] = length
                u28 = u28 + length
                u29 = u29 + 1
            end

            local v2 = false

            if u24.getSize(itemIndex) ~= length then
                v2 = true
            end

            u24.update(itemIndex, length)

            local recordMeasurementAndShouldUpdateEstimates = estimationPolicy.recordMeasurementAndShouldUpdateEstimates

            if recordMeasurementAndShouldUpdateEstimates(if not (u29 > 0) then u5 else u28 / u29) then
                local setEstimatedItemLength = u24.setEstimatedItemLength
                v2 = setEstimatedItemLength((math.round(if not (u29 > 0) then u5 else u28 / u29)))
                    or v2
            end

            u57("measurement key=%s index=%d length=%.1f (avg=%.2f, changed=%s)", itemKey, itemIndex, length, if not (u29 > 0) then u5 else u28 / u29, (tostring(v2)))

            return {accepted = true, geometryChanged = v2}
        end,
        requiresItemMeasurement = function() -- Line: 220
            return true
        end,
        isItemMeasured = function(a1) -- Line: 487; upvalues: u27 (ref), u25 (val)
            local v1 = u27[a1]
            local v2 = false

            if v1 ~= nil then
                v2 = u25[v1] ~= nil
            end

            return v2
        end,
        applyDataSourceChange = function(a1)
            -- Line: 384
            -- upvalues: u30 (ref), DataSourceChangeType (upval), applyReset (val), applyInsert (val), applyRemove (val)
            -- upvalues: FFlagViewRecyclerReact084 (upval), queueEstimate (ref), applyMove (val), applyReorder (val)
            u30 = nil
            local v1 = true

            if a1.type == DataSourceChangeType.Reset then
                applyReset(a1.keys)
                return v1
            end

            if a1.type == DataSourceChangeType.Insert then
                applyInsert(a1.index, a1.keys)
                return v1
            end

            if a1.type == DataSourceChangeType.Remove then
                applyRemove(a1.index, a1.keys)
                return v1
            end

            if a1.type == DataSourceChangeType.Update then
                v1 = false

                if not FFlagViewRecyclerReact084 then
                    return v1
                end

                for i, j in a1.keys do
                    queueEstimate(j, 0)
                end

                return v1
            end

            if a1.type == DataSourceChangeType.Move then
                applyMove(a1.fromIndex, a1.toIndex, a1.key)
                return v1
            end

            if a1.type == DataSourceChangeType.Reorder then
                applyReorder(a1.keys)
            end

            return v1
        end,
        resolveItemEstimates = if not FFlagViewRecyclerReact084 then
            nil
        else
            if getEstimatedItemLength ~= nil then resolveItemEstimates else nil,
        setViewportCrossAxisLength = staticParts.geometryUnchanged,
        stackedSpacing = function() -- Line: 496
            return 0
        end,
        destroy = function() -- Line: 499
        end,
    }
end