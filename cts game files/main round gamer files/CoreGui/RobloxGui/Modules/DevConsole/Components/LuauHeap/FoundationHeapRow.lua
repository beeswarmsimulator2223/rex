-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.LuauHeap.FoundationHeapRow
-- Decompile time: 6.19 ms

local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local Foundation = require(CorePackages.Packages.Foundation)
local FoundationHeapCell = require(script.Parent.FoundationHeapCell)

return function(a1) -- Line: 25; upvalues: React (val), Foundation (val), FoundationHeapCell (val); types: a1: table
    local v1, v2
    local createElement = React.createElement
    local Text = Foundation.Text
    local v3 = {Text = a1.name, ref = a1.nameRef}
    v3.Size = if not a1.tooltipText then
        nil
    else
        UDim2.fromOffset((a1.nameSize or Vector2.zero).X, (a1.nameSize or Vector2.zero).Y)
    v3.tag = {
        ["text-caption-small text-no-wrap text-align-x-left text-truncate-end content-default"] = true,
        ["size-full"] = a1.tooltipText == nil,
    }
    local v4 = createElement(Text, v3)
    local values = a1.values or {}
    v3 = {}
    local createElement_2 = React.createElement
    local v5 = {column = 1, columnCount = #values + 1}
    local v6 = {}
    local createElement_3 = React.createElement
    local View = Foundation.View
    local v7 = {
        Indent = if not a1.depth or not (0 < a1.depth) then
            nil
        else
            React.createElement(
                Foundation.View,
                {
                    LayoutOrder = 1,
                    Size = UDim2.new(0, a1.depth * a1.tokens.Padding.Medium, 1, 0),
                }
            ),
    }

    if not a1.reserveChevron then
        v1 = nil
    else
        local v8
        local createElement_5 = React.createElement
        local View_3 = Foundation.View
        local v9 = {}

        if not a1.isExpandable then
            v8 = nil
        else
            local createElement_6 = React.createElement
            local Icon = Foundation.Icon
            local v10 = {}
            local ChevronSmallDown = if not a1.isExpanded then
                Foundation.Enums.IconName.ChevronSmallRight
            else
                Foundation.Enums.IconName.ChevronSmallDown
            v10.name = ChevronSmallDown
            v10.size = Foundation.Enums.IconSize.XSmall
            v8 = createElement_6(Icon, v10)
        end

        v9.Icon = v8
        v1 = createElement_5(
            View_3,
            {tag = "row align-y-center size-400-full", LayoutOrder = 2},
            v9
        )
    end

    v7.Chevron = v1
    v7.Label = React.createElement(
        Foundation.View,
        {tag = "fill size-0-full", LayoutOrder = 3, onAbsoluteSizeChanged = a1.onNameSizeChanged},
        {
            Text = if not a1.tooltipText then
                v4
            else
                React.createElement(
                    Foundation.Tooltip,
                    {
                        title = "",
                        hasArrow = false,
                        testId = "--luau-heap-row-tooltip",
                        text = a1.tooltipText,
                        side = Foundation.Enums.PopoverSide.Bottom,
                    },
                    {Text = v4}
                ),
        }
    )
    v6.Content = createElement_3(
        View,
        {tag = "row align-y-center size-full"},
        v7
    )
    v3.Name = createElement_2(FoundationHeapCell, v5, v6)

    for i, j in values do
        v2 = tostring(i)
        v3[v2] = (React.createElement(
            FoundationHeapCell,
            {column = i + 1, columnCount = #values + 1, text = j}
        ))
    end

    return React.createElement(
        Foundation.View,
        {tag = "col size-full-500", Size = a1.size, LayoutOrder = a1.layoutOrder},
        {
            Divider = if a1.hasDivider == false then
                nil
            else
                React.createElement(
                    Foundation.Divider,
                    {LayoutOrder = 1}
                ),
            Content = React.createElement(
                Foundation.View,
                {
                    tag = "row fill size-full-0",
                    LayoutOrder = 2,
                    onActivated = a1.onActivated,
                    selection = {Selectable = a1.onActivated ~= nil},
                    stateLayer = {},
                },
                v3
            ),
        }
    )
end