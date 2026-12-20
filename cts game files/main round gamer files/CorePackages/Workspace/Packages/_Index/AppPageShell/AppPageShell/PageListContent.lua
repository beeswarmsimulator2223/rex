-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppPageShell.AppPageShell.PageListContent
-- Decompile time: 14.43 ms

local AppPageShell = script:FindFirstAncestor("AppPageShell")
local Parent = AppPageShell.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local ViewRecycler = require(Parent.ViewRecycler)
local Foundation = require(Parent.Foundation)
local useAnimateScrollViewToSelection = require(Parent.AppBlox).useAnimateScrollViewToSelection
local useLastInputMode = require(Parent.FocusNavigationUtils).useLastInputMode
local CollectionLayoutStoreProvider = require(Parent.CollectionViews).CollectionLayoutStoreProvider
local isSubjectToDesktopPolicies = require(Parent.SharedFlags).isSubjectToDesktopPolicies
local PageListItemView = require(AppPageShell.PageListItemView)

require(AppPageShell.PageTypes)
require(AppPageShell.createPageScrollStore)

local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local u49 = table.freeze({
    recordMeasurementAndShouldUpdateEstimates = function(a1) -- Line: 38; types: a1: number
        return false
    end,
})
local u50 = nil

local function getRecyclableRow()
    -- Line: 66
    -- upvalues: u50 (ref), ViewRecycler (val), React (val), PageListItemView (val)
    if u50 == nil then
        u50 = ViewRecycler.createRecyclableComponent(
            function(a1) -- Line: 68; upvalues: React (upval), PageListItemView (upval)
                return React.createElement(PageListItemView, a1)
            end,
            {readiness = "ReadyOnCommit", hideWhilePending = true}
        )
    end

    return u50
end

local function getItemKey(a1) -- Line: 78
    return a1.itemKey
end

local function SelectionScroll(a1) -- Line: 82; upvalues: useAnimateScrollViewToSelection (val); types: a1: table
    useAnimateScrollViewToSelection(a1.scrollingFrameRef, 0.4)
    return nil
end

local function createSpacerRender(a1) -- Line: 87; upvalues: React (val)
    return function() -- Line: 88; upvalues: React (upval), a1 (val)
        return React.createElement(
            "Frame",
            {BackgroundTransparency = 1, BorderSizePixel = 0, Size = a1}
        )
    end
end

