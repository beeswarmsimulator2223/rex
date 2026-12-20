-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.DateTimePicker.Calendar.CalendarGrid
-- Decompile time: 7.69 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local CalendarGridDayLabel = require(script.Parent.CalendarGridDayLabel)
local DateTimeCalendarConstants = require(script.Parent.Parent.Utilities.DateTimeCalendarConstants)
local DateTimeCalendarDayAppearanceUtilities = require(script.Parent.Parent.Utilities.DateTimeCalendarDayAppearanceUtilities)
local DateTimeCalendarDayConfigUtilities = require(script.Parent.Parent.Utilities.DateTimeCalendarDayConfigUtilities)

require(script.Parent.Parent.Utilities.DateTimeCalendarViewUtilities)

local DateTimeUtilities = require(script.Parent.Parent.DateTimeUtilities)
local Text = require(Foundation.Components.Text)
local View = require(Foundation.Components.View)
local useTokens = require(Foundation.Providers.Style.useTokens)
local buildCalendarDayConfigs = DateTimeCalendarDayConfigUtilities.buildCalendarDayConfigs
local DAYS_PER_WEEK = DateTimeCalendarConstants.DAYS_PER_WEEK
local getDayCellAppearance = DateTimeCalendarDayAppearanceUtilities.getDayCellAppearance
local u67 = React.memo(function(a1)
    -- Line: 59
    -- upvalues: useTokens (val), React (val), View (val), CalendarGridDayLabel (val)
    -- types: a1: table
    local v1 = useTokens()
    local useMemo = React.useMemo
    local v2 = {a1.onHoverEnter, a1.year, a1.month, a1.day}
    local v3 = useMemo(
        function() -- Line: 62; upvalues: a1 (val)
            if a1.onHoverEnter == nil then
                return nil
            end

            return function() -- Line: 66; upvalues: a1 (upval)
                a1.onHoverEnter(DateTime.fromLocalTime(a1.year, a1.month, a1.day))
            end
        end,
        v2
    )
    local useCallback = React.useCallback
    local v4 = {a1.handleDateActivated, a1.day, a1.month, a1.year}
    local v5 = useCallback(
        function() -- Line: 71; upvalues: a1 (val)
            a1.handleDateActivated(a1.day, a1.month, a1.year)
        end,
        v4
    )
    local isHighlighted = a1.isHighlighted and not a1.isSelected
    v4 = false

    if a1.bandRadiusTag ~= nil then
        v4 = a1.bandRadiusTag ~= ""
    end

    return React.createElement(
        View,
        {tag = "size-full", LayoutOrder = a1.LayoutOrder},
        {
            RangeFill = if not isHighlighted then
                nil
            else
                React.createElement(
                    View,
                    {
                        ZIndex = 0,
                        backgroundStyle = v1.Color.ActionStandard.Background,
                        tag = {["size-full"] = true, [a1.bandRadiusTag] = v4},
                    }
                ),
            Day = React.createElement(
                CalendarGridDayLabel,
                {
                    highlight = false,
                    LayoutOrder = 1,
                    bandPosition = if not a1.isSelected then nil else a1.bandPosition,
                    bandRadiusTag = if not a1.isSelected then nil else a1.bandRadiusTag,
                    bandSize = if not a1.isSelected then nil else a1.bandSize,
                    emphasizeText = if not a1.applyEmphasis then
                        nil
                    else
                        a1.isSelectable and not a1.isSelected,
                    isSelectable = a1.isSelectable,
                    isSelected = a1.isSelected,
                    onActivated = v5,
                    onHoverEnter = v3,
                    testId = a1.testId,
                    label = tostring(a1.day),
                }
            ),
        }
    )
end)

