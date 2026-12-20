-- Script path: game:GetService("CorePackages").Packages._Index.VirtualizedList.VirtualizedList.Lists.VirtualizedSectionList
-- Decompile time: 19.60 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Boolean = LuauPolyfill.Boolean
local Object = LuauPolyfill.Object
local invariant = require(Parent_2.jsUtils.invariant)

require(script.Parent.ViewabilityHelper)

local keyExtractor = require(script.Parent.VirtualizeUtils).keyExtractor
local View = require(Parent_2.Components.View.View)
local VirtualizedList = require(script.Parent.VirtualizedList)
local React = require(Parent.React)
local ItemWithSeparator = nil
local v1 = React.PureComponent:extend("VirtualizedSectionList")

function v1.init(a1)
    -- Line: 206
    -- upvalues: invariant (val), keyExtractor (val), Object (val), Array (val), Boolean (val), React (val)
    -- upvalues: ItemWithSeparator (ref)
    a1._updateHighlightMap = {}
    a1._updatePropsMap = {}
    a1._listRef = nil

    function a1._captureRef(a1_2) -- Line: 210; upvalues: a1 (val)
        a1._listRef = a1_2
    end

    function a1._keyExtractor(a1_2, a2) -- Line: 214; upvalues: a1 (val); types: a2: number
        local v1 = a1:_subExtractor(a2)

        if v1 then
            return v1.key
        end

        return (tostring(a2))
    end

    function a1._convertViewable(a1_2)
        -- Line: 219
        -- upvalues: invariant (upval), a1 (val), keyExtractor (upval), Object (upval)
        invariant(a1_2.index ~= nil, "Received a broken ViewToken")

        local v1 = a1:_subExtractor(a1_2.index)

        if not v1 then
            return nil
        end

        local keyExtractor_2 = v1.section.keyExtractor

        return Object.assign(
            {},
            a1_2,
            {
                index = v1.index,
                key = if keyExtractor_2 == nil then
                    (if not a1.props.keyExtractor then keyExtractor else a1.props.keyExtractor)(a1_2.item, if v1.index ~= nil then v1.index else 1)
                else
                    keyExtractor_2(a1_2.item, v1.index),
                section = v1.section,
            }
        )
    end

    function a1._onViewableItemsChanged(a1_2)
        -- Line: 241
        -- upvalues: a1 (val), Array (upval), Boolean (upval)
        -- types: a1_2: table
        local viewableItems = a1_2.viewableItems
        local changed = a1_2.changed
        local onViewableItemsChanged = a1.props.onViewableItemsChanged

        if onViewableItemsChanged ~= nil then
            onViewableItemsChanged({
                viewableItems = Array.filter(Array.map(viewableItems, a1._convertViewable, a1), Boolean.toJSBoolean),
                changed = Array.filter(Array.map(changed, a1._convertViewable, a1), Boolean.toJSBoolean),
            })
        end
    end

    function a1._renderItem(a1_2)
        -- Line: 258
        -- upvalues: a1 (val), Boolean (upval), invariant (upval), React (upval), ItemWithSeparator (upval)
        -- types: a1_2: number
        return function(a1_3)
            -- Line: 259
            -- upvalues: a1 (upval), Boolean (upval), a1_2 (val), invariant (upval), React (upval)
            -- upvalues: ItemWithSeparator (upval)
            -- types: a1_3: table
            local item = a1_3.item
            local index = a1_3.index
            local v1 = a1:_subExtractor(index)

            if not v1 then
                return nil
            end

            local index_2 = v1.index

            if index_2 == nil then
                local section = v1.section

                if v1.header == true then
                    local renderSectionHeader = a1.props.renderSectionHeader

                    if Boolean.toJSBoolean(renderSectionHeader) then
                        return (renderSectionHeader({section = section}))
                    end

                    return nil
                end

                local renderSectionFooter = a1.props.renderSectionFooter

                if Boolean.toJSBoolean(renderSectionFooter) then
                    return (renderSectionFooter({section = section}))
                end

                return nil
            end

            local renderItem = v1.section.renderItem or a1.props.renderItem
            local v2 = a1:_getSeparatorComponent(index, v1, a1_2)

            invariant(renderItem, "no renderItem!")

            local createElement = React.createElement
            local v3 = ItemWithSeparator
            local v4 = {
                SeparatorComponent = v2,
                LeadingSeparatorComponent = if index_2 ~= 1 then nil else a1.props.SectionSeparatorComponent,
                cellKey = v1.key,
                index = index_2,
                item = item,
                leadingItem = v1.leadingItem,
                leadingSection = v1.leadingSection,
            }
            local v5 = a1:_subExtractor(index - 1) or {}
            v4.prevCellKey = v5.key
            v4.setSelfHighlightCallback = a1._setUpdateHighlightFor
            v4.setSelfUpdatePropsCallback = a1._setUpdatePropsFor
            v4.updateHighlightFor = a1._updateHighlightFor
            v4.updatePropsFor = a1._updatePropsFor
            v4.renderItem = renderItem
            v4.section = v1.section
            v4.trailingItem = v1.trailingItem
            v4.trailingSection = v1.trailingSection
            v4.inverted = Boolean.toJSBoolean(a1.props.inverted)
            v4.horizontal = a1.props.horizontal

            return createElement(v3, v4)
        end
    end

    function a1._updatePropsFor(a1_2, a2) -- Line: 311; upvalues: a1 (val); types: a1_2: string
        local v1 = a1._updatePropsMap[a1_2]

        if v1 ~= nil then
            v1(a2)
        end
    end

    function a1._updateHighlightFor(a1_2, a2) -- Line: 318; upvalues: a1 (val); types: a1_2: string, a2: boolean
        local v1 = a1._updateHighlightMap[a1_2]

        if v1 ~= nil then
            v1(a2)
        end
    end

    function a1._setUpdateHighlightFor(a1_2, a2)
        -- Line: 325
        -- upvalues: a1 (val)
        -- types: a1_2: string, a2: function?
        if a2 ~= nil then
            a1._updateHighlightMap[a1_2] = a2
            return
        end

        a1._updateHighlightMap[a1_2] = nil
    end

    function a1._setUpdatePropsFor(a1_2, a2) -- Line: 333; upvalues: a1 (val); types: a1_2: string, a2: function?
        if a2 ~= nil then
            a1._updatePropsMap[a1_2] = a2
            return
        end

        a1._updatePropsMap[a1_2] = nil
    end
