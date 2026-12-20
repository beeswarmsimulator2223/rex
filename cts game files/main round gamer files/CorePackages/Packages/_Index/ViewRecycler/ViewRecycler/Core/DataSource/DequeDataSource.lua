-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecycler.ViewRecycler.Core.DataSource.DequeDataSource
-- Decompile time: 9.42 ms

local ViewRecycler = script:FindFirstAncestor("ViewRecycler")
local DataSourceChangeType = require(ViewRecycler.Core.Enums.DataSourceChangeType)

require(ViewRecycler.Core.Types)

local ItemKeyRegistry = require(script.Parent.ItemKeyRegistry)
local MutationController = require(script.Parent.MutationController)
local readDenseRange = require(script.Parent.readDenseRange)

return function(a1, a2)
    -- Line: 32
    -- upvalues: ItemKeyRegistry (val), MutationController (val), readDenseRange (val), DataSourceChangeType (val)
    -- types: a1: table?, a2: function?
    local v1 = a1 or {}
    local u4 = {}
    local u5 = {}
    local u11 = ItemKeyRegistry.create(a2, "DataSource.deque")
    local v2 = u11.rebuild(v1)
    local u19 = math.max(8, #v1)
    local u20 = 1
    local u21 = #v1

    for i, j in v1 do
        u4[i] = j
        u5[i] = v2[i]
    end

    local u42 = MutationController(
        function() -- Line: 46; upvalues: u21 (ref)
            return u21
        end,
        function() -- Line: 48; upvalues: u4 (ref), u5 (ref), u19 (ref), u20 (ref), u21 (ref), u11 (val)
            return {
                values = table.clone(u4),
                keys = table.clone(u5),
                capacity = u19,
                head = u20,
                count = u21,
                keyRegistry = u11.snapshot(),
            }
        end,
        function(a1) -- Line: 57; upvalues: u4 (ref), u5 (ref), u19 (ref), u20 (ref), u21 (ref), u11 (val)
            u4 = a1.values
            u5 = a1.keys
            u19 = a1.capacity
            u20 = a1.head
            u21 = a1.count

            u11.restore(a1.keyRegistry)
        end
    )

    local function physical(a1) -- Line: 66; upvalues: u20 (ref), u19 (ref); types: a1: number
        return (u20 + a1 - 2) % u19 + 1
    end

    local function ensureCapacity(a1)
        -- Line: 70
        -- upvalues: u19 (ref), u21 (ref), u4 (ref), u20 (ref), u5 (ref)
        -- types: a1: number
        local v1, v2

        if a1 <= u19 then
            return
        end

        local v3 = u19 * 2

        while v3 < a1 do
            v3 = v3 * 2
        end

        local v4 = {}
        local v5 = {}
        local v6 = u21

        for i = 1, v6 do
            v2 = u4
            v1 = u20 + i - 2
            v4[i] = v2[v1 % u19 + 1]
            v2 = u5
            v1 = u20 + i - 2
            v5[i] = v2[v1 % u19 + 1]
        end

        u4 = v4
        u5 = v5
        u19 = v3
        u20 = 1
    end

    local function claimMany(a1, a2) -- Line: 90; upvalues: u11 (val); types: a1: table, a2: number
        local u4 = table.create(#a1)
        local v1 = table.pack(
            pcall(function() -- Line: 92; upvalues: a1 (val), u4 (val), u11 (upval), a2 (val)
                for i, j in a1 do
                    u4[i] = (u11.claim(j, a2 + i - 1))
                end
            end)
        )

        if not v1[1] then
            for i, j in u4 do
                u11.release(j)
            end

            error(v1[2], 0)
        end

        return u4
    end

    local u46 = nil
    u46 = {
        getItemCount = function() -- Line: 108; upvalues: u21 (ref)
            return u21
        end,
        getItem = function(a1) -- Line: 111; upvalues: u4 (ref), u20 (ref), u19 (ref)
            return u4[(u20 + a1 - 2) % u19 + 1]
        end,
        getItemKey = function(a1) -- Line: 114; upvalues: u5 (ref), u20 (ref), u19 (ref)
            return u5[(u20 + a1 - 2) % u19 + 1]
        end,
        getItems = function(a1, a2) -- Line: 117; upvalues: readDenseRange (upval), u21 (ref), u46 (ref)
            return readDenseRange(u21, u46.getItem, a1, a2)
        end,
        subscribe = u42.subscribe,
        transaction = u42.transaction,
    }

    function u46.pushFront(a1) -- Line: 124; upvalues: u46 (ref); types: a1: userdata
        u46.pushFrontMany({a1})
    end

    function u46.pushBack(a1) -- Line: 128; upvalues: u46 (ref); types: a1: userdata
        u46.pushBackMany({a1})
    end

    function u46.pushFrontMany(a1)
        -- Line: 132
        -- upvalues: u21 (ref), claimMany (val), ensureCapacity (val), u20 (ref), u19 (ref), u4 (ref), u5 (ref)
        -- upvalues: u42 (val), DataSourceChangeType (upval)
        -- types: a1: table
        local v1
        local v2 = #a1

        if v2 == 0 then
            return
        end

        local v3 = u21
        local v4 = claimMany(a1, 1)

        ensureCapacity(u21 + v2)

        u20 = (u20 - v2 - 1) % u19 + 1

        for i, j in a1 do
            v1 = (u20 + i - 2) % u19 + 1
            u4[v1] = j
            u5[v1] = v4[i]
        end

        u21 = u21 + v2
        u42.emit(
            {index = 1, type = DataSourceChangeType.Insert, keys = v4},
            v3
        )
    end

    function u46.pushBackMany(a1)
        -- Line: 150
        -- upvalues: u21 (ref), claimMany (val), ensureCapacity (val), u20 (ref), u19 (ref), u4 (ref), u5 (ref)
        -- upvalues: u42 (val), DataSourceChangeType (upval)
        -- types: a1: table
        local v1, v2
        local v3 = #a1

        if v3 == 0 then
            return
        end

        local v4 = u21
        local v5 = claimMany(a1, u21 + 1)

        ensureCapacity(u21 + v3)

        for i, j in a1 do
            v1 = u21 + i
            v2 = (u20 + v1 - 2) % u19 + 1
            u4[v2] = j
            u5[v2] = v5[i]
        end

        u21 = u21 + v3
        u42.emit(
            {type = DataSourceChangeType.Insert, index = v4 + 1, keys = v5},
            v4
        )
    end

    function u46.popFront()
        -- Line: 170
        -- upvalues: u21 (ref), u4 (ref), u20 (ref), u5 (ref), u11 (val), u19 (ref), u42 (val)
        -- upvalues: DataSourceChangeType (upval)
        if u21 == 0 then
            return nil
        end

        local v1 = u21
        local v2 = u4[u20]
        u4[u20] = nil
        local v3 = u5[u20]
        u5[u20] = nil

        u11.release(v3)

        u20 = u20 % u19 + 1
        u21 = u21 - 1

        u42.emit(
            {index = 1, type = DataSourceChangeType.Remove, keys = {v3}},
            v1
        )

        return v2
    end

    function u46.popBack()
        -- Line: 186
        -- upvalues: u21 (ref), u20 (ref), u19 (ref), u4 (ref), u5 (ref), u11 (val), u42 (val)
        -- upvalues: DataSourceChangeType (upval)
        if u21 == 0 then
            return nil
        end

        local v1 = u21
        local v2 = (u20 + u21 - 2) % u19 + 1
        local v3 = u4[v2]
        u4[v2] = nil
        local v4 = u5[v2]
        u5[v2] = nil

        u11.release(v4)

        u21 = u21 - 1
        u42.emit(
            {type = DataSourceChangeType.Remove, index = v1, keys = {v4}},
            v1
        )

        return v3
    end

    function u46.setItem(a1, a2)
        -- Line: 205
        -- upvalues: u21 (ref), u20 (ref), u19 (ref), u5 (ref), u11 (val), u4 (ref), u42 (val)
        -- upvalues: DataSourceChangeType (upval)
        -- types: a1: number, a2: userdata
        local v1 = u21
        local v2 = false

        if a1 >= 1 then
            v2 = a1 <= v1
        end

        assert(v2, "DataSource.deque: setItem index out of range")

        local v3 = (u20 + a1 - 2) % u19 + 1
        v2 = u5[v3]

        u11.assertPreserved(v2, a2, a1)

        u4[v3] = a2
        u42.emit(
            {type = DataSourceChangeType.Update, keys = {v2}},
            v1
        )
    end

    return u46
end