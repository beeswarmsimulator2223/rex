-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PeopleReactView.PeopleReactView.Components.Common.VirtualizedItem
-- Decompile time: 5.46 ms

local Parent = script:FindFirstAncestor("PeopleReactView").Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local View = (require(Parent.Foundation)).View

return React.memo(function(a1) -- Line: 24; upvalues: React (val), Signals (val), View (val); types: a1: table
    local u4, u5 = React.useState(-1)
    local v1 = React.useMemo(
        function() -- Line: 27; upvalues: React (upval), a1 (val)
            return React.joinBindings({itemWidth = a1.itemWidth, itemHeight = a1.itemHeight}):map(function(a1)
                -- Line: 28
                return UDim2.fromOffset(a1.itemWidth, a1.itemHeight)
            end)
        end,
        {}
    )
    local u17 = React.joinBindings({
        numColumns = a1.numColumns,
        itemWidth = a1.itemWidth,
        itemHeight = a1.itemHeight,
    })
    local useMemo_2 = React.useMemo
    local v2 = {u4, a1.gapSize}
    local v3 = useMemo_2(
        function() -- Line: 41; upvalues: u17 (val), u4 (val), a1 (val)
            return u17:map(function(a1_2) -- Line: 42; upvalues: u4 (upval), a1 (upval); types: a1_2: table
                return UDim2.fromOffset((u4 - 1) % a1_2.numColumns * (a1_2.itemWidth + a1.gapSize), (math.floor((u4 - 1) / a1_2.numColumns)) * (a1_2.itemHeight + a1.gapSize))
            end)
        end,
        v2
    )
    local useEffect = React.useEffect
    local v4 = {a1.relativeIndex, a1.getMinVirtualizedIndex, a1.getMaxVirtualizedIndex}

    useEffect(
        function() -- Line: 50; upvalues: Signals (upval), a1 (val), u5 (val)
            local u3 = Signals.createEffect(function(a1_2) -- Line: 53; upvalues: a1 (upval), u5 (upval)
                local v1 = a1.getMinVirtualizedIndex(a1_2)
                local v2 = a1.getMaxVirtualizedIndex(a1_2) - v1 + 1
                local v3 = (v1 - 1) % v2 + 1
                local v4 = v1 + (a1.relativeIndex - v3) % v2

                u5(v4)
            end)
            return function() -- Line: 62; upvalues: u3 (val)
                u3()
            end
        end,
        v4
    )

    return React.createElement(
        View,
        {Size = v1, Position = v3, ZIndex = if u4 ~= 1 then 1 else 2},
        {Item = a1.getElement(u4)}
    )
end)