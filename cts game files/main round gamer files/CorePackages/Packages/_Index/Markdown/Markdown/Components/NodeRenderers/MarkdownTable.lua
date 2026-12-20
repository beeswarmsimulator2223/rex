-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.Components.NodeRenderers.MarkdownTable
-- Decompile time: 8.00 ms

local Markdown = script:FindFirstAncestor("Markdown")
local Parent = Markdown.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local getRowContext = require(script.getRowContext)
local MarkdownTable = require(script.MarkdownTable)
local renderInline = require(Markdown.Components.NodeRenderers.renderInline)
local shouldUseTopPadding = require(Markdown.Utils.shouldUseTopPadding)
local TableAlignment = require(Markdown.Enums.TableAlignment)

require(Markdown.Types)

local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local u39 = {}
u39[TableAlignment.Left] = Enum.HorizontalAlignment.Left
u39[TableAlignment.Center] = Enum.HorizontalAlignment.Center
u39[TableAlignment.Right] = Enum.HorizontalAlignment.Right

local function TableDivider(a1) -- Line: 40; upvalues: useTokens (val), React (val), View (val); types: a1: table
    local v1 = useTokens()
    local Standard = v1.Stroke.Standard
    local createElement = React.createElement
    local v2 = {tag = "self-stretch"}
    local v3 = if not a1.isVertical then
        UDim2.fromOffset(0, Standard)
    else
        UDim2.fromOffset(Standard, 0)
    v2.Size = v3
    v2.backgroundStyle = v1.Color.Stroke.Default
    v2.LayoutOrder = a1.LayoutOrder

    return createElement(View, v2)
end

local function renderTableRowCells(a1, a2, a3, a4)
    -- Line: 52
    -- upvalues: getRowContext (val), React (val), TableDivider (val), View (val)
    -- types: a4: function?
    local v1 = a2.processChildren(a1, getRowContext(a1, a2))
    local v2 = #a1.children

    for i = 2, v2 do
        table.insert(
            v1,
            (React.createElement(
                TableDivider,
                {isVertical = true, key = ("Divider%*"):format(i), LayoutOrder = i * 2 - 1}
            ))
        )
    end

    return React.createElement(
        View,
        {tag = "auto-xy row items-start", LayoutOrder = 2, onAbsoluteSizeChanged = a4, ref = a3},
        v1
    )
end

local function TableRow(a1)
    -- Line: 79
    -- upvalues: React (val), View (val), TableDivider (val), renderTableRowCells (val)
    -- types: a1: table
    local node = a1.node
    local u4 = node.name == "TABLE_HEADER"
    local v1 = node.index == a1.context.tableRowCount
    local u15 = React.useRef(nil)
    local v2, u20 = React.useState(Vector2.zero)
    local v3 = React.useCallback(
        function(a1) -- Line: 90; upvalues: u20 (val); types: a1: userdata
            u20(a1.AbsoluteSize)
        end,
        {}
    )
    local v4 = {u4}

    React.useLayoutEffect(
        function() -- Line: 94; upvalues: u4 (val), u15 (val), u20 (val)
            if u4 and u15.current then
                u20(u15.current.AbsoluteSize)
            end
        end,
        v4
    )

    return React.createElement(
        View,
        {tag = "auto-xy col items-stretch", LayoutOrder = node.index},
        {
            Divider = if not (1 < node.index) then
                nil
            else
                React.createElement(
                    TableDivider,
                    {LayoutOrder = 1, isVertical = false}
                ),
            Content = React.createElement(
                View,
                {tag = "auto-xy", LayoutOrder = 2},
                {
                    Background = if not u4 then
                        nil
                    else
                        React.createElement(
                            View,
                            {
                                ZIndex = 0,
                                tag = {
                                    ["bg-shift-100"] = true,
                                    ["radius-medium"] = v1,
                                    ["radius-top-medium"] = not v1,
                                },
                                Size = UDim2.fromOffset(v2.X, v2.Y),
                            }
                        ),
                    Cells = renderTableRowCells(node, a1.context, u15, if not u4 then nil else v3),
                }
            ),
        }
    )
end

return {
    renderTable = function(a1, a2) -- Line: 23; upvalues: React (val), View (val), shouldUseTopPadding (val), MarkdownTable (val)
        local createElement = React.createElement
        local v1 = {
            tag = "size-full-0 auto-y col",
            key = tostring(a1.index),
            LayoutOrder = a1.index,
        }
        local v2 = {}
        local v3 = shouldUseTopPadding(a1)
            and React.createElement(
                "UIPadding",
                {PaddingTop = UDim.new(0, 10)}
            )
        v2.UIPadding = v3
        v2.Table = React.createElement(
            MarkdownTable,
            {node = a1, context = a2}
        )

        return createElement(View, v1, v2)
    end,
    renderTableRow = function(a1, a2) -- Line: 132; upvalues: React (val), TableRow (val)
        return React.createElement(
            TableRow,
            {key = tostring(a1.index), node = a1, context = a2}
        )
    end,
    renderTableCell = function(a1, a2) -- Line: 140; upvalues: React (val), View (val), renderInline (val), u39 (val)
        local v1 = a1.index or 1
        local v2 = if not a2.tableColumnWidths then nil else a2.tableColumnWidths[v1]
        local attributes = a1.attributes and a1.attributes.alignment
        local tableCellPadding = a2.tableCellPadding or {x = 0, y = 0, text = 0}

        return React.createElement(
            View,
            {
                tag = "auto-y",
                key = tostring(v1),
                Size = UDim2.fromOffset(v2 or 0, 0),
                LayoutOrder = v1 * 2,
            },
            {
                UIPadding = React.createElement(
                    "UIPadding",
                    {
                        PaddingTop = UDim.new(0, tableCellPadding.y),
                        PaddingBottom = UDim.new(0, tableCellPadding.y),
                        PaddingLeft = UDim.new(0, tableCellPadding.x),
                        PaddingRight = UDim.new(0, tableCellPadding.x),
                    }
                ),
                Text = React.createElement(
                    View,
                    {tag = "size-full-0 auto-y"},
                    {
                        UIPadding = React.createElement(
                            "UIPadding",
                            {
                                PaddingTop = UDim.new(0, tableCellPadding.text),
                                PaddingBottom = UDim.new(0, tableCellPadding.text),
                            }
                        ),
                        InlineLayout = renderInline(a1, a2, if not attributes then nil else u39[attributes]),
                    }
                ),
            }
        )
    end,
}