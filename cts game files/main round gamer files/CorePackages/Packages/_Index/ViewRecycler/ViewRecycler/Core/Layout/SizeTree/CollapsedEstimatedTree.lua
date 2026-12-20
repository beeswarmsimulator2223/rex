-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecycler.ViewRecycler.Core.Layout.SizeTree.CollapsedEstimatedTree
-- Decompile time: 24.66 ms

local concatenatePieces, growUnmeasuredRun, insertMeasuredAt, measureAt, shrinkUnmeasuredRun, unmeasureAt
local FFlagViewRecyclerReact084 = require(script:FindFirstAncestor("ViewRecycler").Flags).FFlagViewRecyclerReact084

require(script.Parent.ISizeTree)

local WeightedOrderStatisticTree = require(script.Parent.WeightedOrderStatisticTree)
local v1 = {}
local isSameRun = nil

if FFlagViewRecyclerReact084 then
    function isSameRun(a1, a2) -- Line: 17
        local v1 = false

        if a1.measuredSize == nil then
            v1 = false

            if a2.measuredSize == nil then
                v1 = a1.estimatedSize == a2.estimatedSize
            end
        end

        return v1
    end
end

local function concatenateMergingUnmeasured(a1, a2)
    -- Line: 22
    -- upvalues: WeightedOrderStatisticTree (val), FFlagViewRecyclerReact084 (val), isSameRun (ref)
    local v1

    if a1 == nil then
        return a2
    end

    if a2 == nil then
        return a1
    end

    local v2, v3 = WeightedOrderStatisticTree.popMaximum(a1)
    local v4, v5 = WeightedOrderStatisticTree.popMinimum(a2)

    if not FFlagViewRecyclerReact084 then
        v1 = false

        if v3.measuredSize == nil then
            v1 = v5.measuredSize == nil
        end
    else
        v1 = isSameRun(v3, v5)
    end

    if not v1 then
        return WeightedOrderStatisticTree.concatenate(WeightedOrderStatisticTree.join(v2, v3, nil), WeightedOrderStatisticTree.join(nil, v5, v4))
    end

    return WeightedOrderStatisticTree.join(v2, if not FFlagViewRecyclerReact084 then WeightedOrderStatisticTree.newNode(v3.itemCount + v5.itemCount, nil) else WeightedOrderStatisticTree.newNode(v3.itemCount + v5.itemCount, nil, v3.estimatedSize), v4)
end

if not FFlagViewRecyclerReact084 then
    function concatenatePieces(a1, a2, a3, a4, a5)
        -- Line: 102
        -- upvalues: concatenateMergingUnmeasured (val), WeightedOrderStatisticTree (val)
        -- types: a2: number, a4: number
        local v1 = a1

        if a2 > 0 then
            v1 = concatenateMergingUnmeasured(v1, WeightedOrderStatisticTree.newNode(a2, nil))
        end

        v1 = concatenateMergingUnmeasured(v1, a3)

        if a4 > 0 then
            v1 = concatenateMergingUnmeasured(v1, WeightedOrderStatisticTree.newNode(a4, nil))
        end

        return (concatenateMergingUnmeasured(v1, a5))
    end

    function growUnmeasuredRun(a1, a2)
        -- Line: 120
        -- upvalues: WeightedOrderStatisticTree (val), growUnmeasuredRun (ref)
        -- types: a2: number
        local v1, v2

        if a1 == nil then
            return nil, false
        end

        local v3 = WeightedOrderStatisticTree.nodeItemCount(a1.left)

        if a2 <= v3 then
            v1, v2 = growUnmeasuredRun(a1.left, a2)
            a1.left = v1

            if v2 then
                WeightedOrderStatisticTree.refresh(a1)
            end

            return a1, v2
        end

        if v3 + a1.itemCount < a2 then
            v1, v2 = growUnmeasuredRun(a1.right, a2 - v3 - a1.itemCount)
            a1.right = v1

            if v2 then
                WeightedOrderStatisticTree.refresh(a1)
            end

            return a1, v2
        end

        if a1.measuredSize ~= nil then
            return a1, false
        end

        a1.itemCount = a1.itemCount + 1
        WeightedOrderStatisticTree.refresh(a1)

        return a1, true
    end
