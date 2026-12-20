-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ShareSheet.ShareSheet.Components.PeoplePicker.PeoplePickerList.PeoplePickerVirtualizedList
-- Decompile time: 9.74 ms

local ShareSheet = script:FindFirstAncestor("ShareSheet")
local Parent = ShareSheet.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local ViewRecycler = require(Parent.ViewRecycler)
local PeoplePickerListView = require(script.Parent.PeoplePickerListView)
local ShareSheetConstants = require(ShareSheet.ShareSheetConstants)
local usePeoplePickerListItemViewModel = require(script.Parent.usePeoplePickerListItemViewModel)

require(script.Parent.usePeoplePickerListViewModel)
require(ShareSheet.Components.PeoplePicker.usePeoplePickerPagination)

local useTokens = Foundation.Hooks.useTokens

local function PeoplePickerListItem(a1)
    -- Line: 42
    -- upvalues: usePeoplePickerListItemViewModel (val), React (val), PeoplePickerListView (val)
    return React.createElement(PeoplePickerListView.Item, (usePeoplePickerListItemViewModel(a1)))
end

local function getItemKey(a1) -- Line: 48; types: a1: table
    if a1.kind == "conversation" then
        return (("item--%*"):format(a1.item.id))
    end

    return (("skeleton--%*"):format(a1.index))
end

local u49 = ViewRecycler.createRecyclableView(function(a1)
    -- Line: 56
    -- upvalues: SignalsReact (val), React (val), PeoplePickerListItem (val)
    local u4 = SignalsReact.useSignalState(a1.itemSignal)
    local item = u4.item

    return React.createElement(
        PeoplePickerListItem,
        {
            description = item.description,
            isLoading = item.isLoading,
            isSelected = item.isSelected,
            primaryUserId = item.primaryUserId,
            secondUserId = item.secondUserId,
            title = item.displayName,
            onActivated = function() -- Line: 67; upvalues: u4 (val), item (val)
                u4.onConversationActivated(item.id)
            end,
            testId = ("share-sheet-people-picker-row--%*"):format(item.id),
        }
    )
end)
local u52 = ViewRecycler.createRecyclableView(function(a1)
    -- Line: 74
    -- upvalues: SignalsReact (val), React (val), PeoplePickerListItem (val)
    return React.createElement(
        PeoplePickerListItem,
        {
            description = "",
            isLoading = true,
            isSelected = false,
            primaryUserId = "",
            title = "",
            onActivated = function() -- Line: 83
            end,
            testId = ("share-sheet-people-picker-skeleton--%*"):format((SignalsReact.useSignalState(a1.itemSignal)).index),
        }
    )
end)

local function getItemType(a1) -- Line: 91; upvalues: u49 (val), u52 (val); types: a1: table
    if a1.kind == "conversation" then
        return u49
    end

    return u52
end

local function useMeasuredLayout(a1) -- Line: 95; upvalues: React (val), ViewRecycler (val); types: a1: number
    local v1 = {a1}
    local u6 = React.useMemo(
        function() -- Line: 96; upvalues: ViewRecycler (upval), a1 (val)
            return ViewRecycler.Layout.measured({estimatedItemLength = a1})
        end,
        v1
    )
    local v2 = {u6}

    React.useEffect(
        function() -- Line: 102; upvalues: u6 (val)
            return function() -- Line: 103; upvalues: u6 (upval)
                u6.destroy()
            end
        end,
        v2
    )

    return u6
end

return function(a1)
    -- Line: 111
    -- upvalues: useTokens (val), React (val), getItemKey (val), PeoplePickerListView (val), useMeasuredLayout (val)
    -- upvalues: ViewRecycler (val), getItemType (val), ShareSheetConstants (val)
    -- types: a1: table
    local v1 = useTokens()
    local useMemo = React.useMemo
    local v2 = {a1.items, a1.onConversationActivated, a1.skeletonCount}
    local u10 = useMemo(
        function() -- Line: 113; upvalues: a1 (val)
            local v1
            local v2 = #a1.items
            local v3 = table.create(v2 + a1.skeletonCount)

            for i, j in a1.items do
                v1 = {
                    kind = "conversation",
                    item = j,
                    onConversationActivated = a1.onConversationActivated,
                }
                v3[i] = v1
            end

            local skeletonCount = a1.skeletonCount

            for k = 1, skeletonCount do
                v3[v2 + k] = {kind = "skeleton", index = k}
            end

            return v3
        end,
        v2
    )
    local v3 = {u10}
    local v4 = React.useMemo(
        function() -- Line: 131; upvalues: u10 (val), getItemKey (upval)
            return {items = u10, getItemKey = getItemKey}
        end,
        v3
    )
    v3 = useMeasuredLayout((PeoplePickerListView.getItemLayoutMetrics(v1)).estimatedRowHeight)
    local u27 = React.useRef(nil)
    local u31 = React.useRef(a1.scrollResetQuery)
    local useEffect = React.useEffect
    local v5 = {a1.scrollResetQuery}

    useEffect(
        function() -- Line: 141; upvalues: u31 (val), a1 (val), u27 (val)
            if u31.current == a1.scrollResetQuery then
                return
            end

            u31.current = a1.scrollResetQuery
            local current = u27.current

            if current then
                current.scrollToOffset(0)
            end
        end,
        v5
    )

    return React.createElement(
        ViewRecycler.VirtualList,
        {
            data = v4,
            layout = v3,
            axis = ViewRecycler.Axis.Y,
            itemType = getItemType,
            overscan = math.max(0, ShareSheetConstants.FIntShareSheetPeoplePickerOverscanRows),
            endReachedThreshold = a1.paginationProps.endReachedThreshold,
            listRef = u27,
            onContentLengthChanged = a1.paginationProps.onContentLengthChanged,
            onEndReached = a1.paginationProps.onEndReached,
            onScrollOffsetChanged = a1.paginationProps.onScrollOffsetChanged,
            onViewportChanged = a1.paginationProps.onViewportChanged,
            scrollingFrameRef = a1.paginationProps.scrollingFrameRef,
            scrollingFrameProps = {
                Name = "ShareSheetPeoplePickerScrollingFrame",
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ScrollBarThickness = 0,
                Selectable = false,
            },
        }
    )
end