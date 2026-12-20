-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecycler.ViewRecycler.Core.DataSource.ReconcileSnapshot
-- Decompile time: 6.58 ms

local function applySplice(a1, a2, a3, a4, a5, a6)
    -- Line: 12
    -- types: a1: table, a2: table, a3: table, a4: number, a5: number, a6: table?
    local v1
    local v2 = #a2 - a4 - a5
    local v3 = #a3 - a4 - a5

    if v2 > 0 then
        a1.remove(a4 + 1, v2)
    end

    for i = 1, v3 do
        a1.insert(a4 + i, a3[a4 + i])
    end

    if a6 ~= nil then
        for j, k in a6 do
            a1.setItem(k, a3[k])
        end
    end

    local v4 = a5 - 1
    local v5, v6, v7 = a3, a2, a1

    for n = 0, v4 do
        v1 = #v5 - n

        if v6[#v6 - n] ~= v5[v1] then
            v7.setItem(v1, v5[v1])
        end
    end
end

local function reconcileSplice(a1, a2, a3, a4)
    -- Line: 45
    -- upvalues: applySplice (val)
    -- types: a1: table, a2: table, a3: table, a4: function
    local v1, v2, v3
    local v4 = #a2
    local v5 = #a3
    local v6 = math.min(v4, v5)
    local u37 = 0
    local u29 = nil
    local v7 = a4

    while u37 < v6 do
        v3 = u37 + 1
        v1 = a2[v3]
        v2 = a3[v3]

        if v1 ~= v2 then
            if (v7(v1, v3)) ~= v7(v2, v3) then
                break
            end

            if u29 == nil then
                u29 = {}
            end

            table.insert(u29, v3)
        end

        u37 = v3
    end

    local u67 = 0

    while u67 < v6 - u37 do
        v1 = v4 - u67
        v2 = v5 - u67

        if (v7(a2[v1], v1)) ~= v7(a3[v2], v2) then
            break
        end

        u67 = u67 + 1
    end

    if u37 + u67 ~= v6 then
        return false
    end

    a1.transaction(function()
        -- Line: 83
        -- upvalues: applySplice (upval), a1 (val), a2 (val), a3 (val), u37 (ref), u67 (ref), u29 (ref)
        applySplice(a1, a2, a3, u37, u67, u29)
    end)

    return true
end

return function(a1, a2, a3, a4)
    -- Line: 89
    -- upvalues: reconcileSplice (val)
    -- types: a1: table, a2: table, a3: table, a4: function
    local v1, v2, v3

    if reconcileSplice(a1, a2, a3, a4) then
        return
    end

    local u159 = table.create(#a2)
    local u166 = table.create(#a3)
    local u162 = {}
    local v4 = {}
    local v5 = nil
    local v6 = nil
    local v7 = a4

    for i, j in a2, v5, v6 do
        v3 = v7(j, i)

        if v4[v3] ~= nil then
            error(("DataSource.reconcileSnapshot: duplicate key \"%*\""):format(v3), 2)
        end

        v4[v3] = true
        u159[i] = v3
        u162[v3] = j
    end

    table.clear(v4)

    v5 = nil
    v6 = nil

    for k, n in a3, v5, v6 do
        v3 = v7(n, k)

        if v4[v3] ~= nil then
            error(("DataSource.reconcileSnapshot: duplicate key \"%*\""):format(v3), 2)
        end

        v4[v3] = true
        u166[k] = v3
    end

    local u65 = #u159 == #u166

    if u65 then
        for m, i5 in u166 do
            if u162[i5] == nil then
                u65 = false
                break
            end
        end
    end

    local u78 = 0

    while true do
        v1 = #u159
        v2 = #u166

        if not (u78 < math.min(v1, v2)) or u159[u78 + 1] ~= u166[u78 + 1] then
            break
        end

        u78 = u78 + 1
    end

    local function updateRetainedValues() -- Line: 136; upvalues: a3 (val), u162 (val), u166 (val), a1 (val)
        for i, j in a3 do
            if u162[u166[i]] ~= j then
                a1.setItem(i, j)
            end
        end
    end

    a1.transaction(function()
        -- Line: 144
        -- upvalues: u65 (ref), u78 (ref), u159 (val), u166 (val), a1 (val), updateRetainedValues (val), a3 (val)
        if not u65 then
            a1.reset(a3)
            return
        end

        local v1 = u78 + 1
        local v2 = table.find(u159, u166[v1])
        local v3 = v1

        local function matchesMove(a1, a2)
            -- Line: 149
            -- upvalues: u159 (upval), u166 (upval)
            -- types: a1: number?, a2: number?
            if a1 ~= nil and a2 ~= nil then
                local v1 = table.clone(u159)
                table.insert(v1, a2, (table.remove(v1, a1)))

                for i, j in u166 do
                    if v1[i] ~= j then
                        return false
                    end
                end

                return true
            end

            return false
        end

        if not matchesMove(v2, v3) then
            v2 = v1
            v3 = table.find(u166, u159[v1])
        end

        if not matchesMove(v2, v3) then
            a1.reorder(u166)
        else
            a1.moveItem(v2, v3)
        end

        updateRetainedValues()
    end)
end