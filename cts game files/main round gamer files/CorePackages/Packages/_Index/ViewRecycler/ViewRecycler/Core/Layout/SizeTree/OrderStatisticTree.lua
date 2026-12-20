-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecycler.ViewRecycler.Core.Layout.SizeTree.OrderStatisticTree
-- Decompile time: 9.98 ms

local entryAtPrefixSum, prefixSumUpTo, rankAtPrefixSum
local FFlagViewRecyclerReact084 = require(script:FindFirstAncestor("ViewRecycler").Flags).FFlagViewRecyclerReact084

require(script.Parent.ISizeTree)

local WeightedOrderStatisticTree = require(script.Parent.WeightedOrderStatisticTree)
local v1 = {}

function prefixSumUpTo(a1, a2, a3)
    -- Line: 11
    -- upvalues: WeightedOrderStatisticTree (val), prefixSumUpTo (val), FFlagViewRecyclerReact084 (val)
    -- types: a2: number, a3: number
    if a1 ~= nil and not (a2 <= 0) then
        local v1 = WeightedOrderStatisticTree.nodeItemCount(a1.left) + 1

        if a2 < v1 then
            return prefixSumUpTo(a1.left, a2, a3)
        end

        if v1 < a2 then
            local v2 = WeightedOrderStatisticTree.nodeEffectiveSum(a1.left, a3)
            local measuredSize = if not FFlagViewRecyclerReact084 then
                a1.measuredSize
            else
                a1.measuredSize or a1.estimatedSize

            return v2 + (measuredSize or a3) + prefixSumUpTo(a1.right, a2 - v1, a3)
        end

        local v3 = WeightedOrderStatisticTree.nodeEffectiveSum(a1.left, a3)
        local measuredSize_2 = if not FFlagViewRecyclerReact084 then
            a1.measuredSize
        else
            a1.measuredSize or a1.estimatedSize

        return v3 + (measuredSize_2 or a3)
    end

    return 0
end

function rankAtPrefixSum(a1, a2, a3)
    -- Line: 31
    -- upvalues: WeightedOrderStatisticTree (val), rankAtPrefixSum (val), FFlagViewRecyclerReact084 (val)
    -- types: a2: number, a3: number
    if a1 == nil then
        return 0
    end

    local v1 = WeightedOrderStatisticTree.nodeEffectiveSum(a1.left, a3)

    if a2 < v1 then
        return rankAtPrefixSum(a1.left, a2, a3)
    end

    local v2 = WeightedOrderStatisticTree.nodeItemCount(a1.left)
    local measuredSize = if not FFlagViewRecyclerReact084 then
        a1.measuredSize or a3
    else
        a1.measuredSize or a1.estimatedSize or a3

    if a2 < v1 + measuredSize then
        return v2 + 1
    end

    local v3 = rankAtPrefixSum(a1.right, a2 - v1 - measuredSize, a3)

    if v3 == 0 then
        return 0
    end

    return v2 + 1 + v3
end

function entryAtPrefixSum(a1, a2, a3)
    -- Line: 58
    -- upvalues: WeightedOrderStatisticTree (val), entryAtPrefixSum (val), FFlagViewRecyclerReact084 (val)
    -- types: a2: number, a3: number
    if a1 == nil then
        return 0, 0, 0
    end

    local v1 = WeightedOrderStatisticTree.nodeEffectiveSum(a1.left, a3)

    if a2 < v1 then
        return entryAtPrefixSum(a1.left, a2, a3)
    end

    local v2 = WeightedOrderStatisticTree.nodeItemCount(a1.left)
    local measuredSize = if not FFlagViewRecyclerReact084 then
        a1.measuredSize or a3
    else
        a1.measuredSize or a1.estimatedSize or a3

    if a2 < v1 + measuredSize then
        return v2 + 1, v1, measuredSize
    end

    local v3, v4, v5 = entryAtPrefixSum(a1.right, a2 - v1 - measuredSize, a3)

    if v3 == 0 then
        return 0, 0, 0
    end

    return v2 + 1 + v3, v1 + measuredSize + v4, v5
end

