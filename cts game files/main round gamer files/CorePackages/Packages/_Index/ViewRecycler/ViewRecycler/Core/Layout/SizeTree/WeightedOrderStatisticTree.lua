-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecycler.ViewRecycler.Core.Layout.SizeTree.WeightedOrderStatisticTree
-- Decompile time: 34.20 ms

local appendToArray, buildBalanced, entryAtPrefixSum, fillRangeFromNode, findMin, insertUnitAt, join, measuredAt,
    popMaximum, popMinimum, prefixSumUpTo, removeUnitAt, splitByItems, updateAt, updateUnitAt
local FFlagViewRecyclerReact084 = require(script:FindFirstAncestor("ViewRecycler").Flags).FFlagViewRecyclerReact084
local v1 = {}

local function nodeHeight(a1) -- Line: 34; types: a1: table?
    if a1 == nil then
        return 0
    end

    return a1.height
end

local nodeFixedCount = nil
local nodeMeasuredSum = nil

if not FFlagViewRecyclerReact084 then
    function nodeMeasuredSum(a1) -- Line: 52; types: a1: table?
        if a1 == nil then
            return 0
        end

        return a1.subtreeMeasuredSum
    end
else
    function nodeFixedCount(a1) -- Line: 48; types: a1: table?
        if a1 == nil then
            return 0
        end

        return a1.subtreeFixedCount
    end
end

local unitSize = nil

if FFlagViewRecyclerReact084 then
    function unitSize(a1, a2) -- Line: 76; types: a1: table, a2: number
        return a1.measuredSize or a1.estimatedSize or a2
    end
end

local function ownEffectiveSum(a1, a2)
    -- Line: 81
    -- upvalues: FFlagViewRecyclerReact084 (val)
    -- types: a1: table, a2: number
    if a1.measuredSize ~= nil then
        return a1.measuredSize
    end

    local itemCount = a1.itemCount

    return itemCount * (FFlagViewRecyclerReact084 and a1.estimatedSize or a2)
end