return {
    CalendarGrid = function(a1)
        -- Line: 112
        -- upvalues: useTokens (val), React (val), buildCalendarDayConfigs (val), getDayCellAppearance (val)
        -- upvalues: DAYS_PER_WEEK (val), DateTimeUtilities (val), Text (val), u67 (val), View (val)
        -- types: a1: table
        local v1, v2
        local None = useTokens().Padding.None
        local u8 = React.useRef(nil)
        local useEffect = React.useEffect
        local v3 = {a1.onHoverLeave}

        useEffect(
            function() -- Line: 118; upvalues: u8 (val), a1 (val)
                local current = u8.current
                local onHoverLeave = a1.onHoverLeave

                if current ~= nil and onHoverLeave ~= nil then
                    local u8_2 = current.MouseLeave:Connect(onHoverLeave)
                    return function() -- Line: 125; upvalues: u8_2 (val)
                        u8_2:Disconnect()
                    end
                end
            end,
            v3
        )

        local useMemo = React.useMemo
        v3 = {a1.currViewDate}
        local u20 = useMemo(
            function() -- Line: 130; upvalues: buildCalendarDayConfigs (upval), a1 (val)
                return buildCalendarDayConfigs(a1.currViewDate)
            end,
            v3
        )
        local useMemo_2 = React.useMemo
        local v4 = {
            u20,
            a1.highlightDates,
            a1.isDateRange,
            a1.localSelectedDateTimes,
            a1.selectableDateRange,
        }
        local v5 = useMemo_2(
            function() -- Line: 135; upvalues: u20 (val), getDayCellAppearance (upval), a1 (val)
                local v1, v2
                local v3 = {}

                for i, j in u20 do
                    v1 = ("%*-%*"):format(j.keyPrefix, j.day)
                    v2 = DateTime.fromLocalTime(j.year, j.month, j.day)
                    v3[v1] = (getDayCellAppearance(v2, a1.localSelectedDateTimes, a1.highlightDates, a1.isDateRange, a1.selectableDateRange))
                end

                return v3
            end,
            v4
        )
        v3 = {
            React.createElement(
                "UIGridLayout",
                {
                    key = "layout",
                    CellPadding = UDim2.fromOffset(None, None),
                    CellSize = UDim2.fromOffset(a1.scaledCalendarWidth / DAYS_PER_WEEK, a1.scaledCalendarWidth / DAYS_PER_WEEK),
                    FillDirection = Enum.FillDirection.Horizontal,
                    FillDirectionMaxCells = DAYS_PER_WEEK,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                }
            ),
        }
        v4 = 1

        for i, j in DateTimeUtilities.weekdays do
            table.insert(
                v3,
                (React.createElement(
                    Text,
                    {
                        tag = "text-body-small text-align-x-center text-align-y-center",
                        key = j,
                        LayoutOrder = v4,
                        Text = j,
                    }
                ))
            )

            v4 = v4 + 1
        end

        for k, n in u20 do
            v1 = ("%*-%*"):format(n.keyPrefix, n.day)
            v2 = v5[v1]

            table.insert(
                v3,
                (React.createElement(
                    u67,
                    {
                        key = v1,
                        applyEmphasis = n.applyEmphasis,
                        bandPosition = v2.bandPosition,
                        bandRadiusTag = v2.bandRadiusTag,
                        bandSize = v2.bandSize,
                        day = n.day,
                        handleDateActivated = a1.handleDateActivated,
                        isHighlighted = v2.isHighlighted,
                        isSelectable = v2.isSelectable,
                        isSelected = v2.isSelected,
                        LayoutOrder = n.LayoutOrder,
                        month = n.month,
                        onHoverEnter = a1.onHoverEnter,
                        testId = ("%*--%*-calendar-day-%*"):format(a1.testId, n.keyPrefix, n.day),
                        year = n.year,
                    }
                ))
            )
        end

        return React.createElement(
            View,
            {
                tag = "size-full-0 auto-y",
                LayoutOrder = a1.LayoutOrder,
                ref = u8,
                Size = a1.Size,
                testId = ("%*--weekAndDates"):format(a1.testId),
            },
            v3
        )
    end,
}