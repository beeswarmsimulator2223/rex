-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.DateTimePicker.Calendar.SingleMonthCalendar
-- Decompile time: 5.01 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local CalendarGrid = require(script.Parent.CalendarGrid).CalendarGrid
local CalendarHeader = require(script.Parent.CalendarHeader)
local DateTimeCalendarConstants = require(script.Parent.Parent.Utilities.DateTimeCalendarConstants)
local DateTimeCalendarViewUtilities = require(script.Parent.Parent.Utilities.DateTimeCalendarViewUtilities)
local DateTimeLayoutUtilities = require(script.Parent.Parent.Utilities.DateTimeLayoutUtilities)

require(script.Parent.Parent.DateTimeUtilities)

local TimeList = require(script.Parent.Parent.Time.TimeList)
local View = require(Foundation.Components.View)
local useSingleMonthCalendarState = require(script.Parent.useSingleMonthCalendarState)
local useScaledValue = require(Foundation.Utility.useScaledValue)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withDefaults = require(Foundation.Utility.withDefaults)
local u76 = {testId = "--foundation-calendar"}

local function CalendarPane(a1)
    -- Line: 56
    -- upvalues: React (val), View (val), CalendarHeader (val), CalendarGrid (val)
    -- types: a1: table
    local state = a1.state
    return React.createElement(
        View,
        {
            LayoutOrder = a1.LayoutOrder,
            Size = a1.Size,
            tag = {
                ["col gap-small padding-large"] = a1.showTimeList == true,
                ["col auto-y"] = a1.showTimeList ~= true,
            },
            testId = a1.rootTestId,
        },
        {
            CalendarHeader = React.createElement(
                CalendarHeader,
                {
                    LayoutOrder = 1,
                    onNextMonth = state.navigateToNextMonth,
                    onPreviousMonth = state.navigateToPreviousMonth,
                    onViewDateChanged = state.onViewDateChanged,
                    selectableDateRange = a1.selectableDateRange,
                    testId = a1.testId,
                    viewDate = state.currViewDate,
                }
            ),
            WeekAndDates = React.createElement(
                CalendarGrid,
                {
                    LayoutOrder = 2,
                    currViewDate = state.currViewDate,
                    handleDateActivated = state.handleDateActivated,
                    highlightDates = state.highlightDates,
                    isDateRange = state.isDateRange,
                    localSelectedDateTimes = state.localSelectedDateTimes,
                    onHoverEnter = state.onHoverEnter,
                    onHoverLeave = state.onHoverLeave,
                    scaledCalendarWidth = a1.scaledCalendarWidth,
                    selectableDateRange = a1.selectableDateRange,
                    Size = a1.gridSize,
                    testId = a1.testId,
                }
            ),
        }
    )
end

return function(a1)
    -- Line: 94
    -- upvalues: withDefaults (val), u76 (val), useTokens (val), useScaledValue (val), DateTimeLayoutUtilities (val)
    -- upvalues: useSingleMonthCalendarState (val), DateTimeCalendarConstants (val), React (val), View (val)
    -- upvalues: CalendarPane (val), TimeList (val), DateTimeCalendarViewUtilities (val)
    -- types: a1: table
    local v1 = withDefaults(a1, u76)
    local v2 = useTokens()
    local v3 = useScaledValue(DateTimeLayoutUtilities.CALENDAR_WIDTH)
    local v4 = useScaledValue(DateTimeLayoutUtilities.TIME_LIST_WIDTH)
    local v5 = useSingleMonthCalendarState({
        isDateRange = v1.isDateRange,
        onSelectedDateChanged = v1.onSelectedDateChanged,
        referenceDate = v1.referenceDate,
        selectableDateRange = v1.selectableDateRange,
        selectedDates = v1.selectedDates,
        showTimeList = v1.showTimeList,
        viewAnchorDate = v1.viewAnchorDate,
    })

    if not v1.showTimeList then
        return React.createElement(
            CalendarPane,
            {
                LayoutOrder = v1.LayoutOrder,
                rootTestId = v1.testId,
                scaledCalendarWidth = v3,
                selectableDateRange = v1.selectableDateRange,
                Size = UDim2.fromOffset(v3, 0),
                state = v5,
                testId = v1.testId,
            }
        )
    end

    local v6 = DateTimeLayoutUtilities.computeSingleWithTimeLayout(v3, v4, v2, DateTimeCalendarConstants.NUM_CALENDAR_GRID_ROWS)

    return React.createElement(
        View,
        {
            tag = "row align-y-top auto-xy",
            LayoutOrder = v1.LayoutOrder,
            testId = v1.testId,
        },
        {
            CalendarPane = React.createElement(
                CalendarPane,
                {
                    LayoutOrder = 1,
                    showTimeList = true,
                    gridSize = UDim2.fromOffset(v3, v6.gridHeight),
                    scaledCalendarWidth = v3,
                    selectableDateRange = v1.selectableDateRange,
                    Size = UDim2.fromOffset(v6.calendarColumnWidth, v6.bodyHeight),
                    state = v5,
                    testId = v1.testId,
                }
            ),
            Divider = React.createElement(
                View,
                {
                    LayoutOrder = 2,
                    backgroundStyle = v2.Color.Stroke.Default,
                    Size = UDim2.fromOffset(v2.Stroke.Standard, v6.bodyHeight),
                }
            ),
            TimeListColumn = React.createElement(
                View,
                {
                    LayoutOrder = 3,
                    tag = "col padding-large",
                    Size = UDim2.fromOffset(v6.timeListColumnWidth, v6.bodyHeight),
                },
                {
                    TimeList = React.createElement(
                        TimeList,
                        {
                            LayoutOrder = 1,
                            dateTime = v5.selectedDateTimes[1],
                            dayAnchor = DateTimeCalendarViewUtilities.resolveAnchorDate(v5.selectedDateTimes, v1.viewAnchorDate or v1.referenceDate),
                            height = v6.timeListHeight,
                            onItemChanged = v5.onTimeListItemChanged,
                            testId = ("%*--time-list"):format(v1.testId),
                            width = UDim.new(0, v4),
                        }
                    ),
                }
            ),
        }
    )
end