local function refresh(a1)
    -- Line: 89
    -- upvalues: FFlagViewRecyclerReact084 (val), nodeMeasuredSum (ref)
    -- types: a1: table
    local v1, v2, v3
    local itemCount = nil
    local measuredSize = nil

    if FFlagViewRecyclerReact084 then
        itemCount = a1.itemCount
        measuredSize = a1.measuredSize
    end

    assert(1 <= (if not FFlagViewRecyclerReact084 then a1.itemCount else itemCount), "WeightedOrderStatisticTree: node itemCount must be positive")

    local v4 = true

    if (if not FFlagViewRecyclerReact084 then a1.measuredSize else measuredSize) ~= nil then
        v4 = (if not FFlagViewRecyclerReact084 then a1.itemCount else itemCount) == 1
    end

    assert(v4, "WeightedOrderStatisticTree: measured nodes must represent exactly one item")

    local v5 = nil
    v4 = nil
    local v6 = nil
    local v7 = nil
    local v8 = nil
    local height = nil
    local height_2 = nil

    if FFlagViewRecyclerReact084 then
        v5 = itemCount
        v4 = 0
        v6 = 0
        v7 = 0
        v8 = 1
        height = 0
        height_2 = 0

        if measuredSize == nil then
            local estimatedSize = a1.estimatedSize

            if estimatedSize ~= nil then
                v6 = itemCount
                v7 = itemCount * estimatedSize
            end
        else
            v4 = 1
            v6 = 1
            v7 = measuredSize
        end

        local left = a1.left

        if left ~= nil then
            v5 = v5 + left.subtreeItemCount
            v4 = v4 + left.subtreeMeasuredCount
            v6 = v6 + left.subtreeFixedCount
            v7 = v7 + left.subtreeFixedSum
            v8 = v8 + left.subtreeNodeCount
            height = left.height
        end

        local right_2 = a1.right

        if right_2 ~= nil then
            v5 = v5 + right_2.subtreeItemCount
            v4 = v4 + right_2.subtreeMeasuredCount
            v6 = v6 + right_2.subtreeFixedCount
            v7 = v7 + right_2.subtreeFixedSum
            v8 = v8 + right_2.subtreeNodeCount
            height_2 = right_2.height
        end
    end

    if not FFlagViewRecyclerReact084 then
        local left_2 = a1.left
        v2 = (if left_2 ~= nil then left_2.subtreeItemCount else 0) + a1.itemCount
        local right_3 = a1.right
        v1 = v2 + (if right_3 ~= nil then right_3.subtreeItemCount else 0)
    else
        v1 = v5
    end

    a1.subtreeItemCount = v1

    if not FFlagViewRecyclerReact084 then
        local left_3 = a1.left
        v2 = (if left_3 ~= nil then left_3.subtreeMeasuredCount else 0)
            + (if a1.measuredSize ~= nil then 1 else 0)
        local right_4 = a1.right
        v1 = v2 + (if right_4 ~= nil then right_4.subtreeMeasuredCount else 0)
    else
        v1 = v4
    end

    a1.subtreeMeasuredCount = v1

    if not FFlagViewRecyclerReact084 then
        a1.subtreeMeasuredSum = (nodeMeasuredSum(a1.left)) + (a1.measuredSize or 0)
            + nodeMeasuredSum(a1.right)
    else
        a1.subtreeFixedCount = v6
        a1.subtreeFixedSum = v7
    end

    if not FFlagViewRecyclerReact084 then
        local left_4 = a1.left
        v2 = (if left_4 ~= nil then left_4.subtreeNodeCount else 0) + 1
        local right_5 = a1.right
        v1 = v2 + (if right_5 ~= nil then right_5.subtreeNodeCount else 0)
    else
        v1 = v8
    end

    a1.subtreeNodeCount = v1

    if not FFlagViewRecyclerReact084 then
        local left_5 = a1.left
        local height_3 = if left_5 ~= nil then left_5.height else 0
        local right = a1.right
        v3 = math.max(height_3, if right ~= nil then right.height else 0)
    else
        v3 = if not (height_2 < height) then height_2 else height
    end

    a1.height = 1 + v3
end

local newNode = if not FFlagViewRecyclerReact084 then
    function(a1, a2) -- Line: 194; upvalues: refresh (val); types: a1: number, a2: number?
        local v1 = {
            subtreeNodeCount = 1,
            height = 1,
            itemCount = a1,
            measuredSize = a2,
            subtreeItemCount = a1,
            subtreeMeasuredCount = if a2 ~= nil then 1 else 0,
            subtreeMeasuredSum = a2 or 0,
        }
        refresh(v1)

        return v1
    end
else
    function(a1, a2, a3) -- Line: 176; upvalues: refresh (val); types: a1: number, a2: number?, a3: number?
        local v1 = {
            subtreeMeasuredCount = 0,
            subtreeFixedCount = 0,
            subtreeFixedSum = 0,
            subtreeNodeCount = 1,
            height = 1,
            itemCount = a1,
            measuredSize = a2,
            estimatedSize = a3,
            subtreeItemCount = a1,
        }
        refresh(v1)

        return v1
    end

local function rotateRight(a1) -- Line: 211; upvalues: refresh (val); types: a1: table
    local left = a1.left
    a1.left = left.right
    left.right = a1

    refresh(a1)
    refresh(left)

    return left
end

local function rotateLeft(a1) -- Line: 220; upvalues: refresh (val); types: a1: table
    local right = a1.right
    a1.right = right.left
    right.left = a1

    refresh(a1)
    refresh(right)

    return right
end

