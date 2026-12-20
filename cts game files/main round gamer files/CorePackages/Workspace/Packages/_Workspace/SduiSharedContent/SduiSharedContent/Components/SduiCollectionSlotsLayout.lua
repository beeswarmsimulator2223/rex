-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.SduiCollectionSlotsLayout
-- Decompile time: 26.15 ms

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)

require(Parent.AppCommonLib)

local View = require(Parent.Foundation).View
local CollectionViews = require(Parent.CollectionViews)
local CollectionItemSize = CollectionViews.CollectionViewTypes.CollectionItemSize
local CollectionLayoutStoreContext = CollectionViews.CollectionLayoutStoreContext
local createColumnSpanCollectionLayoutStore = CollectionViews.createColumnSpanCollectionLayoutStore
local getMainCollectionLayoutStore = CollectionViews.getMainCollectionLayoutStore
local useCollectionLayout = CollectionViews.useCollectionLayout

require(Parent.SduiCoreSystem)

local getCollectionSlotsLayout = require(script.Parent.getCollectionSlotsLayout)

local function LayoutSlot(a1)
    -- Line: 81
    -- upvalues: React (val), Signals (val), createColumnSpanCollectionLayoutStore (val), View (val)
    -- upvalues: CollectionLayoutStoreContext (val)
    -- types: a1: table
    local u5, u6 = React.useMemo(
        function() -- Line: 82; upvalues: Signals (upval)
            return Signals.createSignal(0)
        end,
        {}
    )
    local v1, u11 = React.useBinding(0)
    local v2 = {u6}
    local v3 = React.useCallback(
        function(a1) -- Line: 86; upvalues: u6 (val), u11 (val); types: a1: userdata
            u6(a1.AbsoluteSize.X)
            u11(a1.AbsoluteSize.Y)
        end,
        v2
    )
    local getColumnFraction = a1.getColumnFraction
    local useMemo_2 = React.useMemo
    local v4 = {a1.parentStore, getColumnFraction, u5}
    v2 = useMemo_2(
        function()
            -- Line: 92
            -- upvalues: getColumnFraction (val), createColumnSpanCollectionLayoutStore (upval), a1 (val), u5 (val)
            if getColumnFraction then
                return createColumnSpanCollectionLayoutStore(a1.parentStore, getColumnFraction, u5)
            end

            return a1.parentStore
        end,
        v4
    )
    local name = a1.name
    local verticalOverflow = a1.verticalOverflow

    local function getSlotLayout(a1) -- Line: 101; upvalues: name (val)
        return a1[name]
    end

    local v5 = React.createElement(
        View,
        {
            Position = a1.layoutBinding:map(function(a1) -- Line: 106; upvalues: name (val), verticalOverflow (val)
                local position = a1[name].position

                if verticalOverflow then
                    return position + UDim2.fromOffset(0, verticalOverflow)
                end

                return position
            end),
            Size = a1.layoutBinding:map(function(a1) -- Line: 110; upvalues: name (val)
                return a1[name].size
            end),
            tag = a1.tag,
            onAbsoluteSizeChanged = v3,
            testId = ("--sdui-collection-slots-layout-%*"):format(name),
        },
        {
            Provider = React.createElement(
                CollectionLayoutStoreContext.Provider,
                {value = v2},
                a1.children
            ),
        }
    )

    if verticalOverflow then
        return React.createElement(
            View,
            {
                tag = "col auto-y",
                Position = a1.layoutBinding:map(function(a1) -- Line: 124; upvalues: name (val)
                    return a1[name].clipPosition
                end),
                Size = a1.layoutBinding:map(function(a1) -- Line: 127; upvalues: name (val)
                    return UDim2.fromScale(a1[name].clipSize.X.Scale, 0)
                end),
                testId = ("--sdui-collection-slots-layout-%*-overflow"):format(name),
            },
            {
                Box = React.createElement(
                    View,
                    {
                        Size = v1:map(function(a1) -- Line: 134; types: a1: number
                            return UDim2.new(1, 0, 0, a1)
                        end),
                    },
                    {
                        Clip = React.createElement(
                            View,
                            {
                                Position = UDim2.fromOffset(0, -verticalOverflow),
                                Size = v1:map(function(a1)
                                    -- Line: 140
                                    -- upvalues: verticalOverflow (val)
                                    -- types: a1: number
                                    return UDim2.new(1, 0, 0, a1 + 2 * verticalOverflow)
                                end),
                                tag = a1.overflowClipTag,
                                testId = ("--sdui-collection-slots-layout-%*-clip"):format(name),
                            },
                            {Slot = v5}
                        ),
                    }
                ),
            }
        )
    end

    return React.createElement(
        View,
        {
            Position = a1.layoutBinding:map(function(a1) -- Line: 153; upvalues: name (val)
                return a1[name].clipPosition
            end),
            Size = a1.layoutBinding:map(function(a1) -- Line: 156; upvalues: name (val)
                return a1[name].clipSize
            end),
            tag = a1.clipTag,
            testId = ("--sdui-collection-slots-layout-%*-clip"):format(name),
        },
        {Slot = v5}
    )
