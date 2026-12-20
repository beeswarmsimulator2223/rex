-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecycler.ViewRecycler.Core.Recycling.SlotBinder
-- Decompile time: 10.72 ms

local FFlagViewRecyclerReact084 = require(script:FindFirstAncestor("ViewRecycler").Flags).FFlagViewRecyclerReact084
local FFlagViewRecyclerReact08 = require(script:FindFirstAncestor("ViewRecycler").Flags).FFlagViewRecyclerReact08
local ViewRecycler = script:FindFirstAncestor("ViewRecycler")

require(ViewRecycler.Core.Recycling.RecyclingScope)

local u30 = table.freeze({})
local u33 = table.freeze({entered = u30, updated = u30, departed = u30})

return function(a1)
    -- Line: 71
    -- upvalues: FFlagViewRecyclerReact084 (val), FFlagViewRecyclerReact08 (val), u33 (val), u30 (val)
    -- types: a1: table
    local u10
    local recyclingScope = a1.recyclingScope
    local prepareDesiredAssignment = a1.prepareDesiredAssignment

    if not FFlagViewRecyclerReact084 then
        u10 = nil

        if FFlagViewRecyclerReact08 then
            u10 = a1.name or "SlotBinder"
        end
    else
        u10 = a1.name or "SlotBinder"
    end

    local u11 = {}
    local u12 = {}
    local u13 = false
    local u14 = {}
    local u15 = {}
    local u16 = {}
    local makeAssignment = if not FFlagViewRecyclerReact084 then
        if not FFlagViewRecyclerReact08 then
            function(a1, a2) -- Line: 112; upvalues: prepareDesiredAssignment (val); types: a1: string, a2: userdata
                if prepareDesiredAssignment == nil then
                    return table.freeze({key = a1, value = a2})
                end

                local v1 = prepareDesiredAssignment({key = a1, value = a2})

                return table.freeze({key = v1.key, value = v1.value})
            end
        else
            function(a1) -- Line: 104; upvalues: prepareDesiredAssignment (val); types: a1: table
                if prepareDesiredAssignment == nil then
                    return table.freeze({key = a1.key, value = a1.value})
                end

                local v1 = prepareDesiredAssignment(a1)

                return table.freeze({key = v1.key, value = v1.value})
            end
    else
        function(a1) -- Line: 94; upvalues: prepareDesiredAssignment (val); types: a1: table
            if prepareDesiredAssignment == nil then
                return table.freeze({key = a1.key, value = a1.value})
            end

            local v1 = prepareDesiredAssignment(a1)

            return table.freeze({key = v1.key, value = v1.value})
        end

    local function requestFor(a1) -- Line: 122; upvalues: u12 (val); types: a1: userdata
        local v1 = u12[a1]

        if v1 == nil then
            u12[a1] = (table.freeze({viewType = a1}))
        end

        return v1
    end

    local function apply(a1, a2)
        -- Line: 131
        -- upvalues: u13 (ref), u11 (val), u14 (val), u15 (val), FFlagViewRecyclerReact084 (upval), u10 (ref)
        -- upvalues: FFlagViewRecyclerReact08 (upval), u12 (val), u33 (upval), u30 (upval), recyclingScope (val)
        -- upvalues: makeAssignment (ref), u16 (val)
        -- types: a1: table, a2: table
        local key, v1, v2, v3, v4, viewType
        assert(not u13, "SlotBinder: cannot apply after destruction")

        local v5 = {}
        local v6 = false

        for i, j in a1 do
            v4 = u11[j]

            if v4 ~= nil then
                table.insert(v5, v4.view)

                u14[j] = true
                v6 = true
            end
        end

        local v7 = {}
        local v8 = {}
        local v9 = nil
        local v10 = #a2 > 1
        v4 = nil
        local v11 = nil

        for k, n in a2, v4, v11 do
            key = n.key

            if v10 then
                if u15[key] then
                    table.clear(u15)
                    table.clear(u14)
                    error(if FFlagViewRecyclerReact084 then ("%*: duplicate key \"%*\""):format(u10, key) else if not FFlagViewRecyclerReact08 then ("Virtualizer: duplicate key \"%*\""):format(key) else ("%*: duplicate key \"%*\""):format(u10, key), 0)
                end

                u15[key] = true
            end

            v1 = u11[key]
            v2 = false

            if v1 ~= nil then
                v2 = not (v6 and u14[key])
            end

            if not v2 or v1.viewType ~= n.viewType then
                if v2 then
                    table.insert(v5, v1.view)
                end

                table.insert(v8, n)

                viewType = n.viewType
                v3 = u12[viewType]

                if v3 == nil then
                    u12[viewType] = (table.freeze({viewType = viewType}))
                end

                table.insert(v7, v3)
            elseif n.changed or v1.value ~= n.value then
                v9 = v9 or {}
                table.insert(v9, n)
            end
        end

        if v10 then
            table.clear(u15)
        end

        if #v5 == 0 and #v7 == 0 and v9 == nil then
            return u33
        end

        local acquired = u30

        if #v5 > 0 or #v7 > 0 then
            local success, err = pcall(
                recyclingScope.bind,
                {releases = v5, requests = v7}
            )

            if not success then
                table.clear(u14)
                error(err, 0)
            end

            acquired = err.acquired
        end

        if v6 then
            for m in u14 do
                u11[m] = nil
            end

            table.clear(u14)
        end

        v4 = false

        if #v5 > 0 then
            v4 = #v8 > 0
        end

        local v12 = nil
        local v13 = nil

        for i5, i6 in v8, v12, v13 do
            v2 = acquired[i5]
            i6.view = v2

            if FFlagViewRecyclerReact084 then
                i6.assignment = makeAssignment(i6)
            elseif not FFlagViewRecyclerReact08 then
                i6.assignment = makeAssignment(i6.key, i6.value)
            else
                i6.assignment = makeAssignment(i6)
            end

            u11[i6.key] = i6

            if v4 then
                u16[v2] = true
            end
        end

        v11 = u30

        if v9 ~= nil then
            local v14
            v11 = table.create(#v9)
            v13 = nil
            local v15 = nil

            for i7, i8 in v9, v13, v15 do
                v14 = u11[i8.key]
                v14.value = i8.value

                if FFlagViewRecyclerReact084 then
                    v14.assignment = makeAssignment(i8)
                elseif not FFlagViewRecyclerReact08 then
                    v14.assignment = makeAssignment(i8.key, i8.value)
                else
                    v14.assignment = makeAssignment(i8)
                end

                v11[i7] = v14
            end
        end

        v12 = u30

        if #v5 > 0 then
            if not v4 then
                v12 = v5
            else
                for i9, i10 in v5 do
                    if not u16[i10] then
                        table.insert(
                            {},
                            i10
                        )
                    end
                end

                table.clear(u16)
            end
        end

        return {entered = if #v8 ~= 0 then v8 else u30, updated = v11, departed = v12}
    end

    local function releaseAll() -- Line: 271; upvalues: u11 (val), recyclingScope (val)
        local v1 = {}

        for i, j in u11 do
            table.insert(v1, j.view)
        end

        table.clear(u11)

        if #v1 > 0 then
            recyclingScope.bind({releases = v1, requests = {}})
        end

        return v1
    end

    return {
        apply = apply,
        sync = function(a1) -- Line: 285; upvalues: u11 (val), apply (val)
            local v1 = {}

            for i, j in a1 do
                v1[j.key] = true
            end

            local v2 = {}

            for k in u11 do
                if not v1[k] then
                    table.insert(v2, k)
                end
            end

            return (apply(v2, a1))
        end,
        get = function(a1) -- Line: 298; upvalues: u11 (val)
            return u11[a1]
        end,
        releaseAll = function() -- Line: 301; upvalues: u13 (ref), releaseAll (val)
            assert(not u13, "SlotBinder: cannot release after destruction")
            return (releaseAll())
        end,
        destroy = function() -- Line: 305; upvalues: u13 (ref), releaseAll (val)
            if u13 then
                return
            end

            releaseAll()

            u13 = true
        end,
    }
end