local function balance(a1) -- Line: 229; upvalues: refresh (val); types: a1: table
    refresh(a1)

    local left = a1.left
    local height = if left ~= nil then left.height else 0
    local right = a1.right
    local v1 = height - (if right ~= nil then right.height else 0)

    if v1 > 1 then
        local left_2 = a1.left
        local left_3 = left_2.left
        local height_3 = if left_3 ~= nil then left_3.height else 0
        local right_2 = left_2.right

        if height_3 < (if right_2 ~= nil then right_2.height else 0) then
            local right_3 = left_2.right
            left_2.right = right_3.left
            right_3.left = left_2

            refresh(left_2)
            refresh(right_3)

            a1.left = right_3
        end

        local left_4 = a1.left
        a1.left = left_4.right
        left_4.right = a1

        refresh(a1)
        refresh(left_4)

        return left_4
    end

    if not (v1 < -1) then
        return a1
    end

    local right_4 = a1.right
    local right_5 = right_4.right
    local height_5 = if right_5 ~= nil then right_5.height else 0
    local left_5 = right_4.left

    if height_5 < (if left_5 ~= nil then left_5.height else 0) then
        local left_6 = right_4.left
        right_4.left = left_6.right
        left_6.right = right_4

        refresh(right_4)
        refresh(left_6)

        a1.right = left_6
    end

    local right_6 = a1.right
    a1.right = right_6.left
    right_6.left = a1

    refresh(a1)
    refresh(right_6)

    return right_6
end

function join(a1, a2, a3)
    -- Line: 248
    -- upvalues: join (val), balance (val)
    -- types: a1: table?, a2: table, a3: table?
    local height = if a1 ~= nil then a1.height else 0

    if (if a3 ~= nil then a3.height else 0) + 1 < height then
        a1.right = join(a1.right, a2, a3)
        return (balance(a1))
    end

    local height_3 = if a3 ~= nil then a3.height else 0

    if (if a1 ~= nil then a1.height else 0) + 1 < height_3 then
        a3.left = join(a1, a2, a3.left)
        return (balance(a3))
    end

    a2.left = a1
    a2.right = a3

    return (balance(a2))
end

function popMinimum(a1) -- Line: 263; upvalues: refresh (val), popMinimum (val), balance (val); types: a1: table
    if a1.left ~= nil then
        local v1, v2 = popMinimum(a1.left)
        a1.left = v1

        return (balance(a1)), v2
    end

    local right = a1.right
    a1.left = nil
    a1.right = nil

    refresh(a1)

    return right, a1
end

function popMaximum(a1) -- Line: 276; upvalues: refresh (val), popMaximum (val), balance (val); types: a1: table
    if a1.right ~= nil then
        local v1, v2 = popMaximum(a1.right)
        a1.right = v1

        return (balance(a1)), v2
    end

    local left = a1.left
    a1.left = nil
    a1.right = nil

    refresh(a1)

    return left, a1
end

