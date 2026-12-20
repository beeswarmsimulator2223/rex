-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PeopleReactView.PeopleReactView.Components.Common.VirtualizedGrid
-- Decompile time: 4.70 ms

local PeopleReactView = script:FindFirstAncestor("PeopleReactView")
local Parent = PeopleReactView.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local View = (require(Parent.Foundation)).View
local VirtualizedItem = require(script.Parent.VirtualizedItem)

require(PeopleReactView.Stores.GetScrollingFrameStore)

local GetVirtualizedGridStore = require(PeopleReactView.Stores.GetVirtualizedGridStore)

return React.memo(function(a1)
    -- Line: 33
    -- upvalues: SignalsReact (val), GetVirtualizedGridStore (val), React (val), Signals (val), VirtualizedItem (val)
    -- upvalues: View (val)
    -- types: a1: table
    local v1
    local u4 = SignalsReact.useSignalState(GetVirtualizedGridStore)
    local v2 = SignalsReact.useSignalState(u4.getNumVirtualizedItems)
    local u12 = React.useRef(nil)
    local u19 = React.joinBindings({
        itemWidth = a1.itemWidth,
        itemHeight = a1.itemHeight,
        numColumns = a1.numColumns,
    })
    local useMemo = React.useMemo
    local v3 = {a1.numItems, a1.gapSize}
    local v4 = useMemo(
        function() -- Line: 46; upvalues: u19 (val), a1 (val)
            return u19:map(function(a1_2) -- Line: 47; upvalues: a1 (upval); types: a1_2: table
                return UDim2.new(1, 0, 0, (math.ceil(a1.numItems / a1_2.numColumns)) * (a1_2.itemHeight + a1.gapSize) - a1.gapSize)
            end)
        end,
        v3
    )
    local useEffect = React.useEffect
    local v5 = {a1.onContainerWidthChanged, a1.scrollingFrameStore, a1.gapSize}

    useEffect(
        function() -- Line: 57; upvalues: a1 (val), u12 (val), u4 (val), Signals (upval)
            local u23 = nil
            local u34 = nil

            if a1.scrollingFrameStore and u12.current then
                local function handleCalculateVirtualizedGridLimits() -- Line: 63; upvalues: u4 (upval), a1 (upval)
                    u4.calculateVirtualizedGridLimits(a1.scrollingFrameStore.getCanvasPositionY(), a1.scrollingFrameStore.getAbsoluteSizeY(), a1.itemWidth:getValue(), a1.itemHeight:getValue(), a1.numColumns:getValue(), a1.gapSize)
                end

                if a1.onContainerWidthChanged then
                    a1.onContainerWidthChanged(u12.current.AbsoluteSize.X)
                end

                handleCalculateVirtualizedGridLimits()

                u23 = Signals.createEffect(function(a1_2)
                    -- Line: 80
                    -- upvalues: a1 (upval), handleCalculateVirtualizedGridLimits (val)
                    a1.scrollingFrameStore.getCanvasPositionY(a1_2)
                    a1.scrollingFrameStore.getAbsoluteSizeY(a1_2)
                    handleCalculateVirtualizedGridLimits()
                end)
                u34 = (u12.current:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
                    -- Line: 88
                    -- upvalues: a1 (upval), u12 (upval), handleCalculateVirtualizedGridLimits (val)
                    if a1.onContainerWidthChanged then
                        a1.onContainerWidthChanged(u12.current.AbsoluteSize.X)
                    end

                    handleCalculateVirtualizedGridLimits()
                end)
            end

            return function() -- Line: 97; upvalues: u23 (ref), u34 (ref)
                if u23 then
                    u23()
                end

                if u34 then
                    u34:Disconnect()
                end
            end
        end,
        v5
    )

    local v6 = {}

    for i = 1, (math.min(v2, a1.numItems)) do
        v1 = "VirtualizedItem_" .. i
        v6[v1] = (React.createElement(
            VirtualizedItem,
            {
                relativeIndex = i,
                getMinVirtualizedIndex = u4.getMinVirtualizedIndex,
                getMaxVirtualizedIndex = u4.getMaxVirtualizedIndex,
                itemWidth = a1.itemWidth,
                itemHeight = a1.itemHeight,
                numColumns = a1.numColumns,
                gapSize = a1.gapSize,
                getElement = a1.getElement,
            }
        ))
    end

    return React.createElement(
        View,
        {Size = v4, LayoutOrder = a1.layoutOrder, ref = u12},
        v6
    )
end)