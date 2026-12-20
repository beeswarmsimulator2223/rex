-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceUIKit.AvatarExperienceUIKit.RecycledFeed.useRecycledFeedViewModel
-- Decompile time: 11.00 ms

local Parent = script:FindFirstAncestor("AvatarExperienceUIKit").Parent
local React = require(Parent.React)
local ViewRecycler = require(Parent.ViewRecycler)

require(script.Parent.RecycledFeedTypes)

local RecycledFeedRow = require(script.Parent.RecycledFeedRow)
require(script.Parent.RecycledFeedRowContext)

local useInitialScrollOffset = require(script.Parent.useInitialScrollOffset)
local useRecycledFeedHandle = require(script.Parent.useRecycledFeedHandle)
local u37 = {readiness = ViewRecycler.RecyclableViewReadiness.ReadyOnCommit}
local u40 = {}

function u40.recordMeasurementAndShouldUpdateEstimates(a1) -- Line: 26; types: a1: number
    return false
end

local function getItemKey(a1) -- Line: 71
    return a1.key
end

local u43 = {}

local function getItemType(a1) -- Line: 77; upvalues: u43 (val), ViewRecycler (val), RecycledFeedRow (val), u37 (val)
    local v1 = u43[a1.kind]

    if v1 == nil then
        v1 = ViewRecycler.createRecyclableView(RecycledFeedRow, u37)
        u43[a1.kind] = v1
    end

    return v1
end