function splitByItems(a1, a2)
    -- Line: 301
    -- upvalues: splitByItems (val), balance (val), refresh (val), popMinimum (val), join (val)
    -- upvalues: FFlagViewRecyclerReact084 (val), newNode (ref)
    -- types: a1: table?, a2: number
    local subtreeItemCount, v1, v2, v3, v4, v5, v6, v7, v8

    if a1 == nil then
        return nil, nil
    end

    local left = a1.left
    local v9 = (if left ~= nil then left.subtreeItemCount else 0) + a1.itemCount

    if a2 < subtreeItemCount then
        v4, v5 = splitByItems(a1.left, a2)
        a1.left = v5

        return v4, (balance(a1))
    end

    if v9 < a2 then
        v4, v5 = splitByItems(a1.right, a2 - v9)
        a1.right = v4

        return (balance(a1)), v5
    end

    if a2 == subtreeItemCount then
        local left_2 = a1.left
        local right = a1.right
        a1.left = nil
        a1.right = nil

        refresh(a1)

        v6 = left_2

        if a1 == nil then
            return v6, right
        end

        if right == nil then
            return v6, a1
        end

        if right.left ~= nil then
            v1, v2 = popMinimum(right.left)
            right.left = v1
            v7 = balance(right)
            v8 = v2
        else
            local right_2 = right.right
            right.left = nil
            right.right = nil

            refresh(right)

            v7 = right_2
            v8 = right
        end

        return v6, (join(a1, v8, v7))
    end

    if a2 == v9 then
        local left_3 = a1.left
        local right_3 = a1.right
        a1.left = nil
        a1.right = nil

        refresh(a1)

        if left_3 == nil then
            v6 = a1
        elseif a1 ~= nil then
            local v10

            if a1.left ~= nil then
                v8, v1 = popMinimum(a1.left)
                a1.left = v8
                v10 = balance(a1)
                v7 = v1
            else
                local right_4 = a1.right
                a1.left = nil
                a1.right = nil

                refresh(a1)

                v10 = right_4
                v7 = a1
            end

            v6 = join(left_3, v7, v10)
        else
            v6 = left_3
        end

        return v6, right_3
    end

    assert(a1.measuredSize == nil, "WeightedOrderStatisticTree: cannot split a measured node")

    v4 = a2 - subtreeItemCount
    v5 = a1.itemCount - v4

    if not FFlagViewRecyclerReact084 then
        local left_5 = a1.left
        v7 = newNode(v4, nil)

        if left_5 == nil then
            v6 = v7
        elseif v7 ~= nil then
            if v7.left ~= nil then
                v2, v3 = popMinimum(v7.left)
                v7.left = v2
                v8 = balance(v7)
                v1 = v3
            else
                local right_6 = v7.right
                v7.left = nil
                v7.right = nil

                refresh(v7)

                v8 = right_6
                v1 = v7
            end

            v6 = join(left_5, v1, v8)
        else
            v6 = left_5
        end
    else
        local left_4 = a1.left
        v7 = newNode(v4, nil, a1.estimatedSize)

        if left_4 == nil then
            v6 = v7
        elseif v7 ~= nil then
            if v7.left ~= nil then
                v2, v3 = popMinimum(v7.left)
                v7.left = v2
                v8 = balance(v7)
                v1 = v3
            else
                local right_5 = v7.right
                v7.left = nil
                v7.right = nil

                refresh(v7)

                v8 = right_5
                v1 = v7
            end

            v6 = join(left_4, v1, v8)
        else
            v6 = left_4
        end
    end

    v7 = if not FFlagViewRecyclerReact084 then
        newNode(v5, nil)
    else
        newNode(v5, nil, a1.estimatedSize)
    local right_7 = a1.right

    if v7 == nil then
        return v6, right_7
    end

    if right_7 == nil then
        return v6, v7
    end

    if right_7.left ~= nil then
        local v11
        v3, v11 = popMinimum(right_7.left)
        right_7.left = v3
        v1 = balance(right_7)
        v2 = v11
    else
        local right_8 = right_7.right
        right_7.left = nil
        right_7.right = nil

        refresh(right_7)

        v1 = right_8
        v2 = right_7
    end

    return v6, (join(v7, v2, v1))
end

insertUnitAt = if not FFlagViewRecyclerReact084 then
    function(a1, a2, a3)
        -- Line: 364
        -- upvalues: newNode (ref), insertUnitAt (ref), balance (val)
        -- types: a1: table?, a2: number, a3: number?
        if a1 == nil then
            return newNode(1, a3)
        end

        local left = a1.left
        local v1 = (if left ~= nil then left.subtreeItemCount else 0) + 1

        if not (a2 <= v1) then
            a1.right = insertUnitAt(a1.right, a2 - v1, a3)
        else
            a1.left = insertUnitAt(a1.left, a2, a3)
        end

        return (balance(a1))
    end
