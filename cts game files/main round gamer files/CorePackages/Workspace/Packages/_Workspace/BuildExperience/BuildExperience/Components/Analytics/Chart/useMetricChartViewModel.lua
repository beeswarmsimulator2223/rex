-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Analytics.Chart.useMetricChartViewModel
-- Decompile time: 6.84 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local AnalyticsMetricChart = require(Parent.AnalyticsMetricChart)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useMetricChartContent = require(script.Parent.useMetricChartContent)
local deriveChartAxes = AnalyticsMetricChart.deriveChartAxes

return function(a1)
    -- Line: 24
    -- upvalues: useMetricChartContent (val), Foundation (val), React (val), deriveChartAxes (val)
    local v1
    local v2 = useMetricChartContent(a1)
    local v3 = Foundation.Hooks.useTokens()
    local v4 = Foundation.Hooks.useTextSizeOffset()
    local BodySmall = v3.Typography.BodySmall
    local Font = BodySmall.Font
    local v5 = BodySmall.FontSize + (v4 or 0)
    local v6, u22 = React.useState(nil)
    local u26, u27 = React.useState(false)
    local v7 = if v2.series == nil then nil else v2.series[1]
    local points = if v7 == nil then nil else v7.points
    local v8 = {points}
    local v9 = React.useMemo(
        function() -- Line: 45; upvalues: deriveChartAxes (upval), points (val)
            return deriveChartAxes(points)
        end,
        v8
    )
    local u43 = #v9.points
    local v10 = {u43}
    local u51 = React.useCallback(
        function(a1) -- Line: 50; upvalues: u43 (val), u22 (val); types: a1: userdata
            if u43 == 0 then
                return
            end

            u22((math.clamp(math.round(a1.X) + 1, 1, u43)))
        end,
        v10
    )
    local v11 = {u26}
    local v12 = React.useCallback(
        function() -- Line: 57; upvalues: u26 (val), u22 (val)
            if not u26 then
                u22(nil)
            end
        end,
        v11
    )
    local v13 = {u51}
    v10 = React.useCallback(
        function(a1) -- Line: 63; upvalues: u27 (val), u51 (val); types: a1: userdata
            u27(true)
            u51(a1)
        end,
        v13
    )
    v11 = React.useCallback(
        function() -- Line: 70; upvalues: u27 (val), u22 (val)
            u27(false)
            u22(nil)
        end,
        {}
    )
    v13 = {v2.plotId}

    if points ~= nil then
        for i, j in points do
            table.insert(v13, (("%*:%*"):format(j.time, j.value)))
        end
    end

    local v14 = table.concat(v13, "|")
    local v15 = {}
    local v16 = nil

    for k, n in v9.yTicks, nil, v16 do
        v1 = {position = n, label = v2.yAxisFormatter({value = n})}
        v15[k] = v1
    end

    local v17 = {}

    if points ~= nil then
        local v18, xAxisFormatter

        for m, i5 in points do
            xAxisFormatter = v2.xAxisFormatter
            v18 = {value = i5.time}
            v17[m] = (xAxisFormatter(v18))
        end
    end

    local v19 = nil

    if v6 ~= nil and points ~= nil and v6 >= 1 and v6 <= #points then
        v16 = points[v6]
        v19 = {
            date = v2.tooltipFormatters.formatXForPoint(v16.time),
            valueText = v2.tooltipFormatters.formatSeriesValueForPoint({y = v16.value, seriesId = if v7 == nil then nil else v7.id}),
        }
    end

    local Success = v3.Color.System.Success

    return {
        layoutOrder = v2.layoutOrder,
        plotKey = v14,
        title = v2.title,
        summary = v2.summary,
        valueText = v2.valueText,
        icon = v2.icon,
        deltaText = v2.deltaText,
        isDeltaPositive = v2.isDeltaPositive,
        hasData = v2.hasData,
        points = v9.points,
        minX = v9.minX,
        maxX = v9.maxX,
        minY = v9.minY,
        maxY = v9.maxY,
        yTicks = v15,
        xAxisLabels = v17,
        labelFont = Font,
        labelFontSize = v5,
        inspectedIndex = v6,
        tooltip = v19,
        onHoverStart = u51,
        onHoverMoved = u51,
        onHoverEnded = v12,
        onPress = u51,
        onDragStart = v10,
        onDragMoved = u51,
        onDragEnded = v11,
        colors = {
            line = v3.Color.System.Emphasis,
            grid = v3.Color.Stroke.Default,
            axisLabel = v3.Color.Content.Default,
            muted = v3.Color.Content.Muted,
            emphasis = v3.Color.Content.Emphasis,
            surface = v3.Color.Surface.Surface_100,
            positive = Success,
            positiveBackground = {
                Color3 = Success.Color3,
                Transparency = v3.Color.Shift.Shift_300.Transparency,
            },
            tooltipBackground = v3.Color.System.Contrast,
            tooltipContent = v3.Inverse.Content.Emphasis,
        },
        testId = v2.testId,
    }
end