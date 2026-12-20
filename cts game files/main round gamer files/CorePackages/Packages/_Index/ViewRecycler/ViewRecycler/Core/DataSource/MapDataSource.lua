-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecycler.ViewRecycler.Core.DataSource.MapDataSource
-- Decompile time: 4.72 ms

local ViewRecycler = script:FindFirstAncestor("ViewRecycler")
local DataSourceChangeType = require(ViewRecycler.Core.Enums.DataSourceChangeType)

require(ViewRecycler.Core.Types)

local createEvent = require(ViewRecycler.Internal.createEvent)
local readDenseRange = require(script.Parent.readDenseRange)

return function(a1, a2)
    -- Line: 17
    -- upvalues: createEvent (val), DataSourceChangeType (val), readDenseRange (val)
    -- types: a1: table, a2: function
    local u2 = {}
    local u4 = createEvent()
    local u5 = 0
    local u6 = nil

    local function getItem(a1_2) -- Line: 29; upvalues: a1 (val), u5 (ref), a2 (val), u2 (ref); types: a1_2: number
        local v1 = a1.getItem(a1_2)

        if u5 == 0 then
            return a2(v1, a1_2)
        end

        local v2 = a1.getItemKey(a1_2)
        local v3 = u2[v2]

        if v3 ~= nil and v3.input == v1 and v3.index == a1_2 then
            return v3.output
        end

        local v4 = a2(v1, a1_2)
        u2[v2] = {input = v1, index = a1_2, output = v4}

        return v4
    end

    local function connectChild()
        -- Line: 48
        -- upvalues: u6 (ref), a1 (val), DataSourceChangeType (upval), u2 (ref), u4 (val)
        u6 = a1.subscribe(function(a1) -- Line: 49; upvalues: DataSourceChangeType (upval), u2 (upval), u4 (upval)
            local v1 = nil
            local v2 = nil
            local v3 = a1

            for i, j in a1.changes, v1, v2 do
                if j.type == DataSourceChangeType.Reset then
                    u2 = {}
                    break
                end

                if j.type == DataSourceChangeType.Update then
                    for k, n in if j.type ~= DataSourceChangeType.Update then j.keys else j.keys do
                        u2[n] = nil
                    end
                elseif j.type == DataSourceChangeType.Remove then
                    for m, i5 in if j.type ~= DataSourceChangeType.Update then j.keys else j.keys do
                        u2[i5] = nil
                    end
                end
            end

            u4.fire({
                changes = v3.changes,
                previousItemCount = v3.previousItemCount,
                itemCount = v3.itemCount,
            })
        end)
    end

    return {
        getItemCount = a1.getItemCount,
        getItem = getItem,
        getItemKey = a1.getItemKey,
        getItems = function(a1_2, a2) -- Line: 98; upvalues: readDenseRange (upval), a1 (val), getItem (val)
            return readDenseRange(a1.getItemCount(), getItem, a1_2, a2)
        end,
        subscribe = function(a1_2)
            -- Line: 71
            -- upvalues: u5 (ref), u2 (ref), u6 (ref), a1 (val), DataSourceChangeType (upval), u4 (val)
            -- types: a1_2: function
            if u5 == 0 then
                u2 = {}
                u6 = a1.subscribe(function(a1)
                    -- Line: 49
                    -- upvalues: DataSourceChangeType (upval), u2 (upval), u4 (upval)
                    local v1 = nil
                    local v2 = nil
                    local v3 = a1

                    for i, j in a1.changes, v1, v2 do
                        if j.type == DataSourceChangeType.Reset then
                            u2 = {}
                            break
                        end

                        if j.type == DataSourceChangeType.Update then
                            for k, n in if j.type ~= DataSourceChangeType.Update then
                                j.keys
                            else
                                j.keys do
                                u2[n] = nil
                            end
                        elseif j.type == DataSourceChangeType.Remove then
                            for m, i5 in if j.type ~= DataSourceChangeType.Update then
                                j.keys
                            else
                                j.keys do
                                u2[i5] = nil
                            end
                        end
                    end

                    u4.fire({
                        changes = v3.changes,
                        previousItemCount = v3.previousItemCount,
                        itemCount = v3.itemCount,
                    })
                end)
            end

            u5 = u5 + 1
            local u13 = u4.connect(a1_2)
            local u14 = true

            return function() -- Line: 79; upvalues: u14 (ref), u13 (val), u5 (upval), u6 (upval), u2 (upval)
                if not u14 then
                    return
                end

                u14 = false
                u13()

                u5 = u5 - 1

                if u5 == 0 and u6 ~= nil then
                    u6()

                    u6 = nil
                    u2 = {}
                end
            end
        end,
    }
end