else
    function(a1, a2, a3, a4)
        -- Line: 350
        -- upvalues: newNode (ref), insertUnitAt (ref), balance (val)
        -- types: a1: table?, a2: number, a3: number?, a4: number?
        if a1 == nil then
            return newNode(1, a3, a4)
        end

        local left = a1.left
        local v1 = (if left ~= nil then left.subtreeItemCount else 0) + 1

        if not (a2 <= v1) then
            a1.right = insertUnitAt(a1.right, a2 - v1, a3, a4)
        else
            a1.left = insertUnitAt(a1.left, a2, a3, a4)
        end

        return (balance(a1))
    end

function findMin(a1) -- Line: 379; upvalues: findMin (val); types: a1: table
    if a1.left ~= nil then
        return (findMin(a1.left))
    end

    return a1
end

function removeUnitAt(a1, a2)
    -- Line: 383
    -- upvalues: removeUnitAt (val), findMin (val), FFlagViewRecyclerReact084 (val), balance (val)
    -- types: a1: table?, a2: number
    local v1

    if a1 == nil then
        return nil
    end

    local left = a1.left
    local v2 = (if left ~= nil then left.subtreeItemCount else 0) + 1

    if a2 < v2 then
        a1.left = removeUnitAt(a1.left, a2)
        return (balance(a1))
    end

    if v2 < a2 then
        a1.right = removeUnitAt(a1.right, a2 - v2)
        return (balance(a1))
    end

    if a1.left == nil then
        return a1.right
    end

    if a1.right == nil then
        return a1.left
    end

    local right = a1.right
    a1.measuredSize = (if right.left == nil then right else findMin(right.left)).measuredSize

    if FFlagViewRecyclerReact084 then
        a1.estimatedSize = v1.estimatedSize
    end

    a1.itemCount = v1.itemCount
    a1.right = removeUnitAt(a1.right, 1)

    return (balance(a1))
end

function updateUnitAt(a1, a2, a3)
    -- Line: 410
    -- upvalues: updateUnitAt (val), refresh (val)
    -- types: a1: table?, a2: number, a3: number?
    if a1 == nil then
        return
    end

    local left = a1.left
    local v1 = (if left ~= nil then left.subtreeItemCount else 0) + 1

    if a2 < v1 then
        updateUnitAt(a1.left, a2, a3)
    elseif not (v1 < a2) then
        a1.measuredSize = a3
    else
        updateUnitAt(a1.right, a2 - v1, a3)
    end

    refresh(a1)
end

function updateAt(a1, a2, a3)
    -- Line: 426
    -- upvalues: updateAt (val), refresh (val)
    -- types: a1: table?, a2: number, a3: number?
    if a1 == nil then
        return nil
    end

    local left = a1.left
    local subtreeItemCount = if left ~= nil then left.subtreeItemCount else 0

    if a2 <= subtreeItemCount then
        a1.left = updateAt(a1.left, a2, a3)
    elseif not (subtreeItemCount + a1.itemCount < a2) then
        assert(a1.itemCount == 1, "WeightedOrderStatisticTree: in-place update requires a unit node")

        a1.measuredSize = a3
    else
        a1.right = updateAt(a1.right, a2 - subtreeItemCount - a1.itemCount, a3)
    end

    refresh(a1)

    return a1
end

function measuredAt(a1, a2) -- Line: 443; upvalues: measuredAt (val); types: a1: table?, a2: number
    local subtreeItemCount

    if a1 == nil then
        return nil
    end

    local left = a1.left

    if a2 <= (if left ~= nil then left.subtreeItemCount else 0) then
        return measuredAt(a1.left, a2)
    end

    if subtreeItemCount + a1.itemCount < a2 then
        return measuredAt(a1.right, a2 - subtreeItemCount - a1.itemCount)
    end

    return a1.measuredSize
end

local unitSizeAt = nil
local estimatedAt = nil