end

function v1.scrollToLocation(a1, a2) -- Line: 342; upvalues: Object (val); types: a1: table, a2: table
    local itemIndex = a2.itemIndex
    local v1 = 1

    while v1 < a2.sectionIndex do
        itemIndex = itemIndex
            + (a1.props.getItemCount(a1.props.sections[v1].data) + 2)
        v1 = v1 + 1
    end

    local v2 = a2.viewOffset or 0

    if a1._listRef == nil then
        return
    end

    if 1 < a2.itemIndex and a1.props.stickySectionHeadersEnabled then
        v2 = v2 + a1._listRef.__getFrameMetricsApprox(itemIndex - a2.itemIndex).length
    end

    a1._listRef:scrollToIndex(
        (Object.assign(
            {},
            a2,
            {viewOffset = v2, index = itemIndex}
        ))
    )
end

function v1.getListRef(a1) -- Line: 364
    return a1._listRef
end

function v1.render(a1) -- Line: 368; upvalues: Object (val), React (val), VirtualizedList (val)
    local renderItem = a1.props.renderItem
    local sections = a1.props.sections
    local v1 = Object.assign(
        {},
        a1.props,
        {
            ItemSeparatorComponent = Object.None,
            SectionSeparatorComponent = Object.None,
            renderItem = Object.None,
            renderSectionFooter = Object.None,
            renderSectionHeader = Object.None,
            sections = Object.None,
            stickySectionHeadersEnabled = Object.None,
        }
    )
    local v2 = if not a1.props.ListHeaderComponent then 0 else 1
    local v3 = if not a1.props.stickySectionHeadersEnabled then nil else {}
    local u97 = 0

    for i, v in ipairs(a1.props.sections) do
        if v3 ~= nil then
            table.insert(v3, u97 + v2)
        end

        u97 = u97 + 2 + a1.props.getItemCount(v.data)
    end

    return (React.createElement(
        VirtualizedList,
        (Object.assign(
            {},
            v1,
            {
                keyExtractor = a1._keyExtractor,
                stickyHeaderIndices = v3,
                renderItem = a1._renderItem(u97),
                data = a1.props.sections,
                getItem = function(a1_2, a2) -- Line: 405; upvalues: a1 (val)
                    return a1:_getItem(a1.props, a1_2, a2)
                end,
                getItemCount = function() -- Line: 408; upvalues: u97 (ref)
                    return u97
                end,
                onViewableItemsChanged = if not a1.props.onViewableItemsChanged then nil else a1._onViewableItemsChanged,
                ref = a1._captureRef,
            }
        ))
    ))
