-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AnalyticsMetricChart.AnalyticsMetricChart.Components.MetricChart.MetricChartView
-- Decompile time: 21.64 ms

local Parent = script:FindFirstAncestor("AnalyticsMetricChart").Parent
local Foundation = require(Parent.Foundation)
local Graphing = require(Parent.Graphing)
local React = require(Parent.React)
local Style = require(Parent.Style)
local chartLayout = require(script.Parent.chartLayout)
local Canvas = Graphing.Canvas
local Curve = Graphing.Curve
local GridLine = Graphing.GridLine
local InputDetector = Graphing.InputDetector
local Point = Graphing.Point
local Icon = Foundation.Icon
local Text = Foundation.Text
local View = Foundation.View
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local IconVariant = Foundation.Enums.IconVariant
local PLOT_HEIGHT = chartLayout.PLOT_HEIGHT
local u38 = PLOT_HEIGHT - 28
local u39 = u38 + -1

local function renderTooltip(a1, a2, a3, a4, a5, a6)
    -- Line: 128
    -- upvalues: React (val), View (val), Text (val), Icon (val), IconSize (val)
    -- types: a2: table, a3: table, a4: string, a6: function
    return React.createElement(
        View,
        {
            ZIndex = 30,
            tag = "row align-y-center gap-large anchor-top-center auto-x padding-x-xsmall radius-small",
            Size = UDim2.fromOffset(0, 30),
            Position = a1,
            backgroundStyle = a3.tooltipBackground,
            onAbsoluteSizeChanged = a6,
            testId = ("%*.Tooltip"):format(a4),
        },
        {
            Date = React.createElement(
                Text,
                {
                    LayoutOrder = 1,
                    tag = "auto-xy text-caption-medium content-inverse-default",
                    Text = a2.date,
                    testId = ("%*.TooltipDate"):format(a4),
                }
            ),
            ValueGroup = React.createElement(
                View,
                {LayoutOrder = 2, tag = "row align-y-center gap-xsmall auto-xy"},
                {
                    Icon = if a5 == nil then
                        nil
                    else
                        React.createElement(
                            Icon,
                            {
                                LayoutOrder = 1,
                                name = a5,
                                size = IconSize.XSmall,
                                style = a3.tooltipContent,
                                testId = ("%*.TooltipIcon"):format(a4),
                            }
                        ),
                    Value = React.createElement(
                        Text,
                        {
                            LayoutOrder = 2,
                            tag = "auto-xy text-caption-medium content-inverse-emphasis",
                            Text = a2.valueText,
                            testId = ("%*.TooltipValue"):format(a4),
                        }
                    ),
                }
            ),
        }
    )
end

local function renderTitleBlock(a1, a2)
    -- Line: 178
    -- upvalues: React (val), Text (val)
    -- types: a1: table, a2: string
    return React.createElement(
        Text,
        {
            LayoutOrder = 1,
            tag = "size-full-0 auto-y text-title-medium text-align-x-left text-truncate-end content-default",
            Text = a1.title,
            testId = ("%*.Title"):format(a2),
        }
    )
end

local function renderSummary(a1, a2) -- Line: 189; upvalues: React (val), Text (val); types: a1: table, a2: string
    return React.createElement(
        Text,
        {
            LayoutOrder = 2,
            tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-default",
            Text = a1.summary,
            testId = ("%*.Summary"):format(a2),
        }
    )
end

