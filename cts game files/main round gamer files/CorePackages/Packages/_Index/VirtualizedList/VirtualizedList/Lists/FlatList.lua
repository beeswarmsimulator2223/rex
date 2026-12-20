-- Script path: game:GetService("CorePackages").Packages._Index.VirtualizedList.VirtualizedList.Lists.FlatList
-- Decompile time: 14.99 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Object = LuauPolyfill.Object
local u9 = {OS = "roblox"}
local deepDiffer = require(Parent_2.Utilities.differ.deepDiffer)
local React = require(Parent.React)
local VirtualizedList = require(Parent_2.Lists.VirtualizedList)
local View = require(Parent_2.Components.View.View)
local StyleSheet = require(Parent_2.StyleSheet.StyleSheet)
local invariant = require(Parent_2.jsUtils.invariant)
local ScrollView = Parent_2.Components.ScrollView

require(ScrollView.ScrollView)
require(ScrollView.ScrollViewNativeComponent)
require(Parent_2.Lists.ViewabilityHelper)
require(Parent_2.Lists.VirtualizedList)

local keyExtractor = require(script.Parent.VirtualizeUtils).keyExtractor

local function removeClippedSubviewsOrDefault(a1) -- Line: 188; types: a1: boolean?
    if a1 ~= nil then
        return a1
    end

    return false
end

local function numColumnsOrDefault(a1) -- Line: 193; types: a1: number?
    if a1 ~= nil then
        return a1
    end

    return 1
end

local v1 = React.PureComponent:extend("FlatList")