end

local function cloneSlotElement(a1, a2) -- Line: 166; upvalues: React (val); types: a2: table
    if a1 then
        return (React.cloneElement(
            a1,
            {extraLocalProps = a2}
        ))
    end

    return nil
end

return React.memo(function(a1)
    -- Line: 170
    -- upvalues: React (val), CollectionItemSize (val), CollectionLayoutStoreContext (val)
    -- upvalues: getMainCollectionLayoutStore (val), useCollectionLayout (val), getCollectionSlotsLayout (val)
    -- upvalues: View (val), LayoutSlot (val)
    -- types: a1: table
    local u125
    local v1, u5 = React.useBinding(Vector2.zero)
    local v2 = React.useCallback(
        function(a1) -- Line: 172; upvalues: u5 (val); types: a1: userdata
            u5(a1.AbsoluteSize)
        end,
        {}
    )
    local v3 = React.useCallback(
        function(a1) -- Line: 175; upvalues: u5 (val); types: a1: userdata?
            if a1 then
                u5(a1.AbsoluteSize)
            end
        end,
        {}
    )
    local leadingCollectionItemSize = if not a1.leadingCollectionItemSize then
        CollectionItemSize.Small
    else
        if not CollectionItemSize[a1.leadingCollectionItemSize] then
            CollectionItemSize.Small
        else
            a1.leadingCollectionItemSize
    local trailingCollectionItemSize = if not a1.trailingCollectionItemSize then
        CollectionItemSize.Small
    else
        if not CollectionItemSize[a1.trailingCollectionItemSize] then
            CollectionItemSize.Small
        else
            a1.trailingCollectionItemSize
    local u38 = React.useContext(CollectionLayoutStoreContext)

    if not u38 then
        u38 = getMainCollectionLayoutStore(false)
    end

    local v4 = useCollectionLayout(leadingCollectionItemSize)
    local v5 = useCollectionLayout(trailingCollectionItemSize)
    local itemsPerRow = v4.itemsPerRow
    local itemsPerRow_2 = v5.itemsPerRow
    local gutter = v4.gutter
    local u55 = v4.carouselPeek or 0
    local margin = v4.margin
    local v6 = a1.leading ~= nil
    local v7 = a1.trailing ~= nil
    local u74 = if not v6 then 0 else math.floor(a1.leadingColumns or 0)
    local u82 = if not v7 then 0 else math.floor(a1.trailingColumns or 0)
    local v8 = u74 / itemsPerRow + u82 / itemsPerRow_2
    local v9 = 1 / math.max(itemsPerRow, itemsPerRow_2)

    if not v6 then
        u125 = v7

        if u125 then
            if v6 then
                u125 = false

                if u74 >= 1 then
                    if not v7 then
                        u125 = v8 <= 1 - v9 + 1e-06
                    else
                        u125 = false

                        if u82 >= 1 then
                            u125 = v8 <= 1 - v9 + 1e-06
                        end
                    end
                end
            elseif not v7 then
                u125 = v8 <= 1 - v9 + 1e-06
            else
                u125 = false

                if u82 >= 1 then
                    u125 = v8 <= 1 - v9 + 1e-06
                end
            end
        end
    elseif v6 then
        u125 = false

        if u74 >= 1 then
            if not v7 then
                u125 = v8 <= 1 - v9 + 1e-06
            else
                u125 = false

                if u82 >= 1 then
                    u125 = v8 <= 1 - v9 + 1e-06
                end
            end
        end
    elseif not v7 then
        u125 = v8 <= 1 - v9 + 1e-06
    else
        u125 = false

        if u82 >= 1 then
            u125 = v8 <= 1 - v9 + 1e-06
        end
    end

    local v10 = v1:map(function(a1_2)
        -- Line: 210
        -- upvalues: getCollectionSlotsLayout (upval), u125 (val), u74 (val), itemsPerRow (val), u82 (val)
        -- upvalues: itemsPerRow_2 (val), gutter (val), u55 (val), margin (val), a1 (val)
        -- types: a1_2: userdata
        return getCollectionSlotsLayout(
            a1_2.X,
            {
                sideMargin = 0,
                fractionalItemAmount = 0,
                leadingColumns = if not u125 then 0 else u74,
                leadingNumColumns = itemsPerRow,
                trailingColumns = if not u125 then 0 else u82,
                trailingNumColumns = itemsPerRow_2,
                columnGap = gutter,
                carouselPeek = u55,
                bleed = margin,
                hoverOverflow = if not a1.enableHoverOverflow then 0 else gutter / 2,
            }
        )
    end)
    local v11 = {u38, leadingCollectionItemSize, u74}
    local u210 = React.useCallback(
        function(a1) -- Line: 225; upvalues: u74 (val), u38 (val), leadingCollectionItemSize (val)
            return u74 / u38.getItemsPerRow[leadingCollectionItemSize](a1)
        end,
        v11
    )
    local v12 = {u38, trailingCollectionItemSize, u82}
    local u226 = React.useCallback(
        function(a1) -- Line: 228; upvalues: u82 (val), u38 (val), trailingCollectionItemSize (val)
            return u82 / u38.getItemsPerRow[trailingCollectionItemSize](a1)
        end,
        v12
    )
    local v13 = {u210, u226}
    v11 = React.useCallback(
        function(a1) -- Line: 231; upvalues: u210 (val), u226 (val)
            return 1 - u210(a1) - u226(a1)
        end,
        v13
    )
    local useMemo = React.useMemo
    local v14 = {
        a1.leading,
        a1.content,
        a1.trailing,
        u125,
        a1.scrollViewPositionChangedSignal,
        a1.verticalScrollingFrameRef,
        a1.startRow,
        a1.numUpdatesToDelayImpressions,
        a1.index,
        a1.selectionOrderBase,
        a1.pageSideMargin,
    }
    v12 = useMemo(
        function() -- Line: 236; upvalues: a1 (val), u125 (val), React (upval)
            local v1, v2

            local function getExtraLocalProps(a1_2)
                -- Line: 237
                -- upvalues: a1 (upval), u125 (upval)
                -- types: a1_2: number?
                return {
                    appCompositionEnabled = true,
                    scrollViewPositionChangedSignal = a1.scrollViewPositionChangedSignal,
                    verticalScrollingFrameRef = a1.verticalScrollingFrameRef,
                    startRow = a1.startRow,
                    numUpdatesToDelayImpressions = a1.numUpdatesToDelayImpressions,
                    index = a1.index,
                    selectionOrderBase = a1.selectionOrderBase,
                    sideMargin = a1_2,
                    pageSideMargin = if not u125 then a1.pageSideMargin else nil,
                    shouldUseFrameBoundsForImpressions = if not u125 then nil else true,
                    respectClipAncestors = if not u125 then nil else true,
                }
            end

            local v3 = {}

            if not u125 then
                v1 = nil
            else
                local leading = a1.leading
                v2 = getExtraLocalProps(0)
                v1 = if not leading then nil else React.cloneElement(
                    leading,
                    {extraLocalProps = v2}
                )
            end

            v3.leading = v1
            local content = a1.content
            v2 = getExtraLocalProps(nil)
            v3.content = if not content then
                nil
            else
                React.cloneElement(
                    content,
                    {extraLocalProps = v2}
                )

            if not u125 then
                v1 = nil
            else
                local trailing = a1.trailing
                v2 = getExtraLocalProps(0)
                v1 = if not trailing then
                    nil
                else
                    React.cloneElement(
                        trailing,
                        {extraLocalProps = v2}
                    )
            end

            v3.trailing = v1

            return v3
        end,
        v14
    )
    v13 = {}
    local createElement = React.createElement
    local v15 = {
        Leading = if not u125 or not (u74 > 0) then
            nil
        else
            React.createElement(
                LayoutSlot,
                {
                    name = "leading",
                    clipTag = "clip",
                    tag = "col align-y-center",
                    layoutBinding = v10,
                    parentStore = u38,
                    getColumnFraction = u210,
                },
                {Item = v12.leading}
            ),
        Content = React.createElement(
            LayoutSlot,
            {
                name = "content",
                tag = "col auto-y",
                layoutBinding = v10,
                parentStore = u38,
                getColumnFraction = if not u125 then nil else v11,
                clipTag = if not u125 then "auto-y" else "auto-y clip",
                overflowClipTag = if not u125 then nil else "clip",
                verticalOverflow = if not a1.enableHoverOverflow then nil else 500,
            },
            {Item = v12.content}
        ),
    }
    v15.Trailing = if not u125 or not (u82 > 0) then
        nil
    else
        React.createElement(
            LayoutSlot,
            {
                name = "trailing",
                clipTag = "clip",
                tag = "col align-y-center",
                layoutBinding = v10,
                parentStore = u38,
                getColumnFraction = u226,
            },
            {Item = v12.trailing}
        )
    v13.Row = createElement(
        View,
        {tag = "size-full-0 auto-y", ref = v3, onAbsoluteSizeChanged = v2},
        v15
    )

    return React.createElement(
        View,
        {
            tag = "col size-full-0 auto-y",
            LayoutOrder = a1.layoutOrder,
            testId = a1.testId or "--sdui-collection-slots-layout",
        },
        v13
    )
end)