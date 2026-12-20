-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecycler.ViewRecycler.Core.Virtualizer.DataPrefetchController
-- Decompile time: 6.00 ms

local ViewRecycler = script:FindFirstAncestor("ViewRecycler")
local DataPrefetch = require(ViewRecycler.Core.DataPrefetch)

require(ViewRecycler.Core.Virtualizer.ItemSequence)

local Types = require(ViewRecycler.Core.Types)
local u20 = table.freeze({})
local u23 = table.freeze({startItems = 0, endItems = 0})

local function sameRange(a1, a2) -- Line: 28
    local v1 = false

    if a1.firstIndex == a2.firstIndex then
        v1 = a1.lastIndex == a2.lastIndex
    end

    return v1
end

local function sameOptions(a1, a2) -- Line: 32
    local v1 = false

    if a1.startItems == a2.startItems then
        v1 = a1.endItems == a2.endItems
    end

    return v1
end

return function(a1) -- Line: 36; upvalues: DataPrefetch (val), Types (val), u23 (val), u20 (val)
    local u1 = false
    local u2 = nil
    local u6 = DataPrefetch.resolve(a1)
    local u7 = {}

    local function createRequest(a1, a2) -- Line: 42; upvalues: u7 (val), u1 (ref)
        local u2 = {}
        u2.range = table.freeze(a2)
        u7[a1] = u2

        return table.freeze({
            edge = a1,
            range = u2.range,
            isCurrent = function() -- Line: 50; upvalues: u1 (upval), u7 (upval), a1 (val), u2 (val)
                return not u1 and u7[a1] == u2
            end,
        })
    end

    local function desiredRange(a1, a2, a3, a4)
        -- Line: 56
        -- upvalues: DataPrefetch (upval), Types (upval)
        -- types: a2: number
        local v1
        local startItems = if a1 ~= DataPrefetch.Edge.Start then
            a4.endItems
        else
            a4.startItems

        if startItems == 0 then
            return nil
        end

        if a1 ~= DataPrefetch.Edge.Start then
            v1 = {firstIndex = a3.lastIndex + 1}
            v1.lastIndex = math.min(a2, a3.lastIndex + startItems)
        else
            v1 = {
                firstIndex = math.max(1, a3.firstIndex - startItems),
                lastIndex = a3.firstIndex - 1,
            }
        end

        if Types.isIndexRangeEmpty(v1) then
            return nil
        end

        return v1
    end

    local function reconcileEdge(a1, a2, a3) -- Line: 78; upvalues: u7 (val), createRequest (val); types: a3: table?
        local v1 = u7[a1]

        if a2 == nil then
            u7[a1] = nil
            return a3
        end

        if v1 == nil then
            a3 = a3 or {}
            table.insert(a3, (createRequest(a1, a2)))
        else
            local range = v1.range
            local v2 = false

            if range.firstIndex == a2.firstIndex then
                v2 = range.lastIndex == a2.lastIndex
            end

            if not v2 then
                a3 = a3 or {}
                table.insert(a3, (createRequest(a1, a2)))
            end
        end

        return a3
    end

    return {
        reconcile = function(a1)
            -- Line: 93
            -- upvalues: u1 (ref), u2 (ref), u6 (ref), u23 (upval), u7 (val), u20 (upval), DataPrefetch (upval)
            -- upvalues: Types (upval), desiredRange (val), reconcileEdge (val)
            -- types: a1: table
            local v1, v2, v3
            assert(not u1, "DataPrefetchController: cannot reconcile after destroy")

            local options = a1.options
            local v4 = options ~= nil and options.startItems or 0
            local v5 = options ~= nil and options.endItems or 0

            if v4 == 0 and v5 == 0 then
                if u2 ~= a1.itemSequence then
                    table.clear(u7)
                else
                    local v6 = u6
                    v2 = u23
                    v1 = false

                    if v6.startItems == v2.startItems then
                        v1 = v6.endItems == v2.endItems
                    end

                    if not v1 then
                        table.clear(u7)
                    end
                end

                u2 = a1.itemSequence
                u6 = u23

                return u20
            end

            v1 = DataPrefetch.resolve(a1.options)
            local mountedRange = a1.mountedRange
            v2 = if not Types.isIndexRangeEmpty(mountedRange) then
                a1.itemSequence.getItemCount()
            else
                0
            local v7 = nil
            local v8 = nil

            if not Types.isIndexRangeEmpty(mountedRange) then
                v7 = desiredRange(DataPrefetch.Edge.Start, v2, mountedRange, v1)
                v8 = desiredRange(DataPrefetch.Edge.End, v2, mountedRange, v1)
            end

            if u2 ~= a1.itemSequence then
                table.clear(u7)
            else
                local v9 = u6
                v3 = false

                if v9.startItems == v1.startItems then
                    v3 = v9.endItems == v1.endItems
                end

                if not v3 then
                    table.clear(u7)
                end
            end

            u2 = a1.itemSequence
            u6 = v1
            v3 = reconcileEdge(DataPrefetch.Edge.Start, v7, nil)

            return reconcileEdge(DataPrefetch.Edge.End, v8, v3) or u20
        end,
        destroy = function() -- Line: 130; upvalues: u1 (ref), u7 (val)
            if u1 then
                return
            end

            u1 = true
            table.clear(u7)
        end,
    }
end