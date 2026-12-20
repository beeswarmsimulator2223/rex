-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.Components.NodeRenderers.MarkdownTable.MarkdownTable
-- Decompile time: 5.66 ms

local Markdown = script:FindFirstAncestor("Markdown")
local Parent = Markdown.Parent
local Dash = require(Parent.Dash)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local columnWidths = require(script.Parent.columnWidths)
local mergeContexts = require(Markdown.Utils.mergeContexts)

require(Markdown.Types)

local ScrollView = Foundation.ScrollView
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens

local function getTableContext(a1) -- Line: 16; upvalues: mergeContexts (val)
    return mergeContexts(
        a1,
        {textStyles = {textTags = "text-body-medium content-default"}}
    )
end

local function getColumnCount(a1) -- Line: 24
    local v1 = a1.children[1]

    if v1 then
        return #v1.children
    end

    return 0
end

local function getCellPadding(a1, a2) -- Line: 29
    local textSize = a1.textStyles.textSize or a2.Typography.BodyMedium.FontSize
    local v1 = textSize / a2.Typography.BodyMedium.FontSize

    return {
        x = math.round(a2.Padding.XLarge * v1),
        y = math.round(a2.Padding.Medium * v1),
        text = math.round(a2.Padding.XXSmall * v1),
    }
end

return function(a1)
    -- Line: 44
    -- upvalues: useTokens (val), React (val), getTableContext (val), columnWidths (val), Dash (val)
    -- upvalues: getCellPadding (val), Foundation (val), View (val), ScrollView (val), mergeContexts (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2, u7 = React.useState(0)
    local v3, u12 = React.useState(nil)
    local u16 = React.useRef(nil)
    local useMemo = React.useMemo
    local v4 = {a1.context}
    local u22 = useMemo(
        function() -- Line: 51; upvalues: getTableContext (upval), a1 (val)
            return getTableContext(a1.context)
        end,
        v4
    )
    local useEffect = React.useEffect
    local v5 = {a1.node, u22}

    useEffect(
        function()
            -- Line: 55
            -- upvalues: u16 (val), columnWidths (upval), a1 (val), u22 (val), u12 (val), Dash (upval)
            local current = u16.current or columnWidths.createWidthCache()
            u16.current = current
            local u13 = columnWidths.measureColumnContentWidths(a1.node, u22, current)

            u12(function(a1) -- Line: 59; upvalues: Dash (upval), u13 (val); types: a1: table?
                if a1 and Dash.shallowEqual(a1, u13) then
                    return a1
                end

                return u13
            end)
        end,
        v5
    )

    local v6 = React.useCallback(
        function(a1) -- Line: 68; upvalues: u7 (val); types: a1: userdata
            u7(a1.AbsoluteSize.X)
        end,
        {}
    )
    v4 = getCellPadding(u22, v1)
    local v7 = a1.node.children[1]
    v5 = if not v7 then 0 else #v7.children
    local v8 = math.ceil(v1.Stroke.Standard)
    v7 = (math.max(v5 - 1, 0)) * v1.Stroke.Standard
    local v9 = if not v3 or not (v2 > 0) then
        nil
    else
        columnWidths.computeColumnWidths(columnWidths.fillUnmeasuredColumns(v3, v5), v2 - v8 * 2 - v7, v4.x * 2)
    local u88 = if not v9 then 0 else Dash.sum(v9) + v7 + v8 * 2

    return React.createElement(
        View,
        {tag = "size-full-0 auto-y", onAbsoluteSizeChanged = v6},
        {
            ScrollView = React.createElement(
                ScrollView,
                {
                    tag = "size-full-0 auto-y",
                    scroll = React.useMemo(
                        function() -- Line: 87; upvalues: u88 (val), Foundation (upval)
                            return {
                                AutomaticSize = Enum.AutomaticSize.Y,
                                CanvasSize = UDim2.fromOffset(u88, 0),
                                ScrollingDirection = Enum.ScrollingDirection.X,
                                scrollBarVisibility = Foundation.Enums.Visibility.Always,
                            }
                        end,
                        {u88}
                    ),
                },
                {
                    BorderInset = React.createElement(
                        View,
                        {tag = "auto-xy"},
                        {
                            UIPadding = React.createElement(
                                "UIPadding",
                                {
                                    PaddingTop = UDim.new(0, v8),
                                    PaddingBottom = UDim.new(0, v8 + (if not (v2 < u88) then 0 else v1.Size.Size_150 + v1.Gap.XSmall)),
                                    PaddingLeft = UDim.new(0, v8),
                                    PaddingRight = UDim.new(0, v8),
                                }
                            ),
                            Table = v9
                                and React.createElement(
                                    View,
                                    {
                                        tag = "auto-xy col gap-none radius-medium stroke-standard stroke-default",
                                    },
                                    u22.processChildren(
                                        a1.node,
                                        mergeContexts(
                                            u22,
                                            {
                                                tableColumnWidths = v9,
                                                tableCellPadding = v4,
                                                tableRowCount = #a1.node.children,
                                            }
                                        )
                                    )
                                ),
                        }
                    ),
                }
            ),
        }
    )
end