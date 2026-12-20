-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecycler.ViewRecycler.Core.PinnedItems.StickyIndexResolver
-- Decompile time: 52.73 ms

local ViewRecycler = script:FindFirstAncestor("ViewRecycler")
local DataSourceChangeType = require(ViewRecycler.Core.Enums.DataSourceChangeType)

require(ViewRecycler.Core.Virtualizer.ItemSequence)
require(ViewRecycler.Core.Types)

return function(a1, a2) -- Line: 24; upvalues: DataSourceChangeType (val); types: a2: function?
    local buildBalanced, removeFirst, split, u14
    local u2 = a1
    local u3 = a2
    local u4 = nil
    local u5 = true

    local function applyShift(a1, a2) -- Line: 33; types: a1: table?, a2: number
        if a1 ~= nil then
            a1.index = a1.index + a2
            a1.lazy = a1.lazy + a2
        end
    end

    local function push(a1) -- Line: 40; types: a1: table
        local lazy = a1.lazy

        if lazy ~= 0 then
            local left = a1.left

            if left ~= nil then
                left.index = left.index + lazy
                left.lazy = left.lazy + lazy
            end

            local right = a1.right

            if right ~= nil then
                right.index = right.index + lazy
                right.lazy = right.lazy + lazy
            end

            a1.lazy = 0
        end
    end

    local function height(a1) -- Line: 49; types: a1: table?
        if a1 == nil then
            return 0
        end

        return a1.height
    end

    local function updateHeight(a1) -- Line: 53; types: a1: table
        local left = a1.left
        local height = if left ~= nil then left.height else 0
        local right = a1.right
        a1.height = math.max(height, if right ~= nil then right.height else 0) + 1
    end

    local function rotateLeft(a1) -- Line: 57; types: a1: table
        local right = a1.right
        local lazy = a1.lazy

        if lazy ~= 0 then
            local left = a1.left

            if left ~= nil then
                left.index = left.index + lazy
                left.lazy = left.lazy + lazy
            end

            local right_2 = a1.right

            if right_2 ~= nil then
                right_2.index = right_2.index + lazy
                right_2.lazy = right_2.lazy + lazy
            end

            a1.lazy = 0
        end

        local lazy_2 = right.lazy

        if lazy_2 ~= 0 then
            local left_2 = right.left

            if left_2 ~= nil then
                left_2.index = left_2.index + lazy_2
                left_2.lazy = left_2.lazy + lazy_2
            end

            local right_3 = right.right

            if right_3 ~= nil then
                right_3.index = right_3.index + lazy_2
                right_3.lazy = right_3.lazy + lazy_2
            end

            right.lazy = 0
        end

        a1.right = right.left
        right.left = a1
        local left_3 = a1.left
        local height = if left_3 ~= nil then left_3.height else 0
        local right_4 = a1.right
        a1.height = math.max(height, if right_4 ~= nil then right_4.height else 0) + 1
        local left_4 = right.left
        local height_3 = if left_4 ~= nil then left_4.height else 0
        local right_5 = right.right
        right.height = math.max(height_3, if right_5 ~= nil then right_5.height else 0) + 1

        return right
    end

    local function rotateRight(a1) -- Line: 68; types: a1: table
        local left = a1.left
        local lazy = a1.lazy

        if lazy ~= 0 then
            local left_2 = a1.left

            if left_2 ~= nil then
                left_2.index = left_2.index + lazy
                left_2.lazy = left_2.lazy + lazy
            end

            local right = a1.right

            if right ~= nil then
                right.index = right.index + lazy
                right.lazy = right.lazy + lazy
            end

            a1.lazy = 0
        end

        local lazy_2 = left.lazy

        if lazy_2 ~= 0 then
            local left_3 = left.left

            if left_3 ~= nil then
                left_3.index = left_3.index + lazy_2
                left_3.lazy = left_3.lazy + lazy_2
            end

            local right_2 = left.right

            if right_2 ~= nil then
                right_2.index = right_2.index + lazy_2
                right_2.lazy = right_2.lazy + lazy_2
            end

            left.lazy = 0
        end

        a1.left = left.right
        left.right = a1
        local left_4 = a1.left
        local height = if left_4 ~= nil then left_4.height else 0
        local right_3 = a1.right
        a1.height = math.max(height, if right_3 ~= nil then right_3.height else 0) + 1
        local left_5 = left.left
        local height_3 = if left_5 ~= nil then left_5.height else 0
        local right_4 = left.right
        left.height = math.max(height_3, if right_4 ~= nil then right_4.height else 0) + 1

        return left
    end

    local function balance(a1) -- Line: 79; types: a1: table
        local left = a1.left
        local height = if left ~= nil then left.height else 0
        local right = a1.right
        a1.height = math.max(height, if right ~= nil then right.height else 0) + 1
        local left_2 = a1.left
        local height_3 = if left_2 ~= nil then left_2.height else 0
        local right_2 = a1.right
        local v1 = height_3 - (if right_2 ~= nil then right_2.height else 0)

        if v1 > 1 then
            local left_3 = a1.left
            local lazy = left_3.lazy

            if lazy ~= 0 then
                local left_4 = left_3.left

                if left_4 ~= nil then
                    left_4.index = left_4.index + lazy
                    left_4.lazy = left_4.lazy + lazy
                end

                local right_3 = left_3.right

                if right_3 ~= nil then
                    right_3.index = right_3.index + lazy
                    right_3.lazy = right_3.lazy + lazy
                end

                left_3.lazy = 0
            end

            local left_5 = left_3.left
            local height_5 = if left_5 ~= nil then left_5.height else 0
            local right_4 = left_3.right

            if height_5 < (if right_4 ~= nil then right_4.height else 0) then
                local right_5 = left_3.right
                local lazy_2 = left_3.lazy

                if lazy_2 ~= 0 then
                    local left_6 = left_3.left

                    if left_6 ~= nil then
                        left_6.index = left_6.index + lazy_2
                        left_6.lazy = left_6.lazy + lazy_2
                    end

                    local right_6 = left_3.right

                    if right_6 ~= nil then
                        right_6.index = right_6.index + lazy_2
                        right_6.lazy = right_6.lazy + lazy_2
                    end

                    left_3.lazy = 0
                end

                local lazy_3 = right_5.lazy

                if lazy_3 ~= 0 then
                    local left_7 = right_5.left

                    if left_7 ~= nil then
                        left_7.index = left_7.index + lazy_3
                        left_7.lazy = left_7.lazy + lazy_3
                    end

                    local right_7 = right_5.right

                    if right_7 ~= nil then
                        right_7.index = right_7.index + lazy_3
                        right_7.lazy = right_7.lazy + lazy_3
                    end

                    right_5.lazy = 0
                end

                left_3.right = right_5.left
                right_5.left = left_3
                local left_8 = left_3.left
                local height_7 = if left_8 ~= nil then left_8.height else 0
                local right_8 = left_3.right
                left_3.height = math.max(height_7, if right_8 ~= nil then right_8.height else 0)
                    + 1
                local left_9 = right_5.left
                local height_9 = if left_9 ~= nil then left_9.height else 0
                local right_9 = right_5.right
                right_5.height = math.max(height_9, if right_9 ~= nil then right_9.height else 0)
                    + 1
                a1.left = right_5
            end

            local left_10 = a1.left
            local lazy_4 = a1.lazy

            if lazy_4 ~= 0 then
                local left_11 = a1.left

                if left_11 ~= nil then
                    left_11.index = left_11.index + lazy_4
                    left_11.lazy = left_11.lazy + lazy_4
                end

                local right_10 = a1.right

                if right_10 ~= nil then
                    right_10.index = right_10.index + lazy_4
                    right_10.lazy = right_10.lazy + lazy_4
                end

                a1.lazy = 0
            end

            local lazy_5 = left_10.lazy

            if lazy_5 ~= 0 then
                local left_12 = left_10.left

                if left_12 ~= nil then
                    left_12.index = left_12.index + lazy_5
                    left_12.lazy = left_12.lazy + lazy_5
                end

                local right_11 = left_10.right

                if right_11 ~= nil then
                    right_11.index = right_11.index + lazy_5
                    right_11.lazy = right_11.lazy + lazy_5
                end

                left_10.lazy = 0
            end

            a1.left = left_10.right
            left_10.right = a1
            local left_13 = a1.left
            local height_11 = if left_13 ~= nil then left_13.height else 0
            local right_12 = a1.right
            a1.height = math.max(height_11, if right_12 ~= nil then right_12.height else 0) + 1
            local left_14 = left_10.left
            local height_13 = if left_14 ~= nil then left_14.height else 0
            local right_13 = left_10.right
            left_10.height = math.max(height_13, if right_13 ~= nil then right_13.height else 0)
                + 1

            return left_10
        end

        if not (v1 < -1) then
            return a1
        end

        local right_14 = a1.right
        local lazy_6 = right_14.lazy

        if lazy_6 ~= 0 then
            local left_15 = right_14.left

            if left_15 ~= nil then
                left_15.index = left_15.index + lazy_6
                left_15.lazy = left_15.lazy + lazy_6
            end

            local right_15 = right_14.right

            if right_15 ~= nil then
                right_15.index = right_15.index + lazy_6
                right_15.lazy = right_15.lazy + lazy_6
            end

            right_14.lazy = 0
        end

        local right_16 = right_14.right
        local height_15 = if right_16 ~= nil then right_16.height else 0
        local left_16 = right_14.left

        if height_15 < (if left_16 ~= nil then left_16.height else 0) then
            local left_17 = right_14.left
            local lazy_7 = right_14.lazy

            if lazy_7 ~= 0 then
                local left_18 = right_14.left

                if left_18 ~= nil then
                    left_18.index = left_18.index + lazy_7
                    left_18.lazy = left_18.lazy + lazy_7
                end

                local right_17 = right_14.right

                if right_17 ~= nil then
                    right_17.index = right_17.index + lazy_7
                    right_17.lazy = right_17.lazy + lazy_7
                end

                right_14.lazy = 0
            end

            local lazy_8 = left_17.lazy

            if lazy_8 ~= 0 then
                local left_19 = left_17.left

                if left_19 ~= nil then
                    left_19.index = left_19.index + lazy_8
                    left_19.lazy = left_19.lazy + lazy_8
                end

                local right_18 = left_17.right

                if right_18 ~= nil then
                    right_18.index = right_18.index + lazy_8
                    right_18.lazy = right_18.lazy + lazy_8
                end

                left_17.lazy = 0
            end

            right_14.left = left_17.right
            left_17.right = right_14
            local left_20 = right_14.left
            local height_17 = if left_20 ~= nil then left_20.height else 0
            local right_19 = right_14.right
            right_14.height = math.max(height_17, if right_19 ~= nil then right_19.height else 0)
                + 1
            local left_21 = left_17.left
            local height_19 = if left_21 ~= nil then left_21.height else 0
            local right_20 = left_17.right
            left_17.height = math.max(height_19, if right_20 ~= nil then right_20.height else 0)
                + 1
            a1.right = left_17
        end

        local right_21 = a1.right
        local lazy_9 = a1.lazy

        if lazy_9 ~= 0 then
            local left_22 = a1.left

            if left_22 ~= nil then
                left_22.index = left_22.index + lazy_9
                left_22.lazy = left_22.lazy + lazy_9
            end

            local right_22 = a1.right

            if right_22 ~= nil then
                right_22.index = right_22.index + lazy_9
                right_22.lazy = right_22.lazy + lazy_9
            end

            a1.lazy = 0
        end

        local lazy_10 = right_21.lazy

        if lazy_10 ~= 0 then
            local left_23 = right_21.left

            if left_23 ~= nil then
                left_23.index = left_23.index + lazy_10
                left_23.lazy = left_23.lazy + lazy_10
            end

            local right_23 = right_21.right

            if right_23 ~= nil then
                right_23.index = right_23.index + lazy_10
                right_23.lazy = right_23.lazy + lazy_10
            end

            right_21.lazy = 0
        end

        a1.right = right_21.left
        right_21.left = a1
        local left_24 = a1.left
        local height_21 = if left_24 ~= nil then left_24.height else 0
        local right_24 = a1.right
        a1.height = math.max(height_21, if right_24 ~= nil then right_24.height else 0) + 1
        local left_25 = right_21.left
        local height_23 = if left_25 ~= nil then left_25.height else 0
        local right_25 = right_21.right
        right_21.height = math.max(height_23, if right_25 ~= nil then right_25.height else 0)
            + 1

        return right_21
    end

    function u14(a1, a2, a3)
        -- Line: 101
        -- upvalues: u14 (ref), balance (val)
        -- types: a1: table?, a2: table, a3: table?
        local height_2
        local height = if a1 ~= nil then a1.height else 0

        if (if a3 ~= nil then a3.height else 0) + 1 < height then
            local lazy = a1.lazy

            if lazy ~= 0 then
                local left = a1.left

                if left ~= nil then
                    left.index = left.index + lazy
                    left.lazy = left.lazy + lazy
                end

                local right_2 = a1.right

                if right_2 ~= nil then
                    right_2.index = right_2.index + lazy
                    right_2.lazy = right_2.lazy + lazy
                end

                a1.lazy = 0
            end

            a1.right = u14(a1.right, a2, a3)

            return (balance(a1))
        end

        if not (height + 1 < height_2) then
            a2.left = a1
            a2.right = a3
            a2.lazy = 0
            local left_3 = a2.left
            local height_3 = if left_3 ~= nil then left_3.height else 0
            local right = a2.right
            a2.height = math.max(height_3, if right ~= nil then right.height else 0) + 1

            return a2
        end

        local lazy_2 = a3.lazy

        if lazy_2 ~= 0 then
            local left_2 = a3.left

            if left_2 ~= nil then
                left_2.index = left_2.index + lazy_2
                left_2.lazy = left_2.lazy + lazy_2
            end

            local right_3 = a3.right

            if right_3 ~= nil then
                right_3.index = right_3.index + lazy_2
                right_3.lazy = right_3.lazy + lazy_2
            end

            a3.lazy = 0
        end

        a3.left = u14(a1, a2, a3.left)

        return (balance(a3))
    end

    function split(a1, a2) -- Line: 122; upvalues: split (val), u14 (ref); types: a1: table?, a2: number
        local v1, v2

        if a1 == nil then
            return nil, nil
        end

        local lazy = a1.lazy

        if lazy ~= 0 then
            local left = a1.left

            if left ~= nil then
                left.index = left.index + lazy
                left.lazy = left.lazy + lazy
            end

            local right = a1.right

            if right ~= nil then
                right.index = right.index + lazy
                right.lazy = right.lazy + lazy
            end

            a1.lazy = 0
        end

        if a1.index < a2 then
            v1, v2 = split(a1.right, a2)
            local left_2 = a1.left
            a1.left = nil
            a1.right = nil

            return (u14(left_2, a1, v1)), v2
        end

        v1, v2 = split(a1.left, a2)
        local right_2 = a1.right
        a1.left = nil
        a1.right = nil

        return v1, u14(v2, a1, right_2)
    end

    function removeFirst(a1) -- Line: 141; upvalues: removeFirst (val), balance (val); types: a1: table
        local lazy = a1.lazy

        if lazy ~= 0 then
            local left = a1.left

            if left ~= nil then
                left.index = left.index + lazy
                left.lazy = left.lazy + lazy
            end

            local right_2 = a1.right

            if right_2 ~= nil then
                right_2.index = right_2.index + lazy
                right_2.lazy = right_2.lazy + lazy
            end

            a1.lazy = 0
        end

        if a1.left ~= nil then
            local v1, v2 = removeFirst(a1.left)
            a1.left = v1

            return (balance(a1)), v2
        end

        local right_3 = a1.right
        a1.right = nil
        local left_2 = a1.left
        local height = if left_2 ~= nil then left_2.height else 0
        local right = a1.right
        a1.height = math.max(height, if right ~= nil then right.height else 0) + 1

        return right_3, a1
    end

    local function join(a1, a2)
        -- Line: 154
        -- upvalues: removeFirst (val), balance (val), u14 (ref)
        -- types: a1: table?, a2: table?
        local v1, v2

        if a1 == nil then
            return a2
        end

        if a2 == nil then
            return a1
        end

        local lazy = a2.lazy

        if lazy ~= 0 then
            local left = a2.left

            if left ~= nil then
                left.index = left.index + lazy
                left.lazy = left.lazy + lazy
            end

            local right_2 = a2.right

            if right_2 ~= nil then
                right_2.index = right_2.index + lazy
                right_2.lazy = right_2.lazy + lazy
            end

            a2.lazy = 0
        end

        if a2.left ~= nil then
            local v3, v4 = removeFirst(a2.left)
            a2.left = v3
            v1 = balance(a2)
            v2 = v4
        else
            local right_3 = a2.right
            a2.right = nil
            local left_2 = a2.left
            local height = if left_2 ~= nil then left_2.height else 0
            local right = a2.right
            a2.height = math.max(height, if right ~= nil then right.height else 0) + 1
            v1 = right_3
            v2 = a2
        end

        return u14(a1, v2, v1)
    end

    local function newNode(a1) -- Line: 164; types: a1: number
        return {height = 1, lazy = 0, index = a1}
    end

    function buildBalanced(a1, a2, a3)
        -- Line: 174
        -- upvalues: buildBalanced (val)
        -- types: a1: table, a2: number, a3: number
        if a3 < a2 then
            return nil
        end

        local v1 = math.floor((a2 + a3) / 2)
        local v2 = {
            height = 1,
            lazy = 0,
            index = a1[v1],
            left = buildBalanced(a1, a2, v1 - 1),
            right = buildBalanced(a1, v1 + 1, a3),
        }
        local left = v2.left
        local height = if left ~= nil then left.height else 0
        local right = v2.right
        v2.height = math.max(height, if right ~= nil then right.height else 0) + 1

        return v2
    end

    local function rebuild() -- Line: 186; upvalues: u3 (ref), u2 (ref), u4 (ref), buildBalanced (val), u5 (ref)
        local v1 = {}

        if u3 ~= nil then
            local v2

            for i = 1, (u2.getItemCount()) do
                v2 = u2.getItemKey(i)

                if u3(v2) then
                    table.insert(v1, i)
                end
            end
        end

        u4 = buildBalanced(v1, 1, #v1)
        u5 = false
    end

    return {
        setPredicate = function(a1) -- Line: 221; upvalues: u3 (ref), u5 (ref)
            if u3 == a1 then
                return false
            end

            u3 = a1
            u5 = true

            return true
        end,
        setItemSequence = function(a1) -- Line: 229; upvalues: u2 (ref), u5 (ref)
            if u2 ~= a1 then
                u2 = a1
                u5 = true
            end
        end,
        applyDataSourceChange = function(a1)
            -- Line: 235
            -- upvalues: u5 (ref), u3 (ref), DataSourceChangeType (upval), split (val), u4 (ref), buildBalanced (val)
            -- upvalues: removeFirst (val), balance (val), u14 (ref)
            if not u5 and u3 ~= nil then
                local fromIndex, height, height_11, height_13, height_15, height_17, height_3, height_5, height_7,
                    height_9, index, index_2, lazy, lazy_2, lazy_3, lazy_4, lazy_5, lazy_6, lazy_7, lazy_8, lazy_9,
                    left, left_10, left_11, left_12, left_13, left_14, left_15, left_16, left_17, left_18, left_2,
                    left_3, left_4, left_5, left_6, left_7, left_8, left_9, right, right_10, right_11, right_12,
                    right_13, right_14, right_15, right_16, right_17, right_18, right_19, right_2, right_20, right_21,
                    right_22, right_23, right_24, right_25, right_26, right_27, right_3, right_4, right_5, right_6,
                    right_7, right_8, right_9, toIndex, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14
                local v15 = nil
                local v16 = nil

                for i, j in a1.changes, v15, v16 do
                    if j.type ~= DataSourceChangeType.Reset
                        and j.type ~= DataSourceChangeType.Reorder then
                        if j.type == DataSourceChangeType.Insert then
                            index = j.index
                            v12 = #j.keys
                            v13, v14 = split(u4, index)

                            if v14 ~= nil then
                                v14.index = v14.index + v12
                                v14.lazy = v14.lazy + v12
                            end

                            v1 = {}
                            v3 = nil
                            v4 = nil

                            for k, n in j.keys, v3, v4 do
                                if u3(n) then
                                    table.insert(v1, index + k - 1)
                                end
                            end

                            v2 = buildBalanced(v1, 1, #v1)

                            if v13 == nil then
                                v4 = v2
                            elseif v2 ~= nil then
                                lazy = v2.lazy

                                if lazy ~= 0 then
                                    left = v2.left

                                    if left ~= nil then
                                        left.index = left.index + lazy
                                        left.lazy = left.lazy + lazy
                                    end

                                    right = v2.right

                                    if right ~= nil then
                                        right.index = right.index + lazy
                                        right.lazy = right.lazy + lazy
                                    end

                                    v2.lazy = 0
                                end

                                if v2.left ~= nil then
                                    v7, v8 = removeFirst(v2.left)
                                    v2.left = v7
                                    v5 = balance(v2)
                                    v6 = v8
                                else
                                    right_2 = v2.right
                                    v2.right = nil
                                    left_2 = v2.left
                                    height = if left_2 ~= nil then left_2.height else 0
                                    right_3 = v2.right
                                    v2.height = math.max(height, if right_3 ~= nil then right_3.height else 0)
                                        + 1
                                    v5 = right_2
                                    v6 = v2
                                end

                                v4 = u14(v13, v6, v5)
                            else
                                v4 = v13
                            end

                            if v4 == nil then
                                v3 = v14
                            elseif v14 ~= nil then
                                lazy_2 = v14.lazy

                                if lazy_2 ~= 0 then
                                    left_3 = v14.left

                                    if left_3 ~= nil then
                                        left_3.index = left_3.index + lazy_2
                                        left_3.lazy = left_3.lazy + lazy_2
                                    end

                                    right_4 = v14.right

                                    if right_4 ~= nil then
                                        right_4.index = right_4.index + lazy_2
                                        right_4.lazy = right_4.lazy + lazy_2
                                    end

                                    v14.lazy = 0
                                end

                                if v14.left ~= nil then
                                    v7, v8 = removeFirst(v14.left)
                                    v14.left = v7
                                    v5 = balance(v14)
                                    v6 = v8
                                else
                                    right_5 = v14.right
                                    v14.right = nil
                                    left_4 = v14.left
                                    height_3 = if left_4 ~= nil then left_4.height else 0
                                    right_6 = v14.right
                                    v14.height = math.max(height_3, if right_6 ~= nil then right_6.height else 0)
                                        + 1
                                    v5 = right_5
                                    v6 = v14
                                end

                                v3 = u14(v4, v6, v5)
                            else
                                v3 = v4
                            end

                            u4 = v3
                        elseif j.type == DataSourceChangeType.Remove then
                            index_2 = j.index
                            v12 = index_2 + #j.keys - 1
                            v13, v14 = split(u4, index_2)
                            _, v2 = split(v14, v12 + 1)
                            v3 = -#j.keys

                            if v2 ~= nil then
                                v2.index = v2.index + v3
                                v2.lazy = v2.lazy + v3
                            end

                            if v13 == nil then
                                v3 = v2
                            elseif v2 ~= nil then
                                lazy_3 = v2.lazy

                                if lazy_3 ~= 0 then
                                    left_5 = v2.left

                                    if left_5 ~= nil then
                                        left_5.index = left_5.index + lazy_3
                                        left_5.lazy = left_5.lazy + lazy_3
                                    end

                                    right_7 = v2.right

                                    if right_7 ~= nil then
                                        right_7.index = right_7.index + lazy_3
                                        right_7.lazy = right_7.lazy + lazy_3
                                    end

                                    v2.lazy = 0
                                end

                                if v2.left ~= nil then
                                    v6, v7 = removeFirst(v2.left)
                                    v2.left = v6
                                    v4 = balance(v2)
                                    v5 = v7
                                else
                                    right_8 = v2.right
                                    v2.right = nil
                                    left_6 = v2.left
                                    height_5 = if left_6 ~= nil then left_6.height else 0
                                    right_9 = v2.right
                                    v2.height = math.max(height_5, if right_9 ~= nil then right_9.height else 0)
                                        + 1
                                    v4 = right_8
                                    v5 = v2
                                end

                                v3 = u14(v13, v5, v4)
                            else
                                v3 = v13
                            end

                            u4 = v3
                        elseif j.type == DataSourceChangeType.Move then
                            fromIndex = j.fromIndex
                            toIndex = j.toIndex

                            if not (fromIndex < toIndex) then
                                v13, v14 = split(u4, toIndex)
                                v1, v2 = split(v14, fromIndex)
                                v3, v4 = split(v2, fromIndex + 1)

                                if v1 ~= nil then
                                    v1.index = v1.index + 1
                                    v1.lazy = v1.lazy + 1
                                end

                                if v3 ~= nil then
                                    v3.index = toIndex
                                end

                                if v13 == nil then
                                    v7 = v3
                                elseif v3 ~= nil then
                                    lazy_7 = v3.lazy

                                    if lazy_7 ~= 0 then
                                        left_13 = v3.left

                                        if left_13 ~= nil then
                                            left_13.index = left_13.index + lazy_7
                                            left_13.lazy = left_13.lazy + lazy_7
                                        end

                                        right_19 = v3.right

                                        if right_19 ~= nil then
                                            right_19.index = right_19.index + lazy_7
                                            right_19.lazy = right_19.lazy + lazy_7
                                        end

                                        v3.lazy = 0
                                    end

                                    if v3.left ~= nil then
                                        v10, v11 = removeFirst(v3.left)
                                        v3.left = v10
                                        v8 = balance(v3)
                                        v9 = v11
                                    else
                                        right_20 = v3.right
                                        v3.right = nil
                                        left_14 = v3.left
                                        height_13 = if left_14 ~= nil then left_14.height else 0
                                        right_21 = v3.right
                                        v3.height = math.max(height_13, if right_21 ~= nil then right_21.height else 0)
                                            + 1
                                        v8 = right_20
                                        v9 = v3
                                    end

                                    v7 = u14(v13, v9, v8)
                                else
                                    v7 = v13
                                end

                                if v7 == nil then
                                    v6 = v1
                                elseif v1 ~= nil then
                                    lazy_8 = v1.lazy

                                    if lazy_8 ~= 0 then
                                        left_15 = v1.left

                                        if left_15 ~= nil then
                                            left_15.index = left_15.index + lazy_8
                                            left_15.lazy = left_15.lazy + lazy_8
                                        end

                                        right_22 = v1.right

                                        if right_22 ~= nil then
                                            right_22.index = right_22.index + lazy_8
                                            right_22.lazy = right_22.lazy + lazy_8
                                        end

                                        v1.lazy = 0
                                    end

                                    if v1.left ~= nil then
                                        v10, v11 = removeFirst(v1.left)
                                        v1.left = v10
                                        v8 = balance(v1)
                                        v9 = v11
                                    else
                                        right_23 = v1.right
                                        v1.right = nil
                                        left_16 = v1.left
                                        height_15 = if left_16 ~= nil then left_16.height else 0
                                        right_24 = v1.right
                                        v1.height = math.max(height_15, if right_24 ~= nil then right_24.height else 0)
                                            + 1
                                        v8 = right_23
                                        v9 = v1
                                    end

                                    v6 = u14(v7, v9, v8)
                                else
                                    v6 = v7
                                end

                                if v6 == nil then
                                    v5 = v4
                                elseif v4 ~= nil then
                                    lazy_9 = v4.lazy

                                    if lazy_9 ~= 0 then
                                        left_17 = v4.left

                                        if left_17 ~= nil then
                                            left_17.index = left_17.index + lazy_9
                                            left_17.lazy = left_17.lazy + lazy_9
                                        end

                                        right_25 = v4.right

                                        if right_25 ~= nil then
                                            right_25.index = right_25.index + lazy_9
                                            right_25.lazy = right_25.lazy + lazy_9
                                        end

                                        v4.lazy = 0
                                    end

                                    if v4.left ~= nil then
                                        v9, v10 = removeFirst(v4.left)
                                        v4.left = v9
                                        v7 = balance(v4)
                                        v8 = v10
                                    else
                                        right_26 = v4.right
                                        v4.right = nil
                                        left_18 = v4.left
                                        height_17 = if left_18 ~= nil then left_18.height else 0
                                        right_27 = v4.right
                                        v4.height = math.max(height_17, if right_27 ~= nil then right_27.height else 0)
                                            + 1
                                        v7 = right_26
                                        v8 = v4
                                    end

                                    v5 = u14(v6, v8, v7)
                                else
                                    v5 = v6
                                end
                            else
                                v13, v14 = split(u4, fromIndex)
                                v1, v2 = split(v14, fromIndex + 1)
                                v3, v4 = split(v2, toIndex + 1)

                                if v3 ~= nil then
                                    v3.index = v3.index + -1
                                    v3.lazy = v3.lazy + -1
                                end

                                if v1 ~= nil then
                                    v1.index = toIndex
                                end

                                if v13 == nil then
                                    v7 = v3
                                elseif v3 ~= nil then
                                    lazy_4 = v3.lazy

                                    if lazy_4 ~= 0 then
                                        left_7 = v3.left

                                        if left_7 ~= nil then
                                            left_7.index = left_7.index + lazy_4
                                            left_7.lazy = left_7.lazy + lazy_4
                                        end

                                        right_10 = v3.right

                                        if right_10 ~= nil then
                                            right_10.index = right_10.index + lazy_4
                                            right_10.lazy = right_10.lazy + lazy_4
                                        end

                                        v3.lazy = 0
                                    end

                                    if v3.left ~= nil then
                                        v10, v11 = removeFirst(v3.left)
                                        v3.left = v10
                                        v8 = balance(v3)
                                        v9 = v11
                                    else
                                        right_11 = v3.right
                                        v3.right = nil
                                        left_8 = v3.left
                                        height_7 = if left_8 ~= nil then left_8.height else 0
                                        right_12 = v3.right
                                        v3.height = math.max(height_7, if right_12 ~= nil then right_12.height else 0)
                                            + 1
                                        v8 = right_11
                                        v9 = v3
                                    end

                                    v7 = u14(v13, v9, v8)
                                else
                                    v7 = v13
                                end

                                if v7 == nil then
                                    v6 = v1
                                elseif v1 ~= nil then
                                    lazy_5 = v1.lazy

                                    if lazy_5 ~= 0 then
                                        left_9 = v1.left

                                        if left_9 ~= nil then
                                            left_9.index = left_9.index + lazy_5
                                            left_9.lazy = left_9.lazy + lazy_5
                                        end

                                        right_13 = v1.right

                                        if right_13 ~= nil then
                                            right_13.index = right_13.index + lazy_5
                                            right_13.lazy = right_13.lazy + lazy_5
                                        end

                                        v1.lazy = 0
                                    end

                                    if v1.left ~= nil then
                                        v10, v11 = removeFirst(v1.left)
                                        v1.left = v10
                                        v8 = balance(v1)
                                        v9 = v11
                                    else
                                        right_14 = v1.right
                                        v1.right = nil
                                        left_10 = v1.left
                                        height_9 = if left_10 ~= nil then left_10.height else 0
                                        right_15 = v1.right
                                        v1.height = math.max(height_9, if right_15 ~= nil then right_15.height else 0)
                                            + 1
                                        v8 = right_14
                                        v9 = v1
                                    end

                                    v6 = u14(v7, v9, v8)
                                else
                                    v6 = v7
                                end

                                if v6 == nil then
                                    v5 = v4
                                elseif v4 ~= nil then
                                    lazy_6 = v4.lazy

                                    if lazy_6 ~= 0 then
                                        left_11 = v4.left

                                        if left_11 ~= nil then
                                            left_11.index = left_11.index + lazy_6
                                            left_11.lazy = left_11.lazy + lazy_6
                                        end

                                        right_16 = v4.right

                                        if right_16 ~= nil then
                                            right_16.index = right_16.index + lazy_6
                                            right_16.lazy = right_16.lazy + lazy_6
                                        end

                                        v4.lazy = 0
                                    end

                                    if v4.left ~= nil then
                                        v9, v10 = removeFirst(v4.left)
                                        v4.left = v9
                                        v7 = balance(v4)
                                        v8 = v10
                                    else
                                        right_17 = v4.right
                                        v4.right = nil
                                        left_12 = v4.left
                                        height_11 = if left_12 ~= nil then left_12.height else 0
                                        right_18 = v4.right
                                        v4.height = math.max(height_11, if right_18 ~= nil then right_18.height else 0)
                                            + 1
                                        v7 = right_17
                                        v8 = v4
                                    end

                                    v5 = u14(v6, v8, v7)
                                else
                                    v5 = v6
                                end
                            end

                            u4 = v5
                        end

                        continue
                    end

                    u5 = true

                    return
                end
            end
        end,
        resolveActive = function(a1) -- Line: 200; upvalues: u5 (ref), rebuild (val), u4 (ref); types: a1: function
            local lazy, left, right

            if u5 then
                rebuild()
            end

            local index = nil
            local index_2 = nil
            local right_2 = u4

            while right_2 ~= nil do
                lazy = right_2.lazy

                if lazy ~= 0 then
                    left = right_2.left

                    if left ~= nil then
                        left.index = left.index + lazy
                        left.lazy = left.lazy + lazy
                    end

                    right = right_2.right

                    if right ~= nil then
                        right.index = right.index + lazy
                        right.lazy = right.lazy + lazy
                    end

                    right_2.lazy = 0
                end

                if not a1(right_2.index) then
                    index_2 = right_2.index
                    right_2 = right_2.left
                else
                    index = right_2.index
                    right_2 = right_2.right
                end
            end

            return index, index_2
        end,
    }
end