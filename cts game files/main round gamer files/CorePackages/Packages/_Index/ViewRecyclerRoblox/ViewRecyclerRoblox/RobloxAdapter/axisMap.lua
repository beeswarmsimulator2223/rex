-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecyclerRoblox.ViewRecyclerRoblox.RobloxAdapter.axisMap
-- Decompile time: 2.37 ms

local ViewRecyclerRoblox = script:FindFirstAncestor("ViewRecyclerRoblox")
local Axis = require(ViewRecyclerRoblox.Parent.ViewRecycler).Axis

return {
    mainOf = function(a1, a2) -- Line: 13; upvalues: Axis (val); types: a1: userdata
        if a2 == Axis.X then
            return a1.X
        end

        return a1.Y
    end,
    crossOf = function(a1, a2) -- Line: 17; upvalues: Axis (val); types: a1: userdata
        if a2 == Axis.X then
            return a1.Y
        end

        return a1.X
    end,
    positionFor = function(a1, a2, a3) -- Line: 23; upvalues: Axis (val); types: a3: number?
        local v1 = a1.crossAxisIndex or 1
        local v2 = a1.crossAxisCount or 1
        local v3 = (v1 - 1) / v2
        local v4 = (v1 - 1) * (a1.crossAxisSpacing or 0) / v2
        local v5 = a1.startOffset + (a3 or 0)

        if a2 == Axis.X then
            return (UDim2.new(0, v5, v3, v4))
        end

        return (UDim2.new(v3, v4, 0, v5))
    end,
    sizeFor = function(a1, a2, a3) -- Line: 38; upvalues: Axis (val); types: a3: boolean
        local v1 = a1.crossAxisCount or 1
        local v2 = 1 / v1
        local v3 = -(v1 - 1) * (a1.crossAxisSpacing or 0) / v1
        local length = if not a3 then a1.length else 0

        if a2 == Axis.X then
            return (UDim2.new(0, length, v2, v3))
        end

        return (UDim2.new(v2, v3, 0, length))
    end,
    canvasSizeFor = function(a1, a2) -- Line: 49; upvalues: Axis (val); types: a1: number
        if a2 == Axis.X then
            return (UDim2.fromOffset(a1, 0))
        end

        return (UDim2.fromOffset(0, a1))
    end,
}