else
    function concatenatePieces(a1, a2, a3, a4, a5, a6)
        -- Line: 54
        -- upvalues: concatenateMergingUnmeasured (val), WeightedOrderStatisticTree (val)
        -- types: a2: number, a4: number, a6: number?
        local v1 = a1

        if a2 > 0 then
            v1 = concatenateMergingUnmeasured(v1, WeightedOrderStatisticTree.newNode(a2, nil, a6))
        end

        v1 = concatenateMergingUnmeasured(v1, a3)

        if a4 > 0 then
            v1 = concatenateMergingUnmeasured(v1, WeightedOrderStatisticTree.newNode(a4, nil, a6))
        end

        return (concatenateMergingUnmeasured(v1, a5))
    end

    function growUnmeasuredRun(a1, a2, a3)
        -- Line: 73
        -- upvalues: WeightedOrderStatisticTree (val), growUnmeasuredRun (ref)
        -- types: a2: number, a3: number?
        local v1, v2

        if a1 == nil then
            return nil, false
        end

        local v3 = WeightedOrderStatisticTree.nodeItemCount(a1.left)

        if a2 <= v3 then
            v1, v2 = growUnmeasuredRun(a1.left, a2, a3)
            a1.left = v1

            if v2 then
                WeightedOrderStatisticTree.refresh(a1)
            end

            return a1, v2
        end

        if v3 + a1.itemCount < a2 then
            v1, v2 = growUnmeasuredRun(a1.right, a2 - v3 - a1.itemCount, a3)
            a1.right = v1

            if v2 then
                WeightedOrderStatisticTree.refresh(a1)
            end

            return a1, v2
        end

        if a1.measuredSize == nil and a1.estimatedSize == a3 then
            a1.itemCount = a1.itemCount + 1
            WeightedOrderStatisticTree.refresh(a1)

            return a1, true
        end

        return a1, false
    end
end

function shrinkUnmeasuredRun(a1, a2)
    -- Line: 150
    -- upvalues: WeightedOrderStatisticTree (val), shrinkUnmeasuredRun (val)
    -- types: a2: number
    local v1, v2

    if a1 == nil then
        return nil, false
    end

    local v3 = WeightedOrderStatisticTree.nodeItemCount(a1.left)

    if a2 <= v3 then
        v1, v2 = shrinkUnmeasuredRun(a1.left, a2)
        a1.left = v1

        if v2 then
            WeightedOrderStatisticTree.refresh(a1)
        end

        return a1, v2
    end

    if v3 + a1.itemCount < a2 then
        v1, v2 = shrinkUnmeasuredRun(a1.right, a2 - v3 - a1.itemCount)
        a1.right = v1

        if v2 then
            WeightedOrderStatisticTree.refresh(a1)
        end

        return a1, v2
    end

    if a1.measuredSize == nil and 1 < a1.itemCount then
        a1.itemCount = a1.itemCount - 1
        WeightedOrderStatisticTree.refresh(a1)

        return a1, true
    end

    return a1, false
end