if FFlagViewRecyclerReact084 then
    function unitSizeAt(a1, a2, a3)
        -- Line: 458
        -- upvalues: unitSizeAt (ref), unitSize (ref)
        -- types: a1: table?, a2: number, a3: number
        local subtreeItemCount

        if a1 == nil then
            return a3
        end

        local left = a1.left

        if a2 <= (if left ~= nil then left.subtreeItemCount else 0) then
            return unitSizeAt(a1.left, a2, a3)
        end

        if subtreeItemCount + a1.itemCount < a2 then
            return unitSizeAt(a1.right, a2 - subtreeItemCount - a1.itemCount, a3)
        end

        return unitSize(a1, a3)
    end

    function estimatedAt(a1, a2) -- Line: 471; upvalues: estimatedAt (ref); types: a1: table?, a2: number
        local subtreeItemCount

        if a1 == nil then
            return nil
        end

        local left = a1.left

        if a2 <= (if left ~= nil then left.subtreeItemCount else 0) then
            return estimatedAt(a1.left, a2)
        end

        if subtreeItemCount + a1.itemCount < a2 then
            return estimatedAt(a1.right, a2 - subtreeItemCount - a1.itemCount)
        end

        return a1.estimatedSize
    end
end

function prefixSumUpTo(a1, a2, a3)
    -- Line: 485
    -- upvalues: prefixSumUpTo (val), FFlagViewRecyclerReact084 (val)
    -- types: a1: table?, a2: number, a3: number
    if a1 ~= nil and not (a2 <= 0) then
        local subtreeItemCount, v1
        local left = a1.left

        if a2 <= (if left ~= nil then left.subtreeItemCount else 0) then
            return prefixSumUpTo(a1.left, a2, a3)
        end

        local v2 = math.min(a1.itemCount, a2 - subtreeItemCount)
        local measuredSize = if a1.measuredSize ~= nil then
            a1.measuredSize
        else
            v2 * (FFlagViewRecyclerReact084 and a1.estimatedSize or a3)
        local left_2 = a1.left

        if left_2 ~= nil then
            local subtreeFixedSum = if not FFlagViewRecyclerReact084 then
                left_2.subtreeMeasuredSum
            else
                left_2.subtreeFixedSum
            local subtreeItemCount_2 = left_2.subtreeItemCount
            local subtreeFixedCount = if not FFlagViewRecyclerReact084 then
                left_2.subtreeMeasuredCount
            else
                left_2.subtreeFixedCount
            v1 = subtreeFixedSum + (subtreeItemCount_2 - subtreeFixedCount) * a3
        else
            v1 = 0
        end

        local v3 = v1 + measuredSize

        if a2 <= subtreeItemCount + a1.itemCount then
            return v3
        end

        return v3 + prefixSumUpTo(a1.right, a2 - subtreeItemCount - a1.itemCount, a3)
    end

    return 0
end