end

function v1._getItem(a1, a2, a3, a4) -- Line: 417; types: a1: table, a4: number
    local data, v1, v2

    if not a3 then
        return nil
    end

    local v3 = a4 - 1
    local v4 = 1

    while v4 <= #a3 do
        v1 = a3[v4]
        data = v1.data
        v2 = a2.getItemCount(data)

        if v3 ~= 0 and v3 ~= v2 + 1 then
            if v3 <= v2 then
                return a2.getItem(data, v3)
            end

            v3 = v3 - (v2 + 2)
            v4 = v4 + 1
            continue
        end

        return v1
    end

    return nil
end

function v1:_subExtractor(a2)
    -- Line: 444
    -- upvalues: Boolean (val), keyExtractor (val)
    -- types: self: table, a2: number
    local data, keyExtractor_3, v1, v2
    local v3 = a2
    local props = self.props
    local getItem = props.getItem
    local getItemCount = props.getItemCount
    local keyExtractor_2 = props.keyExtractor
    local sections = props.sections
    local v4 = 1

    while v4 <= #sections do
        v2 = sections[v4]
        data = v2.data
        v1 = if not Boolean.toJSBoolean(v2.key) then
            tostring(v4)
        else
            tostring(v2.key)
        v3 = v3 - 1

        if not (getItemCount(data) + 1 < v3) then
            if v3 == 0 then
                return {
                    header = true,
                    section = v2,
                    key = v1 .. ":header",
                    trailingSection = sections[v4 + 1],
                }
            end

            if v3 == getItemCount(data) + 1 then
                return {
                    header = false,
                    section = v2,
                    key = v1 .. ":footer",
                    trailingSection = sections[v4 + 1],
                }
            end

            keyExtractor_3 = v2.keyExtractor or keyExtractor_2 or keyExtractor

            return {
                section = v2,
                key = v1 .. ":" .. tostring((keyExtractor_3(getItem(data, v3), v3))),
                index = v3,
                leadingItem = getItem(data, v3 - 1),
                leadingSection = sections[v4 - 1],
                trailingItem = getItem(data, v3 + 1),
                trailingSection = sections[v4 + 1],
            }
        else
            v3 = v3 - (getItemCount(data) + 1)
            v4 = v4 + 1
        end
    end

    return nil
end

function v1:_getSeparatorComponent(a2, a3, a4)
    -- Line: 504
    -- upvalues: Boolean (val)
    -- types: self: table, a2: number, a4: number
    if not a3 then
        a3 = self:_subExtractor(a2)
    end

    if not a3 then
        return nil
    end

    local v1 = a3
    local ItemSeparatorComponent = Boolean.toJSBoolean(v1.section.ItemSeparatorComponent)
        and v1.section.ItemSeparatorComponent
        or self.props.ItemSeparatorComponent
    local SectionSeparatorComponent = self.props.SectionSeparatorComponent
    local v2 = a2 == a4
    local v3 = v1.index == self.props.getItemCount(v1.section.data)

    if SectionSeparatorComponent and v3 then
        return SectionSeparatorComponent
    end

    if ItemSeparatorComponent and not v3 and not v2 then
        return ItemSeparatorComponent
    end

    return nil
end