local function mergeAdjacentUnmeasured(a1)
    -- Line: 179
    -- upvalues: WeightedOrderStatisticTree (val), FFlagViewRecyclerReact084 (val), isSameRun (ref)
    if a1.measuredSize == nil then
        local v1, v2

        if a1.left ~= nil then
            v1, v2 = WeightedOrderStatisticTree.popMaximum(a1.left)

            if not (if not FFlagViewRecyclerReact084 then
                v2.measuredSize == nil
            else
                isSameRun(a1, v2)) then
                a1.left = WeightedOrderStatisticTree.join(v1, v2, nil)
            else
                a1.itemCount = a1.itemCount + v2.itemCount
                a1.left = v1
            end
        end

        if a1.right ~= nil then
            v1, v2 = WeightedOrderStatisticTree.popMinimum(a1.right)

            if not (if not FFlagViewRecyclerReact084 then
                v2.measuredSize == nil
            else
                isSameRun(a1, v2)) then
                a1.right = WeightedOrderStatisticTree.join(nil, v2, v1)
            else
                a1.itemCount = a1.itemCount + v2.itemCount
                a1.right = v1
            end
        end
    end

    return WeightedOrderStatisticTree.balance(a1)
end

function measureAt(a1, a2, a3)
    -- Line: 203
    -- upvalues: WeightedOrderStatisticTree (val), measureAt (val), mergeAdjacentUnmeasured (val)
    -- upvalues: FFlagViewRecyclerReact084 (val), concatenatePieces (ref)
    -- types: a2: number, a3: number
    if a1 == nil then
        return nil
    end

    local v1 = WeightedOrderStatisticTree.nodeItemCount(a1.left)

    if a2 <= v1 then
        a1.left = measureAt(a1.left, a2, a3)
        return mergeAdjacentUnmeasured(a1)
    end

    if v1 + a1.itemCount < a2 then
        a1.right = measureAt(a1.right, a2 - v1 - a1.itemCount, a3)
        return mergeAdjacentUnmeasured(a1)
    end

    if a1.itemCount == 1 then
        a1.measuredSize = a3
        return mergeAdjacentUnmeasured(a1)
    end

    local v2 = a2 - v1

    if FFlagViewRecyclerReact084 then
        return concatenatePieces(a1.left, v2 - 1, WeightedOrderStatisticTree.newNode(1, a3, a1.estimatedSize), a1.itemCount - v2, a1.right, a1.estimatedSize)
    end

    return concatenatePieces(a1.left, v2 - 1, WeightedOrderStatisticTree.newNode(1, a3), a1.itemCount - v2, a1.right)
end

function unmeasureAt(a1, a2)
    -- Line: 242
    -- upvalues: WeightedOrderStatisticTree (val), unmeasureAt (val), mergeAdjacentUnmeasured (val)
    -- types: a2: number
    if a1 == nil then
        return nil
    end

    local v1 = WeightedOrderStatisticTree.nodeItemCount(a1.left)

    if a2 <= v1 then
        a1.left = unmeasureAt(a1.left, a2)
    elseif not (v1 + a1.itemCount < a2) then
        assert(a1.itemCount == 1, "CollapsedEstimatedTree: unmeasure requires a unit node")

        a1.measuredSize = nil
    else
        a1.right = unmeasureAt(a1.right, a2 - v1 - a1.itemCount)
    end

    return mergeAdjacentUnmeasured(a1)
end

insertMeasuredAt = if not FFlagViewRecyclerReact084 then
    function(a1, a2, a3)
        -- Line: 304
        -- upvalues: WeightedOrderStatisticTree (val), insertMeasuredAt (ref), mergeAdjacentUnmeasured (val)
        -- upvalues: concatenatePieces (ref)
        -- types: a2: number, a3: number
        if a1 == nil then
            return WeightedOrderStatisticTree.newNode(1, a3)
        end

        local v1 = WeightedOrderStatisticTree.nodeItemCount(a1.left)

        if a2 <= v1 then
            a1.left = insertMeasuredAt(a1.left, a2, a3)
            return mergeAdjacentUnmeasured(a1)
        end

        if v1 + a1.itemCount < a2 then
            a1.right = insertMeasuredAt(a1.right, a2 - v1 - a1.itemCount, a3)
            return mergeAdjacentUnmeasured(a1)
        end

        if a1.measuredSize == nil then
            local v2 = a2 - v1
            return concatenatePieces(a1.left, v2 - 1, WeightedOrderStatisticTree.newNode(1, a3), a1.itemCount - v2 + 1, a1.right)
        end

        local left = a1.left
        local right_2 = a1.right
        a1.left = nil
        a1.right = nil

        WeightedOrderStatisticTree.refresh(a1)

        return concatenatePieces(left, 0, WeightedOrderStatisticTree.newNode(1, a3), 0, WeightedOrderStatisticTree.concatenate(a1, right_2))
    end
