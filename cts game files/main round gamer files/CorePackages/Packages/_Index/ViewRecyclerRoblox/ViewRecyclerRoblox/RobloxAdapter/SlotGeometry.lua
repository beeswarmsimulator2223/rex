-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecyclerRoblox.ViewRecyclerRoblox.RobloxAdapter.SlotGeometry
-- Decompile time: 1.95 ms

local ViewRecyclerRoblox = script:FindFirstAncestor("ViewRecyclerRoblox")
local Axis = (require(ViewRecyclerRoblox.Parent.ViewRecycler)).Axis
local axisMap = require(ViewRecyclerRoblox.RobloxAdapter.axisMap)
local u14 = {}

function u14.get(a1, a2, a3, a4) -- Line: 11; upvalues: u14 (val), axisMap (val); types: a3: boolean, a4: number?
    if a1 ~= nil then
        return (axisMap.positionFor(a1, a2, a4)), axisMap.sizeFor(a1, a2, a3)
    end

    if not a3 then
        return UDim2.new(), UDim2.new()
    end

    return UDim2.new(), u14.getHostSize(u14.getAutomaticSize(a2, true))
end

function u14.getAutomaticSize(a1, a2) -- Line: 26; upvalues: Axis (val); types: a2: boolean
    if not a2 then
        return Enum.AutomaticSize.None
    end

    if a1 == Axis.Y then
        return Enum.AutomaticSize.Y
    end

    return Enum.AutomaticSize.X
end

function u14.getHostSize(a1) -- Line: 33
    if a1 == Enum.AutomaticSize.None then
        return UDim2.fromScale(1, 1)
    end

    if a1 == Enum.AutomaticSize.X then
        return UDim2.fromScale(0, 1)
    end

    if a1 == Enum.AutomaticSize.Y then
        return UDim2.fromScale(1, 0)
    end

    return UDim2.new()
end

return u14