function ItemWithSeparator(a1) -- Line: 556; upvalues: React (val), Object (val), View (val)
    local LeadingSeparatorComponent = a1.LeadingSeparatorComponent
    local SeparatorComponent = a1.SeparatorComponent
    local cellKey = a1.cellKey
    local prevCellKey = a1.prevCellKey
    local setSelfHighlightCallback = a1.setSelfHighlightCallback
    local updateHighlightFor = a1.updateHighlightFor
    local setSelfUpdatePropsCallback = a1.setSelfUpdatePropsCallback
    local updatePropsFor = a1.updatePropsFor
    local item = a1.item
    local index = a1.index
    local section = a1.section
    local inverted = a1.inverted
    local v1, u17 = React.useState(false)
    local v2, u22 = React.useState(false)
    local u31, u32 = React.useState({
        LayoutOrder = -1,
        leadingItem = a1.leadingItem,
        leadingSection = a1.leadingSection,
        section = a1.section,
        trailingItem = a1.item,
        trailingSection = a1.trailingSection,
    })
    local u41, u42 = React.useState({
        LayoutOrder = 1,
        leadingItem = a1.item,
        leadingSection = a1.leadingSection,
        section = a1.section,
        trailingItem = a1.trailingItem,
        trailingSection = a1.trailingSection,
    })
    local v3 = {cellKey, setSelfHighlightCallback, u42, setSelfUpdatePropsCallback}

    React.useEffect(
        function()
            -- Line: 594
            -- upvalues: setSelfHighlightCallback (val), cellKey (val), u22 (val), setSelfUpdatePropsCallback (val)
            -- upvalues: u42 (val)
            setSelfHighlightCallback(cellKey, u22)
            setSelfUpdatePropsCallback(cellKey, u42)

            return function()
                -- Line: 597
                -- upvalues: setSelfUpdatePropsCallback (upval), cellKey (upval), setSelfHighlightCallback (upval)
                setSelfUpdatePropsCallback(cellKey, nil)
                setSelfHighlightCallback(cellKey, nil)
            end
        end,
        v3
    )

    local v4 = a1.renderItem({
        item = item,
        index = index,
        section = section,
        separators = {
            highlight = function() -- Line: 604; upvalues: u17 (val), u22 (val), prevCellKey (val), updateHighlightFor (val)
                u17(true)
                u22(true)

                if prevCellKey ~= nil then
                    updateHighlightFor(prevCellKey, true)
                end
            end,
            unhighlight = function() -- Line: 611; upvalues: u17 (val), u22 (val), prevCellKey (val), updateHighlightFor (val)
                u17(false)
                u22(false)

                if prevCellKey ~= nil then
                    updateHighlightFor(prevCellKey, false)
                end
            end,
            updateProps = function(a1, a2)
                -- Line: 618
                -- upvalues: LeadingSeparatorComponent (val), u32 (val), Object (upval), u31 (val), prevCellKey (val)
                -- upvalues: updatePropsFor (val), SeparatorComponent (val), u42 (val), u41 (val)
                -- types: a1: string
                if a1 ~= "leading" then
                    if a1 == "trailing" and SeparatorComponent ~= nil then
                        u42(
                            Object.assign(
                                {},
                                u41,
                                a2
                            )
                        )
                    end

                    return
                end

                if LeadingSeparatorComponent ~= nil then
                    u32(
                        Object.assign(
                            {},
                            u31,
                            a2
                        )
                    )
                    return
                end

                if prevCellKey == nil then
                    return
                end

                updatePropsFor(
                    prevCellKey,
                    Object.assign(
                        {},
                        u31,
                        a2
                    )
                )
            end,
        },
    })
    v3 = false

    if LeadingSeparatorComponent ~= nil then
        v3 = React.createElement(
            LeadingSeparatorComponent,
            Object.assign(
                {highlighted = v1},
                u31
            )
        )
    end

    local v5 = false

    if SeparatorComponent ~= nil then
        v5 = React.createElement(
            SeparatorComponent,
            Object.assign(
                {highlighted = v2},
                u41
            )
        )
    end

    if not v3 and not v5 then
        return v4
    end

    local createElement_3 = React.createElement
    local v6 = {}
    local v7 = if not a1.horizontal then UDim2.new(1, 0, 0, 0) else UDim2.new(0, 0, 1, 0)
    v6.Size = v7
    v6.AutomaticSize = if not a1.horizontal then
        Enum.AutomaticSize.Y
    else
        Enum.AutomaticSize.X

    return (createElement_3(
        View,
        v6,
        React.createElement(
            "UIListLayout",
            {
                SortOrder = Enum.SortOrder.LayoutOrder,
                FillDirection = if not a1.horizontal then
                    Enum.FillDirection.Vertical
                else
                    Enum.FillDirection.Horizontal,
            }
        ),
        if inverted ~= false then v5 else v3,
        v4,
        if inverted ~= false then v3 else v5
    ))
end

return v1