else
    function(a1, a2, a3, a4)
        -- Line: 261
        -- upvalues: WeightedOrderStatisticTree (val), insertMeasuredAt (ref), mergeAdjacentUnmeasured (val)
        -- upvalues: concatenatePieces (ref)
        -- types: a2: number, a3: number, a4: number?
        if a1 == nil then
            return WeightedOrderStatisticTree.newNode(1, a3, a4)
        end

        local v1 = WeightedOrderStatisticTree.nodeItemCount(a1.left)

        if a2 <= v1 then
            a1.left = insertMeasuredAt(a1.left, a2, a3, a4)
            return mergeAdjacentUnmeasured(a1)
        end

        if v1 + a1.itemCount < a2 then
            a1.right = insertMeasuredAt(a1.right, a2 - v1 - a1.itemCount, a3, a4)
            return mergeAdjacentUnmeasured(a1)
        end

        if a1.measuredSize == nil then
            local v2 = a2 - v1
            return concatenatePieces(a1.left, v2 - 1, WeightedOrderStatisticTree.newNode(1, a3, a4), a1.itemCount - v2 + 1, a1.right, a1.estimatedSize)
        end

        local left = a1.left
        local right_2 = a1.right
        a1.left = nil
        a1.right = nil

        WeightedOrderStatisticTree.refresh(a1)

        return concatenatePieces(left, 0, WeightedOrderStatisticTree.newNode(1, a3, a4), 0, WeightedOrderStatisticTree.concatenate(a1, right_2))
    end

