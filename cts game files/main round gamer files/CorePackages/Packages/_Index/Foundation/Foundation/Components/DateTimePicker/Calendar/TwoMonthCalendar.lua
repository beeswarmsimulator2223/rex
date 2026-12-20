-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.DateTimePicker.Calendar.TwoMonthCalendar
-- Decompile time: 6.83 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local DateTimeCalendarViewUtilities = require(script.Parent.Parent.Utilities.DateTimeCalendarViewUtilities)
local DateTimeLayoutUtilities = require(script.Parent.Parent.Utilities.DateTimeLayoutUtilities)
local DateTimeUtilities = require(script.Parent.Parent.DateTimeUtilities)
local Divider = require(Foundation.Components.Divider)
local TwoMonthCalendarHeader = require(script.Parent.TwoMonthCalendarHeader)
local TwoMonthCalendarPane = require(script.Parent.TwoMonthCalendarPane)
local View = require(Foundation.Components.View)
local useScaledValue = require(Foundation.Utility.useScaledValue)

return function(a1)
    -- Line: 26
    -- upvalues: useScaledValue (val), DateTimeLayoutUtilities (val), React (val), DateTimeCalendarViewUtilities (val)
    -- upvalues: DateTimeUtilities (val), View (val), TwoMonthCalendarHeader (val), Divider (val)
    -- upvalues: TwoMonthCalendarPane (val)
    -- types: a1: table
    local v1
    local v2 = useScaledValue(DateTimeLayoutUtilities.PANE_WIDTH)
    local v3 = v2 / 7
    local v4, u17 = React.useState(DateTimeCalendarViewUtilities.toViewDate(DateTimeCalendarViewUtilities.resolveAnchorDate(a1.selectedDates, a1.referenceDate)))
    local v5, u22 = React.useState(function() -- Line: 36
        return nil
    end)
    local u26 = React.useRef(nil)
    local useEffect = React.useEffect
    local v6 = {a1.viewAnchorDate}

    useEffect(
        function() -- Line: 44; upvalues: a1 (val), u17 (val), DateTimeCalendarViewUtilities (upval)
            if not a1.viewAnchorDate then
                return
            end

            u17(DateTimeCalendarViewUtilities.toViewDate(a1.viewAnchorDate))
        end,
        v6
    )

    local useEffect_2 = React.useEffect
    v6 = {a1.viewAnchorDate, a1.referenceDate, a1.selectedDates}

    useEffect_2(
        function() -- Line: 51; upvalues: a1 (val), u17 (val), DateTimeCalendarViewUtilities (upval)
            if a1.viewAnchorDate then
                return
            end

            if a1.selectedDates and a1.selectedDates[1] then
                return
            end

            if a1.referenceDate then
                u17(DateTimeCalendarViewUtilities.toViewDate(a1.referenceDate))
            end
        end,
        v6
    )

    local useEffect_3 = React.useEffect
    v6 = {a1.selectedDates}

    useEffect_3(
        function() -- Line: 62; upvalues: a1 (val), u22 (val)
            local selectedDates = a1.selectedDates

            if not selectedDates or not selectedDates[1] or selectedDates[2] then
                u22(nil)
            end
        end,
        v6
    )

    React.useEffect(
        function() -- Line: 70; upvalues: u26 (val), u22 (val)
            local current = u26.current

            if current == nil then
                return
            end

            local u6 = current.MouseLeave:Connect(function() -- Line: 75; upvalues: u22 (upval)
                u22(nil)
            end)

            return function() -- Line: 78; upvalues: u6 (val)
                u6:Disconnect()
            end
        end,
        {}
    )

    local v7 = React.useCallback(
        function() -- Line: 83; upvalues: u17 (val), DateTimeUtilities (upval)
            u17(function(a1) -- Line: 84; upvalues: DateTimeUtilities (upval)
                local v1, v2 = DateTimeUtilities.getPrevMonthInfo(a1.month, a1.year)
                return {month = v1, year = v2}
            end)
        end,
        {}
    )
    local v8 = React.useCallback(
        function() -- Line: 90; upvalues: u17 (val), DateTimeUtilities (upval)
            u17(function(a1) -- Line: 91; upvalues: DateTimeUtilities (upval)
                local v1, v2 = DateTimeUtilities.getNextMonthInfo(a1.month, a1.year)
                return {month = v1, year = v2}
            end)
        end,
        {}
    )
    v6 = React.useCallback(
        function(a1) -- Line: 97; upvalues: u22 (val); types: a1: userdata
            u22(a1)
        end,
        {}
    )
    local useCallback_4 = React.useCallback
    local v9 = {a1.onDayActivated}
    local v10 = useCallback_4(
        function(a1_2) -- Line: 101; upvalues: u22 (val), a1 (val); types: a1_2: userdata
            u22(nil)
            a1.onDayActivated(a1_2)
        end,
        v9
    )
    v1, v9 = DateTimeUtilities.getNextMonthInfo(v4.month, v4.year)

    return React.createElement(
        View,
        {tag = "col size-full-0 auto-y", LayoutOrder = a1.LayoutOrder, testId = a1.testId},
        {
            Header = React.createElement(
                TwoMonthCalendarHeader,
                {
                    currViewDate = v4,
                    onNextMonth = v8,
                    onPreviousMonth = v7,
                    secondMonth = v1,
                    secondYear = v9,
                    testId = a1.testId,
                }
            ),
            HeaderDivider = React.createElement(
                Divider,
                {LayoutOrder = 2}
            ),
            Panes = React.createElement(
                View,
                {
                    LayoutOrder = 3,
                    tag = "row align-y-top gap-large auto-xy padding-x-large padding-y-small",
                    ref = u26,
                },
                {
                    FirstPane = React.createElement(
                        TwoMonthCalendarPane,
                        {
                            LayoutOrder = 1,
                            cellSize = v3,
                            hoveredDate = v5,
                            month = v4.month,
                            onDayActivated = v10,
                            onHoverEnter = v6,
                            paneWidth = v2,
                            selectableDateRange = a1.selectableDateRange,
                            selectedDates = a1.selectedDates,
                            testId = a1.testId,
                            year = v4.year,
                        }
                    ),
                    SecondPane = React.createElement(
                        TwoMonthCalendarPane,
                        {
                            LayoutOrder = 2,
                            cellSize = v3,
                            hoveredDate = v5,
                            month = v1,
                            onDayActivated = v10,
                            onHoverEnter = v6,
                            paneWidth = v2,
                            selectableDateRange = a1.selectableDateRange,
                            selectedDates = a1.selectedDates,
                            testId = a1.testId,
                            year = v9,
                        }
                    ),
                }
            ),
        }
    )
end