-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecycler.ViewRecycler.Core.DataSource.ConcatDataSource
-- Decompile time: 6.64 ms

local ViewRecycler = script:FindFirstAncestor("ViewRecycler")
local DataSourceChangeType = require(ViewRecycler.Core.Enums.DataSourceChangeType)

require(ViewRecycler.Core.Types)

local KeyUtils = require(script.Parent.KeyUtils)
local TranslatedDataSource = require(script.Parent.TranslatedDataSource)

return function(...) -- Line: 18; upvalues: TranslatedDataSource (val), KeyUtils (val), DataSourceChangeType (val)
    local u0 = {}
    u0[1] = ...

    local function resolve(a1) -- Line: 29; upvalues: u0 (val); types: a1: number
        local v1 = a1

        for i, j in u0 do
            if v1 <= j.getItemCount() then
                return j, v1
            end

            v1 = v1 - j.getItemCount()
        end

        error("DataSource.concat: index out of range")
    end

    local v1 = TranslatedDataSource(
        function() -- Line: 21; upvalues: u0 (val)
            local v1 = 0

            for i, j in u0 do
                v1 = v1 + j.getItemCount()
            end

            return v1
        end,
        function(a1) -- Line: 39; upvalues: resolve (val)
            local v1, v2 = resolve(a1)
            return v1.getItem(v2)
        end,
        function(a1) -- Line: 42; upvalues: resolve (val)
            local v1, v2 = resolve(a1)
            return v1.getItemKey(v2)
        end,
        function(a1) -- Line: 45; upvalues: u0 (val), KeyUtils (upval), DataSourceChangeType (upval)
            local v1
            local u61 = {}
            local v2 = nil
            local v3 = nil

            for i, j in u0, v2, v3 do
                v1 = table.create(j.getItemCount())

                for k = 1, (j.getItemCount()) do
                    v1[k] = (j.getItemKey(k))
                end

                u61[i] = v1
            end

            local function collectAllKeys() -- Line: 54; upvalues: u61 (val)
                local v1 = {}
                local v2 = nil
                local v3 = nil

                for i, j in u61, v2, v3 do
                    for k, n in j do
                        table.insert(v1, n)
                    end
                end

                return v1
            end

            local function validateCurrentKeys() -- Line: 63; upvalues: KeyUtils (upval), collectAllKeys (val)
                KeyUtils.validateUnique(collectAllKeys(), "DataSource.concat")
            end

            local u15 = {}

            for n, m in u0 do
                table.insert(
                    u15,
                    (m.subscribe(function(a1_2)
                        -- Line: 70
                        -- upvalues: n (val), u61 (val), DataSourceChangeType (upval), collectAllKeys (val)
                        -- upvalues: KeyUtils (upval), a1 (val)
                        local v1
                        local v2 = 0
                        local v3 = n - 1

                        for i = 1, v3 do
                            v2 = v2 + #u61[i]
                        end

                        v3 = 0

                        for j, k in u61 do
                            v3 = v3 + #k
                        end

                        local v4 = u61[n]
                        local v5 = {}
                        local v6 = nil
                        local v7 = nil

                        for n2, m in a1_2.changes, v6, v7 do
                            if m.type == DataSourceChangeType.Insert then
                                for i6, i7 in m.keys do
                                    table.insert(v4, m.index + i6 - 1, i7)
                                end

                                table.insert(
                                    v5,
                                    {
                                        type = DataSourceChangeType.Insert,
                                        index = v2 + m.index,
                                        keys = table.clone(m.keys),
                                    }
                                )
                            elseif m.type == DataSourceChangeType.Remove then
                                v1 = #m.keys

                                for i5 = 1, v1 do
                                    table.remove(v4, m.index)
                                end

                                table.insert(
                                    v5,
                                    {
                                        type = DataSourceChangeType.Remove,
                                        index = v2 + m.index,
                                        keys = table.clone(m.keys),
                                    }
                                )
                            elseif m.type == DataSourceChangeType.Update then
                                table.insert(
                                    v5,
                                    {
                                        type = DataSourceChangeType.Update,
                                        keys = table.clone(m.keys),
                                    }
                                )
                            elseif m.type == DataSourceChangeType.Move then
                                v1 = table.remove(v4, m.fromIndex)
                                table.insert(v4, m.toIndex, v1)

                                table.insert(
                                    v5,
                                    {
                                        type = DataSourceChangeType.Move,
                                        fromIndex = v2 + m.fromIndex,
                                        toIndex = v2 + m.toIndex,
                                        key = m.key,
                                    }
                                )
                            elseif m.type == DataSourceChangeType.Reorder then
                                u61[n] = (table.clone(m.keys))
                                v4 = u61[n]

                                table.insert(
                                    v5,
                                    {
                                        type = DataSourceChangeType.Reorder,
                                        keys = collectAllKeys(),
                                    }
                                )
                            elseif m.type == DataSourceChangeType.Reset then
                                u61[n] = (table.clone(m.keys))
                                v4 = u61[n]

                                table.insert(
                                    v5,
                                    {
                                        type = DataSourceChangeType.Reset,
                                        keys = collectAllKeys(),
                                    }
                                )
                            end
                        end

                        KeyUtils.validateUnique(collectAllKeys(), "DataSource.concat")
                        a1({changes = v5, previousItemCount = v3, itemCount = #collectAllKeys()})
                    end))
                )
            end

            return function() -- Line: 136; upvalues: u15 (val)
                for i, j in u15 do
                    j()
                end
            end
        end
    )
    local v2 = {}

    for i = 1, (v1.getItemCount()) do
        v2[i] = (v1.getItemKey(i))
    end

    KeyUtils.validateUnique(v2, "DataSource.concat")

    return v1
end