function v1.new(a1)
    -- Line: 336
    -- upvalues: WeightedOrderStatisticTree (val), FFlagViewRecyclerReact084 (val), measureAt (val), unmeasureAt (val)
    -- upvalues: growUnmeasuredRun (ref), concatenateMergingUnmeasured (val), insertMeasuredAt (ref)
    -- upvalues: shrinkUnmeasuredRun (val)
    -- types: a1: number?
    local buildFromMeasurements
    local u1 = nil
    local u2 = a1 or 0

    local function length() -- Line: 340; upvalues: WeightedOrderStatisticTree (upval), u1 (ref)
        return WeightedOrderStatisticTree.nodeItemCount(u1)
    end

    local insert = if not FFlagViewRecyclerReact084 then
        function(a1, a2)
            -- Line: 445
            -- upvalues: WeightedOrderStatisticTree (upval), u1 (ref), growUnmeasuredRun (upval)
            -- upvalues: concatenateMergingUnmeasured (upval), insertMeasuredAt (upval)
            -- types: a1: number, a2: number?
            local v1, v2, v3
            local v4 = WeightedOrderStatisticTree.nodeItemCount(u1)

            if v4 == 0 then
                u1 = WeightedOrderStatisticTree.newNode(1, a2)
                return
            end

            if a2 ~= nil then
                u1 = insertMeasuredAt(u1, a1, a2)
                return
            end

            if a1 <= v4 then
                v2, v3 = growUnmeasuredRun(u1, a1)
                u1 = v2

                if v3 then
                    return
                end
            end

            if a1 > 1 then
                v2, v3 = growUnmeasuredRun(u1, a1 - 1)
                u1 = v2

                if v3 then
                    return
                end
            end

            v1, v2 = WeightedOrderStatisticTree.splitByItems(u1, a1 - 1)
            u1 = concatenateMergingUnmeasured(concatenateMergingUnmeasured(v1, WeightedOrderStatisticTree.newNode(1, nil)), v2)
        end
    else
        function(a1, a2, a3)
            -- Line: 414
            -- upvalues: WeightedOrderStatisticTree (upval), u1 (ref), growUnmeasuredRun (upval)
            -- upvalues: concatenateMergingUnmeasured (upval), insertMeasuredAt (upval)
            -- types: a1: number, a2: number?, a3: number?
            local v1, v2, v3
            local v4 = WeightedOrderStatisticTree.nodeItemCount(u1)

            if v4 == 0 then
                u1 = WeightedOrderStatisticTree.newNode(1, a2, a3)
                return
            end

            if a2 ~= nil then
                u1 = insertMeasuredAt(u1, a1, a2, a3)
                return
            end

            if a1 <= v4 then
                v2, v3 = growUnmeasuredRun(u1, a1, a3)
                u1 = v2

                if v3 then
                    return
                end
            end

            if a1 > 1 then
                v2, v3 = growUnmeasuredRun(u1, a1 - 1, a3)
                u1 = v2

                if v3 then
                    return
                end
            end

            v1, v2 = WeightedOrderStatisticTree.splitByItems(u1, a1 - 1)
            u1 = concatenateMergingUnmeasured(concatenateMergingUnmeasured(v1, WeightedOrderStatisticTree.newNode(1, nil, a3)), v2)
        end

    local function remove(a1)
        -- Line: 475
        -- upvalues: WeightedOrderStatisticTree (upval), u1 (ref), shrinkUnmeasuredRun (upval)
        -- upvalues: concatenateMergingUnmeasured (upval)
        -- types: a1: number
        if not (a1 < 1) and not (WeightedOrderStatisticTree.nodeItemCount(u1) < a1) then
            local v1
            local v2, v3 = shrinkUnmeasuredRun(u1, a1)

            if v3 then
                return
            end

            v2, v3 = WeightedOrderStatisticTree.splitByItems(v2, a1 - 1)
            _, v1 = WeightedOrderStatisticTree.splitByItems(v3, 1)
            u1 = concatenateMergingUnmeasured(v2, v1)
        end
    end

    local setItemEstimate = nil

    if not FFlagViewRecyclerReact084 then
        function buildFromMeasurements(a1, a2)
            -- Line: 526
            -- upvalues: u1 (ref), WeightedOrderStatisticTree (upval)
            -- types: a1: number, a2: function
            local v1, v2
            local v3 = {}

            for i = 1, a1 do
                v1 = a2(i)
                v2 = v3[#v3]

                if v1 ~= nil or v2 == nil or v2.measuredSize ~= nil then
                    table.insert(
                        v3,
                        {itemCount = 1, measuredSize = v1}
                    )
                else
                    v2.itemCount = v2.itemCount + 1
                end
            end

            u1 = WeightedOrderStatisticTree.buildBalanced(v3, 1, #v3)
        end
    else
        function setItemEstimate(a1, a2)
            -- Line: 491
            -- upvalues: WeightedOrderStatisticTree (upval), u1 (ref), FFlagViewRecyclerReact084 (upval), u2 (ref)
            -- upvalues: remove (val), insert (ref)
            -- types: a1: number, a2: number?
            if not (a1 < 1)
                and not (WeightedOrderStatisticTree.nodeItemCount(u1) < a1)
                and WeightedOrderStatisticTree.estimatedAt(u1, a1) ~= a2 then
                local v1 = WeightedOrderStatisticTree.measuredAt(u1, a1)
                local v2 = if a1 < 1 then
                    0
                else
                    if not (WeightedOrderStatisticTree.nodeItemCount(u1) < a1) then
                        if not FFlagViewRecyclerReact084 then
                            WeightedOrderStatisticTree.measuredAt(u1, a1) or u2
                        else
                            WeightedOrderStatisticTree.unitSizeAt(u1, a1, u2)
                    else
                        0

                remove(a1)
                insert(a1, v1, a2)

                return (if a1 < 1 then
                    0
                else
                    if not (WeightedOrderStatisticTree.nodeItemCount(u1) < a1) then
                        if not FFlagViewRecyclerReact084 then
                            WeightedOrderStatisticTree.measuredAt(u1, a1) or u2
                        else
                            WeightedOrderStatisticTree.unitSizeAt(u1, a1, u2)
                    else
                        0)
                    ~= v2
            end

            return false
        end

        function buildFromMeasurements(a1, a2, a3)
            -- Line: 502
            -- upvalues: u1 (ref), WeightedOrderStatisticTree (upval)
            -- types: a1: number, a2: function, a3: function?
            local v1, v2, v3
            local v4 = {}
            local v5, v6 = a2, a3

            for i = 1, a1 do
                v1 = v5(i)
                v2 = if v6 ~= nil then v6(i) else nil
                v3 = v4[#v4]

                if v1 ~= nil
                    or v3 == nil
                    or v3.measuredSize ~= nil
                    or v3.estimatedSize ~= v2 then
                    table.insert(
                        v4,
                        {itemCount = 1, measuredSize = v1, estimatedSize = v2}
                    )
                else
                    v3.itemCount = v3.itemCount + 1
                end
            end

            u1 = WeightedOrderStatisticTree.buildBalanced(v4, 1, #v4)
        end
    end

    return {
        prefixSum = function(a1)
            -- Line: 344
            -- upvalues: WeightedOrderStatisticTree (upval), u1 (ref), u2 (ref)
            -- types: a1: number
            if a1 <= 1 then
                return 0
            end

            return (WeightedOrderStatisticTree.prefixSumUpTo(u1, a1 - 1, u2))
        end,
        indexAtPrefixSum = function(a1)
            -- Line: 348
            -- upvalues: WeightedOrderStatisticTree (upval), u1 (ref), u2 (ref)
            -- types: a1: number
            local v1 = WeightedOrderStatisticTree.nodeItemCount(u1)

            if v1 ~= 0 and not (a1 <= 0) then
                if WeightedOrderStatisticTree.nodeEffectiveSum(u1, u2) <= a1 then
                    return v1 + 1
                end

                return (WeightedOrderStatisticTree.entryAtPrefixSum(u1, a1, u2))
            end

            return 1
        end,
        entryAtPrefixSum = function(a1)
            -- Line: 361
            -- upvalues: WeightedOrderStatisticTree (upval), u1 (ref), FFlagViewRecyclerReact084 (upval), u2 (ref)
            -- types: a1: number
            local v1 = WeightedOrderStatisticTree.nodeItemCount(u1)

            if v1 == 0 then
                return 1, 0, 0
            end

            if a1 <= 0 then
                if FFlagViewRecyclerReact084 then
                    return 1, 0, WeightedOrderStatisticTree.unitSizeAt(u1, 1, u2)
                end

                local v2 = WeightedOrderStatisticTree.measuredAt(u1, 1) or u2

                return 1, 0, v2
            end

            local v3 = WeightedOrderStatisticTree.nodeEffectiveSum(u1, u2)

            if v3 <= a1 then
                return v1 + 1, v3, 0
            end

            return WeightedOrderStatisticTree.entryAtPrefixSum(u1, a1, u2)
        end,
        getSize = function(a1)
            -- Line: 379
            -- upvalues: WeightedOrderStatisticTree (upval), u1 (ref), FFlagViewRecyclerReact084 (upval), u2 (ref)
            -- types: a1: number
            if not (a1 < 1) and not (WeightedOrderStatisticTree.nodeItemCount(u1) < a1) then
                if FFlagViewRecyclerReact084 then
                    return WeightedOrderStatisticTree.unitSizeAt(u1, a1, u2)
                end

                return WeightedOrderStatisticTree.measuredAt(u1, a1) or u2
            end

            return 0
        end,
        fillRange = function(a1, a2, a3)
            -- Line: 391
            -- upvalues: WeightedOrderStatisticTree (upval), u1 (ref), u2 (ref)
            -- types: a1: number, a2: number, a3: table
            WeightedOrderStatisticTree.fillRangeFromNode(u1, 0, 0, a1, a2, u2, a3)

            local v1 = #a3
            local v2 = a2 - a1 + 2

            for i = v1, v2, -1 do
                a3[i] = nil
            end
        end,
        update = function(a1, a2)
            -- Line: 398
            -- upvalues: WeightedOrderStatisticTree (upval), u1 (ref), measureAt (upval), unmeasureAt (upval)
            -- types: a1: number, a2: number?
            if not (a1 < 1) and not (WeightedOrderStatisticTree.nodeItemCount(u1) < a1) then
                local v1 = WeightedOrderStatisticTree.measuredAt(u1, a1)

                if v1 ~= nil and a2 ~= nil then
                    u1 = WeightedOrderStatisticTree.updateAt(u1, a1, a2)
                    return
                end

                if v1 == nil and a2 ~= nil then
                    u1 = measureAt(u1, a1, a2)
                    return
                end

                if v1 ~= nil and a2 == nil then
                    u1 = unmeasureAt(u1, a1)
                end
            end
        end,
        insert = insert,
        remove = remove,
        setItemEstimate = if not FFlagViewRecyclerReact084 then nil else setItemEstimate,
        buildFromArray = function(a1) -- Line: 551; upvalues: u1 (ref), WeightedOrderStatisticTree (upval); types: a1: table
            local v1 = table.create(#a1)

            for i, j in a1 do
                v1[i] = {itemCount = 1, measuredSize = j}
            end

            u1 = WeightedOrderStatisticTree.buildBalanced(v1, 1, #v1)
        end,
        buildFromMeasurements = buildFromMeasurements,
        toArray = function() -- Line: 559; upvalues: length (val), WeightedOrderStatisticTree (upval), u1 (ref), u2 (ref)
            local v1 = table.create(length())
            WeightedOrderStatisticTree.appendToArray(u1, v1, u2)

            return v1
        end,
        setEstimatedItemLength = function(a1)
            -- Line: 564
            -- upvalues: u2 (ref), FFlagViewRecyclerReact084 (upval), WeightedOrderStatisticTree (upval), u1 (ref)
            -- types: a1: number
            local v1 = false

            if u2 ~= a1 then
                v1 = ((if not FFlagViewRecyclerReact084 then WeightedOrderStatisticTree.nodeMeasuredCount else WeightedOrderStatisticTree.nodeFixedCount)(u1))
                    < WeightedOrderStatisticTree.nodeItemCount(u1)
            end

            u2 = a1

            return v1
        end,
        getEstimatedItemLength = function() -- Line: 573; upvalues: u2 (ref)
            return u2
        end,
        getMeasuredItemCount = function() -- Line: 576; upvalues: WeightedOrderStatisticTree (upval), u1 (ref)
            return WeightedOrderStatisticTree.nodeMeasuredCount(u1)
        end,
        prefersIncremental = function(a1) -- Line: 579; upvalues: WeightedOrderStatisticTree (upval), u1 (ref); types: a1: number
            local v1 = WeightedOrderStatisticTree.nodeItemCount(u1)

            if v1 == 0 then
                return false
            end

            return a1
                * math.log(math.max(WeightedOrderStatisticTree.nodeCount(u1), 2), 2)
                < v1
        end,
        length = length,
        totalSum = function() -- Line: 587; upvalues: WeightedOrderStatisticTree (upval), u1 (ref), u2 (ref)
            return WeightedOrderStatisticTree.nodeEffectiveSum(u1, u2)
        end,
        getNodeCount = function() -- Line: 590; upvalues: WeightedOrderStatisticTree (upval), u1 (ref)
            return WeightedOrderStatisticTree.nodeCount(u1)
        end,
    }
end

return v1