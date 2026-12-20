-- Script path: game:GetService("CorePackages").Packages._Index.VirtualizedList.VirtualizedList.Lists.CellRenderMask
-- Decompile time: 5.61 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Object = LuauPolyfill.Object
local v1 = {}
local invariant = require(Parent_2.jsUtils.invariant)
local u14 = {}
u14.__index = u14

function u14.new(a1) -- Line: 36; upvalues: u14 (val), invariant (val); types: a1: number
    local v1 = setmetatable(
        {},
        u14
    )
    invariant(a1 >= 0, "CellRenderMask must contain a non-negative number os cells")

    v1._numCells = a1

    if a1 == 0 then
        v1._regions = {}
        return v1
    end

    v1._regions = {{first = 0, isSpacer = true, last = a1 - 1}}

    return v1
end

function u14.enumerateRegions(a1) -- Line: 47
    return a1._regions
end

function u14.addCells(a1, a2)
    -- Line: 50
    -- upvalues: invariant (val), Object (val), Array (val)
    -- types: a1: table, a2: table
    local v1
    local v2 = false

    if 0 <= a2.first then
        v2 = false

        if a2.first < a1._numCells then
            v2 = false

            if 0 <= a2.last then
                v2 = false

                if a2.last < a1._numCells then
                    v2 = a2.first <= a2.last
                end
            end
        end
    end

    invariant(v2, "CellRenderMask.addCells called with invalid cell range")

    v1, v2 = a1:_findRegion(a2.first)
    local v3, v4 = a1:_findRegion(a2.last)

    if v2 == v4 and not v1.isSpacer then
        return
    end

    local v5 = {}
    local v6 = {}
    local v7 = Object.assign(
        {},
        a2,
        {isSpacer = false}
    )

    if v1.first < v7.first then
        if not v1.isSpacer then
            v7.first = v1.first
        else
            table.insert(
                v5,
                {isSpacer = true, first = v1.first, last = v7.first - 1}
            )
        end
    end

    if v7.last < v3.last then
        if not v3.isSpacer then
            v7.last = v3.last
        else
            table.insert(
                v6,
                {isSpacer = true, first = v7.last + 1, last = v3.last}
            )
        end
    end

    local v8 = Array.concat(
        v5,
        {v7},
        v6
    )
    Array.splice(a1._regions, v2, v4 - v2 + 1, table.unpack(v8))
end

function u14.equals(a1, a2) -- Line: 95; upvalues: Array (val); types: a1: table, a2: table
    local v1 = false

    if a1._numCells == a2._numCells then
        v1 = false

        if #a1._regions == #a2._regions then
            v1 = Array.every(
                a1._regions,
                function(a1, a2_2) -- Line: 98; upvalues: a2 (val)
                    local v1 = false

                    if a1.first == a2._regions[a2_2].first then
                        v1 = false

                        if a1.last == a2._regions[a2_2].last then
                            v1 = a1.isSpacer == a2._regions[a2_2].isSpacer
                        end
                    end

                    return v1
                end
            )
        end
    end

    return v1
end

function u14:_findRegion(a2) -- Line: 105; upvalues: invariant (val); types: self: table, a2: number
    local v1, v2
    local v3 = 1
    local v4 = #self._regions
    local v5, v6 = self, a2

    while v3 <= v4 do
        v1 = math.floor((v3 + v4) / 2)
        v2 = v5._regions[v1]

        if v2.first <= v6 and v6 <= v2.last then
            return v2, v1
        end

        if v6 < v2.first then
            v4 = v1 - 1
        elseif v2.last < v6 then
            v3 = v1 + 1
        end
    end

    invariant(false, string.format("A region was not found containing cellIdx %s", (tostring(v6))))

    return nil, nil
end

v1.CellRenderMask = u14

return v1