function v1.init(a1, a2)
    -- Line: 382
    -- upvalues: keyExtractor (val), Array (val), invariant (val), React (val), View (val), StyleSheet (val)
    -- upvalues: Object (val)
    a1._virtualizedListPairs = {}

    function a1._captureRef(a1_2) -- Line: 384; upvalues: a1 (val)
        a1._listRef = a1_2
    end

    function a1._getItem(a1_2, a2) -- Line: 388; upvalues: a1 (val); types: a2: number
        local v1, v2
        local numColumns = a1.props.numColumns

        if not ((if numColumns == nil then 1 else numColumns) > 1) then
            return a1_2[a2]
        end

        local v3 = {}
        local v4, v5 = a2, a1_2

        for i = 1, v1 do
            v2 = v5[(v4 - 1) * v1 + i]

            if v2 ~= nil then
                table.insert(v3, v2)
            end
        end

        return v3
    end

    function a1._getItemCount(a1_2) -- Line: 404; upvalues: a1 (val)
        if a1_2 == nil then
            return 0
        end

        local numColumns = a1.props.numColumns
        local v1 = if numColumns == nil then 1 else numColumns

        if v1 > 1 then
            return (math.ceil(#a1_2 / v1))
        end

        return #a1_2
    end

    function a1._keyExtractor(a1_2, a2)
        -- Line: 414
        -- upvalues: a1 (val), keyExtractor (upval), Array (upval), invariant (upval)
        -- types: a2: number
        local numColumns = a1.props.numColumns
        local u6 = if numColumns == nil then 1 else numColumns
        local keyExtractor_2 = if a1.props.keyExtractor == nil then
            keyExtractor
        else
            a1.props.keyExtractor

        if not (u6 > 1) then
            return keyExtractor_2(a1_2, a2)
        end

        if Array.isArray(a1_2) then
            return Array.join(
                Array.map(
                    a1_2,
                    function(a1, a2_2) -- Line: 421; upvalues: keyExtractor_2 (val), a2 (val), u6 (val)
                        return keyExtractor_2(a1, (a2 - 1) * u6 + a2_2)
                    end
                ),
                ":"
            )
        end

        invariant(Array.isArray(a1_2), "FlatList: Encountered internal consistency error, expected each item to consist of an array with 1-%s columns; instead, received a single item.", u6)

        return nil
    end

    function a1._renderer()
        -- Line: 445
        -- upvalues: a1 (val), React (upval), invariant (upval), Array (upval), View (upval), StyleSheet (upval)
        -- upvalues: Object (upval)
        local ListItemComponent = a1.props.ListItemComponent
        local renderItem = a1.props.renderItem
        local columnWrapperStyle = a1.props.columnWrapperStyle
        local numColumns = a1.props.numColumns
        local u13 = if numColumns == nil then 1 else numColumns
        local v1 = if not ListItemComponent then "renderItem" else "ListItemComponent"

        local function renderer(a1) -- Line: 451; upvalues: ListItemComponent (val), React (upval), renderItem (val)
            if ListItemComponent then
                return React.createElement(ListItemComponent, a1)
            end

            if renderItem then
                return renderItem(a1)
            end

            return nil
        end

        local v2 = {}

        v2[v1] = function(a1_2)
            -- Line: 468
            -- upvalues: u13 (val), React (upval), a1 (upval), invariant (upval), Array (upval), View (upval)
            -- upvalues: StyleSheet (upval), columnWrapperStyle (val), Object (upval), ListItemComponent (val)
            -- upvalues: renderItem (val), renderer (val)
            if not (u13 > 1) then
                return renderer(a1_2)
            end

            local v1 = React.createElement(
                "UIListLayout",
                {
                    key = if not a1.props.horizontal then "UIListHorizontalLayout" else "UIListVerticalLayout",
                    Name = if not a1.props.horizontal then "UIListHorizontalLayout" else "UIListVerticalLayout",
                    FillDirection = if not a1.props.horizontal then
                        Enum.FillDirection.Horizontal
                    else
                        Enum.FillDirection.Vertical,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                }
            )
            local item = a1_2.item
            local index = a1_2.index

            invariant(Array.isArray(item), "Expected array of items with numColumns > 1")

            return React.createElement(
                View,
                {style = StyleSheet.compose(columnWrapperStyle)},
                Array.concat(
                    {v1},
                    Array.map(
                        item,
                        function(a1, a2)
                            -- Line: 491
                            -- upvalues: Object (upval), index (val), u13 (upval), a1_2 (val), ListItemComponent (upval)
                            -- upvalues: React (upval), renderItem (upval)
                            local v1 = {
                                item = Object.assign(
                                    {},
                                    a1,
                                    {LayoutOrder = a2}
                                ),
                                index = (index - 1) * u13 + a2,
                                separators = a1_2.separators,
                            }
                            local v2 = if not ListItemComponent then
                                if not renderItem then nil else renderItem(v1)
                            else
                                React.createElement(ListItemComponent, v1)

                            if v2 ~= nil then
                                return (React.createElement(
                                    React.Fragment,
                                    {key = a2},
                                    v2
                                ))
                            end

                            return nil
                        end
                    )
                )
            )
        end

        return v2
    end

    a1:_checkProps(a1.props)

    if a1.props.viewabilityConfigCallbackPairs then
        a1._virtualizedListPairs = Array.map(
            a1.props.viewabilityConfigCallbackPairs,
            function(a1_2) -- Line: 512; upvalues: a1 (val)
                return {
                    viewabilityConfig = a1_2.viewabilityConfig,
                    onViewableItemsChanged = a1:_createOnViewableItemsChanged(a1_2.onViewableItemsChanged),
                }
            end
        )
        return
    end

    if a1.props.onViewableItemsChanged then
        table.insert(
            a1._virtualizedListPairs,
            {
                viewabilityConfig = a1.props.viewabilityConfig,
                onViewableItemsChanged = a1:_createOnViewableItemsChanged(a1.props.onViewableItemsChanged),
            }
        )
    end
end

function v1:scrollToEnd(a2) -- Line: 533; types: self: table, a2: table?
    if self._listRef then
        self._listRef:scrollToEnd(a2)
    end
end

function v1:scrollToIndex(a2) -- Line: 549; types: self: table, a2: table
    if self._listRef then
        self._listRef:scrollToIndex(a2)
    end
end

function v1:scrollToItem(a2) -- Line: 566; types: self: table, a2: table
    if self._listRef then
        self._listRef:scrollToItem(a2)
    end
end

function v1:scrollToOffset(a2) -- Line: 581; types: self: table, a2: table
    if self._listRef then
        self._listRef:scrollToOffset(a2)
    end
end

function v1:recordInteraction() -- Line: 595
    if self._listRef then
        self._listRef:recordInteraction()
    end
end

function v1:flashScrollIndicators() -- Line: 606
    if self._listRef then
        self._listRef:flashScrollIndicators()
    end
end

function v1:getScrollResponder() -- Line: 615
    if self._listRef then
        return self._listRef:getScrollResponder()
    end
end

function v1.getNativeScrollRef(a1) -- Line: 624
    if a1._listRef then
        return a1._listRef:getScrollRef()
    end
end

function v1:getScrollableNode() -- Line: 631
    if self._listRef then
        return self._listRef:getScrollableNode()
    end
end

function v1:setNativeProps(a2) -- Line: 636; types: self: table, a2: table
    if self._listRef then
        self._listRef:setNativeProps(a2)
    end
end

function v1.componentDidUpdate(a1, a2) -- Line: 643; upvalues: invariant (val), deepDiffer (val)
    invariant(a2.numColumns == a1.props.numColumns, "Changing numColumns on the fly is not supported. Change the key prop on FlatList when changing the number of columns to force a fresh render of the component.")
    invariant(a2.onViewableItemsChanged == a1.props.onViewableItemsChanged, "Changing onViewableItemsChanged on the fly is not supported")
    invariant(not deepDiffer(a2.viewabilityConfig, a1.props.viewabilityConfig), "Changing viewabilityConfig on the fly is not supported")
    invariant(a2.viewabilityConfigCallbackPairs == a1.props.viewabilityConfigCallbackPairs, "Changing viewabilityConfigCallbackPairs on the fly is not supported")
    a1:_checkProps(a1.props)
end

function v1:_checkProps(a2) -- Line: 665; upvalues: invariant (val)
    local getItem = a2.getItem
    local getItemCount = a2.getItemCount
    local horizontal = a2.horizontal
    local columnWrapperStyle = a2.columnWrapperStyle
    local onViewableItemsChanged = a2.onViewableItemsChanged
    local viewabilityConfigCallbackPairs = a2.viewabilityConfigCallbackPairs
    local numColumns = self.props.numColumns
    local v1 = if numColumns == nil then 1 else numColumns

    invariant(not getItem and not getItemCount, "FlatList does not support custom data formats.")

    if not (v1 > 1) then
        invariant(not columnWrapperStyle, "columnWrapperStyle not supported for single column lists")
    else
        invariant(not horizontal, "numColumns does not support horizontal.")
    end

    invariant(not (onViewableItemsChanged and viewabilityConfigCallbackPairs), "FlatList does not support setting both onViewableItemsChanged and viewabilityConfigCallbackPairs.")
end

function v1:_pushMultiColumnViewable(a2, a3)
    -- Line: 685
    -- upvalues: keyExtractor (val), Array (val), invariant (val), Object (val)
    local numColumns = self.props.numColumns
    local u6 = if numColumns == nil then 1 else numColumns
    local keyExtractor_2 = if self.props.keyExtractor == nil then
        keyExtractor
    else
        self.props.keyExtractor

    Array.forEach(
        a3.item,
        function(a1, a2_2)
            -- Line: 688
            -- upvalues: invariant (upval), a3 (val), u6 (val), a2 (val), Object (upval), keyExtractor_2 (val)
            invariant(a3.index ~= nil, "Missing index!")

            local v1 = (a3.index - 1) * u6 + a2_2
            table.insert(
                a2,
                (Object.assign(
                    {},
                    a3,
                    {item = a1, key = keyExtractor_2(a1, v1), index = v1}
                ))
            )
        end
    )
end

function v1._createOnViewableItemsChanged(a1, a2)
    -- Line: 694
    -- upvalues: Array (val)
    -- types: a1: table, a2: function?
    return function(a1_2) -- Line: 700; upvalues: a1 (val), a2 (val), Array (upval); types: a1_2: table
        local numColumns = a1.props.numColumns
        local v1 = if numColumns == nil then 1 else numColumns

        if a2 ~= nil then
            if v1 > 1 then
                local u9 = {}
                local u10 = {}

                Array.forEach(
                    a1_2.viewableItems,
                    function(a1_2) -- Line: 709; upvalues: a1 (upval), u10 (val)
                        return a1:_pushMultiColumnViewable(u10, a1_2)
                    end
                )

                Array.forEach(
                    a1_2.changed,
                    function(a1_2) -- Line: 712; upvalues: a1 (upval), u9 (val)
                        return a1:_pushMultiColumnViewable(u9, a1_2)
                    end
                )

                a2({viewableItems = u10, changed = u9})

                return
            end

            a2(a1_2)
        end
    end
end

function v1.render(a1) -- Line: 723; upvalues: Object (val), React (val), VirtualizedList (val), u9 (val)
    local props = a1.props
    local numColumns = props.numColumns
    local columnWrapperStyle = props.columnWrapperStyle
    local removeClippedSubviews = props.removeClippedSubviews

    return React.createElement(
        VirtualizedList,
        Object.assign(
            {},
            Object.assign(
                {},
                props,
                {
                    numColumns = Object.None,
                    columnWrapperStyle = Object.None,
                    removeClippedSubviews = Object.None,
                }
            ),
            {
                getItem = a1._getItem,
                getItemCount = a1._getItemCount,
                keyExtractor = a1._keyExtractor,
                ref = a1._captureRef,
                viewabilityConfigCallbackPairs = a1._virtualizedListPairs,
                removeClippedSubviews = if removeClippedSubviews == nil then u9.OS == "android" else removeClippedSubviews,
            },
            a1._renderer()
        )
    )
end

return v1