function entryAtPrefixSum(a1, a2, a3)
    -- Line: 507
    -- upvalues: FFlagViewRecyclerReact084 (val), entryAtPrefixSum (val)
    -- types: a1: table?, a2: number, a3: number
    local measuredSize, v1, v2, v3, v4

    if a1 == nil then
        return 0, 0, 0
    end

    local left = a1.left

    if left ~= nil then
        local subtreeFixedSum = if not FFlagViewRecyclerReact084 then
            left.subtreeMeasuredSum
        else
            left.subtreeFixedSum
        local subtreeItemCount = left.subtreeItemCount
        local subtreeFixedCount = if not FFlagViewRecyclerReact084 then
            left.subtreeMeasuredCount
        else
            left.subtreeFixedCount
        v1 = subtreeFixedSum + (subtreeItemCount - subtreeFixedCount) * a3
    else
        v1 = 0
    end

    if a2 < v1 then
        return entryAtPrefixSum(a1.left, a2, a3)
    end

    local left_2 = a1.left
    local subtreeItemCount_2 = if left_2 ~= nil then left_2.subtreeItemCount else 0

    if a1.measuredSize ~= nil then
        measuredSize = a1.measuredSize
    else
        local itemCount = a1.itemCount
        measuredSize = itemCount * (FFlagViewRecyclerReact084 and a1.estimatedSize or a3)
    end

    if not (a2 < v1 + measuredSize) then
        v2, v3, v4 = entryAtPrefixSum(a1.right, a2 - v1 - measuredSize, a3)

        if v2 == 0 then
            return 0, 0, 0
        end

        return subtreeItemCount_2 + a1.itemCount + v2, v1 + measuredSize + v3, v4
    end

    if a1.measuredSize ~= nil then
        return subtreeItemCount_2 + 1, v1, a1.measuredSize
    end

    v2 = nil

    if FFlagViewRecyclerReact084 then
        v2 = a1.estimatedSize or a3
    end

    v3 = math.floor((a2 - v1) / (if not FFlagViewRecyclerReact084 then a3 else v2))
    v4 = subtreeItemCount_2 + v3 + 1
    local v5 = v1 + v3 * (if not FFlagViewRecyclerReact084 then a3 else v2)

    if FFlagViewRecyclerReact084 then
        return v4, v5, v2
    end

    return v4, v5, a3
end

