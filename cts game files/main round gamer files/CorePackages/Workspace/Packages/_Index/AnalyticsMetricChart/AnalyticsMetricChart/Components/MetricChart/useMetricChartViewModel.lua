-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AnalyticsMetricChart.AnalyticsMetricChart.Components.MetricChart.useMetricChartViewModel
-- Decompile time: 8.03 ms

local AnalyticsMetricChart = script:FindFirstAncestor("AnalyticsMetricChart")
local Parent = AnalyticsMetricChart.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)

require(script.Parent.MetricChartTypes)
require(script.Parent.MetricChartView)

local deriveChartAxes = require(AnalyticsMetricChart.Utils.deriveChartAxes)

return function(a1) -- Line: 21; upvalues: Foundation (val), React (val), deriveChartAxes (val)
    local v1
    local v2 = Foundation.Hooks.useTokens()
    local v3 = Foundation.Hooks.useTextSizeOffset()
    local BodySmall = v2.Typography.BodySmall
    local Font = BodySmall.Font
    local v4 = BodySmall.FontSize + (v3 or 0)
    local v5, u19 = React.useState(nil)
    local u23, u24 = React.useState(false)
    local v6 = if a1.series == nil then nil else a1.series[1]
    local points = if v6 == nil then nil else v6.points
    local v7 = {points}
    local v8 = React.useMemo(
        function() -- Line: 41; upvalues: deriveChartAxes (upval), points (val)
            return deriveChartAxes(points)
        end,
        v7
    )
    local u40 = #v8.points
    local v9 = {u40}
    local u48 = React.useCallback(
        function(a1) -- Line: 46; upvalues: u40 (val), u19 (val); types: a1: userdata
            if u40 == 0 then
                return
            end

            u19((math.clamp(math.round(a1.X) + 1, 1, u40)))
        end,
        v9
    )
    local v10 = {u23}
    local v11 = React.useCallback(
        function() -- Line: 53; upvalues: u23 (val), u19 (val)
            if not u23 then
                u19(nil)
            end
        end,
        v10
    )
    local v12 = {u48}
    v9 = React.useCallback(
        function(a1) -- Line: 59; upvalues: u24 (val), u48 (val); types: a1: userdata
            u24(true)
            u48(a1)
        end,
        v12
    )
    v10 = React.useCallback(
        function() -- Line: 66; upvalues: u24 (val), u19 (val)
            u24(false)
            u19(nil)
        end,
        {}
    )
    v12 = {a1.plotId}

    if points ~= nil then
        for i, j in points do
            table.insert(v12, (("%*:%*"):format(j.time, j.value)))
        end
    end

    local v13 = table.concat(v12, "|")
    local v14 = {}
    local v15 = nil

    for k, n in v8.yTicks, nil, v15 do
        v1 = {position = n, label = a1.yAxisFormatter({value = n})}
        v14[k] = v1
    end

    local v16 = {}

    if points ~= nil then
        local v17, xAxisFormatter

        for m, i5 in points do
            xAxisFormatter = a1.xAxisFormatter
            v17 = {value = i5.time}
            v16[m] = (xAxisFormatter(v17))
        end
    end

    local v18 = nil

    if v5 ~= nil and points ~= nil and v5 >= 1 and v5 <= #points then
        v15 = points[v5]
        v18 = {
            date = a1.tooltipFormatters.formatXForPoint(v15.time),
            valueText = a1.tooltipFormatters.formatSeriesValueForPoint({y = v15.value, seriesId = if v6 == nil then nil else v6.id}),
        }
    end

    local Success = v2.Color.System.Success

    return {
        layoutOrder = a1.layoutOrder,
        plotKey = v13,
        title = a1.title,
        summary = a1.summary,
        valueText = a1.valueText,
        icon = a1.icon,
        deltaText = a1.deltaText,
        isDeltaPositive = a1.isDeltaPositive,
        hasData = a1.hasData,
        hideHeader = a1.hideHeader == true,
        points = v8.points,
        minX = v8.minX,
        maxX = v8.maxX,
        minY = v8.minY,
        maxY = v8.maxY,
        yTicks = v14,
        xAxisLabels = v16,
        labelFont = Font,
        labelFontSize = v4,
        inspectedIndex = v5,
        tooltip = v18,
        onHoverStart = u48,
        onHoverMoved = u48,
        onHoverEnded = v11,
        onPress = u48,
        onDragStart = v9,
        onDragMoved = u48,
        onDragEnded = v10,
        colors = {
            line = v2.Color.System.Emphasis,
            grid = v2.Color.Stroke.Default,
            axisLabel = v2.Color.Content.Default,
            muted = v2.Color.Content.Muted,
            emphasis = v2.Color.Content.Emphasis,
            surface = v2.Color.Surface.Surface_100,
            positive = Success,
            positiveBackground = {
                Color3 = Success.Color3,
                Transparency = v2.Color.Shift.Shift_300.Transparency,
            },
            tooltipBackground = v2.Color.System.Contrast,
            tooltipContent = v2.Inverse.Content.Emphasis,
        },
        testId = a1.testId,
    }
end