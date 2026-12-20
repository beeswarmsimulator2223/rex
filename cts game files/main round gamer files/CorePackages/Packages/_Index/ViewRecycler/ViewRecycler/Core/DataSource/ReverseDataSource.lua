-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecycler.ViewRecycler.Core.DataSource.ReverseDataSource
-- Decompile time: 4.72 ms

local ViewRecycler = script:FindFirstAncestor("ViewRecycler")
local DataSourceChangeType = require(ViewRecycler.Core.Enums.DataSourceChangeType)

require(ViewRecycler.Core.Types)

local TranslatedDataSource = require(script.Parent.TranslatedDataSource)

local function reversedKeys(a1) -- Line: 17; types: a1: table
    local v1 = table.create(#a1)

    for i, j in a1 do
        v1[#a1 - i + 1] = j
    end

    return v1
end

return function(a1) -- Line: 25; upvalues: TranslatedDataSource (val), DataSourceChangeType (val); types: a1: table
    return TranslatedDataSource(
        a1.getItemCount,
        function(a1_2) -- Line: 26; upvalues: a1 (val)
            return a1.getItem(a1.getItemCount() - a1_2 + 1)
        end,
        function(a1_2) -- Line: 28; upvalues: a1 (val)
            return a1.getItemKey(a1.getItemCount() - a1_2 + 1)
        end,
        function(a1_2) -- Line: 30; upvalues: a1 (val), DataSourceChangeType (upval)
            return a1.subscribe(function(a1) -- Line: 31; upvalues: DataSourceChangeType (upval), a1_2 (val)
                local keys, keys_2, keys_3, keys_4, v1, v2, v3
                local previousItemCount = a1.previousItemCount
                local v4 = {}
                local v5 = nil
                local v6 = nil
                local v7 = a1

                for i, j in a1.changes, v5, v6 do
                    if j.type == DataSourceChangeType.Insert then
                        v1 = {
                            type = DataSourceChangeType.Insert,
                            index = previousItemCount - j.index + 2,
                        }
                        keys = j.keys
                        v2 = table.create(#keys)

                        for i8, i9 in keys do
                            v2[#keys - i8 + 1] = i9
                        end

                        v1.keys = v2
                        table.insert(v4, v1)

                        previousItemCount = previousItemCount + #j.keys
                    elseif j.type == DataSourceChangeType.Remove then
                        v1 = {
                            type = DataSourceChangeType.Remove,
                            index = previousItemCount - j.index - #j.keys + 2,
                        }
                        keys_2 = j.keys
                        v2 = table.create(#keys_2)

                        for i6, i7 in keys_2 do
                            v2[#keys_2 - i6 + 1] = i7
                        end

                        v1.keys = v2
                        table.insert(v4, v1)

                        previousItemCount = previousItemCount - #j.keys
                    elseif j.type == DataSourceChangeType.Update then
                        table.insert(
                            v4,
                            {
                                type = DataSourceChangeType.Update,
                                keys = table.clone(j.keys),
                            }
                        )
                    elseif j.type == DataSourceChangeType.Move then
                        table.insert(
                            v4,
                            {
                                type = DataSourceChangeType.Move,
                                fromIndex = previousItemCount - j.fromIndex + 1,
                                toIndex = previousItemCount - j.toIndex + 1,
                                key = j.key,
                            }
                        )
                    elseif j.type == DataSourceChangeType.Reorder then
                        keys_3 = j.keys
                        v3 = table.create(#keys_3)

                        for m, i5 in keys_3 do
                            v3[#keys_3 - m + 1] = i5
                        end

                        table.insert(
                            v4,
                            {type = DataSourceChangeType.Reorder, keys = v3}
                        )
                    elseif j.type == DataSourceChangeType.Reset then
                        keys_4 = j.keys
                        v3 = table.create(#keys_4)

                        for k, n in keys_4 do
                            v3[#keys_4 - k + 1] = n
                        end

                        table.insert(
                            v4,
                            {type = DataSourceChangeType.Reset, keys = v3}
                        )

                        previousItemCount = #v3
                    end
                end

                a1_2({
                    changes = v4,
                    previousItemCount = v7.previousItemCount,
                    itemCount = v7.itemCount,
                })
            end)
        end
    )
end