local function renderValueRow(a1, a2)
    -- Line: 199
    -- upvalues: React (val), View (val), Icon (val), IconSize (val), Text (val), IconName (val), IconVariant (val)
    -- types: a1: table, a2: string
    local v1
    local colors = a1.colors
    local createElement = React.createElement
    local v2 = {}
    local createElement_2 = React.createElement
    local v3 = {
        Icon = if a1.icon == nil then
            nil
        else
            React.createElement(
                Icon,
                {
                    LayoutOrder = 1,
                    name = a1.icon,
                    size = IconSize.Medium,
                    style = colors.emphasis,
                    testId = ("%*.Icon"):format(a2),
                }
            ),
    }
    local createElement_4 = React.createElement
    local v4 = {
        LayoutOrder = 2,
        tag = "auto-xy text-heading-large content-emphasis",
        Text = a1.valueText,
        testId = ("%*.Value"):format(a2),
    }
    v3.Value = createElement_4(Text, v4)
    v2.Stat = createElement_2(
        View,
        {LayoutOrder = 1, tag = "row align-y-center gap-xsmall auto-xy"},
        v3
    )

    if a1.deltaText == nil then
        v1 = nil
    else
        local createElement_5 = React.createElement
        local v5 = {
            LayoutOrder = 2,
            tag = {
                ["row align-y-center gap-xxsmall auto-xy padding-y-xxsmall padding-left-xsmall padding-right-small radius-small"] = true,
                ["bg-shift-200"] = not a1.isDeltaPositive,
            },
            backgroundStyle = if not a1.isDeltaPositive then nil else colors.positiveBackground,
            testId = ("%*.Delta"):format(a2),
        }
        v3 = {}
        local createElement_6 = React.createElement
        v4 = {LayoutOrder = 1}
        local ArrowWideShortUp = if not a1.isDeltaPositive then
            IconName.ArrowWideShortDown
        else
            IconName.ArrowWideShortUp
        v4.name = ArrowWideShortUp
        v4.size = IconSize.XSmall
        v4.variant = IconVariant.Filled
        local positive = if not a1.isDeltaPositive then colors.muted else colors.positive
        v4.style = positive
        v3.Arrow = createElement_6(Icon, v4)
        v3.Value = React.createElement(
            Text,
            {
                LayoutOrder = 2,
                tag = "auto-xy text-caption-medium content-default",
                Text = a1.deltaText,
            }
        )
        v1 = createElement_5(View, v5, v3)
    end

    v2.Delta = v1

    return createElement(
        View,
        {LayoutOrder = 1, tag = "row align-y-center gap-small size-full-0 auto-y"},
        v2
    )
end

local function measureGutter(a1, a2, a3) -- Line: 261; upvalues: Style (val); types: a1: table, a2: number
    local v1 = 0

    for i, j in a1 do
        v1 = math.max(
            v1,
            (Style.GetTextSize(
                j.label,
                a2,
                a3,
                Vector2.new(1000, 100),
                {addTemporaryPadding = false}
            )).X
        )
    end

    return (math.max(60, (math.ceil(v1)) + 2 + 12))
end

local function renderYAxisLabels(a1)
    -- Line: 277
    -- upvalues: PLOT_HEIGHT (val), React (val), Text (val)
    -- types: a1: table
    local v1, v2
    local axisLabel = a1.colors.axisLabel
    local v3 = PLOT_HEIGHT - 12 - 28
    local v4 = math.max(a1.maxY - a1.minY, 1e-06)
    local v5 = {}

    for i, j in a1.yTicks do
        v1 = 12 + (a1.maxY - j.position) / v4 * v3
        v2 = ("YLabel_%*"):format(j.position)
        v5[v2] = (React.createElement(
            Text,
            {
                tag = "anchor-center-left auto-xy text-body-small",
                ZIndex = 4,
                Position = UDim2.new(0, 2, 0, v1),
                Text = j.label,
                textStyle = axisLabel,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Center,
            }
        ))
    end

    return v5
end

local function selectXAxisTicks(a1, a2, a3, a4)
    -- Line: 304
    -- upvalues: Style (val)
    -- types: a1: table, a2: number, a3: number
    local v1 = #a1

    if not (v1 <= 2) and not (a2 <= 0) then
        local GetTextSize, v2, v3, v4, v5, v6
        local v7 = 0

        for i, j in a1 do
            GetTextSize = Style.GetTextSize
            v5 = Vector2.new(1000, 100)
            v7 = math.max(
                v7,
                (GetTextSize(
                    j,
                    a3,
                    a4,
                    v5,
                    {addTemporaryPadding = false}
                )).X
            )
        end

        if a2 < v7 then
            return {}
        end

        local v8 = v7 + 24
        local v9 = a2 / (v1 - 1)
        local v10 = v1 - 2

        for k = math.min(3, v10), 1, -1 do
            v2 = {}
            v10 = {}
            v3 = k

            for n = 1, v3 do
                v6 = math.clamp(math.round(v1 * n / (k + 1)), 1, v1 - 2)

                if not v10[v6] then
                    v10[v6] = true
                    table.insert(v2, v6)
                end
            end

            v3 = #v2 == k
            v4 = #v2

            for m = 2, v4 do
                if (v2[m] - v2[m - 1]) * v9 < v8 then
                    v3 = false
                    break
                end
            end

            if v3 then
                v4 = {}

                for i5, i6 in v2 do
                    table.insert(
                        v4,
                        {position = i6, label = a1[i6 + 1]}
                    )
                end

                return v4
            end
        end

        return {}
    end

    return {}