function fillRangeFromNode(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 542
    -- upvalues: FFlagViewRecyclerReact084 (val), fillRangeFromNode (val), unitSize (ref)
    -- types: a1: table?, a2: number, a3: number, a4: number, a5: number, a6: number, a7: table
    local v1, v2, v3, v4, v5, v6

    if a1 == nil then
        return
    end

    local left = a1.left
    local v7 = a2 + (if left ~= nil then left.subtreeItemCount else 0) + 1
    local v8 = v7 + a1.itemCount - 1
    local left_2 = a1.left

    if left_2 ~= nil then
        local subtreeFixedSum = if not FFlagViewRecyclerReact084 then
            left_2.subtreeMeasuredSum
        else
            left_2.subtreeFixedSum
        local subtreeItemCount_2 = left_2.subtreeItemCount
        local subtreeFixedCount = if not FFlagViewRecyclerReact084 then
            left_2.subtreeMeasuredCount
        else
            left_2.subtreeFixedCount
        v2 = subtreeFixedSum + (subtreeItemCount_2 - subtreeFixedCount) * a6
    else
        v2 = 0
    end

    local v9 = a3 + v2

    if a4 < v7 then
        fillRangeFromNode(a1.left, a2, a3, a4, a5, a6, a7)
    end

    v2 = math.max(a4, v7)
    local v10 = math.min(a5, v8)

    if not (v2 <= v10) then
        v4, v1, v5, v3, v6 = a5, a1, a6, a4, a7
    else
        local v11, v12
        local v13 = if not FFlagViewRecyclerReact084 then
            a1.measuredSize or a6
        else
            unitSize(a1, a6)
        v3, v6 = a4, a7

        for i = v2, v10 do
            v11 = i - v3 + 1
            v12 = v6[v11]

            if v12 == nil then
                v6[v11] = {startOffset = 0, length = 0}
            end

            v12.startOffset = v9 + (i - v7) * v13
            v12.length = v13
        end
    end

    if v8 < v4 then
        local measuredSize
        local right = v1.right

        if v1.measuredSize ~= nil then
            measuredSize = v1.measuredSize
        else
            local itemCount = v1.itemCount
            measuredSize = itemCount * (FFlagViewRecyclerReact084 and v1.estimatedSize or v5)
        end

        fillRangeFromNode(right, v8, v9 + measuredSize, v3, v4, v5, v6)
    end
end

function buildBalanced(a1, a2, a3)
    -- Line: 597
    -- upvalues: FFlagViewRecyclerReact084 (val), newNode (ref), buildBalanced (val), refresh (val)
    -- types: a1: table, a2: number, a3: number
    if a3 < a2 then
        return nil
    end

    local v1 = (a2 + a3) // 2
    local v2 = a1[v1]
    local v3 = if not FFlagViewRecyclerReact084 then
        newNode(v2.itemCount, v2.measuredSize)
    else
        newNode(v2.itemCount, v2.measuredSize, v2.estimatedSize)
    v3.left = buildBalanced(a1, a2, v1 - 1)
    v3.right = buildBalanced(a1, v1 + 1, a3)

    refresh(v3)

    return v3
end

function appendToArray(a1, a2, a3)
    -- Line: 616
    -- upvalues: appendToArray (val), FFlagViewRecyclerReact084 (val), unitSize (ref)
    -- types: a1: table?, a2: table, a3: number
    if a1 == nil then
        return
    end

    appendToArray(a1.left, a2, a3)

    local v1 = if not FFlagViewRecyclerReact084 then a1.measuredSize or a3 else unitSize(a1, a3)
    local itemCount = a1.itemCount

    for i = 1, itemCount do
        table.insert(a2, v1)
    end

    appendToArray(a1.right, a2, a3)
end

v1.newNode = newNode
v1.refresh = refresh
v1.balance = balance
v1.join = join
v1.popMinimum = popMinimum
v1.popMaximum = popMaximum

function v1.concatenate(a1, a2)
    -- Line: 289
    -- upvalues: refresh (val), popMinimum (val), balance (val), join (val)
    -- types: a1: table?, a2: table?
    local v1, v2

    if a1 == nil then
        return a2
    end

    if a2 == nil then
        return a1
    end

    if a2.left ~= nil then
        local v3, v4 = popMinimum(a2.left)
        a2.left = v3
        v1 = balance(a2)
        v2 = v4
    else
        local right = a2.right
        a2.left = nil
        a2.right = nil

        refresh(a2)

        v1 = right
        v2 = a2
    end

    return (join(a1, v2, v1))
end

v1.splitByItems = splitByItems
v1.insertUnitAt = insertUnitAt
v1.removeUnitAt = removeUnitAt
v1.updateUnitAt = updateUnitAt
v1.updateAt = updateAt
v1.measuredAt = measuredAt

if FFlagViewRecyclerReact084 then
    v1.estimatedAt = estimatedAt
    v1.unitSize = unitSize
    v1.unitSizeAt = unitSizeAt
end

v1.prefixSumUpTo = prefixSumUpTo
v1.entryAtPrefixSum = entryAtPrefixSum
v1.fillRangeFromNode = fillRangeFromNode
v1.buildBalanced = buildBalanced
v1.appendToArray = appendToArray

function v1.nodeItemCount(a1) -- Line: 38; types: a1: table?
    if a1 == nil then
        return 0
    end

    return a1.subtreeItemCount
end

function v1.nodeMeasuredCount(a1) -- Line: 42; types: a1: table?
    if a1 == nil then
        return 0
    end

    return a1.subtreeMeasuredCount
end

if FFlagViewRecyclerReact084 then
    v1.nodeFixedCount = nodeFixedCount
end

function v1.nodeCount(a1) -- Line: 57; types: a1: table?
    if a1 == nil then
        return 0
    end

    return a1.subtreeNodeCount
end

function v1.nodeEffectiveSum(a1, a2)
    -- Line: 61
    -- upvalues: FFlagViewRecyclerReact084 (val)
    -- types: a1: table?, a2: number
    if a1 == nil then
        return 0
    end

    local subtreeFixedSum = if not FFlagViewRecyclerReact084 then
        a1.subtreeMeasuredSum
    else
        a1.subtreeFixedSum
    local subtreeItemCount = a1.subtreeItemCount
    local subtreeFixedCount = if not FFlagViewRecyclerReact084 then
        a1.subtreeMeasuredCount
    else
        a1.subtreeFixedCount

    return subtreeFixedSum + (subtreeItemCount - subtreeFixedCount) * a2
end

return v1