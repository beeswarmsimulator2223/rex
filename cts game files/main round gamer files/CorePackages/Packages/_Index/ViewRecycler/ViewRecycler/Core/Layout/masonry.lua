-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecycler.ViewRecycler.Core.Layout.masonry
-- Decompile time: 10.54 ms

local ViewRecycler = script:FindFirstAncestor("ViewRecycler")
local DataSourceChangeType = require(ViewRecycler.Core.Enums.DataSourceChangeType)

require(ViewRecycler.Core.Layout.LayoutRuntime)

local Types = require(ViewRecycler.Core.Types)
local staticParts = require(ViewRecycler.Core.Layout.staticParts)

local function validateNonNegative(a1, a2) -- Line: 27; types: a1: string, a2: number
    if a2 < 0 or a2 >= (1 / 0) then
        assert(false, (("Layout.masonry: %* must be finite and non-negative"):format(a1)))
    end
end

return function(a1)
    -- Line: 33
    -- upvalues: Types (val), DataSourceChangeType (val), staticParts (val)
    -- types: a1: table
    local v1
    assert(type(a1.getItemLength) == "function", "Layout.masonry: getItemLength must be a function")
    assert(a1.crossAxisCount ~= nil ~= (a1.crossAxisItemLength ~= nil), "Layout.masonry: provide exactly one of crossAxisCount or crossAxisItemLength")

    if a1.crossAxisCount ~= nil then
        v1 = false

        if 0 < a1.crossAxisCount then
            v1 = a1.crossAxisCount % 1 == 0
        end

        assert(v1, "Layout.masonry: crossAxisCount must be a positive integer")
    end

    if a1.crossAxisItemLength ~= nil then
        v1 = false

        if 0 < a1.crossAxisItemLength then
            v1 = a1.crossAxisItemLength < (1 / 0)
        end

        assert(v1, "Layout.masonry: crossAxisItemLength must be finite and positive")
    end

    local getItemLength = a1.getItemLength
    local u59 = a1.spacing or 0
    local u61 = a1.crossAxisSpacing or 0
    local u63 = a1.paddingBefore or 0
    local u65 = a1.paddingAfter or 0

    if u59 < 0 or u59 >= (1 / 0) then
        assert(false, "Layout.masonry: spacing must be finite and non-negative")
    end

    if u61 < 0 or u61 >= (1 / 0) then
        assert(false, "Layout.masonry: crossAxisSpacing must be finite and non-negative")
    end

    if u63 < 0 or u63 >= (1 / 0) then
        assert(false, "Layout.masonry: paddingBefore must be finite and non-negative")
    end

    if u65 < 0 or u65 >= (1 / 0) then
        assert(false, "Layout.masonry: paddingAfter must be finite and non-negative")
    end

    local u111 = a1.crossAxisCount or 1
    local u112 = {}
    local u113 = {}
    local u114 = {}
    local u115 = 0
    local u116 = true

    local function markGeometryDirty() -- Line: 69; upvalues: u116 (ref)
        u116 = true
    end

    local function rebuildGeometry()
        -- Line: 73
        -- upvalues: u116 (ref), u113 (val), u114 (val), u111 (ref), u63 (val), u112 (ref), getItemLength (val)
        -- upvalues: u61 (val), u59 (val), u115 (ref), u65 (val)
        local v1, v2, v3, v4, v5

        if not u116 then
            return
        end

        table.clear(u113)
        table.clear(u114)

        local v6 = table.create(u111, u63)
        local v7 = u111

        for i = 1, v7 do
            v6[i] = u63
            u114[i] = {}
        end

        v7 = #u112

        for j = 1, v7 do
            v2 = getItemLength(j)

            if type(v2) ~= "number" or v2 <= 0 or v2 >= (1 / 0) then
                assert(false, (("Layout.masonry: getItemLength(%*) must return a finite positive number"):format(j)))
            end

            v3 = 1
            v4 = v6[1]
            v5 = u111

            for k = 2, v5 do
                v1 = v6[k]

                if v1 < v4 then
                    v3 = k
                    v4 = v1
                end
            end

            u113[j] = {
                startOffset = v4,
                length = v2,
                crossAxisIndex = v3,
                crossAxisCount = u111,
                crossAxisSpacing = u61,
            }
            table.insert(u114[v3], j)

            v6[v3] = v4 + v2 + u59
        end

        if #u112 == 0 then
            u115 = 0
            u116 = false

            return
        end

        v7 = u63
        local v8 = u111

        for n = 1, v8 do
            v7 = math.max(v7, v6[n])
        end

        u115 = v7 - u59 + u65
        u116 = false
    end

    local function firstIntersectingInColumn(a1, a2, a3)
        -- Line: 144
        -- upvalues: u113 (val)
        -- types: a1: table, a2: number, a3: number
        local v1, v2

        if #a1 == 0 then
            return nil, nil
        end

        local v3 = 1
        local v4 = #a1
        local v5, v6, v7 = a1, a2, a3

        while v3 < v4 do
            v1 = (v3 + v4) // 2
            v2 = u113[v5[v1]]

            if not (v6 < v2.startOffset + v2.length) then
                v3 = v1 + 1
            else
                v4 = v1
            end
        end

        v1 = v3
        v2 = u113[v5[v1]]

        if not (v2.startOffset + v2.length <= v6) and not (v7 <= v2.startOffset) then
            local v8
            v3 = v1
            v4 = #v5

            while v3 < v4 do
                v8 = (v3 + v4 + 1) // 2

                if not (u113[v5[v8]].startOffset < v7) then
                    v4 = v8 - 1
                else
                    v3 = v8
                end
            end

            return v5[v1], v5[v3]
        end

        return nil, nil
    end

    return {
        getItemCount = function() -- Line: 126; upvalues: u112 (ref)
            return #u112
        end,
        getContentLength = function() -- Line: 130; upvalues: rebuildGeometry (val), u115 (ref)
            rebuildGeometry()
            return u115
        end,
        getIntersectingIndexRange = function(a1, a2)
            -- Line: 186
            -- upvalues: rebuildGeometry (val), u112 (ref), Types (upval), u111 (ref), firstIntersectingInColumn (val)
            -- upvalues: u114 (val)
            -- types: a1: number, a2: number
            rebuildGeometry()

            if #u112 ~= 0 and not (a2 <= a1) then
                local v1, v2
                local v3 = nil
                local v4 = nil
                local v5 = u111
                local v6, v7 = a1, a2

                for i = 1, v5 do
                    v1, v2 = firstIntersectingInColumn(u114[i], v6, v7)

                    if v1 ~= nil then
                        v3 = if v3 ~= nil then math.min(v3, v1) else v1
                        v4 = if v4 ~= nil then math.max(v4, v2) else v2
                    end
                end

                if v3 == nil then
                    return Types.EMPTY_INDEX_RANGE
                end

                return {firstIndex = v3, lastIndex = v4}
            end

            return Types.EMPTY_INDEX_RANGE
        end,
        expandIndexRange = function(a1, a2, a3) -- Line: 261; upvalues: staticParts (upval), u112 (ref)
            return staticParts.expandItemRange(a1, a2, a3 or a2, #u112)
        end,
        getItemLayout = function(a1) -- Line: 135; upvalues: rebuildGeometry (val), u113 (val); types: a1: number
            rebuildGeometry()

            local v1 = u113[a1]

            if v1 == nil then
                assert(false, (("Layout.masonry: item index %* is out of bounds"):format(a1)))
            end

            return v1
        end,
        updateItemMeasurement = staticParts.updateItemMeasurementNoop,
        requiresItemMeasurement = staticParts.requiresItemMeasurementFalse,
        applyDataSourceChange = function(a1) -- Line: 211; upvalues: DataSourceChangeType (upval), u112 (ref), u116 (ref)
            if a1.type == DataSourceChangeType.Reset then
                u112 = table.clone(a1.keys)
            elseif a1.type == DataSourceChangeType.Insert then
                for k, n in a1.keys do
                    table.insert(u112, a1.index + k - 1, n)
                end
            elseif a1.type == DataSourceChangeType.Remove then
                local v1 = nil
                local v2 = nil
                local v3 = a1

                for i, j in a1.keys, v1, v2 do
                    assert(u112[v3.index] == j, "Layout.masonry: remove keys do not match current order")
                    table.remove(u112, v3.index)
                end
            elseif a1.type == DataSourceChangeType.Move then
                assert(u112[a1.fromIndex] == a1.key, "Layout.masonry: move key does not match current order")
                table.remove(u112, a1.fromIndex)
                table.insert(u112, a1.toIndex, a1.key)
            elseif a1.type == DataSourceChangeType.Reorder then
                u112 = table.clone(a1.keys)
            end

            u116 = true

            return true
        end,
        setViewportCrossAxisLength = function(a1_2) -- Line: 243; upvalues: a1 (val), u61 (val), u111 (ref), u116 (ref); types: a1_2: number
            if a1.crossAxisItemLength == nil then
                return false
            end

            local crossAxisItemLength = a1.crossAxisItemLength
            local v1 = math.max(1, (a1_2 + u61) // (crossAxisItemLength + u61))

            if v1 == u111 then
                return false
            end

            u111 = v1
            u116 = true

            return true
        end,
        destroy = staticParts.noop,
    }
end