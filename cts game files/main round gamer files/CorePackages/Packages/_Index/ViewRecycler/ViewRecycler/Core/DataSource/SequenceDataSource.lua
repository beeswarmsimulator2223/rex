-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecycler.ViewRecycler.Core.DataSource.SequenceDataSource
-- Decompile time: 14.35 ms

local ViewRecycler = script:FindFirstAncestor("ViewRecycler")
local DataSourceChangeType = require(ViewRecycler.Core.Enums.DataSourceChangeType)

require(ViewRecycler.Core.Types)

local ItemKeyRegistry = require(script.Parent.ItemKeyRegistry)
local MutationController = require(script.Parent.MutationController)

return function(a1, a2)
    -- Line: 33
    -- upvalues: ItemKeyRegistry (val), MutationController (val), DataSourceChangeType (val)
    -- types: a1: table?, a2: function?
    local u7 = table.clone(
        a1 or {}
    )
    local u13 = ItemKeyRegistry.create(a2, "DataSource.sequence")
    local u16 = u13.rebuild(u7)
    local u17 = {}
    local u18 = 0

    local function record(a1) -- Line: 42; upvalues: u18 (ref), u17 (val)
        if u18 > 0 then
            table.insert(u17, a1)
        end
    end

    local function undo(a1) -- Line: 48; upvalues: u7 (ref), u16 (ref), u13 (val)
        local kind = a1.kind

        if kind == "insert" then
            table.remove(u7, a1.index)
            table.remove(u16, a1.index)
            u13.release(a1.key)

            return
        end

        if kind == "remove" then
            for i, j in a1.keys do
                table.insert(u7, a1.index + i - 1, a1.values[i])
                table.insert(u16, a1.index + i - 1, j)
                u13.adopt(j)
            end

            return
        end

        if kind == "set" then
            u7[a1.index] = a1.value
            return
        end

        if kind == "move" then
            local v1 = table.remove(u7, a1.toIndex)
            local v2 = table.remove(u16, a1.toIndex)

            table.insert(u7, a1.fromIndex, v1)
            table.insert(u16, a1.fromIndex, v2)

            return
        end

        u7 = a1.values
        u16 = a1.keys

        if a1.keyRegistry ~= nil then
            u13.restore(a1.keyRegistry)
        end
    end

    local u27 = MutationController(
        function() -- Line: 83; upvalues: u7 (ref)
            return #u7
        end,
        function() -- Line: 85; upvalues: u18 (ref), u17 (val)
            u18 = u18 + 1
            return #u17
        end,
        function(a1) -- Line: 88; upvalues: u17 (val), undo (val), u18 (ref)
            local v1 = #u17
            local v2 = a1 + 1

            for i = v1, v2, -1 do
                undo(u17[i])

                u17[i] = nil
            end

            u18 = u18 - 1

            if u18 == 0 then
                table.clear(u17)
            end
        end,
        function() -- Line: 76; upvalues: u18 (ref), u17 (val)
            u18 = u18 - 1

            if u18 == 0 then
                table.clear(u17)
            end
        end
    )
    local u36 = {
        getItemCount = function() -- Line: 98; upvalues: u7 (ref)
            return #u7
        end,
        getItem = function(a1) -- Line: 101; upvalues: u7 (ref)
            return u7[a1]
        end,
        getItemKey = function(a1) -- Line: 104; upvalues: u16 (ref)
            return u16[a1]
        end,
        getItems = function(a1, a2) -- Line: 107; upvalues: u7 (ref)
            return table.move(
                u7,
                a1,
                a2,
                1,
                {}
            )
        end,
        subscribe = u27.subscribe,
        transaction = u27.transaction,
    }

    function u36.append(a1) -- Line: 114; upvalues: u36 (ref), u7 (ref); types: a1: userdata
        u36.insert(#u7 + 1, a1)
    end

    function u36.prepend(a1) -- Line: 118; upvalues: u36 (ref); types: a1: userdata
        u36.insert(1, a1)
    end

    function u36.insert(a1, a2)
        -- Line: 122
        -- upvalues: u7 (ref), u13 (val), u16 (ref), u18 (ref), u17 (val), u27 (val), DataSourceChangeType (upval)
        -- types: a1: number, a2: userdata
        local v1 = #u7
        local v2 = false

        if a1 >= 1 then
            v2 = a1 <= v1 + 1
        end

        assert(v2, "DataSource.sequence: insert index out of range")

        local v3 = u13.claim(a2, a1)
        table.insert(u7, a1, a2)
        table.insert(u16, a1, v3)

        v2 = {kind = "insert", index = a1, key = v3}

        if u18 > 0 then
            table.insert(u17, v2)
        end

        u27.emit(
            {type = DataSourceChangeType.Insert, index = a1, keys = {v3}},
            v1
        )
    end

    function u36.remove(a1, a2)
        -- Line: 132
        -- upvalues: u7 (ref), u16 (ref), u13 (val), u18 (ref), u17 (val), u27 (val), DataSourceChangeType (upval)
        -- types: a1: number, a2: number?
        local v1
        local v2 = #u7
        local v3 = a2 or 1
        local v4 = false

        if v3 > 0 then
            v4 = false

            if a1 >= 1 then
                v4 = a1 + v3 - 1 <= v2
            end
        end

        assert(v4, "DataSource.sequence: remove range out of range")

        local v5 = table.create(v3)
        v4 = table.create(v3)

        for i = 1, v3 do
            v4[i] = (table.remove(u7, a1))
            v1 = table.remove(u16, a1)
            v5[i] = v1

            u13.release(v1)
        end

        local v6 = {kind = "remove", index = a1, keys = v5, values = v4}

        if u18 > 0 then
            table.insert(u17, v6)
        end

        u27.emit(
            {type = DataSourceChangeType.Remove, index = a1, keys = v5},
            v2
        )
    end

    function u36.setItem(a1, a2)
        -- Line: 151
        -- upvalues: u7 (ref), u16 (ref), u13 (val), u18 (ref), u17 (val), u27 (val), DataSourceChangeType (upval)
        -- types: a1: number, a2: userdata
        local v1 = #u7
        local v2 = false

        if a1 >= 1 then
            v2 = a1 <= v1
        end

        assert(v2, "DataSource.sequence: setItem index out of range")

        local v3 = u16[a1]
        u13.assertPreserved(v3, a2, a1)

        v2 = {kind = "set", index = a1, value = u7[a1]}

        if u18 > 0 then
            table.insert(u17, v2)
        end

        u7[a1] = a2
        u27.emit(
            {type = DataSourceChangeType.Update, keys = {v3}},
            v1
        )
    end

    function u36.moveItem(a1, a2)
        -- Line: 161
        -- upvalues: u7 (ref), u16 (ref), u18 (ref), u17 (val), u27 (val), DataSourceChangeType (upval)
        -- types: a1: number, a2: number
        local v1 = #u7
        local v2 = false

        if a1 >= 1 then
            v2 = a1 <= v1
        end

        assert(v2, "DataSource.sequence: moveItem source index out of range")

        v2 = false

        if a2 >= 1 then
            v2 = a2 <= v1
        end

        assert(v2, "DataSource.sequence: moveItem destination index out of range")

        if a1 == a2 then
            return
        end

        local v3 = table.remove(u7, a1)
        v2 = table.remove(u16, a1)

        table.insert(u7, a2, v3)
        table.insert(u16, a2, v2)

        local v4 = {kind = "move", fromIndex = a1, toIndex = a2}

        if u18 > 0 then
            table.insert(u17, v4)
        end

        u27.emit(
            {type = DataSourceChangeType.Move, fromIndex = a1, toIndex = a2, key = v2},
            v1
        )
    end

    function u36.reorder(a1)
        -- Line: 187
        -- upvalues: u7 (ref), u16 (ref), u18 (ref), u17 (val), u27 (val), DataSourceChangeType (upval)
        -- types: a1: table
        local v1
        local v2 = #u7

        assert(#a1 == v2, "DataSource.sequence: reorder must contain every key")

        local v3 = {}

        for i, j in u16 do
            v3[j] = u7[i]
        end

        local v4 = table.create(v2)
        local v5 = table.create(v2)
        local v6 = {}
        local v7 = nil
        local v8 = nil

        for k, n in a1, v7, v8 do
            v1 = false

            if v3[n] ~= nil then
                v1 = v6[n] == nil
            end

            assert(v1, "DataSource.sequence: reorder must contain every key once")

            v6[n] = true
            v4[k] = v3[n]
            v5[k] = n
        end

        local v9 = {kind = "replace", values = u7, keys = u16}

        if u18 > 0 then
            table.insert(u17, v9)
        end

        u7 = v4
        u16 = v5

        u27.emit(
            {type = DataSourceChangeType.Reorder, keys = table.clone(v5)},
            v2
        )
    end

    function u36.replaceItems(a1, a2, a3)
        -- Line: 212
        -- upvalues: u7 (ref), u27 (val), u36 (ref), u16 (ref), u13 (val), u18 (ref), u17 (val)
        -- upvalues: DataSourceChangeType (upval)
        -- types: a1: number, a2: number, a3: table
        local v1 = false

        if a1 >= 1 then
            v1 = false

            if a1 <= a2 then
                v1 = a2 <= #u7
            end
        end

        assert(v1, "DataSource.sequence: replaceItems range out of range")

        u27.transaction(function()
            -- Line: 217
            -- upvalues: u36 (upval), a1 (val), a2 (val), a3 (val), u7 (upval), u16 (upval), u13 (upval), u18 (upval)
            -- upvalues: u17 (upval), u27 (upval), DataSourceChangeType (upval)
            local v1
            u36.remove(a1, a2 - a1 + 1)

            if #a3 == 0 then
                return
            end

            local v2 = #u7
            local v3 = {kind = "replace", values = u7, keys = u16, keyRegistry = u13.snapshot()}

            if u18 > 0 then
                table.insert(u17, v3)
            end

            v3 = table.create(#a3)

            for i, j in a3 do
                v3[i] = (u13.claim(j, a1 + i - 1))
            end

            local v4 = table.create(v2 + #a3)
            local v5 = table.create(v2 + #a3)

            if a1 > 1 then
                table.move(u7, 1, a1 - 1, 1, v4)
                table.move(u16, 1, a1 - 1, 1, v5)
            end

            for k, n in a3 do
                v1 = a1 + k - 1
                v4[v1] = n
                v5[v1] = v3[k]
            end

            if a1 <= v2 then
                table.move(u7, a1, v2, a1 + #a3, v4)
                table.move(u16, a1, v2, a1 + #a3, v5)
            end

            u7 = v4
            u16 = v5

            u27.emit(
                {type = DataSourceChangeType.Insert, index = a1, keys = v3},
                v2
            )
        end)
    end

    function u36.reset(a1)
        -- Line: 255
        -- upvalues: u7 (ref), u18 (ref), u13 (val), u16 (ref), u17 (val), u27 (val), DataSourceChangeType (upval)
        -- types: a1: table
        local v1 = #u7
        local v2 = table.clone(a1)
        local v3 = if not (u18 > 0) then nil else u13.snapshot()
        local v4 = u13.rebuild(v2)
        local v5 = {kind = "replace", values = u7, keys = u16, keyRegistry = v3}

        if u18 > 0 then
            table.insert(u17, v5)
        end

        u7 = v2
        u16 = v4

        u27.emit(
            {type = DataSourceChangeType.Reset, keys = table.clone(v4)},
            v1
        )
    end

    return u36
end