end

local function renderXAxisLabels(a1, a2, a3, a4, a5)
    -- Line: 366
    -- upvalues: selectXAxisTicks (val), React (val), Text (val), u38 (val)
    -- types: a1: table, a2: number, a3: number, a4: number
    local v1, v2
    local axisLabel = a1.colors.axisLabel
    local v3 = math.max(a1.maxX - a1.minX, 1e-06)
    local v4 = {}

    for i, j in selectXAxisTicks(a1.xAxisLabels, a3, a4, a5) do
        v1 = a2 + (j.position - a1.minX) / v3 * a3
        v2 = ("XLabel_%*"):format(j.position)
        v4[v2] = (React.createElement(
            Text,
            {
                tag = "anchor-top-center auto-xy text-body-small",
                ZIndex = 4,
                Position = UDim2.new(0, v1, 0, u38 + 4),
                Text = j.label,
                textStyle = axisLabel,
                TextXAlignment = Enum.TextXAlignment.Center,
                TextYAlignment = Enum.TextYAlignment.Top,
            }
        ))
    end

    return v4
end

return function(a1)
    -- Line: 392
    -- upvalues: React (val), renderValueRow (val), measureGutter (val), Curve (val), InputDetector (val)
    -- upvalues: GridLine (val), renderYAxisLabels (val), renderXAxisLabels (val), Point (val), u39 (val)
    -- upvalues: renderTooltip (val), Canvas (val), View (val), PLOT_HEIGHT (val), Text (val)
    -- types: a1: table
    local v1, v2, v3
    local v4 = a1.testId or "MetricChartView"
    local colors = a1.colors
    local labelFont = a1.labelFont
    local labelFontSize = a1.labelFontSize
    local v5, u10 = React.useState(0)
    local v6, u15 = React.useBinding(0)
    local v7 = {ValueRow = if not a1.hideHeader then renderValueRow(a1, v4) else nil}

    if a1.hasData then
        local v8
        local u33 = measureGutter(a1.yTicks, labelFontSize, labelFont)
        local v9 = {}

        for i, j in a1.points do
            v9[i] = {Position = j}
        end

        v1 = {
            Curve = React.createElement(
                Curve,
                {
                    Thickness = 3,
                    ZIndex = 3,
                    Points = v9,
                    Color3 = colors.line.Color3,
                    Tag = ("data-testid=%*.Curve"):format(v4),
                }
            ),
            Input = React.createElement(
                InputDetector,
                {
                    TreatMouseAsAnchor = true,
                    ZIndex = 20,
                    OnHoverStart = a1.onHoverStart,
                    OnHoverMoved = a1.onHoverMoved,
                    OnHoverEnded = a1.onHoverEnded,
                    OnPress = a1.onPress,
                    OnDragStart = a1.onDragStart,
                    OnDragMoved = a1.onDragMoved,
                    OnDragEnded = a1.onDragEnded,
                }
            ),
        }

        for k, n in a1.yTicks do
            v8 = ("Grid_%*"):format(n.position)
            v1[v8] = (React.createElement(
                GridLine,
                {
                    Orientation = "Horizontal",
                    Thickness = 1,
                    ZIndex = 1,
                    Position = n.position,
                    Color3 = colors.grid.Color3,
                    Transparency = colors.grid.Transparency,
                }
            ))
        end

        v2 = renderYAxisLabels(a1)

        for m, i5 in renderXAxisLabels(a1, u33, v5 - u33 - 8, labelFontSize, labelFont) do
            v2[m] = i5
        end

        local v10 = {}
        local v11 = nil
        local inspectedIndex = a1.inspectedIndex

        if inspectedIndex ~= nil and inspectedIndex >= 1 and inspectedIndex <= #a1.points then
            v8 = a1.points[inspectedIndex]
            v10.InspectionLine = React.createElement(
                GridLine,
                {
                    Orientation = "Vertical",
                    Transparency = 0,
                    Thickness = 2,
                    ZIndex = 5,
                    Position = v8.X,
                    Color3 = colors.emphasis.Color3,
                }
            )
            v10.InspectionPoint = React.createElement(
                Point,
                {
                    OutlineThickness = 2,
                    Size = 7,
                    ZIndex = 6,
                    Position = v8,
                    Color3 = colors.line.Color3,
                    OutlineColor3 = colors.surface.Color3,
                    Tag = ("data-testid=%*.InspectionPoint"):format(v4),
                }
            )

            if a1.tooltip ~= nil then
                local u153 = (v8.X - a1.minX)
                    / math.max(a1.maxX - a1.minX, 1e-06)
                local u155 = v5 - 8
                v11 = renderTooltip(
                    v6:map(function(a1)
                        -- Line: 499
                        -- upvalues: u33 (val), u153 (val), u155 (val), u39 (upval)
                        -- types: a1: number
                        local v1 = u33 + u153 * (u155 - u33)
                        local v2 = a1 / 2
                        local v3 = u33 + v2
                        local v4 = u155 - v2

                        return UDim2.new(0, if not (v3 <= v4) then (u33 + u155) / 2 else math.clamp(v1, v3, v4), 0, u39)
                    end),
                    a1.tooltip,
                    colors,
                    v4,
                    a1.icon,
                    function(a1) -- Line: 514; upvalues: u15 (val); types: a1: userdata
                        u15(a1.AbsoluteSize.X)
                    end
                )
            end
        end

        v8 = ("Canvas_%*"):format(a1.plotKey)
        v2[v8] = (React.createElement(
            Canvas,
            {
                CanvasBackgroundTransparency = 1,
                ViewportBackgroundTransparency = 1,
                GraphRect = Rect.new(a1.minX, a1.minY, a1.maxX, a1.maxY),
                ViewportPaddingLeft = UDim.new(0, u33),
                ViewportPaddingRight = UDim.new(0, 8),
                ViewportPaddingTop = UDim.new(0, 12),
                ViewportPaddingBottom = UDim.new(0, 28),
                childrenUnclipped = v10,
            },
            v1
        ))
        v2.Tooltip = v11
        v7.Chart = React.createElement(
            View,
            {
                LayoutOrder = 2,
                tag = "clip",
                Size = UDim2.new(1, 0, 0, PLOT_HEIGHT),
                testId = ("%*.Chart"):format(v4),
                onAbsoluteSizeChanged = function(a1) -- Line: 543; upvalues: u10 (val); types: a1: userdata
                    u10(a1.AbsoluteSize.X)
                end,
            },
            v2
        )
    end

    local createElement_8 = React.createElement
    v1 = {tag = "col gap-xsmall size-full-0 auto-y"}
    v1.LayoutOrder = a1.layoutOrder
    v1.testId = v4
    v2 = {}

    if not a1.hideHeader then
        v3 = React.createElement(
            View,
            {LayoutOrder = 1, tag = "col gap-xxsmall size-full-0 auto-y"},
            {
                Title = React.createElement(
                    Text,
                    {
                        LayoutOrder = 1,
                        tag = "size-full-0 auto-y text-title-medium text-align-x-left text-truncate-end content-default",
                        Text = a1.title,
                        testId = ("%*.Title"):format(v4),
                    }
                ),
                Summary = if a1.summary == nil then
                    nil
                else
                    React.createElement(
                        Text,
                        {
                            LayoutOrder = 2,
                            tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-default",
                            Text = a1.summary,
                            testId = ("%*.Summary"):format(v4),
                        }
                    ),
            }
        )
    else
        v3 = nil
    end

    v2.Header = v3
    v2.Slot = React.createElement(
        View,
        {LayoutOrder = 2, tag = "col gap-large size-full-0 auto-y"},
        v7
    )

    return createElement_8(View, v1, v2)
end