local function buildRows(a1, a2) -- Line: 89; types: a1: table, a2: table?
    local v1, v2
    local v3 = table.create(#a1)
    local v4 = {}
    local v5 = {}
    local v6 = {}
    local v7 = a2 ~= nil
    local v8 = nil
    local v9 = nil
    local v10 = a2

    for i, j in a1, v8, v9 do
        if v5[j.key] == nil then
            v1 = if not v10 then nil else v10.rowItemsByKey[j.key]
            table.insert(
                v3,
                if v1 == nil or v1.kind ~= j.kind then
                    table.freeze({key = j.key, kind = j.kind})
                else
                    v1
            )

            if v7 and v10.rowItems[#v3] ~= v2 then
                v7 = false
            end

            v4[j.key] = v2
            v5[j.key] = j
        else
            table.insert(v6, j.key)
        end
    end

    if v7 and #v10.rowItems ~= #v3 then
        v7 = false
    end

    return {
        rowItems = if not v7 then v3 else v10.rowItems,
        rowItemsByKey = v4,
        itemsByKey = v5,
        duplicateKeys = v6,
    }
end

local function reportMeasurements(a1, a2) -- Line: 122; types: a2: function
    local v1 = table.clone(a1)

    function v1.updateItemMeasurement(a1_2) -- Line: 124; upvalues: a1 (val), a2 (val)
        local v1 = a1.updateItemMeasurement(a1_2)

        if v1.accepted then
            a2(a1_2)
        end

        return v1
    end

    return v1
end

return function(a1)
    -- Line: 134
    -- upvalues: React (val), buildRows (val), useInitialScrollOffset (val), ViewRecycler (val), u40 (val)
    -- upvalues: getItemKey (val), useRecycledFeedHandle (val), getItemType (val)
    local u175
    local u4 = React.useRef(true)

    React.useEffect(
        function() -- Line: 136; upvalues: u4 (val)
            return function() -- Line: 137; upvalues: u4 (upval)
                u4.current = false
            end
        end,
        {}
    )

    local u13 = React.useRef(nil)
    local useMemo = React.useMemo
    local v1 = {a1.items}
    local u19 = useMemo(
        function() -- Line: 143; upvalues: buildRows (upval), a1 (val), u13 (val)
            return (buildRows(a1.items, u13.current))
        end,
        v1
    )
    local v2 = {u19}

    React.useLayoutEffect(
        function() -- Line: 146; upvalues: u13 (val), u19 (val)
            u13.current = u19
        end,
        v2
    )

    local useEffect_2 = React.useEffect
    v2 = {u19.duplicateKeys}

    useEffect_2(
        function() -- Line: 149; upvalues: u19 (val)
            for i, j in u19.duplicateKeys do
                warn((("RecycledFeed: dropped an item with duplicate key \"%*\""):format(j)))
            end
        end,
        v2
    )

    local rowItems = u19.rowItems
    local u36 = React.useRef(nil)
    v2 = useInitialScrollOffset(a1.initialScrollOffset, rowItems, u36)
    local onRowMeasured = v2.onRowMeasured
    local v3, u47 = React.useState(false)
    local u51 = React.useRef(false)
    local v4 = {onRowMeasured}
    local u57 = React.useCallback(
        function(a1) -- Line: 162; upvalues: u51 (val), u4 (val), u47 (val), onRowMeasured (val)
            if not u51.current and 0 < a1.length then
                u51.current = true
                task.defer(function() -- Line: 165; upvalues: u4 (upval), u47 (upval)
                    if u4.current then
                        u47(true)
                    end
                end)
            end

            onRowMeasured(a1.itemKey)
        end,
        v4
    )
    local u61 = React.useRef(nil)
    local current = if a1.estimatedRowLength == nil then
        u61.current
    else
        math.max(1, (math.round(a1.estimatedRowLength)))
    local v5 = {current}

    React.useLayoutEffect(
        function() -- Line: 179; upvalues: u61 (val), current (val)
            u61.current = current
        end,
        v5
    )

    local u81 = a1.propagateEstimates ~= false
    local v6 = {current, u81, u57}
    local u93 = React.useMemo(
        function() -- Line: 184; upvalues: current (val), ViewRecycler (upval), u81 (val), u40 (upval), u57 (val)
            if current == nil then
                return nil
            end

            local u13 = ViewRecycler.Layout.measured({estimatedItemLength = current, estimationPolicy = if not u81 then u40 else nil})
            local u14 = u57
            local v1 = table.clone(u13)

            function v1.updateItemMeasurement(a1) -- Line: 124; upvalues: u13 (val), u14 (val)
                local v1 = u13.updateItemMeasurement(a1)

                if v1.accepted then
                    u14(a1)
                end

                return v1
            end

            return v1
        end,
        v6
    )
    local v7 = {u93}

    React.useEffect(
        function() -- Line: 196; upvalues: u93 (val)
            return function() -- Line: 197; upvalues: u93 (upval)
                if u93 then
                    u93.destroy()
                end
            end
        end,
        v7
    )

    local u103 = React.useRef(nil)
    local v8 = {u93}

    React.useLayoutEffect(
        function() -- Line: 206; upvalues: u103 (val), u36 (val)
            local current = u103.current
            u103.current = nil
            local current_2 = u36.current

            if current ~= nil and current_2 ~= nil then
                current_2.restoreScrollAnchorSnapshot(current)
            end

            return function() -- Line: 213; upvalues: u36 (upval), u103 (upval)
                local current = u36.current
                u103.current = if not current then nil else current.captureScrollAnchorSnapshot()
            end
        end,
        v8
    )

    v8 = {rowItems}
    v6 = React.useMemo(
        function() -- Line: 219; upvalues: rowItems (val), getItemKey (upval)
            return {items = rowItems, getItemKey = getItemKey}
        end,
        v8
    )
    v7 = useRecycledFeedHandle(u36, a1.feedRef, a1.scrollingFrameRef)
    local u129 = React.useRef(false)
    local requestImpressionsSignal = a1.requestImpressionsSignal
    local u134 = React.useRef(false)
    local v9 = {requestImpressionsSignal}
    local u142 = React.useCallback(
        function() -- Line: 234; upvalues: requestImpressionsSignal (val), u134 (val), u4 (val), u129 (val)
            if requestImpressionsSignal ~= nil and not u134.current then
                u134.current = true
                task.defer(function()
                    -- Line: 239
                    -- upvalues: u134 (upval), u4 (upval), u129 (upval), requestImpressionsSignal (upval)
                    u134.current = false

                    if u4.current and u129.current then
                        requestImpressionsSignal:fire()
                    end
                end)
            end
        end,
        v9
    )
    local onVisibleRangeChanged = v2.onVisibleRangeChanged
    local v10 = {onVisibleRangeChanged, u142}
    v9 = React.useCallback(
        function(a1) -- Line: 248; upvalues: onVisibleRangeChanged (val), u142 (val)
            onVisibleRangeChanged(a1)
            u142()
        end,
        v10
    )
    local useMemo_4 = React.useMemo
    local v11 = {a1.endReachedThreshold}
    local v12 = useMemo_4(
        function() -- Line: 254; upvalues: a1 (val)
            if a1.endReachedThreshold ~= nil then
                return {viewportFraction = a1.endReachedThreshold}
            end

            return nil
        end,
        v11
    )
    v10 = a1.hideUntilMeasured ~= false

    if v3 then
        u175 = not v2.isRestoring

        if not u175 then
            u175 = #rowItems == 0
        end
    elseif v10 then
        u175 = #rowItems == 0
    else
        u175 = not v2.isRestoring

        if not u175 then
            u175 = #rowItems == 0
        end
    end

    local v13 = {u175}
    React.useLayoutEffect(
        function() -- Line: 260; upvalues: u129 (val), u175 (val)
            u129.current = u175
        end,
        v13
    )

    v13 = {u175, u142}
    React.useEffect(
        function() -- Line: 264; upvalues: u175 (val), u142 (val)
            if u175 then
                u142()
            end
        end,
        v13
    )

    local useMemo_5 = React.useMemo
    v13 = {a1.rowViews, u19.itemsByKey, a1.clearRemovedRows, u142}
    local v14 = useMemo_5(
        function() -- Line: 271; upvalues: a1 (val), u19 (val), u142 (val)
            return {
                rowViews = a1.rowViews,
                itemsByKey = u19.itemsByKey,
                clearRemovedRows = a1.clearRemovedRows == true,
                onRowCommitted = u142,
            }
        end,
        v13
    )
    local useMemo_6 = React.useMemo
    local v15 = {a1.scrollingFrameName, u175, a1.scrollingEnabled}
    local v16 = useMemo_6(
        function() -- Line: 287; upvalues: a1 (val), u175 (val)
            return {
                Selectable = false,
                ClipsDescendants = false,
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ScrollBarThickness = 0,
                Name = a1.scrollingFrameName,
                Visible = u175,
                ElasticBehavior = Enum.ElasticBehavior.Always,
                ScrollingEnabled = a1.scrollingEnabled,
            }
        end,
        v15
    )

    return {
        data = v6,
        layout = u93,
        itemType = getItemType,
        overscan = math.max(0, a1.overscan or 2),
        listRef = u36,
        scrollingFrameRef = v7,
        scrollingFrameProps = v16,
        onScrollOffsetChanged = a1.onScroll,
        onVisibleRangeChanged = v9,
        onEndReached = a1.onEndReached,
        endReachedThreshold = v12,
        tag = a1.tag,
        horizontalPadding = a1.horizontalPadding or 0,
        clipsDescendants = a1.clipsDescendants ~= false,
        rowContext = v14,
        Size = a1.Size,
        LayoutOrder = a1.LayoutOrder,
    }
end