return (React.memo(function(a1)
    -- Line: 123
    -- upvalues: SignalsReact (val), React (val), ViewRecycler (val), u49 (val), useLastInputMode (val), useTokens (val)
    -- upvalues: isSubjectToDesktopPolicies (val), SelectionScroll (val), View (val)
    -- upvalues: CollectionLayoutStoreProvider (val), getItemKey (val), getRecyclableRow (val)
    -- types: a1: table
    local scrollStore = a1.scrollStore
    local items = a1.items
    local tag = a1.tag
    local scrollingFrameRef = a1.scrollingFrameRef
    local u8 = SignalsReact.useSignalState(scrollStore.getScrollingFrame)
    local u10 = a1.contentTopPadding or 0
    local u12 = a1.contentBottomPadding or 0
    local chromeDisplacement = a1.chromeDisplacement
    local itemSpacing = a1.itemSpacing
    local v1, v2 = React.useState(nil)
    local u23 = React.useRef(nil)
    local u27 = React.useRef(1)
    local v3 = React.useCallback(
        function(a1) -- Line: 138; upvalues: u27 (val)
            u27.current = a1.firstIndex
        end,
        {}
    )
    local v4 = React.useRef(nil)

    if v4.current == nil then
        v4.current = ViewRecycler.Layout.measured({estimatedItemLength = 120, estimationPolicy = u49})
    end

    local current = v4.current
    local v5 = {current}

    React.useEffect(
        function() -- Line: 150; upvalues: current (val)
            return function() -- Line: 151; upvalues: current (upval)
                current.destroy()
            end
        end,
        v5
    )

    v5 = {chromeDisplacement, u10}
    local u60 = React.useMemo(
        function() -- Line: 156; upvalues: chromeDisplacement (val), u10 (val), React (upval)
            if chromeDisplacement ~= nil then
                local u5 = chromeDisplacement:map(function(a1)
                    -- Line: 158
                    -- upvalues: u10 (upval)
                    -- types: a1: number
                    return UDim2.new(1, 0, 0, u10 + a1)
                end)
                return function() -- Line: 88; upvalues: React (upval), u5 (val)
                    return React.createElement(
                        "Frame",
                        {BackgroundTransparency = 1, BorderSizePixel = 0, Size = u5}
                    )
                end
            end

            if not (u10 > 0) then
                return nil
            end

            local u14 = UDim2.new(1, 0, 0, u10)

            return function() -- Line: 88; upvalues: React (upval), u14 (val)
                return React.createElement(
                    "Frame",
                    {BackgroundTransparency = 1, BorderSizePixel = 0, Size = u14}
                )
            end
        end,
        v5
    )
    local v6 = {u12}
    local u67 = React.useMemo(
        function() -- Line: 168; upvalues: u12 (val), React (upval)
            if not (u12 > 0) then
                return nil
            end

            local u7 = UDim2.new(1, 0, 0, u12)

            return function() -- Line: 88; upvalues: React (upval), u7 (val)
                return React.createElement(
                    "Frame",
                    {BackgroundTransparency = 1, BorderSizePixel = 0, Size = u7}
                )
            end
        end,
        v6
    )
    local v7 = {items, tag, itemSpacing, u60, u67}
    v5 = React.useMemo(
        function() -- Line: 175; upvalues: items (val), u60 (val), tag (val), itemSpacing (val), u67 (val)
            local spacingBefore, v1
            local v2 = table.create(#items + 2)

            if u60 ~= nil then
                table.insert(
                    v2,
                    {itemKey = "__PageListContent.TopSpacer", render = u60}
                )
            end

            local v3 = nil
            local v4 = nil

            for i, j in items, v3, v4 do
                v1 = {itemKey = j.key, render = j.render, tag = tag}
                spacingBefore = j.spacingBefore or (if not (i > 1) then nil else itemSpacing)
                v1.paddingTop = spacingBefore
                v1.zIndex = j.zIndex

                table.insert(v2, v1)
            end

            if u67 ~= nil then
                table.insert(
                    v2,
                    {itemKey = "__PageListContent.BottomSpacer", render = u67}
                )
            end

            return v2
        end,
        v7
    )
    local v8 = {chromeDisplacement}

    React.useEffect(
        function() -- Line: 195; upvalues: chromeDisplacement (val), React (upval), u23 (val), u27 (val)
            if chromeDisplacement == nil then
                return nil
            end

            local u5 = chromeDisplacement:getValue()

            return (React.__subscribeToBinding(
                chromeDisplacement,
                function(a1) -- Line: 200; upvalues: u5 (ref), u23 (upval), u27 (upval); types: a1: number
                    local v1 = a1 - u5
                    u5 = a1
                    local current = u23.current

                    if v1 ~= 0 and current ~= nil and 1 < u27.current then
                        current.scrollBy(-v1)
                    end
                end
            ))
        end,
        v8
    )

    v8 = {scrollingFrameRef, scrollStore}
    v6 = React.useCallback(
        function(a1) -- Line: 210; upvalues: scrollingFrameRef (val), scrollStore (val); types: a1: userdata?
            scrollingFrameRef.current = a1
            scrollStore.setScrollingFrame(a1)
        end,
        v8
    )
    local v9 = {u8, scrollStore}

    React.useEffect(
        function() -- Line: 217; upvalues: u8 (val), scrollStore (val)
            if u8 == nil then
                return nil
            end

            local u2 = u8

            local function syncExtents() -- Line: 225; upvalues: scrollStore (upval), u2 (val)
                scrollStore.setExtentsFromScrollingFrame(u2)
            end

            scrollStore.setCanvasPositionFromScrollingFrame(u2)
            scrollStore.setExtentsFromScrollingFrame(u2)

            local u13 = {}
            local v1 = (u2:GetPropertyChangedSignal("CanvasPosition")):Connect(function()
                -- Line: 222
                -- upvalues: scrollStore (upval), u2 (val)
                scrollStore.setCanvasPositionFromScrollingFrame(u2)
            end)
            local v2 = (u2:GetPropertyChangedSignal("AbsoluteCanvasSize")):Connect(syncExtents)
            local PropertyChangedSignal_3 = u2:GetPropertyChangedSignal("AbsoluteWindowSize")
            u13[1] = v1
            u13[2] = v2
            u13[3] = PropertyChangedSignal_3:Connect(syncExtents)

            return function() -- Line: 235; upvalues: u13 (val)
                for i, j in u13 do
                    j:Disconnect()
                end
            end
        end,
        v9
    )

    local u109 = useLastInputMode() ~= "Cursor"
    local u111 = useTokens()
    local v10 = {u109, u111}
    v9 = React.useMemo(
        function() -- Line: 244; upvalues: u109 (val), isSubjectToDesktopPolicies (upval), u111 (val)
            return {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ClipsDescendants = true,
                Selectable = false,
                ScrollBarImageTransparency = 0,
                ScrollingEnabled = not u109,
                ScrollBarThickness = if not isSubjectToDesktopPolicies() then 0 else 4,
                ScrollBarImageColor3 = u111.Color.Shift.Shift_400.Color3,
                ElasticBehavior = Enum.ElasticBehavior.Always,
            }
        end,
        v10
    )
    local createElement = React.createElement
    local v11 = {BackgroundTransparency = 1, BorderSizePixel = 0, ClipsDescendants = true}
    local size = a1.size or UDim2.fromScale(1, 1)
    v11.Size = size
    v11.LayoutOrder = a1.layoutOrder
    v11.ZIndex = a1.zIndex
    local v12 = {
        SelectionScroll = if u8 == nil then
            nil
        else
            React.createElement(
                SelectionScroll,
                {scrollingFrameRef = scrollingFrameRef}
            ),
    }
    v12.FlexItem = if a1.flexMode == nil then
        nil
    else
        React.createElement(
            "UIFlexItem",
            {FlexMode = a1.flexMode}
        )
    v12.LayoutProbe = React.createElement(
        View,
        {tag = ("size-full-0 %*"):format(tag or ""), ref = v2}
    )
    local createElement_5 = React.createElement
    local v13 = {
        Sidecars = if a1.sidecarSlot == nil then
            nil
        else
            if u8 == nil then
                nil
            else
                React.createElement(React.Fragment, nil, a1.sidecarSlot),
    }
    v13.List = React.createElement(
        ViewRecycler.VirtualList,
        {
            axis = ViewRecycler.Axis.Y,
            data = {items = v5, getItemKey = getItemKey},
            itemType = getRecyclableRow(),
            layout = current,
            listRef = u23,
            onVisibleRangeChanged = v3,
            scrollingFrameRef = v6,
            scrollingFrameProps = v9,
        }
    )
    v12.Layout = createElement_5(
        CollectionLayoutStoreProvider,
        {container = v1},
        v13
    )

    return createElement("Frame", v11, v12)
end))