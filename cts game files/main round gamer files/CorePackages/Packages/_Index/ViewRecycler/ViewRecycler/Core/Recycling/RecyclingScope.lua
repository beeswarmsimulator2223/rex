-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecycler.ViewRecycler.Core.Recycling.RecyclingScope
-- Decompile time: 33.71 ms

local FFlagViewRecyclerReact084 = require(script:FindFirstAncestor("ViewRecycler").Flags).FFlagViewRecyclerReact084
local FFlagViewRecyclerReact08 = require(script:FindFirstAncestor("ViewRecycler").Flags).FFlagViewRecyclerReact08
local ViewRecycler = script:FindFirstAncestor("ViewRecycler")
local Diagnostics = require(ViewRecycler.Core.Diagnostics)
local u29 = table.freeze({})

local function validCapacity(a1) -- Line: 64; types: a1: number?
    local v1 = true

    if a1 ~= nil then
        v1 = false

        if a1 >= 0 then
            v1 = a1 % 1 == 0
        end
    end

    return v1
end

local function appendChange(a1, a2, a3, a4, a5, a6) -- Line: 68; types: a1: table
    table.insert(
        a1,
        {a2, a3, a4, a5, a6}
    )
end

return function(a1)
    -- Line: 72
    -- upvalues: Diagnostics (val), FFlagViewRecyclerReact084 (val), u29 (val), FFlagViewRecyclerReact08 (val)
    -- types: a1: table
    local adapter = a1.adapter
    local u2 = {}
    local u3 = {}
    local u4 = false
    local u5 = false
    local batch = adapter.batch

    if not batch then
        function batch(a1) -- Line: 78
            a1()
        end
    end

    local function poolFor(a1) -- Line: 82; upvalues: u2 (val); types: a1: userdata
        local v1 = u2[a1]

        if v1 == nil then
            u2[a1] = {first = 1, last = 0, viewType = a1, items = {}}
        end

        return v1
    end

    local function forget(a1) -- Line: 91; upvalues: u3 (val); types: a1: userdata
        u3[a1] = nil
    end

    local function notify(a1_2, a2, a3, a4, a5) -- Line: 95; upvalues: a1 (val)
        if a1.onPoolChanged ~= nil then
            a1.onPoolChanged({
                action = a1_2,
                viewType = a2,
                occupiedDelta = a3,
                vacantDelta = a4,
                totalDelta = a5,
            })
        end
    end

    local function finalize(a1, a2, a3, a4)
        -- Line: 107
        -- upvalues: adapter (val), batch (val), notify (val)
        -- types: a1: table?, a2: table, a3: table?, a4: boolean?
        local captureFailure, u13, v1

        if a1 ~= nil and #a1 ~= 0 then
            u13 = nil

            function captureFailure(a1, a2) -- Line: 121; upvalues: u13 (ref); types: a1: boolean
                if not a1 and u13 == nil then
                    u13 = a2
                end
            end

            v1 = table.pack(
                pcall(
                    batch,
                    function()
                        -- Line: 126
                        -- upvalues: a1 (val), notify (upval), u13 (ref), a4 (val), a2 (val), adapter (upval), a3 (val)
                        local err_4, success_4

                        if a1 ~= nil then
                            local err, success

                            for i, j in a1 do
                                success, err = pcall(notify, j[1], j[2], j[3], j[4], j[5])

                                if not success and u13 == nil then
                                    u13 = err
                                end
                            end
                        end

                        if a4 ~= false and #a2 > 0 and adapter.onEvicted ~= nil then
                            local success_2, err_2 = pcall(adapter.onEvicted, a2)

                            if not success_2 and u13 == nil then
                                u13 = err_2
                            end
                        end

                        for k, n in a2 do
                            success_4, err_4 = pcall(adapter.destroy, n)

                            if not success_4 and u13 == nil then
                                u13 = err_4
                            end
                        end

                        if a3 ~= nil and #a3 > 0 and adapter.onCreated ~= nil then
                            local success_3, err_3 = pcall(adapter.onCreated, a3)

                            if not success_3 and u13 == nil then
                                u13 = err_3
                            end
                        end

                        if u13 ~= nil then
                            error(u13, 0)
                        end
                    end
                )
            )

            return v1[1], v1[2]
        end

        if #a2 ~= 0 then
            u13 = nil

            function captureFailure(a1, a2) -- Line: 121; upvalues: u13 (ref); types: a1: boolean
                if not a1 and u13 == nil then
                    u13 = a2
                end
            end

            v1 = table.pack(
                pcall(
                    batch,
                    function()
                        -- Line: 126
                        -- upvalues: a1 (val), notify (upval), u13 (ref), a4 (val), a2 (val), adapter (upval), a3 (val)
                        local err_4, success_4

                        if a1 ~= nil then
                            local err, success

                            for i, j in a1 do
                                success, err = pcall(notify, j[1], j[2], j[3], j[4], j[5])

                                if not success and u13 == nil then
                                    u13 = err
                                end
                            end
                        end

                        if a4 ~= false and #a2 > 0 and adapter.onEvicted ~= nil then
                            local success_2, err_2 = pcall(adapter.onEvicted, a2)

                            if not success_2 and u13 == nil then
                                u13 = err_2
                            end
                        end

                        for k, n in a2 do
                            success_4, err_4 = pcall(adapter.destroy, n)

                            if not success_4 and u13 == nil then
                                u13 = err_4
                            end
                        end

                        if a3 ~= nil and #a3 > 0 and adapter.onCreated ~= nil then
                            local success_3, err_3 = pcall(adapter.onCreated, a3)

                            if not success_3 and u13 == nil then
                                u13 = err_3
                            end
                        end

                        if u13 ~= nil then
                            error(u13, 0)
                        end
                    end
                )
            )

            return v1[1], v1[2]
        end

        if a3 ~= nil and #a3 ~= 0 and adapter.onCreated ~= nil then
            u13 = nil

            function captureFailure(a1, a2) -- Line: 121; upvalues: u13 (ref); types: a1: boolean
                if not a1 and u13 == nil then
                    u13 = a2
                end
            end

            v1 = table.pack(
                pcall(
                    batch,
                    function()
                        -- Line: 126
                        -- upvalues: a1 (val), notify (upval), u13 (ref), a4 (val), a2 (val), adapter (upval), a3 (val)
                        local err_4, success_4

                        if a1 ~= nil then
                            local err, success

                            for i, j in a1 do
                                success, err = pcall(notify, j[1], j[2], j[3], j[4], j[5])

                                if not success and u13 == nil then
                                    u13 = err
                                end
                            end
                        end

                        if a4 ~= false and #a2 > 0 and adapter.onEvicted ~= nil then
                            local success_2, err_2 = pcall(adapter.onEvicted, a2)

                            if not success_2 and u13 == nil then
                                u13 = err_2
                            end
                        end

                        for k, n in a2 do
                            success_4, err_4 = pcall(adapter.destroy, n)

                            if not success_4 and u13 == nil then
                                u13 = err_4
                            end
                        end

                        if a3 ~= nil and #a3 > 0 and adapter.onCreated ~= nil then
                            local success_3, err_3 = pcall(adapter.onCreated, a3)

                            if not success_3 and u13 == nil then
                                u13 = err_3
                            end
                        end

                        if u13 ~= nil then
                            error(u13, 0)
                        end
                    end
                )
            )

            return v1[1], v1[2]
        end

        return true, nil
    end

    local function trimPoolExcess(a1, a2, a3, a4)
        -- Line: 148
        -- upvalues: u3 (val), Diagnostics (upval)
        -- types: a1: table, a2: number, a3: table, a4: table?
        local v1

        while a2 < a1.last - a1.first + 1 do
            v1 = a1.items[a1.first]
            a1.items[a1.first] = nil
            a1.first = a1.first + 1
            u3[v1] = nil

            table.insert(a3, v1)

            if a4 ~= nil then
                table.insert(
                    a4,
                    {Diagnostics.PoolAction.Evict, a1.viewType, 0, -1, -1}
                )
            end
        end
    end

    local function uniformDirectReuse(a1, a2) -- Line: 161; upvalues: u3 (val); types: a1: table, a2: table
        local v1 = #a1

        if v1 ~= 0 and v1 == #a2 then
            local v2, v3
            local viewType = a2[1].viewType

            for i = 2, v1 do
                if a2[i].viewType ~= viewType then
                    return nil
                end
            end

            local v4 = nil
            local v5 = nil

            for j, k in a1, v4, v5 do
                v3 = u3[k]

                if v3 == nil or not v3.active then
                    error("RecyclingScope: can only release an active view", 3)
                end

                if v3.viewType ~= viewType then
                    return nil
                end

                v2 = j - 1

                for n = 1, v2 do
                    if a1[n] == k then
                        error("RecyclingScope: cannot release one view more than once", 3)
                    end
                end
            end

            local v6 = table.create(v1)

            for m = 1, v1 do
                v6[m] = a1[v1 - m + 1]
            end

            return {releasedCount = 0, acquired = v6}
        end

        return nil
    end

    local evictDestroyedVacancies = nil

    if FFlagViewRecyclerReact084 then
        function evictDestroyedVacancies(a1_2)
            -- Line: 201
            -- upvalues: adapter (val), a1 (val), u2 (val), u3 (val), Diagnostics (upval), u5 (ref), finalize (val)
            -- types: a1_2: table
            local isDestroyed = adapter.isDestroyed

            if isDestroyed ~= nil and #a1_2 ~= 0 then
                local first, first_2, last, v1, v2
                local v3 = {}
                local v4 = if a1.onPoolChanged ~= nil then {} else nil
                local v5 = {}
                local v6 = a1_2
                local v7 = nil
                local v8 = nil

                for i, j in v6, v7, v8 do
                    v1 = u2[j.viewType]

                    if v1 ~= nil and not v5[j.viewType] then
                        v5[j.viewType] = true
                        first = v1.first
                        first_2 = v1.first
                        last = v1.last

                        for k = first_2, last do
                            v2 = v1.items[k]
                            v1.items[k] = nil

                            if not isDestroyed(v2) then
                                v1.items[first] = v2
                                first = first + 1
                            else
                                u3[v2] = nil
                                table.insert(v3, v2)

                                if v4 ~= nil then
                                    table.insert(
                                        v4,
                                        {
                                            Diagnostics.PoolAction.Evict,
                                            v1.viewType,
                                            0,
                                            -1,
                                            -1,
                                        }
                                    )
                                end
                            end
                        end

                        v1.last = first - 1
                    end
                end

                if #v3 > 0 then
                    u5 = true
                    v6, v7 = finalize(v4, v3, nil)
                    u5 = false

                    if not v6 then
                        error(v7, 0)
                    end
                end
            end
        end
    end

    local u23 = {}
    local u24 = {}

    local function exchangeWithoutCreation(a1, a2, a3)
        -- Line: 248
        -- upvalues: u3 (val), u23 (val), Diagnostics (upval), u29 (upval), u24 (val), u2 (val)
        -- types: a1: table, a2: table, a3: table?
        local v1, v2, v3, v4, v5, v6, v7, viewType

        if #a2 == 0 then
            local pool, v8, v9
            v6 = nil
            v7 = nil
            v8, v5 = a1, a3

            for m, i5 in a1, v6, v7 do
                v9 = u3[i5]

                if v9 == nil or not v9.active then
                    table.clear(u23)
                    error("RecyclingScope: can only release an active view", 3)
                end

                if u23[i5] then
                    table.clear(u23)
                    error("RecyclingScope: cannot release one view more than once", 3)
                end

                u23[i5] = true
            end

            table.clear(u23)

            for i6, i7 in v8 do
                v9 = u3[i7]
                v9.active = false
                pool = v9.pool
                pool.last = pool.last + 1
                pool.items[pool.last] = i7

                if v5 ~= nil then
                    table.insert(
                        v5,
                        {Diagnostics.PoolAction.Release, v9.viewType, -1, 1, 0}
                    )
                end
            end

            return {acquired = u29, releasedCount = #v8}
        end

        if #a1 ~= 0 then
            return nil
        end

        local v10 = true
        v7 = nil
        local v11 = nil
        v1, v5 = a2, a3

        for i, j in a2, v7, v11 do
            viewType = j.viewType
            v2 = u24[viewType]

            if v2 == nil then
                v3 = u2[viewType]
                v2 = if v3 ~= nil then v3.last - v3.first + 1 else 0
            end

            if v2 == 0 then
                v10 = false
                break
            end

            u24[viewType] = v2 - 1
        end

        table.clear(u24)

        if not v10 then
            return nil
        end

        v6 = table.create(#v1)

        for k, n in v1 do
            v2 = u2[n.viewType]
            v3 = v2.items[v2.last]
            v2.items[v2.last] = nil
            v2.last = v2.last - 1
            v4 = u3[v3]
            v4.active = true
            v6[k] = v3

            if v5 ~= nil then
                table.insert(
                    v5,
                    {Diagnostics.PoolAction.Acquire, n.viewType, 1, -1, 0}
                )
            end
        end

        return {releasedCount = 0, acquired = v6}
    end

    return {
        bind = function(a1_2)
            -- Line: 321
            -- upvalues: u4 (ref), u5 (ref), FFlagViewRecyclerReact084 (upval), adapter (val), uniformDirectReuse (val)
            -- upvalues: FFlagViewRecyclerReact08 (upval), a1 (val), u2 (val), trimPoolExcess (val), finalize (val)
            -- upvalues: evictDestroyedVacancies (ref), exchangeWithoutCreation (val), u29 (upval), u3 (val)
            -- upvalues: Diagnostics (upval), poolFor (val)
            -- types: a1_2: table
            local pool, pool_2, pool_3, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14
            assert(not u4, "RecyclingScope: cannot bind after disposal")
            assert(not u5, "RecyclingScope: cannot bind reentrantly")

            local capacity = a1_2.capacity
            local v15 = true

            if capacity ~= nil then
                v15 = false

                if capacity >= 0 then
                    v15 = capacity % 1 == 0
                end
            end

            assert(v15, "RecyclingScope: capacity must be a non-negative integer")

            local releases = a1_2.releases
            local requests = a1_2.requests

            if not FFlagViewRecyclerReact084 then
                v9 = nil

                if not FFlagViewRecyclerReact08 then
                    v10 = uniformDirectReuse(releases, requests)
                    v1 = a1_2
                else
                    v9 = nil

                    if adapter.isDestroyed == nil then
                        v1 = a1_2
                    else
                        v11 = nil
                        v12 = nil
                        v1 = a1_2

                        for i, j in releases, v11, v12 do
                            if adapter.isDestroyed(j) then
                                v2 = v9 or {}
                                v2[j] = true
                                v9 = v2
                            end
                        end
                    end

                    v10 = if v9 ~= nil then nil else uniformDirectReuse(releases, requests)
                end
            else
                v9 = nil

                if adapter.isDestroyed == nil then
                    v1 = a1_2
                else
                    v11 = nil
                    v12 = nil
                    v1 = a1_2

                    for k, n in releases, v11, v12 do
                        if adapter.isDestroyed(n) then
                            v2 = v9 or {}
                            v2[n] = true
                            v9 = v2
                        end
                    end
                end

                v10 = if v9 ~= nil then nil else uniformDirectReuse(releases, requests)
            end

            if v10 ~= nil then
                local capacity_2 = v1.capacity

                if capacity_2 ~= nil then
                    v11 = {}
                    v12 = if a1.onPoolChanged ~= nil then {} else nil
                    v13 = u2
                    v14 = nil

                    for i16, i17 in v13, v14 do
                        trimPoolExcess(i17, capacity_2, v11, v12)
                    end

                    if #v11 > 0 then
                        u5 = true
                        v13, v14 = finalize(v12, v11, nil)
                        u5 = false

                        if not v13 then
                            error(v14, 0)
                        end
                    end
                end

                return v10
            end

            if FFlagViewRecyclerReact084 then
                evictDestroyedVacancies(requests)
            end

            local v16 = if a1.onPoolChanged ~= nil then {} else nil
            v11 = if not FFlagViewRecyclerReact084 then
                if not FFlagViewRecyclerReact08 then
                    exchangeWithoutCreation(releases, requests, v16)
                else
                    if v9 ~= nil then nil else exchangeWithoutCreation(releases, requests, v16)
            else
                if v9 ~= nil then nil else exchangeWithoutCreation(releases, requests, v16)

            if v11 ~= nil then
                local capacity_3 = v1.capacity

                if capacity_3 ~= nil then
                    for i14, i15 in u2 do
                        trimPoolExcess(
                            i15,
                            capacity_3,
                            {},
                            v16
                        )
                    end
                end

                u5 = true
                v14, v2 = finalize(v16, u29, nil)
                u5 = false

                if not v14 then
                    error(v2, 0)
                end

                return v11
            end

            u5 = true
            local u695 = {}
            v13 = {}
            v2 = nil
            local v17 = nil

            for m, i5 in releases, v2, v17 do
                v3 = u3[i5]

                if v3 == nil or not v3.active then
                    u5 = false
                    error("RecyclingScope: can only release an active view", 2)
                end

                if v13[i5] then
                    u5 = false
                    error("RecyclingScope: cannot release one view more than once", 2)
                end

                v13[i5] = true

                if not FFlagViewRecyclerReact084 then
                    v4 = FFlagViewRecyclerReact08
                else
                    v4 = false

                    if v9 ~= nil then
                        v4 = v9[i5]
                    end
                end

                if not v4 then
                    v4 = u695[v3.viewType]

                    if v4 == nil then
                        u695[v3.viewType] = {}
                    end

                    table.insert(v4, i5)
                elseif not FFlagViewRecyclerReact084 then
                    if v9 == nil or not v9[i5] then
                        v4 = u695[v3.viewType]

                        if v4 == nil then
                            u695[v3.viewType] = {}
                        end

                        table.insert(v4, i5)
                    end
                end
            end

            local u269 = {}
            local u461 = {}
            local u464 = {}
            local u555 = {}
            local u640 = {}
            local u274 = {}
            local success, err = pcall(function()
                -- Line: 457
                -- upvalues: requests (val), u695 (val), u461 (val), u555 (val), u269 (val), u2 (upval), u464 (val)
                -- upvalues: adapter (upval), u3 (upval), u274 (val), u640 (val)
                local v1, v2, v3, v4, v5
                local v6 = nil
                local v7 = nil

                for i, j in requests, v6, v7 do
                    v2 = u695[j.viewType]
                    v3 = if v2 ~= nil then table.remove(v2) else nil

                    if v3 == nil then
                        v4 = u269[j.viewType]

                        if v4 == nil then
                            v5 = u2[j.viewType]
                            v4 = if v5 ~= nil then v5.last - v5.first + 1 else 0
                        end

                        if not (v4 > 0) then
                            u269[j.viewType] = 0
                            v5 = adapter.create(j.viewType)
                            v1 = false

                            if u3[v5] == nil then
                                v1 = not u274[v5]
                            end

                            assert(v1, "RecyclingScope: create must return a new view")

                            u274[v5] = true
                            u640[i] = v5
                        else
                            u269[j.viewType] = v4 - 1
                            u464[i] = true
                        end
                    else
                        u461[i] = v3
                        u555[v3] = true
                    end
                end
            end)

            if not success then
                finalize(nil, u640, nil, false)

                u5 = false
                error(err, 0)
            end

            local v18 = {
                releasedCount = 0,
                acquired = if #requests ~= 0 then table.create(#requests) else u29,
            }
            local v19 = if a1.onPoolChanged ~= nil then {} else nil
            local v20 = {}
            local v21 = nil
            local v22 = nil

            for i6, i7 in releases, v21, v22 do
                if not FFlagViewRecyclerReact084 then
                    if not FFlagViewRecyclerReact08 then
                        if not u555[i7] then
                            v6 = u3[i7]
                            v6.active = false
                            pool_3 = v6.pool
                            pool_3.last = pool_3.last + 1
                            pool_3.items[pool_3.last] = i7
                            v18.releasedCount = v18.releasedCount + 1

                            if v19 ~= nil then
                                table.insert(
                                    v19,
                                    {
                                        Diagnostics.PoolAction.Release,
                                        v6.viewType,
                                        -1,
                                        1,
                                        0,
                                    }
                                )
                            end
                        end
                    elseif v9 == nil then
                        if not u555[i7] then
                            v6 = u3[i7]
                            v6.active = false
                            pool_2 = v6.pool
                            pool_2.last = pool_2.last + 1
                            pool_2.items[pool_2.last] = i7
                            v18.releasedCount = v18.releasedCount + 1

                            if v19 ~= nil then
                                table.insert(
                                    v19,
                                    {
                                        Diagnostics.PoolAction.Release,
                                        v6.viewType,
                                        -1,
                                        1,
                                        0,
                                    }
                                )
                            end
                        end
                    elseif v9[i7] then
                        v6 = u3[i7]
                        u3[i7] = nil

                        table.insert(v20, i7)

                        if v19 ~= nil then
                            table.insert(
                                v19,
                                {
                                    Diagnostics.PoolAction.Evict,
                                    v6.viewType,
                                    -1,
                                    0,
                                    -1,
                                }
                            )
                        end
                    elseif not u555[i7] then
                        v6 = u3[i7]
                        v6.active = false
                        pool_2 = v6.pool
                        pool_2.last = pool_2.last + 1
                        pool_2.items[pool_2.last] = i7
                        v18.releasedCount = v18.releasedCount + 1

                        if v19 ~= nil then
                            table.insert(
                                v19,
                                {
                                    Diagnostics.PoolAction.Release,
                                    v6.viewType,
                                    -1,
                                    1,
                                    0,
                                }
                            )
                        end
                    end
                elseif v9 == nil then
                    if not u555[i7] then
                        v6 = u3[i7]
                        v6.active = false
                        pool = v6.pool
                        pool.last = pool.last + 1
                        pool.items[pool.last] = i7
                        v18.releasedCount = v18.releasedCount + 1

                        if v19 ~= nil then
                            table.insert(
                                v19,
                                {
                                    Diagnostics.PoolAction.Release,
                                    v6.viewType,
                                    -1,
                                    1,
                                    0,
                                }
                            )
                        end
                    end
                elseif v9[i7] then
                    v6 = u3[i7]
                    u3[i7] = nil

                    table.insert(v20, i7)

                    if v19 ~= nil then
                        table.insert(
                            v19,
                            {Diagnostics.PoolAction.Evict, v6.viewType, -1, 0, -1}
                        )
                    end
                elseif not u555[i7] then
                    v6 = u3[i7]
                    v6.active = false
                    pool = v6.pool
                    pool.last = pool.last + 1
                    pool.items[pool.last] = i7
                    v18.releasedCount = v18.releasedCount + 1

                    if v19 ~= nil then
                        table.insert(
                            v19,
                            {Diagnostics.PoolAction.Release, v6.viewType, -1, 1, 0}
                        )
                    end
                end
            end

            v21 = nil
            v22 = nil

            for i8, i9 in requests, v21, v22 do
                v6 = u461[i8]

                if v6 ~= nil then
                    if v6 == nil then
                        v6 = u640[i8]
                        u3[v6] = {
                            active = true,
                            viewType = i9.viewType,
                            pool = poolFor(i9.viewType),
                        }

                        if v19 ~= nil then
                            table.insert(
                                v19,
                                {Diagnostics.PoolAction.Create, i9.viewType, 1, 0, 1}
                            )
                        end
                    end
                elseif u464[i8] then
                    v7 = u2[i9.viewType]
                    v6 = v7.items[v7.last]
                    v7.items[v7.last] = nil
                    v7.last = v7.last - 1
                    v8 = u3[v6]
                    v8.active = true

                    if v19 ~= nil then
                        table.insert(
                            v19,
                            {Diagnostics.PoolAction.Acquire, i9.viewType, 1, -1, 0}
                        )
                    end
                elseif v6 == nil then
                    v6 = u640[i8]
                    u3[v6] = {
                        active = true,
                        viewType = i9.viewType,
                        pool = poolFor(i9.viewType),
                    }

                    if v19 ~= nil then
                        table.insert(
                            v19,
                            {Diagnostics.PoolAction.Create, i9.viewType, 1, 0, 1}
                        )
                    end
                end

                table.insert(v18.acquired, v6)
            end

            local capacity_4 = v1.capacity

            if capacity_4 ~= nil then
                for i10, i11 in u2 do
                    trimPoolExcess(i11, capacity_4, v20, v19)
                end
            end

            v21 = {}

            for i12, i13 in u640 do
                table.insert(v21, i13)
            end

            v22, v5 = finalize(v19, v20, v21)
            u5 = false

            if not v22 then
                error(v5, 0)
            end

            return v18
        end,
        dispose = function()
            -- Line: 602
            -- upvalues: u4 (ref), u5 (ref), a1 (val), u3 (val), u2 (val), Diagnostics (upval), finalize (val)
            local v1

            if u4 then
                return
            end

            assert(not u5, "RecyclingScope: cannot dispose during bind")

            u4 = true
            local v2 = {}
            local v3 = if a1.onPoolChanged ~= nil then {} else nil
            local v4 = nil

            for i, j in u3, nil, v4 do
                table.insert(v2, i)

                if v3 ~= nil then
                    table.insert(
                        v3,
                        {viewType = j.viewType, occupied = j.active}
                    )
                end
            end

            table.clear(u3)
            table.clear(u2)

            local v5 = if v3 ~= nil then table.create(#v2) else nil

            if v5 ~= nil then
                v4 = nil
                local v6 = nil

                for k, n in v3, v4, v6 do
                    table.insert(
                        v5,
                        {
                            Diagnostics.PoolAction.Evict,
                            n.viewType,
                            if not n.occupied then 0 else -1,
                            if not n.occupied then -1 else 0,
                            -1,
                        }
                    )
                end
            end

            v1, v4 = finalize(v5, v2, nil)

            if not v1 then
                error(v4, 0)
            end
        end,
    }
end