function v1.new(a1)
    -- Line: 90
    -- upvalues: WeightedOrderStatisticTree (val), prefixSumUpTo (val), rankAtPrefixSum (val)
    -- upvalues: FFlagViewRecyclerReact084 (val), entryAtPrefixSum (val)
    -- types: a1: number?
    local buildFromMeasurements
    local u1 = nil
    local u2 = a1 or 0

    local function length() -- Line: 94; upvalues: WeightedOrderStatisticTree (upval), u1 (ref)
        return WeightedOrderStatisticTree.nodeItemCount(u1)
    end

    local insert = if not FFlagViewRecyclerReact084 then
        function(a1, a2)
            -- Line: 161
            -- upvalues: u1 (ref), WeightedOrderStatisticTree (upval)
            -- types: a1: number, a2: number?
            u1 = WeightedOrderStatisticTree.insertUnitAt(u1, a1, a2)
        end
    else
        function(a1, a2, a3)
            -- Line: 157
            -- upvalues: u1 (ref), WeightedOrderStatisticTree (upval)
            -- types: a1: number, a2: number?, a3: number?
            u1 = WeightedOrderStatisticTree.insertUnitAt(u1, a1, a2, a3)
        end
    local setItemEstimate = nil

    if not FFlagViewRecyclerReact084 then
        function buildFromMeasurements(a1, a2)
            -- Line: 207
            -- upvalues: u1 (ref), WeightedOrderStatisticTree (upval)
            -- types: a1: number, a2: function
            local v1
            local v2 = table.create(a1)

            for i = 1, a1 do
                v1 = {itemCount = 1, measuredSize = a2(i)}
                v2[i] = v1
            end

            u1 = WeightedOrderStatisticTree.buildBalanced(v2, 1, a1)
        end
    else
        function setItemEstimate(a1, a2)
            -- Line: 180
            -- upvalues: WeightedOrderStatisticTree (upval), u1 (ref), FFlagViewRecyclerReact084 (upval), u2 (ref)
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
                u1 = WeightedOrderStatisticTree.removeUnitAt(u1, a1)
                u1 = WeightedOrderStatisticTree.insertUnitAt(u1, a1, v1, a2)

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
            -- Line: 191
            -- upvalues: u1 (ref), WeightedOrderStatisticTree (upval)
            -- types: a1: number, a2: function, a3: function?
            local v1
            local v2 = table.create(a1)
            local v3, v4 = a2, a3

            for i = 1, a1 do
                v1 = {
                    itemCount = 1,
                    measuredSize = v3(i),
                    estimatedSize = if v4 ~= nil then v4(i) else nil,
                }
                v2[i] = v1
            end

            u1 = WeightedOrderStatisticTree.buildBalanced(v2, 1, a1)
        end
    end

    return {
        prefixSum = function(a1) -- Line: 98; upvalues: prefixSumUpTo (upval), u1 (ref), u2 (ref); types: a1: number
            if a1 <= 1 then
                return 0
            end

            return (prefixSumUpTo(u1, a1 - 1, u2))
        end,
        indexAtPrefixSum = function(a1)
            -- Line: 102
            -- upvalues: WeightedOrderStatisticTree (upval), u1 (ref), u2 (ref), rankAtPrefixSum (upval)
            -- types: a1: number
            local v1 = WeightedOrderStatisticTree.nodeItemCount(u1)

            if v1 ~= 0 and not (a1 <= 0) then
                if WeightedOrderStatisticTree.nodeEffectiveSum(u1, u2) <= a1 then
                    return v1 + 1
                end

                return rankAtPrefixSum(u1, a1, u2)
            end

            return 1
        end,
        entryAtPrefixSum = function(a1)
            -- Line: 114
            -- upvalues: WeightedOrderStatisticTree (upval), u1 (ref), FFlagViewRecyclerReact084 (upval), u2 (ref)
            -- upvalues: entryAtPrefixSum (upval)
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

            return entryAtPrefixSum(u1, a1, u2)
        end,
        getSize = function(a1)
            -- Line: 132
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
            -- Line: 144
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
            -- Line: 151
            -- upvalues: WeightedOrderStatisticTree (upval), u1 (ref)
            -- types: a1: number, a2: number?
            WeightedOrderStatisticTree.updateUnitAt(u1, a1, a2)
        end,
        insert = insert,
        remove = function(a1) -- Line: 166; upvalues: u1 (ref), WeightedOrderStatisticTree (upval); types: a1: number
            u1 = WeightedOrderStatisticTree.removeUnitAt(u1, a1)
        end,
        setItemEstimate = if not FFlagViewRecyclerReact084 then nil else setItemEstimate,
        buildFromArray = function(a1) -- Line: 170; upvalues: u1 (ref), WeightedOrderStatisticTree (upval); types: a1: table
            local v1 = table.create(#a1)

            for i, j in a1 do
                v1[i] = {itemCount = 1, measuredSize = j}
            end

            u1 = WeightedOrderStatisticTree.buildBalanced(v1, 1, #v1)
        end,
        buildFromMeasurements = buildFromMeasurements,
        toArray = function() -- Line: 228; upvalues: length (val), WeightedOrderStatisticTree (upval), u1 (ref), u2 (ref)
            local v1 = table.create(length())
            WeightedOrderStatisticTree.appendToArray(u1, v1, u2)

            return v1
        end,
        setEstimatedItemLength = function(a1)
            -- Line: 233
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
        getEstimatedItemLength = function() -- Line: 242; upvalues: u2 (ref)
            return u2
        end,
        getMeasuredItemCount = function() -- Line: 245; upvalues: WeightedOrderStatisticTree (upval), u1 (ref)
            return WeightedOrderStatisticTree.nodeMeasuredCount(u1)
        end,
        prefersIncremental = function(a1) -- Line: 248; upvalues: WeightedOrderStatisticTree (upval), u1 (ref); types: a1: number
            local v1 = WeightedOrderStatisticTree.nodeItemCount(u1)

            if v1 == 0 then
                return false
            end

            return a1 < v1 / math.log(v1, 2)
        end,
        length = length,
        totalSum = function() -- Line: 256; upvalues: WeightedOrderStatisticTree (upval), u1 (ref), u2 (ref)
            return WeightedOrderStatisticTree.nodeEffectiveSum(u1, u2)
        end,
    }
end

return v1