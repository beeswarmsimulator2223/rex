-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecycler.ViewRecycler.Core.DataSource.RingBufferDataSource
-- Decompile time: 5.38 ms

local ViewRecycler = script:FindFirstAncestor("ViewRecycler")
local DataSourceChangeType = require(ViewRecycler.Core.Enums.DataSourceChangeType)

require(ViewRecycler.Core.Types)

local ItemKeyRegistry = require(script.Parent.ItemKeyRegistry)
local MutationController = require(script.Parent.MutationController)
local readDenseRange = require(script.Parent.readDenseRange)

return function(a1, a2, a3)
    -- Line: 27
    -- upvalues: ItemKeyRegistry (val), MutationController (val), readDenseRange (val), DataSourceChangeType (val)
    -- types: a1: number, a2: table?, a3: function?
    local v1 = false

    if a1 > 0 then
        v1 = a1 % 1 == 0
    end

    assert(v1, "DataSource.ringBuffer: capacity must be a positive integer")

    local v2 = a2 or {}
    assert(#v2 <= a1, "DataSource.ringBuffer: initial values exceed capacity")

    local u25 = {}
    local u26 = {}
    local u34 = ItemKeyRegistry.create(a3, "DataSource.ringBuffer")
    local v3 = u34.rebuild(v2)
    local u39 = 1
    local u40 = #v2

    for i, j in v2 do
        u25[i] = j
        u26[i] = v3[i]
    end

    local u60 = MutationController(
        function() -- Line: 42; upvalues: u40 (ref)
            return u40
        end,
        function() -- Line: 44; upvalues: u25 (ref), u26 (ref), u39 (ref), u40 (ref), u34 (val)
            return {
                values = table.clone(u25),
                keys = table.clone(u26),
                head = u39,
                count = u40,
                keyRegistry = u34.snapshot(),
            }
        end,
        function(a1) -- Line: 52; upvalues: u25 (ref), u26 (ref), u39 (ref), u40 (ref), u34 (val)
            u25 = a1.values
            u26 = a1.keys
            u39 = a1.head
            u40 = a1.count

            u34.restore(a1.keyRegistry)
        end
    )

    local function physical(a1_2) -- Line: 60; upvalues: u39 (ref), a1 (val); types: a1_2: number
        return (u39 + a1_2 - 2) % a1 + 1
    end

    local u63 = nil
    u63 = {
        getItemCount = function() -- Line: 66; upvalues: u40 (ref)
            return u40
        end,
        getItem = function(a1_2) -- Line: 69; upvalues: u25 (ref), u39 (ref), a1 (val)
            return u25[(u39 + a1_2 - 2) % a1 + 1]
        end,
        getItemKey = function(a1_2) -- Line: 72; upvalues: u26 (ref), u39 (ref), a1 (val)
            return u26[(u39 + a1_2 - 2) % a1 + 1]
        end,
        getItems = function(a1, a2) -- Line: 75; upvalues: readDenseRange (upval), u40 (ref), u63 (ref)
            return readDenseRange(u40, u63.getItem, a1, a2)
        end,
        subscribe = u60.subscribe,
        transaction = u60.transaction,
    }

    function u63.push(a1_2)
        -- Line: 82
        -- upvalues: u40 (ref), a1 (val), u39 (ref), u26 (ref), u34 (val), u25 (ref), u60 (val)
        -- upvalues: DataSourceChangeType (upval)
        -- types: a1_2: userdata
        local v1, v2, v3
        local v4 = u40

        if u40 ~= a1 then
            v1 = u34.claim(a1_2, u40 + 1)
            v3 = u40 + 1
            v2 = (u39 + v3 - 2) % a1 + 1
            u25[v2] = a1_2
            u26[v2] = v1
            u40 = u40 + 1

            u60.emit(
                {type = DataSourceChangeType.Insert, index = u40, keys = {v1}},
                v4
            )

            return
        end

        v1 = u39
        v2 = u26[v1]
        v3 = u34.replace(v2, a1_2, a1)
        u25[v1] = a1_2
        u26[v1] = v3
        u39 = u39 % a1 + 1

        u60.emitMany(
            {
                {index = 1, type = DataSourceChangeType.Remove, keys = {v2}},
                {type = DataSourceChangeType.Insert, index = a1, keys = {v3}},
            },
            v4
        )
    end

    function u63.clear()
        -- Line: 106
        -- upvalues: u40 (ref), u25 (ref), u26 (ref), u34 (val), u39 (ref), u60 (val), DataSourceChangeType (upval)
        local v1 = u40

        if v1 == 0 then
            return
        end

        u25 = {}
        u26 = {}

        u34.clear()

        u39 = 1
        u40 = 0

        u60.emit(
            {type = DataSourceChangeType.Reset, keys = {}},
            v1
        )
    end

    return u63
end